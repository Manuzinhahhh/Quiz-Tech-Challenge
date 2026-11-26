
String normalizarResposta(String resposta) {
  return resposta.trim().toUpperCase();
}

bool verificarResposta(String resposta, String correta) {
  return normalizarResposta(resposta) == correta;
}

String mensagemDesempenho(int pontos, int total) {
  if (pontos == total) {
    return 'Excelente! Você acertou todas as perguntas!';
  } else if (pontos >= 3) {
    return 'Muito bem! Você tem bons conhecimentos em tecnologia!';
  } else {
    return 'Continue estudando! Você pode melhorar seu resultado!';
  }
}
