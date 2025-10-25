import 'package:flutter/material.dart';

void main() {
  runApp(const CourseApp());
}

class CourseApp extends StatelessWidget {
  const CourseApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: CourseListScreen(),
    );
  }
}

class CourseListScreen extends StatelessWidget {
  const CourseListScreen({Key? key}) : super(key: key);

  // প্রতিটি কার্ডের জন্য ডেটা
  final List<Map<String, String>> courseData = const [
    {
      "title": "Full Stack Web Development with JavaScript (MERN)",
      "batch": "ব্যাচ ১১",
      "seats": "৫ সিট বাকি",
      "days": "৩ দিন বাকি",
      "imageUrl": "https://via.placeholder.com/400x200/1E88E5/FFFFFF?text=MERN+Stack",
    },
    {
      "title": "Full Stack Web Development with Python, Django & React",
      "batch": "ব্যাচ ৬",
      "seats": "৪ সিট বাকি",
      "days": "১০ দিন বাকি",
      "imageUrl": "https://via.placeholder.com/400x200/E65100/FFFFFF?text=Python+Django",
    },
    {
      "title": "Full Stack Web Development with ASP.Net Core",
      "batch": "ব্যাচ ৭",
      "seats": "১২ সিট বাকি",
      "days": "৩৫ দিন বাকি",
      "imageUrl": "https://via.placeholder.com/400x200/5E35B1/FFFFFF?text=ASP.NET+Core",
    },
    {
      "title": "SQA: Manual & Automated Testing",
      "batch": "ব্যাচ ১০",
      "seats": "০৫ সিট বাকি",
      "days": "১০ দিন বাকি",
      "imageUrl": "https://via.placeholder.com/400x200/00897B/FFFFFF?text=SQA+Testing",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: const Text("Courses"),
        backgroundColor: const Color(0xFF1E1E1E),
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12.0,
            mainAxisSpacing: 12.0,
            childAspectRatio: 0.7,
          ),
          itemCount: courseData.length,
          itemBuilder: (context, index) {
            final course = courseData[index];
            return CourseCard(
              title: course['title']!,
              batch: course['batch']!,
              seats: course['seats']!,
              days: course['days']!,
              imageUrl: course['imageUrl']!,
            );
          },
        ),
      ),
    );
  }
}

class CourseCard extends StatelessWidget {
  final String title;
  final String imageUrl;
  final String batch;
  final String seats;
  final String days;

  const CourseCard({
    Key? key,
    required this.title,
    required this.imageUrl,
    required this.batch,
    required this.seats,
    required this.days,
  }) : super(key: key);

  Widget _buildInfoItem(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 14, color: Colors.grey[400]),
        const SizedBox(width: 4),
        Flexible(
          child: Text(
            text,
            style: TextStyle(color: Colors.grey[400], fontSize: 11),
            overflow: TextOverflow.ellipsis,
            maxLines: 1,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFF2C2C2E),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.0),
      ),
      clipBehavior: Clip.antiAlias,
      elevation: 3,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.network(
            imageUrl,
            height: 100,
            width: double.infinity,
            fit: BoxFit.cover,
            loadingBuilder: (context, child, loadingProgress) {
              if (loadingProgress == null) return child;
              return Container(
                height: 100,
                color: Colors.grey[800],
                child: const Center(
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
              );
            },
            errorBuilder: (context, error, stackTrace) {
              return Container(
                height: 100,
                color: Colors.grey[800],
                child: const Icon(Icons.broken_image, color: Colors.grey),
              );
            },
          ),
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(child: _buildInfoItem(Icons.group_outlined, batch)),
                    Flexible(child: _buildInfoItem(Icons.chair_outlined, seats)),
                    Flexible(child: _buildInfoItem(Icons.schedule_outlined, days)),
                  ],
                ),

                const SizedBox(height: 8),

                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),

                const SizedBox(height: 10),

                Row(
                  children: [
                    Text(
                      "বিস্তারিত দেখি",
                      style: TextStyle(
                        color: Colors.grey[300],
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Icon(
                      Icons.arrow_forward,
                      color: Colors.grey[300],
                      size: 14,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}