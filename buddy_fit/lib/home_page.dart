import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    // ★ MVP なので今はダミー値
    final double startWeight = 80.0;
    final double targetWeight = 65.0;
    final double currentWeight = 72.0;

    final double achieved =
        ((startWeight - currentWeight) / (startWeight - targetWeight))
            .clamp(0, 1);
    final int achievedPercent = (achieved * 100).round();

    // ★ グラフ用ダミーデータ（入力した日だけ点）
    final spots = <FlSpot>[
      FlSpot(1, 80),
      FlSpot(3, 78.5),
      FlSpot(6, 77.2),
      FlSpot(9, 76.8),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Buddyfit"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            // --- 達成率 ---
            Center(
              child: Column(
                children: [
                  const Text(
                    "現在の達成率",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    "$achievedPercent%",
                    style: const TextStyle(
                      fontSize: 48,
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // --- グラフ ---
            const Text(
              "体重の推移",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),

            SizedBox(
              height: 220,
              child: LineChart(
                LineChartData(
                  minY: 60,
                  maxY: 85,
                  gridData: const FlGridData(show: true),
                  borderData: FlBorderData(show: true),
                  titlesData: const FlTitlesData(show: false),
                  lineBarsData: [
                    LineChartBarData(
                      spots: spots,
                      isCurved: false,
                      barWidth: 3,
                      color: Colors.blue,
                      dotData: const FlDotData(show: true),
                    )
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            // --- 今日の入力 ---
            const Text(
              "今日の状態",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ★ ここは「未入力」「入力済み」で出し分け予定
                    const Text(
                      "今日の記録：72.3 kg",
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    const Text("コメント：今日は仕事帰りに散歩した！"),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        ElevatedButton(
                          onPressed: () {},
                          child: const Text("編集する"),
                        ),
                        const SizedBox(width: 12),
                        OutlinedButton(
                          onPressed: () {},
                          child: const Text("入力画面へ"),
                        )
                      ],
                    )
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            // 将来の仲間ページへ
            Center(
              child: OutlinedButton(
                onPressed: () {},
                child: const Text("仲間の応援を見る"),
              ),
            )
          ],
        ),
      ),
    );
  }
}
