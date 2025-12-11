import 'package:flutter/material.dart';

class ContactListPage extends StatelessWidget {

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(title: Text('context'),
      ),
      body: ListView.builder(
          itemCount: 30,
          itemBuilder: (context,index){
            return Center(
                child: Text (
              'Contact test',
              style: TextStyle(fontSize: 30),

            )
            );
          }

          ),

    );
  }
}