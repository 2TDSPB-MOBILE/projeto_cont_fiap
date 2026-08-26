import 'package:flutter/material.dart';

void main(){
  runApp(MyApp());
}

//Widget personalizado
class MyApp extends StatelessWidget{
  @override
  Widget build(BuildContext context){
    return MaterialApp(
      home: HomePage()
    );
  }
}

class HomePage extends StatelessWidget{
  //const HomePage({Key? key}):super(key:key);
  void decrement(){
    print("Decrementando...");
  }

  void increment(){
    print("Incrementando...");
  }

  @override
  Widget build(BuildContext context){
    return Scaffold(
        backgroundColor: Colors.green,
         body: Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage("assets/images/fiap_bg.png"),
              fit: BoxFit.cover
              )
          ),
          child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Pode Entrar!",
              style: TextStyle(
                fontSize: 26,
                color: Colors.black,
                fontWeight: FontWeight.w700,
              ),
            ),
            Text("0", style: TextStyle(fontSize: 100, color: Colors.black)),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextButton(
                  onPressed: decrement,
                  style: TextButton.styleFrom(
                    backgroundColor: Colors.white,
                    //padding: EdgeInsets.only(left: 32,right: 32)
                    fixedSize: Size(100, 20),
                  ),
                  child: Text(
                    "Saiu",
                    style: TextStyle(color: Colors.black, fontSize: 16),
                  ),
                ),
                TextButton(
                  onPressed: increment,
                  style: TextButton.styleFrom(
                    backgroundColor: Colors.white,
                    fixedSize: Size(100, 20),
                  ),
                  child: Text(
                    "Entrou",
                    style: TextStyle(color: Colors.black, fontSize: 16),
                  ),
                ),
              ],
            ),
          ],
        ),  
        ),
      );

  }
}