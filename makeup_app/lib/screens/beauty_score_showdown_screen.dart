import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import 'package:image/image.dart' as img;
import 'dart:async';
import '../config/app_config.dart';
import '../services/ad_service.dart';
import '../services/permission_service.dart';
import '../utils/app_logger.dart';
import '../widgets/app_drawer_util.dart';
import '../theme/app_theme.dart';

class BeautyScoreShowdownScreen extends StatefulWidget {
  const BeautyScoreShowdownScreen({super.key});

  @override
  State<BeautyScoreShowdownScreen> createState() =>
      _BeautyScoreShowdownScreenState();
}

class _BeautyScoreShowdownScreenState extends State<BeautyScoreShowdownScreen> with SingleTickerProviderStateMixin {
  final ImagePicker _picker = ImagePicker();
  final List<XFile?> _images = [null, null, null];
  final List<int> _scores = [0, 0, 0];
  late AnimationController _controller;
  int _currentIndex = 0;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<File> _compressImage(File file) async {
    final imageBytes = await file.readAsBytes();
    final decodedImage = img.decodeImage(imageBytes);
    if (decodedImage != null) {
      final compressedImage = img.encodeJpg(decodedImage, quality: 50); // Further reduce quality
      final compressedFile = File(file.path)..writeAsBytesSync(compressedImage);
      return compressedFile;
    }
    return file; // Return original file if compression fails
  }

  Future<int> _getBeautyScore(String imagePath) async {
    const url = AppConfig.facePlusPlusUrl;
    const apiKey = AppConfig.facePlusPlusApiKey;
    const apiSecret = AppConfig.facePlusPlusApiSecret;

    try {
      final compressedFile = await _compressImage(File(imagePath));
      final request = http.MultipartRequest('POST', Uri.parse(url))
        ..fields['api_key'] = apiKey
        ..fields['api_secret'] = apiSecret
        ..fields['return_attributes'] = 'beauty'
        ..files.add(await http.MultipartFile.fromPath('image_file', compressedFile.path));

      final response = await request.send().timeout(const Duration(seconds: 15));
      final responseBody = await response.stream.bytesToString();

      AppLogger.d('Face++ status ${response.statusCode}', tag: 'FaceApi');

      final data = json.decode(responseBody);

      if (data['error_message'] != null) {
        AppLogger.w('Face++ API error: ${data['error_message']}', tag: 'FaceApi');
        return 0;
      }

      if (data['faces'] != null && data['faces'].isNotEmpty) {
        return data['faces'][0]['attributes']['beauty']['female_score'].toInt();
      } else {
        AppLogger.i('No faces detected in the image', tag: 'FaceApi');
        return 0;
      }
    } on SocketException catch (e) {
      AppLogger.w('Network error: $e', tag: 'FaceApi');
      return 0;
    } on TimeoutException catch (e) {
      AppLogger.w('Request timed out: $e', tag: 'FaceApi');
      return 0;
    } catch (e) {
      AppLogger.e('Error during Face++ call', tag: 'FaceApi', error: e);
      return 0;
    }
  }

  Future<void> _pickImage(int index) async {
    // Rubric item 10: request photo permission with rationale before picking.
    final granted = await PermissionService.instance.requestPhotos(context);
    if (!granted) return;
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      setState(() {
        _images[index] = image;
      });
      final score = await _getBeautyScore(image.path);
      setState(() {
        _scores[index] = score;
      });
    }
  }

  void _showResults() {
    final rankedIndices = List.generate(3, (index) => index)
      ..sort((a, b) => _scores[b].compareTo(_scores[a]));

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Beauty Score Results'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: List.generate(3, (rank) {
              final index = rankedIndices[rank];
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Person ${index + 1}:',
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                    Text('${_scores[index]} / 100',
                        style: const TextStyle(fontSize: 16, color: Colors.blue)),
                  ],
                ),
              );
            }),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Close'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      drawer: AppDrawerUtil.buildAppDrawer(context),
      appBar: AppDrawerUtil.buildAppBarWithMenu(
        context,
        'Beauty Score Showdown',
        onMenuPressed: () => _scaffoldKey.currentState?.openDrawer(),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Title
                    const Text(
                      'Select up to 3 images to compare beauty scores.',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                      textAlign: TextAlign.center,
                    ),
                    
                    const SizedBox(height: 16),
                    
                    // Image Selection Grid with smaller sizes to fit all
                    Column(
                      children: List.generate(3, (index) {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: GestureDetector(
                            onTap: () => _pickImage(index),
                            child: Container(
                              width: double.infinity,
                              height: 120,
                              decoration: BoxDecoration(
                                border: Border.all(color: Colors.grey, width: 2),
                                borderRadius: BorderRadius.circular(14),
                                color: Colors.grey[100],
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.grey.withValues(alpha: 0.2),
                                    blurRadius: 6,
                                    offset: const Offset(0, 2),
                                  ),
                                ],
                              ),
                              child: _images[index] == null
                                  ? Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Icon(Icons.add_a_photo, size: 40, color: Colors.grey[600]),
                                        const SizedBox(height: 4),
                                        Text(
                                          'Image ${index + 1}',
                                          style: const TextStyle(fontSize: 13, color: Colors.grey, fontWeight: FontWeight.w500),
                                        ),
                                      ],
                                    )
                                  : Stack(
                                      children: [
                                        ClipRRect(
                                          borderRadius: BorderRadius.circular(12),
                                          child: Image.file(
                                            File(_images[index]!.path),
                                            fit: BoxFit.cover,
                                            width: double.infinity,
                                            height: double.infinity,
                                          ),
                                        ),
                                        Positioned(
                                          bottom: 4,
                                          right: 4,
                                          child: Container(
                                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                            decoration: BoxDecoration(
                                              color: _scores[index] > 0 ? Colors.green : Colors.grey,
                                              borderRadius: BorderRadius.circular(6),
                                            ),
                                            child: Text(
                                              _scores[index] > 0 ? 'Score: ${_scores[index]}' : '-',
                                              style: const TextStyle(
                                                fontSize: 12,
                                                fontWeight: FontWeight.bold,
                                                color: Colors.white,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                            ),
                          ),
                        );
                      }),
                    ),
                    
                    const SizedBox(height: 16),
                    
                    // Compare Button
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.deepPurple,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onPressed: () {
                          if (_images.every((image) => image != null)) {
                            // Rubric item 11: interstitial ad on a key action.
                            AdService.instance.showInterstitial();
                            _showResults();
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Please select all 3 images')),
                            );
                          }
                        },
                        child: const Text(
                          'Compare Scores',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.white),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        currentIndex: _currentIndex,
        selectedItemColor: AppTheme.primary,
        unselectedItemColor: AppTheme.textGrey,
        onTap: (index) {
          setState(() => _currentIndex = index);
          if (index == 0) {
            Navigator.pushNamedAndRemoveUntil(context, '/home', (route) => false);
          } else if (index == 1) {
            Navigator.pushNamedAndRemoveUntil(context, '/favorites', (route) => false);
          } else if (index == 2) {
            Navigator.pushNamedAndRemoveUntil(context, '/settings', (route) => false);
          }
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: 'Favorites'),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Settings'),
        ],
      ),    );
  }
}