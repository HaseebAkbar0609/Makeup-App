import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/app_drawer_util.dart';
import '../providers/auth_provider.dart';
import '../models/user_model.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final AuthService _auth = AuthService();
  late Future<UserModel?> _userDataFuture;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _userDataFuture = _loadUser();
  }

  Future<UserModel?> _loadUser() async {
    if (_auth.currentUser != null) {
      return _auth.currentUser;
    }
    return _auth.refreshProfile();
  }

  @override
  Widget build(BuildContext context) {
    if (!_auth.isLoggedIn && _auth.currentUser == null) {
      return Scaffold(
        key: _scaffoldKey,
        backgroundColor: AppTheme.background,
        appBar: AppDrawerUtil.buildAppBarWithMenu(
          context,
          'My Profile',
          onMenuPressed: () => _scaffoldKey.currentState?.openDrawer(),
        ),
        drawer: AppDrawerUtil.buildAppDrawer(context),
        body: const Center(child: Text('User not logged in')),
      );
    }

    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: AppTheme.background,
      drawer: AppDrawerUtil.buildAppDrawer(context),
      appBar: AppDrawerUtil.buildAppBarWithMenu(
        context,
        'My Profile',
        onMenuPressed: () => _scaffoldKey.currentState?.openDrawer(),
      ),
      body: FutureBuilder<UserModel?>(
        future: _userDataFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }

          final user = snapshot.data;
          if (user == null) {
            return const Center(child: Text('No user data found'));
          }

          final userName = user.name.isNotEmpty
              ? user.name
              : user.email.split('@').first;
          final userEmail = user.email;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: AppTheme.primary.withValues(alpha: 0.3),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: CircleAvatar(
                    radius: 60,
                    backgroundColor: AppTheme.primaryLight,
                    child: Text(
                      _getInitials(userName),
                      style: const TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.primary,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  userName,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: AppTheme.primary.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    userEmail,
                    style: const TextStyle(
                      color: AppTheme.primary,
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '🔒 Encrypted & Secured',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.green[600],
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 32),
                _buildProfileInfoSection(
                  title: 'Beauty Profile',
                  items: [
                    _InfoTile(
                        label: 'Skin Tone',
                        value: user.skinTone?.isNotEmpty == true
                            ? user.skinTone!
                            : 'Not set'),
                    _InfoTile(
                        label: 'Face Shape',
                        value: user.faceShape?.isNotEmpty == true
                            ? user.faceShape!
                            : 'Not set'),
                  ],
                ),
                const SizedBox(height: 24),
                _buildProfileInfoSection(
                  title: 'Preferences',
                  items: [
                    _InfoTile(
                        label: 'Account Created',
                        value: _formatDate(user.createdAt)),
                    _InfoTile(
                        label: 'Last Updated',
                        value: _formatDate(user.updatedAt)),
                  ],
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () => _showEditProfileDialog(user),
                    icon: const Icon(Icons.edit),
                    label: const Text('Edit Profile'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.primary,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () => _showGetRecommendationsDialog(userName, user),
                    icon: const Icon(Icons.star),
                    label: const Text('Get Recommendations'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.primaryLight,
                      foregroundColor: AppTheme.primary,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildProfileInfoSection({
    required String title,
    required List<_InfoTile> items,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: AppTheme.primary,
          ),
        ),
        const SizedBox(height: 12),
        ...items,
      ],
    );
  }

  String _getInitials(String name) {
    final names = name.split(' ');
    var initials = '';
    for (final n in names) {
      if (n.isNotEmpty) {
        initials += n[0].toUpperCase();
      }
    }
    return initials.length > 2 ? initials.substring(0, 2) : initials;
  }

  String _formatDate(DateTime? date) {
    if (date == null) return 'Unknown';
    return '${date.day}/${date.month}/${date.year}';
  }

  void _showEditProfileDialog(UserModel user) {
    final nameController = TextEditingController(text: user.name);
    final skinToneController = TextEditingController(text: user.skinTone ?? '');
    final faceShapeController =
        TextEditingController(text: user.faceShape ?? '');

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Edit Profile'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: const InputDecoration(
                  labelText: 'Full Name',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.person),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: skinToneController,
                decoration: const InputDecoration(
                  labelText: 'Skin Tone',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.palette),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: faceShapeController,
                decoration: const InputDecoration(
                  labelText: 'Face Shape',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.face),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              final navigator = Navigator.of(ctx);
              final messenger = ScaffoldMessenger.of(context);
              try {
                await _auth.updateProfile({
                  'name': nameController.text.trim(),
                  'skinTone': skinToneController.text.trim(),
                  'faceShape': faceShapeController.text.trim(),
                });
                navigator.pop();
                messenger.showSnackBar(
                  const SnackBar(
                      content: Text('Profile updated successfully!')),
                );
                if (mounted) {
                  setState(() {
                    _userDataFuture = _loadUser();
                  });
                }
              } catch (e) {
                messenger.showSnackBar(
                  SnackBar(content: Text('Error: $e')),
                );
              }
            },
            style: ElevatedButton.styleFrom(backgroundColor: AppTheme.primary),
            child: const Text('Save Changes',
                style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  void _showGetRecommendationsDialog(String userName, UserModel user) {
    final skinTone = user.skinTone?.isNotEmpty == true
        ? user.skinTone!
        : 'Warm tone';

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('💄 Personalized Recommendations'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Hi $userName! 👋',
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              Text(
                'Based on your profile:\n• Skin Tone: $skinTone',
                style: const TextStyle(fontSize: 14),
              ),
              const SizedBox(height: 16),
              const Text('We recommend:',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              const Text(
                '✨ Warm and earthy eyeshadows\n'
                '💋 Warm-toned lipsticks\n'
                '🎨 Contouring techniques for your face shape\n'
                '✏️ Golden and bronze highlights',
                style: TextStyle(fontSize: 13),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  final String label, value;
  const _InfoTile({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: const TextStyle(
                  color: AppTheme.textGrey, fontWeight: FontWeight.w500)),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: AppTheme.primary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(value,
                style: const TextStyle(
                    fontWeight: FontWeight.w600, color: AppTheme.primary)),
          ),
        ],
      ),
    );
  }
}
