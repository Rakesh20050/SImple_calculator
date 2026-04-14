import 'package:flutter/material.dart';

main()
{
  runApp(const CalculatorApp());
}

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'calculator',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: Colors.black,
      ),
      home: const CalculatorPage(),
    );
  }
}
class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage>{
  String input='';
  String result='0';

  void onButtonPressed(String value){
    setState((){
      if(value=='c'){
        input= '';
        result='0';
      }
      else if(value=='='){
        try{
          result=_calculate(input);
        }catch(e){
          result="Error";
        }
      }
      else{
        input+=value;
      }
    }

    );
  }

  String _calculate(String expr){
    expr=expr.replaceAll('x','*').replaceAll('÷','/');

    final tokens=expr.split(RegExp(r'([+\-*/])'));
    final operators=RegExp(r'[+\-*/]').allMatches(expr).map((e)=>e.group(0)).toList();

    double res=double.parse(tokens[0]);
    for(int i=0;i<operators.length;i++){
      double next=double.parse(tokens[i+1]);
      switch(operators[i]){
        case '+': res+=next;
        break;
        case '-':res -=next;
        break;
        case '*':res*=next;
        break;
        case '/': res/=next;
        break;
      }
    }
    return res.toString();
  }

  Widget buildButton(String text,{Color? color}){
    return Expanded(
      child:Padding(
        padding:const EdgeInsets.all(8.0),
        child:ElevatedButton(
          style:ElevatedButton.styleFrom(
            backgroundColor:color ?? Colors.grey[850],
            padding:const EdgeInsets.all(22),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
          ),
          onPressed: ()=> onButtonPressed(text),
          child:Text(
            text,
            style:const TextStyle(fontSize:22),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar:AppBar(
        title: const Text('Calculator'),
        centerTitle:true,
        backgroundColor: Colors.black,
      ),
      body:Column(
        children:[
          Expanded(
            child:Container(
              alignment:Alignment.bottomRight,
              padding: const EdgeInsets.all(20),
              child:Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment:CrossAxisAlignment.end,
                children:[
                  Text(input,
                  style:const TextStyle(fontSize:28 , color:Colors.grey)
                  ),
                  const SizedBox(height:10),
                  Text(result,
                  style:const TextStyle(
                    fontSize:40 , fontWeight: FontWeight.bold
                  )),
                ],

              ),
            ),
          ),

          Column(
            children: [
              Row(children:[
                buildButton('7'),
                buildButton('8'),
                buildButton('9'),
                buildButton('÷', color:Colors.orange),
              ]),
              Row(children:[
                buildButton('4'),
                buildButton('5'),
                buildButton('6'),
                buildButton('x', color:Colors.orange),
              ]),
              Row(children:[
                buildButton('1'),
                buildButton('2'),
                buildButton('3'),
                buildButton('-', color:Colors.orange),
              ]),
              Row(children:[
                buildButton('0'),
                buildButton('c'),
                buildButton('='),
                buildButton('+', color:Colors.orange),
              ]),
            ],
          ),
        ],
      ),
    );
  }

}