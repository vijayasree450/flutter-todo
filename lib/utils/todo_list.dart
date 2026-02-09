import 'package:flutter/material.dart';
class TodoList extends StatelessWidget {
  const TodoList({super.key,required this.taskname,required this.taskCompleted,this.onChanged});


  final String taskname;
  final bool taskCompleted;
  final Function(bool?)?onChanged;

  @override
  Widget build(BuildContext context) {
    return  Padding(
            padding: const EdgeInsets.only(
              left: 20,
              right: 20,
              top: 20,
              bottom: 0,
            ),
            child: Container(
              padding:const EdgeInsets.all(20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
              color: Colors.white,
              ),
              child: Row(
                children: [
                  Checkbox(
                    value: taskCompleted, 
                    onChanged: onChanged,
                    checkColor: Colors.white,
                    activeColor: Colors.blue,
                    side: BorderSide(color: Colors.black),
                    
                    
                    ),
                  Text(
                    taskname,
                    style: const TextStyle(
                      color: Colors.black,
                      fontSize: 20,
                      // decoration: taskCompleted ? TextDecoration.lineThrough : TextDecoration.none,
                    ),
                    
                    ),
                ],
              ), 
                
              ),
            );
  }
}