import 'dart:io';

import 'package:quiz_trilhas/quiz_trilhas.dart';

const String nomeQuiz = 'Desafio Gamers';

const List<String> alternativasValidas = ['A', 'B', 'C', 'D'];

void main() {
  mostrarBoasVindas();

  final String nomeJogador = lerNome();

  int acertos = 0;

  print('');
  print('Boa sorte, $nomeJogador! São ${perguntas.length} perguntas.');

  for (int i = 0; i < perguntas.length; i++) {
    final Pergunta pergunta = perguntas[i];

    print('');
    print('Pergunta ${i + 1} de ${perguntas.length}');
    print(pergunta.enunciado);

    for (String alternativa in pergunta.opcoes) {
      print('   $alternativa');
    }

    final String resposta = lerResposta();

    if (resposta == pergunta.resposta) {
      acertos++;
      print('>> Acertou, $nomeJogador! A resposta era ${pergunta.resposta}.');
    } else {
      print('>> Errou! A alternativa correta era ${pergunta.resposta}.');
    }
  }

  exibirResultado(nomeJogador, acertos);
}

void mostrarBoasVindas() {
  print('=' * 50);
  print('              $nomeQuiz');
  print('=' * 50);
  print('Um quiz sobre o mundo dos videogames: consoles,');
  print('personagens e história dos games.');
  print('Responda digitando a letra da alternativa [A, B, C ou D].');
  print('');
}

String lerNome() {
  while (true) {
    stdout.write('Antes de começar, digite seu nome: ');
    final String? entrada = stdin.readLineSync();

    if (entrada == null) {
      print('Sem entrada. Até a proxima');
      exit(0);
    }

    final String nome = entrada.trim();

    if (nome.isNotEmpty) {
      return nome;
    }

    print('O campo nome nao foi preenchido. Tente novamente.');
  }
}

String lerResposta() {
  while (true) {
    stdout.write('Escolha uma alternativa [A, B, C ou D]: ');
    final String? entrada = stdin.readLineSync();

    if (entrada == null) {
      print('Não houve entrada. Ate a proxima');
      exit(0);
    }

    final String resposta = entrada.trim().toUpperCase();

    if (resposta.isEmpty) {
      print('Voce nao digitou resposta. Escolha uma das alternativas');
      continue;
    }

    if (alternativasValidas.contains(resposta)) {
      return resposta;
    }

    print(
      'Opcao invalida: "$resposta". Digite uma alternativa valida: A, B, C ou D.',
    );
  }
}

void exibirResultado(String jogador, int acertos) {
  final int total = perguntas.length;
  final int metade = (total / 2).ceil();

  print('');
  print('=' * 50);
  print('Fim de jogo, $jogador!');
  print('Pontuação final: $acertos de $total perguntas corretas.');

  if (acertos == total) {
    print('Placar perfeito! Você zerou o quiz sem perder uma vida.');
  } else if (acertos == total - 1) {
    print('Quase perfeito! Faltou só um acerto para o 100%.');
  } else if (acertos >= metade) {
    print('Bom desempenho! Você manja de games, mas ainda dá para evoluir.');
  } else if (acertos > 0) {
    print('Deu uma travada... Volte ao save point e tente de novo!');
  } else {
    print('Game over sem nenhum acerto, mas todo mundo começa no nível 1!');
  }

  print('Obrigado por jogar, $jogador!');
  print('=' * 50);
}
