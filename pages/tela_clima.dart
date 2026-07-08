import 'package:flutter/material.dart';
import '../models/cidade_clima.dart';
import '../widgets/area_cidades.dart';
import '../widgets/painel_informacoes.dart';

class TelaClima extends StatelessWidget {
  const TelaClima({super.key});

  @override
  Widget build(BuildContext context) {
    final largura = MediaQuery.of(context).size.width;

    int colunas;
    String dispositivo;
    List<CidadeClima> cidadesExibidas;

    final cidades = [
      CidadeClima(
        nome: "Belo Horizonte",
        temperatura: "28°C",
        condicao: "Ensolarado",
        icone: Icons.wb_sunny,
      ),
      CidadeClima(
        nome: "São Paulo",
        temperatura: "22°C",
        condicao: "Nublado",
        icone: Icons.cloud,
      ),
      CidadeClima(
        nome: "Curitiba",
        temperatura: "17°C",
        condicao: "Chuvoso",
        icone: Icons.water_drop,
      ),
      CidadeClima(
        nome: "Rio de Janeiro",
        temperatura: "31°C",
        condicao: "Quente",
        icone: Icons.sunny,
      ),
      CidadeClima(
        nome: "Brasília",
        temperatura: "25°C",
        condicao: "Ensolarado",
        icone: Icons.wb_sunny,
      ),
      CidadeClima(
        nome: "Porto Alegre",
        temperatura: "18°C",
        condicao: "Vento Forte",
        icone: Icons.air,
      ),
    ];

    if (largura < 600) {
      colunas = 1;
      dispositivo = "Celular";
      cidadesExibidas = cidades.take(4).toList();
    } else if (largura < 900) {
      colunas = 2;
      dispositivo = "Tablet";
      cidadesExibidas = cidades;
    } else {
      colunas = 3;
      dispositivo = "Desktop";
      cidadesExibidas = cidades;
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text("Clima Agora"),
        backgroundColor: Colors.blue,
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          Widget conteudo = Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
// Banner
              AspectRatio(
                aspectRatio: 3,
                child: Container(
                  margin: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.lightBlue,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          Text(
                            "☀️ Clima Agora",
                            style: TextStyle(
                              fontSize: 32,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 10),
                          Text(
                            "Confira as condições do tempo em diversas cidades.",
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Text(
                  "Largura atual: ${largura.toStringAsFixed(0)} px",
                ),
              ),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Text("Dispositivo: $dispositivo"),
              ),

              const SizedBox(height: 10),

// Categorias
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: const [
                    Chip(label: Text("Ensolarado")),
                    Chip(label: Text("Chuvoso")),
                    Chip(label: Text("Frio")),
                    Chip(label: Text("Quente")),
                    Chip(label: Text("Nublado")),
                    Chip(label: Text("Vento Forte")),
                  ],
                ),
              ),

              const SizedBox(height: 15),

              if (dispositivo == "Tablet")
                Center(
                  child: ElevatedButton(
                    onPressed: () {},
                    child: const Text("Ver previsão para 7 dias"),
                  ),
                ),

              if (dispositivo == "Desktop")
                const Padding(
                  padding: EdgeInsets.all(10),
                  child: Text(
                    "🌎 Dados climáticos atualizados em tempo real.",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                    ),
                  ),
                ),

              const SizedBox(height: 10),

              AreaCidades(
                cidades: cidadesExibidas,
                colunas: colunas,
              ),
            ],
          );

          if (dispositivo == "Desktop") {
            return SingleChildScrollView(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(flex: 3, child: conteudo),
                  const Expanded(
                    flex: 1,
                    child: PainelInformacoes(),
                  ),
                ],
              ),
            );
          }

          return SingleChildScrollView(
            child: Column(
              children: [
                conteudo,
                const PainelInformacoes(),
              ],
            ),
          );
        },
      ),
    );
  }
}
