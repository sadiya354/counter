import 'package:counter/countercontroller.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Count extends StatelessWidget {
  const Count({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            SizedBox(height: 50),
            Text(
              "Counter App",
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
                fontSize: 40,
              ),
            ),
            SizedBox(height: 50),
            Text(context.watch<countercontroller>().c.count.toString(),style: TextStyle(fontSize: 50,fontWeight: FontWeight.bold,),),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                GestureDetector(
                  onTap: () {
                    context.read<countercontroller>().decrement();
                  },
                  child: CircleAvatar(
                    backgroundColor: Colors.red,
                    child: Text("-", style: TextStyle(color: Colors.black)),
                  ),
                ),
                SizedBox(width: 10),
                GestureDetector(
                  onTap: () {
                    context.read<countercontroller>().increment();
                  },
                  child: CircleAvatar(
                    backgroundColor: Colors.green,
                    child: Text("+", style: TextStyle(color: Colors.black)),
                  ),
                ),
              ],
            ),

            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                context.read<countercontroller>().reset();
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
              child: Text("Reset", style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }
}
