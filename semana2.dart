import 'dart:io';
 
import 'dart:async';


int suma(int a, int b) => a + b;
int resta (int a, int b) => a - b;
int mult (int a, int b) => a * b; 
int div (int a, int b) => a ~/ b;
double esPar (int a) => a % 2 == 0 ? 1.0 : 0.0;
String esPositivo (int a){
  if (a > 0){
    return 'El número $a es positivo';
  } else if (a < 0){
    return 'El número $a es negativo';
  } else {
    return 'El número es cero';
  }
}

double calcuFinal (double n1, double n2, double n3) => (n1 + n2 + n3) / 3;


void main() async{
  print('Hola bienvenido al mundo de Dart!');

  String nombre = 'Sol';
  int edad = 21;
  double altura = 1.67;


  print('Mi nombre es $nombre, tengo $edad años, mido $altura metros');

  print('vamos a hacer las operaciones basicas con dos números que me des tú, $nombre: ');
  print('introduce el primer número: ');
  String num1 = stdin.readLineSync() ?? '';
  print('introduce el segundo número: ');
  String num2 = stdin.readLineSync() ?? '';

  int pars1 = int.parse(num1);
  int pars2 = int.parse(num2);

  print('la suma es: ${suma(pars1, pars2)}');
  print('la resta es: ${resta(pars1, pars2)}');
  print('la multiplicación es: ${mult(pars1, pars2)}');
  print('la división es: ${div(pars1, pars2)}');

  print('*****************************************************\nVamos a ver si un número es positivo, negativo o cero:\n ');
  print('introduce un número: ');
  String num3 = stdin.readLineSync() ?? '';
  int pars3 = int.parse(num3);

  print(esPositivo(pars3));

  print ('*****************************************************\nVamos a ver los numeros de forma ascendente del 1 al 10, \n ');
  for (int i = 1; i <= 10; i++){
    print(i);

  
  await Future.delayed(Duration(seconds: 1));
  }

  print ('*****************************************************\nVamos a ver los numeros la tabla de multiplicar que desees: , \n ');
  print('introduce la base de la que quieres la tabla: ');
  String base = stdin.readLineSync() ?? '';
  int numBase = int.parse(base);

  for(int i = 1; i <=10; i++){
    int resultado = i * numBase;
    print('$numBase x $i = $resultado'); 

    await Future.delayed(Duration(seconds:1)); 
  }

  print('*****************************************************\nTenemos muchas cosas guardadas en el coche, veamos que hay:, \n ');
  
  List<String> cosasCoche = ['Tabaco', 'Mechero', 'Doritos de emergencia', 'Chaleco antibalas', 'Botiquín de primeros auxilios', 'Poderes'];
  
  for (String i in cosasCoche) {

    print(i);
   await Future.delayed(Duration(seconds: 1)); 
  }

  String saludar(String nombre) => 'Hola $nombre, nos alegra verte por aquí!';
  print(saludar(nombre));

print('*****************************************************\nVamos a ver un número es par o impar : \n ');

print('introduce un número: ');
String num4 = stdin.readLineSync() ?? '';
int pars4 = int.parse(num4);
print(esPar(pars4) == 1.0 ? 'El número $pars4 es par' : 'El número $pars4 es impar');

print('****************************************************\nVamos a ver si apruebas con las 3 notas del curso o repruebas: \nDame tus notas ');
  String n1 = stdin.readLineSync() ?? '0';
  String n2 = stdin.readLineSync() ?? '0';
  String n3 = stdin.readLineSync() ?? '0';
  double nota1 = double.parse(n1);
  double nota2 = double.parse(n2);
  double nota3 = double.parse(n3);
  double notaFinal = calcuFinal(nota1, nota2, nota3);

  print(notaFinal >= 5.0 ? 'Enhorabuena $nombre, has aprobado con un $notaFinal' : 'Lo siento $nombre, has suspendido con un $notaFinal');
  }

