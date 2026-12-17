import 'package:flutter/material.dart';

class HelpCenterScreen extends StatelessWidget {
  const HelpCenterScreen({super.key});

  static const Color helpGreen = Color(0xFF21C46B);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Help Center'),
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
                constraints: BoxConstraints(
                  maxWidth: maxWidth,
                ),
                child: Padding(
                  padding: EdgeInsets.fromLTRB(
                    isPhone ? 15 : 25,
                    20,
                    isPhone ? 15 : 25,
                    30,
                  ),
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      _buildHeader(),

                      const SizedBox(height: 25),

                      Text(
                        'FREQUENTLY ASKED QUESTIONS',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: Colors.grey[600],
                        ),
                      ),

                      const SizedBox(height: 10),

                      _faq(
                        'How do I start a workout?',
                        'Open the Activity Hub and select the activity '
                        'you want to track. Follow the instructions '
                        'shown on screen to start your workout.',
                      ),

                      _faq(
                        'How is my activity data calculated?',
                        'Ember Fitness uses your recorded activity '
                        'information to calculate metrics such as '
                        'distance, calories, steps and duration.',
                      ),

                      _faq(
                        'How can I change my notification settings?',
                        'Go to Profile → Notifications and enable or '
                        'disable the notifications you want to receive.',
                      ),

                      _faq(
                        'How can I protect my account?',
                        'Open Profile → Privacy & Security to manage '
                        'app lock, biometric authentication and '
                        'privacy settings.',
                      ),

                      _faq(
                        'How do I contact support?',
                        'If you cannot find an answer here, contact '
                        'the Ember Fitness support team for assistance.',
                      ),

                      const SizedBox(height: 25),

                      _buildContactCard(),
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

  Widget _buildHeader() {
    return Row(
      children: [
        Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.04),
                blurRadius: 8,
              ),
            ],
          ),
          child: const Icon(
            Icons.help_outline,
            color: helpGreen,
            size: 27,
          ),
        ),

        const SizedBox(width: 15),

        const Expanded(
          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,
            children: [
              Text(
                'How can we help?',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 3),
              Text(
                'Find answers to common questions',
                style: TextStyle(
                  fontSize: 11,
                  color: Colors.grey,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _faq(
    String question,
    String answer,
  ) {
    return Card(
      elevation: 0,
      color: Colors.grey[200],
      margin: const EdgeInsets.only(bottom: 10),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: ExpansionTile(
        shape: const Border(),
        collapsedShape: const Border(),
        title: Text(
          question,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
        iconColor: helpGreen,
        collapsedIconColor: Colors.grey,
        childrenPadding: const EdgeInsets.fromLTRB(
          20,
          0,
          20,
          18,
        ),
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              answer,
              style: TextStyle(
                fontSize: 12,
                height: 1.4,
                color: Colors.grey[700],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContactCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF0EA),
        borderRadius: BorderRadius.circular(25),
      ),
      child: Row(
        children: [
          Container(
            width: 45,
            height: 45,
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.mail_outline,
              color: Color(0xFFFF7A45),
            ),
          ),

          const SizedBox(width: 15),

          const Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  'Still need help?',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 3),
                Text(
                  'Contact our support team',
                  style: TextStyle(
                    fontSize: 11,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),

          const Icon(
            Icons.chevron_right,
            color: Colors.grey,
          ),
        ],
      ),
    );
  }
}