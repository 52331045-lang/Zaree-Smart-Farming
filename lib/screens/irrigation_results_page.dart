
import 'package:flutter/material.dart';

class IrrigationResultsPage extends StatefulWidget {
  const IrrigationResultsPage({super.key});

  @override
  State<IrrigationResultsPage> createState() =>
      _IrrigationResultsPageState();
}

class _IrrigationResultsPageState extends State<IrrigationResultsPage> {
  bool isArabic = false;

  static const Color darkGreen = Color(0xFF397C48);
  static const Color lightGreen = Color(0xFFEAF5DF);
  static const Color cream = Color(0xFFFAFCF5);

  String tr(String english, String arabic) {
    return isArabic ? arabic : english;
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection:
          isArabic ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        backgroundColor: cream,
        body: SafeArea(
          child: Column(
            children: [
              // Header
              Container(
                color: darkGreen,
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 14,
                ),
                child: Row(
                  children: [
                    const Text(
                      'Zaree 🌱',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Spacer(),
                    _languageButton('EN', false),
                    const SizedBox(width: 8),
                    _languageButton('عربي', true),
                  ],
                ),
              ),

              // Page Content
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      const Icon(
                        Icons.eco,
                        color: Colors.green,
                        size: 45,
                      ),
                      const SizedBox(height: 8),

                      Text(
                        tr('Irrigation Results', 'نتائج الري'),
                        style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: darkGreen,
                        ),
                      ),

                      const SizedBox(height: 6),

                      Text(
                        tr(
                          'Smart recommendations for your farm',
                          'توصيات ذكية لمزرعتك',
                        ),
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 16,
                          color: darkGreen,
                        ),
                      ),

                      const SizedBox(height: 24),

                      // Water and Frequency
                      Container(
                        padding: const EdgeInsets.all(18),
                        decoration: BoxDecoration(
                          color: lightGreen,
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(
                            color: Colors.green.shade200,
                          ),
                        ),
                        child: LayoutBuilder(
                          builder: (context, constraints) {
                            final waterInfo = _resultItem(
                              Icons.water_drop,
                              tr(
                                'Recommended Water Amount',
                                'كمية المياه المقترحة',
                              ),
                              tr('450 L / per day', '450 لتر / يومياً'),
                            );

                            final frequencyInfo = _resultItem(
                              Icons.calendar_month,
                              tr(
                                'Irrigation Frequency',
                                'مواعيد الري',
                              ),
                              tr('Every 2 days', 'كل يومين'),
                            );

                            if (constraints.maxWidth < 450) {
                              return Column(
                                children: [
                                  waterInfo,
                                  const Divider(height: 28),
                                  frequencyInfo,
                                ],
                              );
                            }

                            return Row(
                              children: [
                                Expanded(child: waterInfo),
                                Container(
                                  width: 1,
                                  height: 100,
                                  color: Colors.green.shade300,
                                ),
                                Expanded(child: frequencyInfo),
                              ],
                            );
                          },
                        ),
                      ),

                      const SizedBox(height: 20),

                      // Farm Details
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(18),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(
                            color: Colors.green.shade100,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              tr('📊  Details', '📊  التفاصيل'),
                              style: const TextStyle(
                                fontSize: 21,
                                fontWeight: FontWeight.bold,
                                color: darkGreen,
                              ),
                            ),

                            const Divider(height: 24),

                            _detailRow(
                              tr('🌱  Crop', '🌱  المحصول'),
                              tr('Tomato', 'بندورة'),
                            ),

                            _detailRow(
                              tr('🟤  Soil Type', '🟤  نوع التربة'),
                              tr('Clay Loam', 'تربة طميية'),
                            ),

                            _detailRow(
                              tr(
                                '💧  Irrigation Method',
                                '💧  طريقة الري',
                              ),
                              tr(
                                'Drip Irrigation',
                                'الري بالتنقيط',
                              ),
                            ),

                            _detailRow(
                              tr('🌿  Field Area', '🌿  مساحة الأرض'),
                              tr('1 Hectare', 'هكتار واحد'),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 20),

                      // Tips
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(18),
                        decoration: BoxDecoration(
                          color: lightGreen,
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(
                            color: Colors.green.shade200,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              tr('💡  Tips', '💡  نصائح'),
                              style: const TextStyle(
                                fontSize: 21,
                                fontWeight: FontWeight.bold,
                                color: darkGreen,
                              ),
                            ),

                            const SizedBox(height: 8),

                            Text(
                              tr(
                                'Water in the early morning or late evening '
                                'for better results.',
                                'يُفضّل ري النباتات في الصباح الباكر '
                                'أو في المساء للحصول على نتائج أفضل.',
                              ),
                              style: const TextStyle(
                                fontSize: 16,
                                color: darkGreen,
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 28),

                      // Back Button
                      ElevatedButton.icon(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        icon: const Icon(Icons.arrow_back),
                        label: Text(
                          tr(
                            'Back to Farm Info',
                            'العودة إلى معلومات المزرعة',
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: darkGreen,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 28,
                            vertical: 16,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _languageButton(String label, bool arabic) {
    final selected = isArabic == arabic;

    return GestureDetector(
      onTap: () {
        setState(() {
          isArabic = arabic;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 13,
          vertical: 7,
        ),
        decoration: BoxDecoration(
          color: selected ? Colors.white : Colors.transparent,
          border: Border.all(color: Colors.white70),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: selected ? darkGreen : Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  Widget _resultItem(IconData icon, String title, String value) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: Column(
        children: [
          Icon(icon, color: darkGreen, size: 38),
          const SizedBox(height: 10),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: darkGreen,
            ),
          ),
          const SizedBox(height: 10),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.green.shade100,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              value,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
                color: darkGreen,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _detailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: const TextStyle(fontSize: 16),
            ),
          ),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.start,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
