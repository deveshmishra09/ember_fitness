  import 'package:flutter/material.dart';

  class RateAppScreen extends StatefulWidget {
    const RateAppScreen({super.key});

    @override
    State<RateAppScreen> createState() =>
        _RateAppScreenState();
  }

  class _RateAppScreenState extends State<RateAppScreen> {
    int selectedRating = 0;

    static const Color emberOrange = Color(0xFFFF7A45);

    @override
    Widget build(BuildContext context) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Rate the App'),
          centerTitle: true,
        ),

        body: LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth;

            final bool isPhone = width < 600;

            final double maxWidth = isPhone
                ? double.infinity
                : width < 1024
                    ? 600
                    : 700;

            return Center(
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  maxWidth: maxWidth,
                ),
                child: Padding(
                  padding: EdgeInsets.all(
                    isPhone ? 20 : 30,
                  ),
                  child: Column(
                    mainAxisAlignment:
                        MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 90,
                        height: 90,
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFF0EA),
                          borderRadius:
                              BorderRadius.circular(30),
                        ),
                        child: const Icon(
                          Icons.star,
                          size: 50,
                          color: emberOrange,
                        ),
                      ),

                      const SizedBox(height: 25),

                      const Text(
                        'Enjoying Ember Fitness?',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 8),

                      Text(
                        'Your feedback helps us make the app '
                        'better for everyone.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.grey[600],
                        ),
                      ),

                      const SizedBox(height: 35),

                      const Text(
                        'How would you rate your experience?',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),

                      const SizedBox(height: 20),

                      Row(
                        mainAxisAlignment:
                            MainAxisAlignment.center,
                        children: List.generate(
                          5,
                          (index) {
                            final rating = index + 1;

                            return GestureDetector(
                              onTap: () {
                                setState(() {
                                  selectedRating = rating;
                                });
                              },
                              child: Padding(
                                padding:
                                    const EdgeInsets.symmetric(
                                  horizontal: 5,
                                ),
                                child: Icon(
                                  rating <= selectedRating
                                      ? Icons.star
                                      : Icons.star_border,
                                  size: 42,
                                  color: emberOrange,
                                ),
                              ),
                            );
                          },
                        ),
                      ),

                      const SizedBox(height: 30),

                      SizedBox(
                        width: double.infinity,
                        height: 52,
                        child: ElevatedButton(
                          onPressed: selectedRating == 0
                              ? null
                              : () {
                                  ScaffoldMessenger.of(
                                    context,
                                  ).showSnackBar(
                                    const SnackBar(
                                      content: Text(
                                        'Thanks for your feedback!',
                                      ),
                                    ),
                                  );
                                },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: emberOrange,
                            foregroundColor: Colors.white,
                            elevation: 0,
                            shape:
                                RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius.circular(25),
                            ),
                          ),
                          child: const Text(
                            'Submit Rating',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      );
    }
  }