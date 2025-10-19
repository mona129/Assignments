import 'package:flutter/material.dart';
void main(){
  runApp(MonaApp());
}
class MonaApp extends StatefulWidget{

  _MonaAppState createState() =>
      _MonaAppState();
  }

class _MonaAppState extends State<MonaApp> {
  String message="start";
  int counter=0;
  int counter1=1;
  int counter2=1;
  int counter3=1;
List<String>messages=["سبحان الله","الحمد الله","الله اكبر"];
  void updateMassage1() {
    setState(() {
      message="سبحان الله";
      if(message==messages[0])
      counter=counter1++;
    });
  }void updateMassage2() {
    setState(() {
      message="الحمد الله";
      if(message==messages[1])
        counter=counter2++;
    });
  }void updateMassage3() {
    setState(() {
      message="الله اكبر";
      if(message==messages[2])
        counter=counter3++;
    });
  }
  @override
  Widget build(BuildContext context) {
   return MaterialApp(
     debugShowCheckedModeBanner: false,
     home: Scaffold(
       appBar: AppBar(title: Text("السبحة الالكترونية " ,style: TextStyle(fontSize: 15)),backgroundColor: Colors.purple ),
       body:
       Center(
          child: Column(
         children: [
           Text(message),
           Text("$counter"),
           Row(
             mainAxisAlignment: MainAxisAlignment.center,
             children: [
               SizedBox(height: 80,),
               ElevatedButton(onPressed: updateMassage1, child: Text("سبحان الله"),),
               SizedBox( width: 10,),
               ElevatedButton(onPressed: updateMassage2, child: Text("الحمد الله"),) ,
               SizedBox(width: 10,),
               ElevatedButton(onPressed: updateMassage3, child: Text(" الله اكبر "),)
             ],
           )

         ],
       ),)
       )



   );
  }
}

