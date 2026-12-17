import 'package:flutter/material.dart';

class PrivacySecurityScreen extends StatefulWidget {
  const PrivacySecurityScreen({super.key});

  @override
  State<PrivacySecurityScreen> createState() => _PrivacySecurityScreenState();
}

class _PrivacySecurityScreenState extends State<PrivacySecurityScreen> {
  bool appLock = false;
  bool biometric = false;
  bool dataSharing = false;
  bool personalizedInsights = true;

  static const Color privacyPurple = Color(0xFF9747FF);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Privacy & Security'),
        centerTitle: true,
      ),

      body: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth;
          final bool isPhone = width < 600;

          final double maxWidth = isPhone
              ? double.infinity
              : width < 1024
              ? 700
              : 850;

          return SingleChildScrollView(
            child: Center(
              child: ConstrainedBox(
                constraints: BoxConstraints(maxWidth: maxWidth),
                child: Padding(
                  padding: EdgeInsets.fromLTRB(
                    isPhone ? 15 : 25,
                    20,
                    isPhone ? 15 : 25,
                    30,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _header(),

                      const SizedBox(height: 25),

                      _section('SECURITY'),

                      const SizedBox(height: 10),

                      _container(
                        children: [
                          _switchTile(
                            icon: Icons.lock_outline,
                            color: Colors.redAccent,
                            title: 'App Lock',
                            subtitle:
                                'Require authentication when opening the app',
                            value: appLock,
                            onChanged: (value) {
                              setState(() {
                                appLock = value;
                              });
                            },
                          ),

                          _divider(),

                          _switchTile(
                            icon: Icons.fingerprint,
                            color: Colors.blue,
                            title: 'Biometric Authentication',
                            subtitle:
                                'Use fingerprint or Face ID for authentication',
                            value: biometric,
                            onChanged: (value) {
                              setState(() {
                                biometric = value;
                              });
                            },
                          ),
                        ],
                      ),

                      const SizedBox(height: 25),

                      _section('DATA & PRIVACY'),

                      const SizedBox(height: 10),

                      _container(
                        children: [
                          _switchTile(
                            icon: Icons.share_outlined,
                            color: Colors.orange,
                            title: 'Data Sharing',
                            subtitle: 'Share anonymous activity data',
                            value: dataSharing,
                            onChanged: (value) {
                              setState(() {
                                dataSharing = value;
                              });
                            },
                          ),

                          _divider(),

                          _switchTile(
                            icon: Icons.auto_awesome_outlined,
                            color: privacyPurple,
                            title: 'Personalized Insights',
                            subtitle:
                                'Use your activity data for personalized insights',
                            value: personalizedInsights,
                            onChanged: (value) {
                              setState(() {
                                personalizedInsights = value;
                              });
                            },
                          ),
                        ],
                      ),

                      const SizedBox(height: 25),

                      _container(
                        children: [
                          _navigationTile(
                            icon: Icons.lock_reset_outlined,
                            color: Colors.blue,
                            title: 'Change Password',
                            onTap: () {},
                          ),

                          _divider(),

                          _navigationTile(
                            icon: Icons.description_outlined,
                            color: Colors.grey,
                            title: 'Privacy Policy',
                            onTap: () {},
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _header() {
    return Row(
      children: [
        _icon(Icons.shield_outlined, privacyPurple),

        const SizedBox(width: 15),

        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Privacy & Security',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 3),
              Text(
                'Control your security and privacy settings',
                style: TextStyle(fontSize: 11, color: Colors.grey),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _section(String title) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w500,
        color: Colors.grey[600],
      ),
    );
  }

  Widget _container({required List<Widget> children}) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(28),
      ),
      child: Column(children: children),
    );
  }

  Widget _switchTile({
    required IconData icon,
    required Color color,
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
      child: Row(
        children: [
          _icon(icon, color),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  subtitle,
                  style: TextStyle(fontSize: 10, color: Colors.grey[600]),
                ),
              ],
            ),
          ),

          Switch(
            value: value,
            activeThumbColor: privacyPurple,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }

  Widget _navigationTile({
    required IconData icon,
    required Color color,
    required String title,
    required VoidCallback onTap,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(28),
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
        child: Row(
          children: [
            _icon(icon, color),

            const SizedBox(width: 12),

            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),

            Icon(Icons.chevron_right, size: 20, color: Colors.grey[400]),
          ],
        ),
      ),
    );
  }

  Widget _icon(IconData icon, Color color) {
    return Container(
      width: 38,
      height: 38,
      decoration: const BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
      ),
      child: Icon(icon, color: color, size: 20),
    );
  }

  Widget _divider() {
    return const Divider(height: 1, indent: 65, endIndent: 15);
  }
}
