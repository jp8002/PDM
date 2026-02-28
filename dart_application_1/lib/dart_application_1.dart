import 'dart:convert';

void exemplosTiposDeDado() {
  var a = 10;
  print('Hello world. $a \nVersão do Dart ${3.10}');

  //TODO: Comentarios

  //Linha Única

  /*
  Multplas linhas
  */

  //Declaração tipada
  String stringValue = 'Olá Dart';
  int intValue = 42;
  double? doubleValue = 3.14;
  bool boolValue = true;

  // Declaração por inferencia

  var valorInferido = 234;
  print(
    "valor inferido: $valorInferido - runTimeType: ${valorInferido.runtimeType}",
  );

  var b = "Agora é String";
  print("valor inferido: $b - runTimeType: ${b.runtimeType}");

  var c = ["Banana", 23];
  print("valor inferido: $c - runTimeType: ${c.runtimeType}");
  var d = {"Banana", 23};
  print("valor inferido: $d - runTimeType: ${d.runtimeType}");

  // Declaração dinâmica

  dynamic x = "Flutter";
  print("valor dinâmico: $x - runTimeType: ${x.runtimeType}");
  x = 3.14;
  print("valor dinâmico: $x - runTimeType: ${x.runtimeType}");

  String json = '{ "nome": "João", "idade": 30 }';

  Map<String, dynamic> map = {
    "a": 10,
    'b': 20.0,
    'x': [1, 2, 3],
  };

  var jsonDecoded = jsonDecode(json);

  print(jsonDecoded);
  print(jsonDecoded.runtimeType);

  print('$a é um inteiro? ${a is int}');
  print('$a é um par? ${a.isEven}');
  print('11 é impar? ${11.isOdd}');

  'Dart'.split('').forEach((letra) => print(letra.toUpperCase()));

  //Listas e Mapas
  List<String> frutas = ['Banana', 'Maçã', 'Laranja'];
  Map<String, dynamic> mapa = {'Dart': 1, 'Flutter': 3.14};
  Set<int> conjunto = {1, 2, 3, 4, 5};

  // Constantes
  const PI = 3.14159;

  // Constantes de tempo de execução
  final DateTime now = DateTime.now();
}

String getName(String name, String LastName, [String? title]) {
  if (title != null) {
    return '$title $name $LastName';
  }

  return '$name $LastName';
}

bool withinTolerance(int valor, [int min = 0, int max = 10]) {
  return min <= valor && max >= valor;
}

bool withinToleranceNamed({ required int valor1, required int valor2, int min = 0, int max = 10}) {
  var soma = valor1 + valor2;
  return min <= soma && max >= soma;
}
