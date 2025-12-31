import 'package:flutter/material.dart';

class ScheduleScreen extends StatelessWidget {
  const ScheduleScreen({super.key});

  TableRow _buildRow(List<String> cells, {bool isHeader = false}) {
    return TableRow(
      children: cells.map((cell) {
        return Container(
          padding: const EdgeInsets.all(8),
          height: isHeader ? 48 : 70,
          alignment: Alignment.center,
          color: isHeader ? const Color(0xFFC5C4D6) : null,
          child: Text(
            cell,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontWeight: isHeader ? FontWeight.w600 : FontWeight.normal,
              fontSize: isHeader ? 14 : 13,
            ),
          ),
        );
      }).toList(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Schedule")),
      body: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Table(
            border: TableBorder.all(color: const Color(0xFF030207)),
            defaultColumnWidth: const FixedColumnWidth(140),
            children: [
              _buildRow([
                "Time",
                "Monday",
                "Tuesday",
                "Wednesday",
                "Thursday",
                "Friday",
                "Saturday",
              ], isHeader: true),

              _buildRow([
                "6:50–7:40",
                "Cyber Law\n(Himangi)\n305",
                "Wireless Sensor Network\n(Aijaz K)\n305",
                "Cyber Law\n(Himangi)\n305",
                "",
                "",
                "Cloud Computing\n(Vaishali D)",
              ]),

              _buildRow([
                "7:40–8:30",
                "Cloud Computing\n(Vaishali D)\n305",
                "Data Science\n(Sonia A)\n305",
                "Cloud Computing\n(Vaishali D)\n305",
                "Data Science\n(Sonia A)\n101",
                "Ethical Hacking\n(Humera B)\n305",
                "Ethical Hacking\n(Vaishali D)\n101",
              ]),

              _buildRow([
                "8:30–9:20",
                "Data Science\n(Sonia A)\n305",
                "Ethical Hacking\n(Humera B)\n305",
                "Ethical Hacking\n(Humera B)\n305",
                "Cloud Computing\n(Vaishali D)\n305",
                "",
                "Wireless Sensor Network\n(Aijaz K)",
              ]),

              _buildRow([
                "9:20–9:40",
                "BREAK",
                "BREAK",
                "BREAK",
                "BREAK",
                "BREAK",
                "BREAK",
              ]),

              _buildRow([
                "9:40–10:30",
                "Wireless Sensor Network\n(Aijaz K)\nG4",
                "Cyber Law\n(Himangi)\n305",
                "Data Science\n(Sonia A)\n305",
                "Project Work II\n(B1)",
                "Wireless Sensor Network\n(Humera B)\n101",
                "Project Work II\n(B2)",
              ]),
            ],
          ),
        ),
      ),
    );
  }
}
