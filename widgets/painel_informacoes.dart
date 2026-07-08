import 'package:flutter/material.dart';

class PainelInformacoes extends StatelessWidget {
  const PainelInformacoes({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.all(10),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              "Informações Extras",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 15),
            Row(
              children: [
                Icon(Icons.water_drop, color: Colors.blue),
                SizedBox(width: 10),
                Text("Umidade: 65%"),
              ],
            ),
            SizedBox(height: 10),
            Row(
              children: [
                Icon(Icons.air, color: Colors.grey),
                SizedBox(width: 10),
                Text("Vento: 12 km/h"),
              ],
            ),
            SizedBox(height: 10),
            Row(
              children: [
                Icon(Icons.thermostat, color: Colors.red),
                SizedBox(width: 10),
                Text("Sensação térmica: 30°C"),
              ],
            ),
            SizedBox(height: 10),
            Row(
              children: [
                Icon(Icons.wb_sunny, color: Colors.orange),
                SizedBox(width: 10),
                Text("Nascer do sol: 06:10"),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
