import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class CompliantsPage extends StatelessWidget {
  const CompliantsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
       backgroundColor: Colors.grey,
      body:Center(
        child:Container(
          width:300,
          height:600,
          padding: EdgeInsets.all(20),
            decoration:BoxDecoration(
              color:Colors.white,
              borderRadius:BorderRadius.circular(15),
               ),
               child:ElevatedButton(onPressed: ()
               {

               }, 
               child: Text("create a compliant",style:TextStyle(color:Colors.black,))),
        ),
      ),
      
    );
  }
}