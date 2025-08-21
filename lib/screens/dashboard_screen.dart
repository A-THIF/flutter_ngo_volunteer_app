import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/stat_card.dart';
import '../widgets/primary_button.dart';
import '../widgets/secondary_button.dart';

class DashboardScreen extends StatefulWidget {
  // Add a callback to request tab change
  final VoidCallback? onJoinTeamPressed;

  const DashboardScreen({super.key, this.onJoinTeamPressed});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  bool _showPrimary = false;

  void _handleJoinTeamPressed() {
    setState(() {
      _showPrimary = true;
    });
    Future.delayed(const Duration(milliseconds: 300), () {
      setState(() {
        _showPrimary = false;
      });
      // Instead of Navigator.push, call the callback to switch tab
      if (widget.onJoinTeamPressed != null) {
        widget.onJoinTeamPressed!();
      }
    });
  }

  static const List<Map<String, dynamic>> stats = [
    {'count': 31245, 'label': 'Lives Changed'},
    {'count': 28976, 'label': 'Meals Served'},
    {'count': 19854, 'label': 'Interns'},
    {'count': 10989, 'label': 'Supporters'},
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              'Welcome to Basti Ki Pathshala Foundation!',
              style: GoogleFonts.playfairDisplay(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                height: 1.3,
                color: Colors.black,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            const Text(
              'Join us in our mission to break the barriers of education in underserved communities. With your support, we can provide quality education to children living in slum areas, empowering them with the knowledge and skills they need to build a brighter future. Together, let’s make a difference. Take action today and be a part of the change!',
              style: TextStyle(fontSize: 18, height: 1.5),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 40),
            Text(
              'Why Education is Important?',
              style: GoogleFonts.playfairDisplay(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                height: 1.3,
                color: Colors.black87,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            _buildBulletPoint(
              context,
              'Breaking the Cycle of Poverty',
              'Education offers underprivileged slum children a pathway out of poverty by providing them with the knowledge and skills necessary to secure better opportunities in the future.',
            ),
            _buildBulletPoint(
              context,
              'Empowerment and Self-Improvement',
              'Education empowers slum children to envision a life beyond their current circumstances. It instills in them a sense of self-worth and confidence, enabling them to dream big and pursue their aspirations.',
            ),
            _buildBulletPoint(
              context,
              'Building Resilience and Hope',
              'Education offers slum children a sense of hope and resilience in the face of adversity. It equips them with the skills to overcome challenges and navigate the complexities of their environment.',
            ),
            const SizedBox(height: 40),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 20),
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/children/child1.jpg'),
                  fit: BoxFit.cover,
                  colorFilter: ColorFilter.mode(
                    Colors.black.withAlpha(
                      (0.5 * 255).round(),
                    ), // Avoid deprecated withOpacity
                    BlendMode.darken,
                  ),
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: stats
                      .map(
                        (stat) => Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          child: StatCard(
                            count: stat['count'],
                            label: stat['label'],
                            numberColor: Colors.yellow[700],
                            numberFontSize: 28,
                          ),
                        ),
                      )
                      .toList(),
                ),
              ),
            ),
            const SizedBox(height: 40),
            Text(
              'Join Our Team',
              style: GoogleFonts.playfairDisplay(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                height: 1.3,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'At Basti Ki Pathshala Foundation, we’re not just building a team; we’re assembling a force for change. As we continue our mission to break barriers and empower communities through education, we invite passionate individuals to join us in making a tangible difference in the lives of underserved children.',
              style: TextStyle(fontSize: 18, height: 1.5),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            _showPrimary
                ? PrimaryButton(
                    label: 'Joining...',
                    onPressed: () {}, // Disabled while showing
                  )
                : SecondaryButton(
                    label: 'Join Our Team',
                    onPressed: _handleJoinTeamPressed,
                  ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildBulletPoint(
    BuildContext context,
    String title,
    String description,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('• ', style: TextStyle(fontSize: 20)),
          Expanded(
            child: RichText(
              text: TextSpan(
                style: DefaultTextStyle.of(
                  context,
                ).style.copyWith(fontSize: 16),
                children: [
                  TextSpan(
                    text: '$title: ',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  TextSpan(text: description),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
