# Game Over Quiz

- **Alunos:** Jonas Davi Nogueira Sena e Juan Pablo De Sousa Silva
- **Trilha:** Desenvolvimento de Dispositivos Móveis
- **Desafio:** 2 — Quiz em Dart

## Sobre o quiz

Quiz de terminal sobre videogames: consoles, personagens e história dos games. O jogador se identifica pelo nome, responde a 6 perguntas de múltipla escolha (A, B, C ou D) e recebe no final a pontuação e uma mensagem de acordo com o desempenho.

## Tecnologias

- Dart SDK (projeto criado com `dart create`)
- Entrada e saída pelo terminal com `dart:io` (`stdin.readLineSync()` e `print()`)

## Estrutura dos arquivos

```text
quiz_trilhas/
├── bin/
│   └── quiz_trilhas.dart    # programa principal: fluxo do jogo
├── lib/
│   └── perguntas.dart     # classe Pergunta e a lista de perguntas
├── pubspec.yaml
└── README.md
```

## Como executar

```bash
cd quiz_trilhas
dart run
```

## Como funciona o código

- As perguntas ficam em uma lista (`List<Pergunta>`) em `lib/perguntas.dart`.
- O programa percorre essa lista com um laço `for`, mostrando uma pergunta por vez. Nenhuma pergunta é programada separadamente.
- A função `lerResposta()` usa `trim()` e `toUpperCase()` para aceitar respostas em maiúscula ou minúscula, e repete a pergunta com `while` enquanto a resposta for vazia ou diferente de `A`, `B`, `C` e `D`.
- `if` / `else if` comparam a resposta com a alternativa correta e também escolhem a mensagem final conforme a pontuação.

## Testes realizados

| Teste | Resultado esperado |
| --- | --- |
| Responder tudo certo | Pontuação 6 de 6 e mensagem de placar perfeito |
| Responder tudo errado | Pontuação 0 de 6 e mensagem de incentivo |
| Digitar `a` minúsculo | Aceito como alternativa A |
| Digitar `X` | Mensagem de opção inválida e nova tentativa |
| Apertar Enter sem digitar nada | Pede a resposta novamente |
| Enter sem digitar o nome | Pede o nome novamente |

## Dificuldade encontrada e aprendizado

Validar a resposta foi a parte mais complicada. O `stdin.readLineSync()` devolve `String?`, ou seja, um valor que pode ser nulo, e o Dart não deixava usar esse valor direto. Desse jeito foi preciso tratar o nulo antes de usar o texto e repetir a leitura dentro de um `while` até a resposta ser válida, em vez de aceitar qualquer coisa que o jogador digitasse.
