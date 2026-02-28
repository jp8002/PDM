import 'dart:convert';
import 'package:dart_application_1/dart_application_1.dart';

/// Método muito legal para o Dart, é a porta de entrada do programa, onde tudo começa a ser executado
void main(List<String> arguments) {
  print(getName("Casemiro", "Seneme"));
  print("15 está na tolerancia: ${withinTolerance(15)}");
  print("5 está na tolerancia: ${withinTolerance(5)}");
  print("15 está na tolerancia: ${withinTolerance(15, 10, 20)}");

  print("15 está na tolerancia: ${withinToleranceNamed(valor1: 5, valor2: 10)}");
}
