import 'package:flutter/material.dart';

class JournalQuoteCard extends StatelessWidget {
  const JournalQuoteCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFEFEFEF), width: 1),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '“',
            style: TextStyle(
              color: Colors.grey,
              fontSize: 32,
              fontFamily: 'serif',
              height: 0.6,
            ),
          ),
          Padding(
            padding: EdgeInsets.only(left: 14.0, right: 8.0),
            child: Text(
              'Những gì chúng ta viết ra, chúng ta hiểu rõ hơn.',
              style: TextStyle(
                color: Color(0xFF555555),
                fontSize: 15,
                fontStyle: FontStyle.italic,
                height: 1.4,
              ),
            ),
          ),
          SizedBox(height: 12),
          Align(
            alignment: Alignment.centerRight,
            child: Text(
              '— Flannery O\'Connor',
              style: TextStyle(color: Colors.grey, fontSize: 13),
            ),
          ),
        ],
      ),
    );
  }
}