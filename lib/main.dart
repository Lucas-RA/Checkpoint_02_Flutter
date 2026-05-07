//PROJETO - CP2 - LUCAS RODRIGUES - RM:555377
import 'package:flutter/material.dart';

void main() {
  runApp(Checkpoint2());
}



class Checkpoint2 extends StatelessWidget {
  const Checkpoint2({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Checkpoint 02',
      home: Cp02Screen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class Cp02Screen extends StatefulWidget {
  const Cp02Screen({super.key});

  @override
  State<Cp02Screen> createState() => _Cp02ScreenState();
}

class _Cp02ScreenState extends State<Cp02Screen> {
  bool showResume = false;

  final TextEditingController _nomeController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _nomeController.addListener(() {
      setState(() {});
    });

    _sobrenomeController.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _nomeController.dispose();
    _sobrenomeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: showResume ? _buildResume() : _mainScreen()),
    );
  }

  SexType tipoSexo = SexType.none;

  bool includeCabelo = true;
  bool includeBoca = true;
  bool includeOlho = true;
  bool includeDente = false;

  int idadeLength = 1;

  bool isEditable = false;

  final TextEditingController _sobrenomeController = TextEditingController();

  Widget _mainScreen() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: SingleChildScrollView(
        child: Column(
          children: [
            Column(
              children: [
                Row(
                  children: [
                    Icon(Icons.person),
                    Text(
                      "Projeto CP 02 - Perfil",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 16),

                TextField(
                  controller: _nomeController,
                  decoration: InputDecoration(labelText: 'Nome'),
                ),

                SizedBox(height: 16),

                Column(
                  children: [
                    RadioListTile<SexType>(
                      value: SexType.masculino,
                      groupValue: tipoSexo,
                      title: const Text("Masculino"),
                      onChanged: (value) {
                        setState(() {
                          tipoSexo = value!;
                        });
                      },
                    ),
                    RadioListTile<SexType>(
                      value: SexType.feminino,
                      groupValue: tipoSexo,
                      title: const Text("Feminino"),
                      onChanged: (value) {
                        setState(() {
                          tipoSexo = value!;
                        });
                      },
                    ),
                    RadioListTile<SexType>(
                      value: SexType.none,
                      groupValue: tipoSexo,
                      title: const Text("Não definido"),
                      onChanged: (value) {
                        setState(() {
                          tipoSexo = value!;
                        });
                      },
                    ),

                    SizedBox(height: 16),

                    Text("Selecione suas características"),

                    Row(
                      children: [
                        Expanded(
                          child: CheckboxListTile(
                            value: includeCabelo,
                            onChanged: (value) {
                              setState(() {
                                includeCabelo = value ?? false;
                              });
                            },
                            title: Text("Cabelo"),
                          ),
                        ),
                        Expanded(
                          child: CheckboxListTile(
                            value: includeOlho,
                            onChanged: (value) {
                              setState(() {
                                includeOlho = value ?? false;
                              });
                            },
                            title: Text("Olho"),
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: CheckboxListTile(
                            value: includeBoca,
                            onChanged: (value) {
                              setState(() {
                                includeBoca = value ?? false;
                              });
                            },
                            title: Text("Boca"),
                          ),
                        ),
                        Expanded(
                          child: CheckboxListTile(
                            value: includeDente,
                            onChanged: (value) {
                              setState(() {
                                includeDente = value ?? false;
                              });
                            },
                            title: Text("Dente"),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 16),

                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text('Coloque sua idade $idadeLength'),
                    ),

                    Slider(
                      value: idadeLength.toDouble(),
                      min: 1,
                      max: 100,
                      onChanged: (value) {
                        setState(() {
                          idadeLength = value.toInt();
                        });
                      },
                    ),

                    SizedBox(height: 16),

                    Text("Inserir sobrenome"),
                    Switch(
                      value: isEditable,
                      onChanged: (value) {
                        setState(() {
                          isEditable = value;
                        });
                      },
                    ),
                    SizedBox(height: 16),

                    if (isEditable) ...[
                      TextField(
                        controller: _sobrenomeController,
                        decoration: InputDecoration(labelText: 'Sobrenome'),
                      ),
                    ],
                  ],
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () {
                    setState(() {
                      showResume = true;
                    });
                  },

                  child: Text("Gerar Resumo"),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildResume() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          Text(
            "Projeto CP 02 - Perfil - RESUMO",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),

          SizedBox(height: 16),

          Text("Nome: ${_nomeController.text}"),
          if (isEditable) ...[Text("Sobrenome: ${_sobrenomeController.text}")],
          Text("Sexo: ${tipoSexo.title}"),
          Text("Características:"),
          if (includeCabelo) Text("Cabelo"),
          if (includeOlho) Text("Olho"),
          if (includeBoca) Text("Boca"),
          if (includeDente) Text("Dente"),

          Text("Idade: ${idadeLength}"),

          SizedBox(height: 16),

          SizedBox(height: 16),

          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: () {
                setState(() {
                  showResume = false;
                });
              },
              child: Text("Voltar"),
            ),
          ),
        ],
      ),
    );
  }
}

enum SexType { masculino, feminino, none }

extension SexTypeExtension on SexType {
  String get title {
    switch (this) {
      case SexType.masculino:
        return "Masculino";
      case SexType.feminino:
        return "Feminino";
      case SexType.none:
        return "Não definido";
    }
  }
}

enum Caracteristicas { cabelo, olho, boca, dente }
