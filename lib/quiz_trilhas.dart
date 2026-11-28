class Pergunta {
  final String enunciado;
  final List<String> opcoes;
  final String resposta;

  Pergunta({
    required this.enunciado,
    required this.opcoes,
    required this.resposta,
  });
}


final List<Pergunta> perguntas = [
  Pergunta(
    enunciado: 'Qual empresa lançou o console Mega Drive?',
    opcoes: [
      'A) Nintendo',
      'B) Sega',
      'C) Sony',
      'D) Atari',
    ],
    resposta: 'B',
  ),
  Pergunta(
    enunciado: 'Qual personagem é o mascote da Nintendo?',
    opcoes: [
      'A) Sonic',
      'B) Mario',
      'C) Kirby',
      'D) Crash Bandicoot',
    ],
    resposta: 'B',
  ),
  Pergunta(
    enunciado: 'Em qual jogo o jogador explora e constrói com blocos '
        'em um mundo gerado aleatoriamente?',
    opcoes: [
      'A) Terraria',
      'B) Roblox',
      'C) Minecraft',
      'D) Fortnite',
    ],
    resposta: 'C',
  ),
  Pergunta(
    enunciado: 'Qual console lançado em 2017 funciona tanto como '
        'portátil quanto ligado na TV?',
    opcoes: [
      'A) PlayStation Vita',
      'B) Nintendo Switch',
      'C) Xbox One X',
      'D) Steam Deck',
    ],
    resposta: 'B',
  ),
  Pergunta(
    enunciado: 'Qual é o nome do herói protagonista da série '
        'The Legend of Zelda?',
    opcoes: [
      'A) Zelda',
      'B) Ganondorf',
      'C) Link',
      'D) Epona',
    ],
    resposta: 'C',
  ),
  Pergunta(
    enunciado: 'Em que ano o primeiro PlayStation foi lançado no Japão?',
    opcoes: [
      'A) 1990',
      'B) 1994',
      'C) 1998',
      'D) 2001',
    ],
    resposta: 'B',
  ),
];
