import 'package:flutter/material.dart';

class TelegramBottomSheet extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'TelegramBottomSheet',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Color(0xFF2AABEE),
        scaffoldBackgroundColor: Colors.grey.shade100,
      ),
      home: HomePage(),
    );
  }

}
class HomePage extends StatelessWidget{
  void showTelegramBottomSheet(BuildContext context){
    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.vertical(top: Radius.circular(20)),
      ),
      isDismissible: true,
      builder: (context){
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(height: 12),
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey.shade400,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            SizedBox(height: 16),

            bottomItem(context,
            icon: Icons.group_add, text: 'новая группа'),

            bottomItem(context,
            icon: Icons.three_g_mobiledata_outlined, text: 'internet'),

            bottomItem(context,
            icon: Icons.mobile_off, text: 'работа'),

          ],
        );
      },);
  }

  Widget bottomItem(BuildContext context, {
    required IconData icon,
    required String text
  }) {
    return ListTile(
      leading: Icon(icon, size: 24),
      title: Text(text,style: TextStyle(fontSize: 16)),
      onTap: () {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('$text выбрано'),
          duration: Duration(seconds: 3),
          ),
        );
      },

    );
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Telegram'),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => showTelegramBottomSheet(context),
        child: Icon(Icons.add),
          
        ),
        body: Center(
          child: Text('Список чатов', style: TextStyle(fontSize: 22),
          ),
        ),
    
    );
  }
  
}