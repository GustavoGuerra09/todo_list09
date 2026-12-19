import 'package:flutter/material.dart';

class TodoListaPage extends StatefulWidget {
  const TodoListaPage({super.key});

  @override
  State<TodoListaPage> createState() => _TodoListaPage();
}

  TextEditingController _textEditingController = TextEditingController(); //O TextEditingController é um controlador que permite ao Flutter acessar, modificar e controlar o texto digitado pelo usuário em um TextField.

  List<String> tarefas =[];

class _TodoListaPage extends State<TodoListaPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text('Lista de tarefas',
        style: TextStyle(
          color:Colors.white,
        ),
        ),
        backgroundColor: Colors.green,
      ),
      body:Container(
        padding: EdgeInsets.all(24),
        child: Column(
          children: [
            TextField(
              controller: _textEditingController
            ),
            Container(
              height:400,
              child: ListView.separated(
                separatorBuilder: (context, index) =>Divider(), 
                itemCount: tarefas.length,
                itemBuilder: (context, index){
                  return ListTile(
                    title: Text(tarefas[index]),
                    onLongPress: () {
                      setState(() {
                        tarefas.remove(index);
                      });
                    },
                  );
              
              },),
            ),//Input de mensagens
          ],
        )
      ),
      floatingActionButton: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton( //botao canto inferior direito
            backgroundColor: Colors.green,
            onPressed: (){
              if(_textEditingController.text.length >0) {
                  setState(() {
                    tarefas.add(_textEditingController.text);
                  });
                  _textEditingController.clear();
              };
              print(tarefas);
            },
            child: Icon(Icons.add),
            ),
             FloatingActionButton( //botao canto inferior direito
            backgroundColor: Colors.green,
            onPressed: (){
                  setState(() {
                    tarefas =[];
                  });
                  _textEditingController.clear();
            },
            child: Icon(Icons.remove),
            ),
        ],
      ),
        
    );
  }
}  