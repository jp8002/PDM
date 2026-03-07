import 'package:dart_application_1/dart_application_1.dart'
    as dart_application_1;

void main(List<String> arguments) {
  var valor = modificador(10, 2);

  print(valor);
  print('Tipo objeto multiplicador: ${modificador.runtimeType}');

  final triplo = (int valor) {
    return modificador(valor, modificador(valor, 3));
  };

  valor = triplo(10);
  print(valor);
  print('Tipo objeto triplo: ${triplo.runtimeType}');

  final ma = calcularMedia(10, 0, 10, 0, algoritmo: mediaAritimetica);
  final mb = calcularMedia(10, 0, 10, 0, algoritmo: mediaPonderada);

  print('Media Aritimética: $ma');
  print('Media Ponderada: $mb');

  final button = Botao(
    texto: 'Login',
    onPressed: () => print('Botão pressionado!'),
    color: 'blue',
  );
}

double calcularMedia(
  double a,
  double b,
  double c,
  double d, {
  required Function algoritmo,
}) {
  return algoritmo(a, b, c, d);
}

int modificador(int valor, int multiplicador) {
  return valor * multiplicador;
}

double mediaAritimetica(double a, double b, double c, double d) {
  return (a + b + c + d) / 4;
}

double mediaPonderada(double a, double b, double c, double d) {
  return (a * 0.1 + b * 0.2 + c * 0.3 + d * 0.4) / 10;
}

class Botao {
  final String texto;
  final String? color;
  final Function onPressed;

  Botao({required this.texto, required this.onPressed, this.color});

  void press() {
    onPressed();
  }
}
