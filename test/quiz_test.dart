
import 'package:test/test.dart';
import 'package:quiz_tech/quiz.dart';

void main() {
  group('Testes do Quiz Tech Challenge', () {
    test('Deve transformar a resposta em letra maiúscula', () {
      expect(normalizarResposta('a'), 'A');
    });

    test('Deve remover espaços da resposta', () {
      expect(normalizarResposta('  b  '), 'B');
    });

    test('Deve identificar uma resposta correta', () {
      expect(verificarResposta('b', 'B'), isTrue);
    });

    test('Deve identificar uma resposta incorreta', () {
      expect(verificarResposta('A', 'B'), isFalse);
    });

    test('Deve mostrar mensagem quando acertar todas', () {
      expect(
        mensagemDesempenho(5, 5),
        'Excelente! Você acertou todas as perguntas!',
      );
    });

    test('Deve mostrar mensagem quando acertar três perguntas', () {
      expect(
        mensagemDesempenho(3, 5),
        'Muito bem! Você tem bons conhecimentos em tecnologia!',
      );
    });
  });
}

