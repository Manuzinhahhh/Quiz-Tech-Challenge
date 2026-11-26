import 'dart:io';

import 'package:quiz_tech/perguntas.dart';
import 'package:quiz_tech/quiz.dart';

void main() {
  // Ranking temporário dos jogadores.
  List<Map<String, dynamic>> ranking = [];

  String continuar = 'S';

  // Tela inicial.
  print('\n================================');
  print('       QUIZ TECH CHALLENGE');
  print('================================');
  print('       SEJA BEM-VINDO(A)!');
  print('\nVocê está preparado para o desafio?');
  print('Teste seus conhecimentos sobre Tecnologia e Programação!');

  print('\nREGRAS DO JOGO:');
  print('- São 5 perguntas com 4 alternativas.');
  print('- Cada acerto vale 1 ponto.');
  print('- Você receberá uma explicação após cada resposta.');
  print('- Compita com outros jogadores pelo primeiro lugar!');

  print('\nBoa sorte e que vença o melhor!');
  print('================================');

  // Repetição das partidas.
  while (continuar == 'S') {
    int pontuacao = 0;

    print('\n================================');
    print('          NOVA PARTIDA');
    print('================================');

    stdout.write('Digite seu nome: ');
    String? nome = stdin.readLineSync();

    while (nome == null || nome.trim().isEmpty) {
      print('Nome inválido! Tente novamente.');
      stdout.write('Digite seu nome: ');
      nome = stdin.readLineSync();
    }

    print('\nOlá, ${nome.trim()}! Boa sorte!');
    print('Responda às perguntas abaixo.\n');

    // Exibe as perguntas.
    for (int i = 0; i < perguntas.length; i++) {
      print('--------------------------------');
      print('PERGUNTA ${i + 1}');
      print(perguntas[i]['pergunta']);

      for (String alternativa in perguntas[i]['alternativas']) {
        print(alternativa);
      }

      String resposta = '';

      // Validação da resposta.
      while (!['A', 'B', 'C', 'D'].contains(resposta)) {
        stdout.write('\nSua resposta (A, B, C ou D): ');
        resposta = normalizarResposta(stdin.readLineSync() ?? '');

        if (!['A', 'B', 'C', 'D'].contains(resposta)) {
          print('Opção inválida! Digite A, B, C ou D.');
        }
      }

      // Verifica se acertou.
      if (verificarResposta(resposta, perguntas[i]['correta'])) {
        print('\nPARABÉNS! VOCÊ ACERTOU!');
        pontuacao++;
      } else {
        print('\nQUE PENA! VOCÊ ERROU!');
        print('A resposta correta era: ${perguntas[i]['correta']}');
      }

      // Mostra a explicação.
      print('\nSAIBA MAIS:');
      print(perguntas[i]['explicacao']);
      print('');
    }

    // Adiciona o jogador ao ranking.
    ranking.add({'nome': nome.trim(), 'pontuacao': pontuacao});

    // Resultado do jogador.
    print('\n================================');
    print('          RESULTADO FINAL');
    print('================================');
    print('Jogador: ${nome.trim()}');
    print('Pontuação: $pontuacao de ${perguntas.length}');
    print(mensagemDesempenho(pontuacao, perguntas.length));

    // Organiza o ranking da maior para a menor pontuação.
    ranking.sort(
      (a, b) => (b['pontuacao'] as int).compareTo(a['pontuacao'] as int),
    );

    // Exibe o ranking.
    print('\n================================');
    print('       RANKING DOS JOGADORES');
    print('================================');

    for (int i = 0; i < ranking.length; i++) {
      print(
        '${i + 1}º lugar - ${ranking[i]['nome']} '
        '| Pontuação: ${ranking[i]['pontuacao']}/${perguntas.length}',
      );
    }

    // Pergunta se deseja continuar.
    print('\n================================');
    stdout.write('Deseja continuar jogando? (S/N): ');
    continuar = normalizarResposta(stdin.readLineSync() ?? '');

    while (continuar != 'S' && continuar != 'N') {
      print('Opção inválida! Digite S para continuar ou N para sair.');
      stdout.write('Deseja continuar jogando? (S/N): ');
      continuar = normalizarResposta(stdin.readLineSync() ?? '');
    }
  }

  // Encerramento do jogo.
  print('\n================================');
  print('          RANKING FINAL');
  print('================================');

  for (int i = 0; i < ranking.length; i++) {
    print(
      '${i + 1}º lugar - ${ranking[i]['nome']} '
      '| Pontuação: ${ranking[i]['pontuacao']}/${perguntas.length}',
    );
  }

  if (ranking.isNotEmpty) {
    print('\nParabéns, ${ranking.first['nome']}!');
    print('Você ficou em primeiro lugar!');
  }

  print('\nObrigado por participar do Quiz Tech Challenge!');
  print('Até a próxima!');
}
