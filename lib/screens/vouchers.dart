import 'package:flutter/material.dart';


class TrainDetailsScreen extends StatelessWidget {
  const TrainDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Color(0xFFEBA434),
        title: const Text('Vouchers',style: TextStyle(fontSize: 18),),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Container(
              decoration: BoxDecoration(
                color: Color(0xFFEBA434),
                borderRadius: BorderRadius.circular(30),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  TextButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.filter_alt, color: Colors.white),
                    label: const Text(
                        'Filter', style: TextStyle(color: Colors.white)),
                  ),
                  Container(height: 30, width: 1, color: Colors.white),
                  TextButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.sort, color: Colors.white),
                    label: const Text(
                        'Sort', style: TextStyle(color: Colors.white)),
                  ),
                ],
              ),
            ),
          ),
          // Train Cards List
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: const [
                TrainTicketCard(
                  name: 'XYZ Name',
                  code: '22927',
                  startTime: '10:15',
                  endTime: '4:20',
                  runningStatus: 'Available',
                  startDate: '01, Nov, Mon',
                  endDate: '02, Nov, Tue',
                ),
                SizedBox(height: 16),
                TrainTicketCard(
                  name: 'Robusto',
                  code: '25892',
                  startTime: '11:00',
                  endTime: '4:30',
                  runningStatus: 'Mid Night Only',
                  startDate: '01, Nov, Mon',
                  endDate: '02, Nov, Tue',
                ),
                SizedBox(height: 16),
                TrainTicketCard(
                  name: 'Spectra',
                  code: '22927',
                  startTime: '9:15',
                  endTime: '9:20',
                  runningStatus: 'Morning-Afternoon',
                  startDate: '01, Nov, Mon',
                  endDate: '02, Nov, Tue',
                ),
              ],
            ),
          ),
          // Filter & Sort Buttons
        ],
      ),
    );
  }
}

class TrainTicketCard extends StatelessWidget {
  final String name;
  final String code;
  final String startTime;
  final String endTime;
  final String runningStatus;
  final String startDate;
  final String endDate;

  const TrainTicketCard({
    super.key,
    required this.name,
    required this.code,
    required this.startTime,
    required this.endTime,
    required this.runningStatus,
    required this.startDate,
    required this.endDate,
  });

  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: TicketClipper(),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.grey[200],
          border: Border.all(color: Colors.grey.shade300),
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.2),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              const SizedBox(height: 4),
              Text('Voucher Code: $code', style: TextStyle(color: Colors.grey.shade600)),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildTimeInfo(startTime, startDate),
                  Column(
                    children: [
                      Text(
                        runningStatus,
                        style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 4),
                      const Icon(Icons.linear_scale, color: Color(0xFFEBA434)),
                    ],
                  ),
                  _buildTimeInfo(endTime, endDate),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTimeInfo(String time, String date) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          time,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        const SizedBox(height: 4),
        Text(date, style: TextStyle(color: Colors.grey.shade600, fontSize: 12)),
      ],
    );
  }
}

class TicketClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    double cutRadius = 16.0;
    Path path = Path()
      ..moveTo(0, cutRadius)
      ..arcToPoint(Offset(cutRadius, 0),
          radius: Radius.circular(cutRadius), clockwise: false)
      ..lineTo(size.width - cutRadius, 0)
      ..arcToPoint(Offset(size.width, cutRadius),
          radius: Radius.circular(cutRadius), clockwise: false)
      ..lineTo(size.width, size.height - cutRadius)
      ..arcToPoint(Offset(size.width - cutRadius, size.height),
          radius: Radius.circular(cutRadius), clockwise: false)
      ..lineTo(cutRadius, size.height)
      ..arcToPoint(Offset(0, size.height - cutRadius),
          radius: Radius.circular(cutRadius), clockwise: false)
      ..close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
