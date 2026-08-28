import 'package:app_bocks/Pages/report-page.dart';
import 'package:app_bocks/Pages/settings/change-lang.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class SettingsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: Text("الاعدادات" , style: GoogleFonts.cairo(
                fontSize: 25,
              ),),
        ),
        body: ListView(
          children: [
            ListTile(
              leading: Icon(Icons.brightness_6),
              title: Text('الوضع الليلي'),
              trailing: Switch(
                value: Theme.of(context).brightness == Brightness.dark,
                onChanged: (value) {
                  Get.changeThemeMode(value ? ThemeMode.dark : ThemeMode.light);
                },
              ),
            ),
            ListTile(
              leading: Icon(Icons.text_fields),
              title: Text('حجم النص'),
              onTap: () {
                // Navigate to a new page to adjust text size settings
              },
            ),
            ListTile(
        leading: Icon(Icons.language),
        title: Text('تغيير اللغة'),
        onTap: () {
      Get.bottomSheet(
        Container(
          color: Colors.white,
          child: Wrap(
            children: LocalizationService.langs.map((lang) {
              return ListTile(
                leading: Icon(Icons.language),
                title: Text(lang),
                onTap: () {
                  LocalizationService().changeLocale(lang);
                  Get.back();
                },
              );
            }).toList(),
          ),
        ),
      );
        },
      ),
            ListTile(
              leading: Icon(Icons.notifications),
              title: Text('إعدادات الإشعارات'),
              onTap: () {
                // Navigate to a notification settings page
              },
            ),
            ListTile(
              leading: Icon(Icons.lock),
              title: Text('تغيير كلمة المرور'),
              onTap: () {
                // Navigate to a password change page
              },
            ),
            ListTile(
              leading: Icon(Icons.account_circle),
              title: Text('إدارة الحساب'),
              onTap: () {
                // Code to manage account, e.g., log out, delete account
              },
            ),
            ListTile(
              leading: Icon(Icons.info),
              title: Text('حول التطبيق'),
              onTap: () {
                // Navigate to an about page
              },
            ),
            Divider(),
            ListTile(
              leading: Icon(Icons.support),
              title: Text('الدعم الفني'),
              onTap: () {
                showDialog(
                context: context,
                builder: (BuildContext context) {
                  return AlertDialog(
                    title: Text("Support"),
                    content: Text("Connect with team support"),
                    actions: [
                      TextButton(
                        onPressed: () {
                          Navigator.of(context).pop();
                          Get.to(ReportPage());
                        },
                        child: Text("Report an error"),
                      ),
                    ],
                  );
                },
              );
              },
            ),
            ListTile(
              leading: Icon(Icons.library_books),
              title: Text('إدارة المكتبة'),
              onTap: () {
                // Navigate to a library management page
              },
            ),
            ListTile(
              leading: Icon(Icons.format_size),
              title: Text('تخصيص وضع القراءة'),
              onTap: () {
                // Navigate to a reading mode customization page
              },
            ),
            ListTile(
              leading: Icon(Icons.bookmark),
              title: Text('إدارة الإشارات المرجعية'),
              onTap: () {
                // Navigate to a bookmarks management page
              },
            ),
            ListTile(
              leading: Icon(Icons.sync),
              title: Text('مزامنة المكتبة'),
              onTap: () {
                // Code to trigger library sync
              },
            ),
            ListTile(
              leading: Icon(Icons.download),
              title: Text('إدارة التحميلات'),
              onTap: () {
                // Navigate to a downloads management page
              },
            ),
            ListTile(
              leading: Icon(Icons.record_voice_over),
              title: Text('إعدادات القراءة الصوتية'),
              onTap: () {
                // Navigate to a voice reading settings page
              },
            ),
            ListTile(
              leading: Icon(Icons.rate_review),
              title: Text('مراجعات وتقييمات الكتب'),
              onTap: () {
                // Navigate to a reviews and ratings page
              },
            ),
          ],
        ),
      ),
    );
  }
}
