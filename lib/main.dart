import 'package:flutter/material.dart'; // 플러터에서 제공하는 표준 디자인(Material) 위젯들을 불러옵니다.

void main() { // 앱의 시작점(Entry Point)입니다. 프로그램이 실행되면 이 함수부터 시작됩니다.
  runApp(MyApp());

}
class MyApp extends StatelessWidget{
  const MyApp({super.key});


  @override
  Widget build(BuildContext context){
    return MaterialApp(
      home: Scaffold(
        body: Center(
          child:
            TextButton(onPressed: () {},
                style: TextButton.styleFrom(
                  backgroundColor: Colors.red,
                ),
                child: Text('텍스트 버튼'),
            ),
        ),
      ),
    );
  }
}
