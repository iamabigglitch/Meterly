import 'package:material_ui/material_ui.dart';
import 'package:meterly/widgets/my_bar_widget.dart';
import 'package:meterly/widgets/my_stat_widget.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO: these will come from the meter reading later
    double usedKwh = 142.3;
    int projectKwh = 177;
    int day = 24;
    int totalDays = 30;

    return SingleChildScrollView(
      padding: .symmetric(horizontal: 24, vertical: 16),
      child: Column(
        crossAxisAlignment: .start,
        children: [
          //meter name + notification bell
          Row(
            mainAxisAlignment: .start,
            children: [
              Container(
                padding: .symmetric(horizontal: 14, vertical: 12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Row(
                  mainAxisSize: .min,
                  children: [
                    Icon(Icons.remove_circle_outline, color: Colors.grey),
                    SizedBox(width: 10),
                    Text(
                      "Home - Main Meter",
                      style: TextStyle(fontSize: 16, fontFamily: "serif"),
                    ),
                  ],
                ),
              ),
              Container(
                height: 50,
                width: 50,
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.notifications_none, size: 28),
              ),
            ],
          ),
          SizedBox(height: 30),

          Text("Good Morning",
              style: TextStyle(fontSize: 38, fontWeight: FontWeight.bold)),
          SizedBox(height: 4),

          Text("Here is your usage for this billing cycle", style: TextStyle(
            fontSize: 16, fontFamily: "serif", color: Colors.grey[600],),),
          SizedBox(height: 24),

          //estimated bill card
          Container(
            padding: .all(20),
            decoration: BoxDecoration(color: Color(0xFF425F3E),
              borderRadius: BorderRadius.circular(20),),

            child: Column(
              children: [
                Row(
                  children: [
                    //usage ring with text in the middle
                    SizedBox(
                      height: 100,
                      width: 100,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          SizedBox(
                            height: 100,
                            width: 100,
                            child: CircularProgressIndicator(
                              value: usedKwh / projectKwh,
                              strokeWidth: 12,
                              strokeCap: StrokeCap.round,
                              color: Color(0xFFDFF5B8),
                              backgroundColor: Colors.transparent,
                            ),
                          ),
                          Column(
                            mainAxisSize: .min,
                            children: [
                              Text("$usedKwh", style: TextStyle(fontSize: 26,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white),),
                              Text("kWh used", style: TextStyle(
                                  fontSize: 13, color: Colors.white),
                              ),
                            ],
                          )
                        ],
                      ),
                    ),
                    SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        children: [
                          Text("ESTIMATED BILL", style: TextStyle(fontSize: 15,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 1,
                              color: Colors.white),),
                          SizedBox(height: 6),
                          Text("Rs. 1,326", style: TextStyle(fontSize: 30,
                              fontWeight: FontWeight.bold,
                              color: Colors.white),),
                          SizedBox(height: 6),
                          Text("Sep 15 - Oct 15 .Day $day of $totalDays",
                            textAlign: TextAlign.center, style: TextStyle(
                                fontSize: 12, color: Colors.white70),
                          ),
                          SizedBox(height: 12),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: LinearProgressIndicator(
                              value: day / totalDays,
                              minHeight: 6,
                              color: Color(0xFFDFF5B8),
                              backgroundColor: Colors.white24,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 16),
                Divider(color: Colors.white24),
                SizedBox(height: 8),
                Row(
                  children: [
                    MyStatWidget(label: "Avg per day", value: "5.9 kWh"),
                    Container(height: 40, width: 1, color: Colors.white24),
                    MyStatWidget(label: "vs last month", value: "▼ 6%"),
                    Container(height: 40, width: 1, color: Colors.white24),
                    MyStatWidget(label: "Projected", value: "$projectKwh kWh"),
                  ],
                )
              ],
            ),
          ),
          SizedBox(height: 16),

          //last reading card
          Container(
            padding: .all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
            ),
            child: Row(
              children: [
                Container(
                  height: 52,
                  width: 52,
                  decoration: BoxDecoration(
                    color: Color(0xFFD8EDD6),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    Icons.camera_alt_outlined,
                    size: 28,
                    color: Color(0xFF3F6B45),
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: .start,
                    children: [
                      Text(
                        "Last reading Today, 9:41 AM",
                        style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                      ),
                      Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                              text: "01284.",
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),
                            ),
                            TextSpan(
                              text: "6",
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                                color: Colors.red,
                              ),
                            ),
                            TextSpan(
                              text: " kWh",
                              style: TextStyle(
                                  fontSize: 14, color: Colors.grey[600]),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                ElevatedButton(
                  onPressed: () {
                    // TODO: add reading
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFF5A7D44),
                    foregroundColor: Colors.white,
                    padding: .symmetric(horizontal: 16, vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    "+ Add",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 12),

          // AI insights card
          Container(
            padding: .all(12),
            decoration: BoxDecoration(
              color: Color(0xFFFDF0EC),
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: Color(0xFFE8A9A9)),
            ),
            child: Row(
              children: [
                Container(
                  height: 52,
                  width: 52,
                  decoration: BoxDecoration(
                    color: Color(0xFFF8D3C8),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(Icons.auto_awesome, size: 28, color: Colors.red),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: .start,
                    children: [
                      Text(
                        "AI INSIGHTS",
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: Colors.red,
                        ),
                      ),
                      Text(
                        "Evening usage rose 18% over the last 3 days. See what changed.",
                        style: TextStyle(fontSize: 14),),
                    ],
                  ),
                ),
                Icon(Icons.arrow_right, size: 36, color: Colors.grey),
              ],
            ),
          ),
          SizedBox(height: 12),

          // daily usage chart
          Container(
            padding: .all(16),
            decoration: BoxDecoration(
              color: Color(0xFFFDF3F3),
              borderRadius: BorderRadius.circular(15),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: .spaceBetween,
                  children: [
                    Text("Daily Usage", style: TextStyle(
                        fontSize: 16, fontWeight: FontWeight.bold),),
                    Text("Last 14 days .kWh",
                      style: TextStyle(fontSize: 13, color: Colors.grey[600]),),
                  ],
                ),
                SizedBox(height: 30),
                Row(
                  crossAxisAlignment: .end,
                  children: [
                    MyBarWidget(height: 24),
                    MyBarWidget(height: 28),
                    MyBarWidget(height: 19),
                    MyBarWidget(height: 26),
                    MyBarWidget(height: 30),
                    MyBarWidget(height: 20),
                    MyBarWidget(height: 35),
                    MyBarWidget(height: 26),
                    MyBarWidget(height: 50, color: Color(0xFFE26B6B)),
                    MyBarWidget(height: 44, color: Color(0xFFE26B6B)),
                    MyBarWidget(height: 60, color: Color(0xFFE26B6B)),
                    MyBarWidget(height: 26),
                    MyBarWidget(height: 18, color: Color(0xFF5A7D44)),
                  ],
                ),
                SizedBox(height: 8),
                Row(
                  mainAxisAlignment: .spaceBetween,
                  children: [
                    Text("Sep 17", style: TextStyle(
                        fontFamily: "serif", color: Colors.grey[700])),
                    Text("Oct 3", style: TextStyle(
                        fontFamily: "serif", color: Colors.grey[700])),
                    Text("Today", style: TextStyle(
                        fontFamily: "serif", color: Colors.grey[700])),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(height: 40),
        ],
      ),
    );
  }
}