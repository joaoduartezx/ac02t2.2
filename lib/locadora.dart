import 'package:flutter/material.dart';
import '../componentes/resumo.dart';
 
class Locadora extends StatefulWidget {
  const Locadora({super.key});
 
  @override
  State<Locadora> createState() => _LocadoraState();
}
 
class _LocadoraState extends State<Locadora> {
  String opcao = "E";
  bool seguro = false;
  bool gps = false;
  bool motorista = false;
  double dias = 1;
 
  void alterarSeguro(bool valor) {
    setState(() {
      seguro = valor;
    });
  }
 
  void alterarGps(bool valor) {
    setState(() {
      gps = valor;
    });
  }
 
  void alterarSwitch(bool valor) {
    setState(() {
      motorista = valor;
    });
  }
 
  void alterarSlider(double valor) {
    setState(() {
      dias = valor;
    });
  }
 
  void alterarSegmented(String valor) {
    setState(() {
      opcao = valor;
    });
  }
 
  double calcularValor() {
    double carro = 0;
 
    if (opcao == "E") {
      carro = 120;
    } else if (opcao == "S") {
      carro = 180;
    } else {
      carro = 300;
    }
 
    double diario = carro;
 
    if (seguro) {
      diario += 40;
    }
 
    if (gps) {
      diario += 15;
    }
 
    double total = diario * dias;
 
    if (motorista) {
      total += 100;
    }
 
    if (dias >= 15) {
      total = total - (total * 0.10);
    } else if (dias >= 7) {
      total = total - (total * 0.05);
    }
 
    return total;
  }
 
  String categoria() {
    double valor = calcularValor();
 
    if (valor <= 1000) {
      return "Cliente Bronze";
    } else if (valor <= 3000) {
      return "Cliente Prata";
    } else if (valor <= 5000) {
      return "Cliente Ouro";
    } else {
      return "Cliente Platinum";
    }
  }
 
  void finalizar() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Resumo da Locação"),
          content: Resumo(
            veiculo: opcao,
            dias: dias,
            seguro: seguro,
            gps: gps,
            motorista: motorista,
            valor: calcularValor(),
            categoria: categoria(),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("Cancelar"),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Reserva realizada com sucesso!"),
                  ),
                );
              },
              child: const Text("Confirmar Reserva"),
            )
          ],
        );
      },
    );
  }
 
  @override
  Widget build(BuildContext context) {
    // Retorna direto o Scaffold, sem repetir o MaterialApp
    return Scaffold(
      appBar: AppBar(
        title: const Text("Locadora"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Escolha o Veículo"),
            SegmentedButton<String>(
              segments: const [
                ButtonSegment(value: "E", label: Text("Econômico R\$120")),
                ButtonSegment(value: "S", label: Text("SUV R\$180")),
                ButtonSegment(value: "L", label: Text("Luxo R\$300")),
              ],
              selected: {opcao},
              onSelectionChanged: (valor) {
                alterarSegmented(valor.first);
              },
            ),
            const Text("Seguro Completo +R\$40/dia"),
            Checkbox(
              value: seguro,
              onChanged: (valor) {
                alterarSeguro(valor!);
              },
            ),
            const Text("GPS +R\$15/dia"),
            Checkbox(
              value: gps,
              onChanged: (valor) {
                alterarGps(valor!);
              },
            ),
            const Text("Motorista Adicional +R\$100"),
            Switch(
              value: motorista,
              onChanged: (valor) {
                alterarSwitch(valor);
              },
            ),
            Text("Quantidade de Dias: ${dias.toInt()}"),
            Slider(
              min: 1,
              max: 30,
              value: dias,
              onChanged: (valor) {
                alterarSlider(valor);
              },
            ),
            Text("Valor Final: R\$ ${calcularValor().toStringAsFixed(2)}"),
            Text("Categoria: ${categoria()}"),
            ElevatedButton(
              onPressed: finalizar,
              child: const Text("Finalizar Reserva"),
            )
          ],
        ),
      ),
    );
  }
}