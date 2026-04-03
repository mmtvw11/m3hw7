import 'package:drift/drift.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:less6_month3/cubit/todo_cubit.dart';
import 'package:less6_month3/data/local/app_database.dart';

class TodoCard extends StatefulWidget {
  const TodoCard({super.key, required this.todoModel});
  final TodoModelData todoModel;

  @override
  State<TodoCard> createState() => _TodoCardState();
}

class _TodoCardState extends State<TodoCard> {
  bool done = false;

  @override
  void initState() {
    super.initState();
    done = widget.todoModel.done;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      // child: Column(
      //   children: [
      //     Row(
      //       children: [
      //         Expanded(child: Text(widget.todoModel.title)),
      //         Checkbox(value: widget.todoModel.done, onChanged: (_) {
      //           setState(() {
      //             done = !done;
      //           });
      //         }),

      //         IconButton(onPressed: (){
      //           // context.read<TodoCubit>(),(widget.todoModel.id);
      //         }, icon: Icon(Icons.delete)),
      //         IconButton(onPressed: (){
      
      //}, icon: Icon(Icons.edit))
      //       ],
      //     ),
      //     Text(widget.todoModel.description),
      //   ],
      // ),
    );
  }
}
