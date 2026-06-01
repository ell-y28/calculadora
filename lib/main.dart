import 'package:flutter/material.dart';

void main() => runApp(Calculadora());

class Calculadora extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculadora',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: TelaCalculadora(),
    );
  }
}

class TelaCalculadora extends StatefulWidget {
  @override
  State createState() => _TelaCalculadoraState();
}

class _TelaCalculadoraState extends State {
  // Variáveis
  double numero1 = 0;
  double numero2 = 0;
  double resultado = 0;
  String operacao = '';

  // Controllers para os campos de texto
  TextEditingController controllerNum1 = TextEditingController();
  TextEditingController controllerNum2 = TextEditingController();

  // Função para calcular
  void calcular(String op) {
    setState(() {
      // Pegar os valores digitados
      numero1 = double.tryParse(controllerNum1.text) ?? 0;
      numero2 = double.tryParse(controllerNum2.text) ?? 0;
      operacao = op;

      // Fazer a conta
      if (op == '+') {
        resultado = numero1 + numero2;
      } else if (op == '-') {
        resultado = numero1 - numero2;
      } else if (op == 'x') {
        resultado = numero1 * numero2;
      } else if (op == '/') {
        if (numero2 != 0) {
          resultado = numero1 / numero2;
        } else {
          resultado = 0;
          operacao = 'Erro: Divisão por zero!';
        }
      }
    });
  }

  // Função para limpar
  void limpar() {
    setState(() {
      controllerNum1.clear();
      controllerNum2.clear();
      resultado = 0;
      operacao = '';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('🧮 Calculadora Simples'),
        centerTitle: true,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            children: [
              SizedBox(height: 20),
              
              // Campo número 1
              TextField(
                controller: controllerNum1,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'Primeiro número',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  prefixIcon: Icon(Icons.calculate),
                ),
                style: TextStyle(fontSize: 20),
              ),
              
              SizedBox(height: 20),
              
              // Campo número 2
              TextField(
                controller: controllerNum2,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'Segundo número',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  prefixIcon: Icon(Icons.calculate),
                ),
                style: TextStyle(fontSize: 20),
              ),
              
              SizedBox(height: 30),
              
              // Botões de operação
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildBotaoOperacao('+', Colors.blue),
                  _buildBotaoOperacao('-', Colors.orange),
                  _buildBotaoOperacao('x', Colors.green),
                  _buildBotaoOperacao('/', Colors.purple),
                ],
              ),
              
              SizedBox(height: 20),
              
              // Botão Limpar
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: limpar,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    padding: EdgeInsets.all(15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: Text(
                    'LIMPAR',
                    style: TextStyle(fontSize: 18, color: Colors.white),
                  ),
                ),
              ),
              
              SizedBox(height: 40),
              
              // Resultado
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(25),
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: Colors.blue, width: 2),
                ),
                child: Column(
                  children: [
                    Text(
                      'Resultado',
                      style: TextStyle(
                        fontSize: 20,
                        color: Colors.grey.shade700,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      operacao.contains('Erro') 
                        ? operacao 
                        : resultado.toStringAsFixed(2),
                      style: TextStyle(
                        fontSize: 50,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue.shade900,
                      ),
                    ),
                    if (operacao.isNotEmpty && !operacao.contains('Erro'))
                      Text(
                        '$numero1 $operacao $numero2',
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.grey,
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Widget para criar botões de operação
  Widget _buildBotaoOperacao(String simbolo, Color cor) {
    return ElevatedButton(
      onPressed: () => calcular(simbolo),
      style: ElevatedButton.styleFrom(
        backgroundColor: cor,
        shape: CircleBorder(),
        padding: EdgeInsets.all(20),
      ),
      child: Text(
        simbolo,
        style: TextStyle(fontSize: 30, color: Colors.white),
      ),
    );
  }

  @override
  void dispose() {
    controllerNum1.dispose();
    controllerNum2.dispose();
    super.dispose();
  }
}