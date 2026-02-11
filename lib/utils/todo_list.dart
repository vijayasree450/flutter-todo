
import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

class TodoList extends StatelessWidget {
  const TodoList({
    super.key,
    required this.taskname,
    required this.taskCompleted,
    required this.onChanged,
    required this.deleteFunction,
  });

  final String taskname;
  final bool taskCompleted;
  final Function(bool?) onChanged;
  final Function(BuildContext)?deleteFunction;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Slidable(
        endActionPane: ActionPane(
          motion:const  StretchMotion(),
          children: [
            SlidableAction(
          onPressed: deleteFunction,
           icon: Icons.delete,
           
           borderRadius: BorderRadius.circular(15),
             
             backgroundColor: Colors.red,
                 foregroundColor: Colors.white,
          
         ),
          ]
         ),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15),
          ),
          child: Row(
            children: [
              Checkbox(
                value: taskCompleted,
                onChanged: onChanged,
              ),
              Text(
                taskname,
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 20,
                  decoration: taskCompleted
                      ? TextDecoration.lineThrough
                      : TextDecoration.none,
                      decorationThickness: 1,
               
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
