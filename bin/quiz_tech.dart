import 'dart:io';

import 'package:quiz_tech/perguntas.dart';
import 'package:quiz_tech/quiz.dart';

void main() {
  int pontuacao = 0;

  print('================================');
  print('       QUIZ TECH CHALLENGE');
  print('================================');

  stdout.write('Digite seu nome: ');
  String? nome = stdin.readLineSync();

  while (nome == null || nome.trim().isEmpty) {
    print('Nome inválido! Tente novamente.');
    stdout.write('Digite seu nome: ');
    nome = stdin.readLineSync();
  }

  print('\nOlá, ${nome.trim()}! Seja bem-vindo(a)!');
  print('Responda às perguntas abaixo.\n');

  for (int i = 0; i < perguntas.length; i++) {
    print('--------------------------------');
    print(perguntas[i]['pergunta']);

    for (String alternativa in perguntas[i]['alternativas']) {
      print(alternativa);
    }

    String resposta = '';

    while (!['A', 'B', 'C', 'D'].contains(resposta)) {
      stdout.write('\nSua resposta (A, B, C ou D): ');
      resposta = normalizarResposta(stdin.readLineSync() ?? '');

      if (!['A', 'B', 'C', 'D'].contains(resposta)) {
        print('Opção inválida! Digite A, B, C ou D.');
      }
    }

    if (verificarResposta(resposta, perguntas[i]['correta'])) {
      print('\nPARABÉNS! VOCÊ ACERTOU!');
      pontuacao++;
    } else {
      print('\nQUE PENA! VOCÊ ERROU!');
      print('A resposta correta era: ${perguntas[i]['correta']}');
    }

    print('\nSAIBA MAIS:');
    print(perguntas[i]['explicacao']);
    print('');
  }

  print('================================');
  print('          RESULTADO FINAL');
  print('================================');
  print('Jogador: ${nome.trim()}');
  print('Pontuação: $pontuacao de ${perguntas.length}');
  print(mensagemDesempenho(pontuacao, perguntas.length));
  print('Obrigado por participar!');
}


