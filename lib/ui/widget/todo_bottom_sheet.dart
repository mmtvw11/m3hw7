import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:less6_month3/cubit/todo_cubit.dart';

class TodoBottomSheet {

  TextEditingController titleController = TextEditingController();
  TextEditingController descController = TextEditingController();

  TodoBottomSheet(context) {
    showModalBottomSheet(context: context, builder:(context) {
      return Column(children: [
        Text('Add'),
        TextField(controller: titleController,),
        TextField(controller:  descController,),
        ElevatedButton(onPressed: () {
          context.read<TodoCubit>().addTodo(
            titleController.text,
             descController.text
             );Navigator.pop(context);

        }, child: Text('ADD'),
        )
      ],);
    });
  }
}