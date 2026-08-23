# Blue Horizon Farm — Plano de Evolução do Projeto

## 1. Visão geral

O **Blue Horizon Farm** é um projeto de extensão desenvolvido em Godot.

A primeira versão jogável foi construída acompanhando um curso online e tem como principal objetivo estabelecer uma base funcional para o jogo. Essa versão já possui diversos sistemas de um jogo de agricultura e exploração, como personagem, plantio, pesca, máquinas, loja, ferramentas, casa, clima, interface e recursos.

A próxima etapa do projeto consiste em transformar essa base em uma experiência própria, com:

- identidade visual própria;
- artes desenvolvidas pela equipe;
- sistema de metas e progressão;
- maior organização arquitetural;
- conteúdo próprio;
- maior integração entre gameplay, progressão e propósito do projeto de extensão.

> **Objetivo desta documentação:** registrar a direção técnica e de desenvolvimento da segunda etapa do Blue Horizon Farm, servindo como referência para a equipe e como documentação do projeto.

---

# 2. Estado atual do projeto

A primeira versão já possui uma estrutura funcional dividida principalmente entre:

```text
audio/
global/
graphics/
premade/
resources/
scenes/
shaders/
project.godot
```

Entre os sistemas já existentes estão:

- movimentação do personagem;
- personagem jogável;
- casa;
- cama;
- televisão;
- plantas;
- árvores;
- máquinas;
- pesca;
- loja;
- ferramentas;
- recursos;
- diálogos;
- interface;
- efeitos visuais;
- clima;
- shaders;
- dados globais;
- `Resource` para definição de plantas.

A versão atual deve ser considerada a **base técnica do projeto**, e não necessariamente a arquitetura final.

---

# 3. Objetivos da segunda versão

## 3.1. Identidade própria

O jogo deverá deixar progressivamente de depender da aparência e do conteúdo utilizados na referência do curso.

A equipe deverá definir:

- estilo visual;
- paleta de cores;
- proporção e resolução dos sprites;
- design do personagem;
- design dos NPCs;
- aparência do ambiente;
- estilo dos objetos;
- identidade da interface;
- identidade sonora;
- identidade narrativa.

---

## 3.2. Sistema de metas

O sistema de metas deverá ser desenvolvido de forma genérica para que novas metas possam ser adicionadas sem necessidade de criar lógica específica para cada uma.

Exemplos:

- plantar uma determinada quantidade de sementes;
- colher determinado recurso;
- pescar uma quantidade de peixes;
- cortar árvores;
- comprar itens;
- vender produtos;
- ganhar dinheiro;
- conversar com personagens;
- coletar recursos;
- explorar determinadas áreas.

---

## 3.3. Progressão

As metas não devem ser apenas uma lista de tarefas.

Elas deverão ajudar a conduzir a experiência do jogador.

Exemplo:

```text
Primeira semente
      ↓
Primeira plantação
      ↓
Primeira colheita
      ↓
Primeira venda
      ↓
Primeira melhoria
      ↓
Novas possibilidades
```

Dessa maneira, as metas também funcionam como uma forma natural de ensinar os sistemas do jogo.

---

# 4. Arquitetura proposta para o sistema de metas

O sistema deverá separar quatro conceitos principais:

```text
META
  │
  ├── O que precisa ser feito?
  │
  └── Ex.: Plantar 5 tomates
        │
        ▼
PROGRESSO
  │
  ├── Quanto já foi realizado?
  │
  └── Ex.: 3 / 5
        │
        ▼
CONCLUSÃO
  │
  ├── O objetivo foi atingido?
  │
  └── Ex.: Sim
        │
        ▼
RECOMPENSA
  │
  └── Ex.: 100 moedas
```

Essa separação permite que o sistema seja reutilizado para diferentes tipos de objetivos.

---

# 5. `GoalResource`

Como o projeto já utiliza `Resource` para representar dados de plantas, o mesmo conceito deverá ser utilizado para representar metas.

Estrutura conceitual:

```text
resources/
├── goal_res.gd
├── goals/
│   ├── first_harvest.tres
│   ├── first_fishing.tres
│   └── first_tree.tres
│
├── plant_res.gd
└── tomato_res.tres
```

Um objetivo poderá possuir informações como:

```text
id
title
description
type
target
progress
reward
completed
```

O objetivo é permitir que grande parte do conteúdo das metas seja configurada como dados, em vez de ficar diretamente codificada nos scripts.

---

# 6. Tipos de metas

Uma enumeração inicial pode conter categorias como:

```gdscript
enum GoalType {
    HARVEST,
    PLANT,
    CATCH_FISH,
    CUT_TREE,
    BUY,
    SELL,
    TALK,
    COLLECT,
    EARN_MONEY
}
```

Esses tipos não devem ser considerados definitivos.

Novos tipos poderão ser adicionados conforme os sistemas do jogo forem desenvolvidos.

---

# 7. `GoalManager`

O `GoalManager` será responsável por administrar o estado das metas.

Responsabilidades esperadas:

- registrar metas disponíveis;
- verificar progresso;
- atualizar progresso;
- identificar metas concluídas;
- entregar recompensas;
- notificar a interface;
- salvar e carregar o estado das metas.

Conceitualmente:

```text
Gameplay
   │
   ▼
Evento do jogo
   │
   ▼
GoalManager
   │
   ├── verifica metas relacionadas
   │
   ├── atualiza progresso
   │
   ├── verifica conclusão
   │
   └── entrega recompensa
```

---

# 8. Sistema baseado em eventos

Uma das principais decisões arquiteturais da segunda versão deverá ser evitar que cada sistema do jogo conheça diretamente o sistema de metas.

Por exemplo, o sistema de plantio não deveria precisar saber que existe uma meta chamada "Plante 5 tomates".

Em vez disso:

```text
Jogador planta tomate
        ↓
evento: planted
        ↓
GoalManager
        ↓
meta relacionada
        ↓
progresso +1
```

Da mesma forma:

```text
Jogador pesca
        ↓
evento: fish_caught
        ↓
GoalManager
        ↓
meta "Pesque 5 peixes"
        ↓
progresso +1
```

Essa abordagem reduz o acoplamento entre os sistemas.

---

# 9. Benefícios da arquitetura baseada em eventos

A abordagem baseada em eventos permite:

- adicionar novas metas sem modificar sistemas existentes;
- manter o código de pesca independente do código de metas;
- manter o sistema de agricultura independente da interface de metas;
- criar conquistas secretas;
- criar objetivos automáticos;
- reutilizar eventos para estatísticas;
- futuramente implementar achievements;
- facilitar manutenção e testes.

A ideia central é:

> **Os sistemas informam o que aconteceu. O sistema de progressão decide se aquilo importa para alguma meta.**

---

# 10. Interface de metas

A interface deverá apresentar de maneira clara:

- nome da meta;
- descrição;
- progresso;
- recompensa;
- estado;
- indicação visual de conclusão.

Exemplo:

```text
┌─────────────────────────────────┐
│ PRIMEIRA COLHEITA               │
│                                 │
│ Colha 5 tomates.                │
│                                 │
│ ████████████░░░░  3 / 5         │
│                                 │
│ Recompensa: 100 moedas          │
└─────────────────────────────────┘
```

A interface não deverá ser responsável pela lógica da meta.

Ela apenas deverá representar o estado fornecido pelo sistema de progressão.

---

# 11. Progressão guiada + exploração

A proposta para o sistema de metas é utilizar uma abordagem híbrida.

## Metas guiadas

Servem para ensinar o jogador:

- plantar;
- colher;
- vender;
- pescar;
- utilizar ferramentas;
- explorar;
- utilizar máquinas.

## Metas de exploração

São descobertas conforme o jogador interage com o mundo.

Exemplos:

- pescar determinado peixe;
- encontrar determinado local;
- coletar um item raro;
- realizar uma ação incomum;
- utilizar um objeto de determinada maneira.

## Conquistas especiais

Podem recompensar comportamentos específicos ou objetivos de longo prazo.

---

# 12. Organização arquitetural futura

A estrutura atual poderá evoluir gradualmente para algo semelhante a:

```text
godew-valley/
│
├── audio/
│
├── core/
│   ├── data/
│   ├── events/
│   └── managers/
│
├── global/
│
├── graphics/
│   ├── characters/
│   ├── environment/
│   ├── objects/
│   ├── items/
│   └── ui/
│
├── resources/
│   ├── plants/
│   ├── goals/
│   ├── items/
│   └── characters/
│
├── scenes/
│   ├── player/
│   ├── world/
│   ├── objects/
│   ├── machines/
│   └── ui/
│
├── shaders/
│
└── project.godot
```

Essa reorganização deverá ser feita gradualmente.

Não é necessário reorganizar todo o projeto antes de implementar as novas funcionalidades.

---

# 13. Plano de desenvolvimento

## Fase 1 — Consolidação da base

- [ ] Entender o código herdado do curso.
- [ ] Mapear os sistemas existentes.
- [ ] Identificar dependências entre sistemas.
- [ ] Identificar bugs da primeira versão.
- [ ] Corrigir problemas que impedem o desenvolvimento.
- [ ] Definir quais partes serão mantidas.
- [ ] Definir quais partes serão substituídas.

---

## Fase 2 — Identidade visual

- [ ] Definir estilo artístico.
- [ ] Definir paleta de cores.
- [ ] Definir resolução dos sprites.
- [ ] Criar personagem principal.
- [ ] Criar NPCs.
- [ ] Criar tilesets.
- [ ] Criar objetos.
- [ ] Criar plantas.
- [ ] Criar máquinas.
- [ ] Criar itens.
- [ ] Criar identidade visual da UI.

---

## Fase 3 — Sistema de metas

- [ ] Criar `GoalResource`.
- [ ] Criar tipos de objetivos.
- [ ] Criar `GoalManager`.
- [ ] Criar sistema de progresso.
- [ ] Criar sistema de conclusão.
- [ ] Criar sistema de recompensas.
- [ ] Criar integração com eventos.
- [ ] Criar persistência.
- [ ] Criar interface de metas.

---

## Fase 4 — Conteúdo

- [ ] Criar metas iniciais.
- [ ] Criar metas de agricultura.
- [ ] Criar metas de pesca.
- [ ] Criar metas de exploração.
- [ ] Criar metas econômicas.
- [ ] Criar metas de coleta.
- [ ] Criar metas especiais.
- [ ] Definir recompensas.
- [ ] Balancear dificuldade e progressão.

---

## Fase 5 — Polimento

- [ ] Criar sons próprios.
- [ ] Criar música própria.
- [ ] Melhorar animações.
- [ ] Melhorar partículas.
- [ ] Adicionar feedback visual.
- [ ] Melhorar feedback sonoro.
- [ ] Melhorar interface.
- [ ] Balancear economia.
- [ ] Testar progressão.
- [ ] Testar sistema de salvamento.
- [ ] Realizar testes com jogadores.

---

# 14. Princípios de desenvolvimento

Durante a evolução do projeto, a equipe deverá priorizar:

### 14.1. Sistemas desacoplados

Um sistema deve conhecer apenas aquilo que realmente precisa conhecer.

### 14.2. Dados separados da lógica

Quando algo puder ser representado como dado, evitar codificar diretamente no script.

### 14.3. Reutilização

Novos conteúdos devem preferencialmente utilizar sistemas existentes em vez de criar implementações paralelas.

### 14.4. Clareza

O código deve ser compreensível para qualquer integrante da equipe.

### 14.5. Evolução incremental

Evitar grandes reescritas sem necessidade.

### 14.6. Testabilidade

Cada sistema importante deve poder ser testado isoladamente.

---

# 15. Direção do projeto

A primeira versão respondeu à pergunta:

> **"Conseguimos construir um jogo funcional utilizando os conhecimentos adquiridos?"**

A segunda versão deverá responder a uma pergunta diferente:

> **"Conseguimos transformar essa base em um jogo que realmente pertence à nossa equipe?"**

Por isso, a evolução não deve se limitar à substituição dos sprites.

O objetivo é construir uma identidade própria, melhorar a arquitetura e criar sistemas que permitam que o jogo cresça sem que o código se torne difícil de manter.

O sistema de metas será uma das principais ferramentas para isso, pois poderá conectar:

```text
Gameplay
   +
Progressão
   +
Recompensas
   +
Conteúdo
   +
Propósito do projeto
```

---

# 16. Marco da segunda versão

A segunda versão poderá ser considerada funcional quando o jogador conseguir:

```text
Iniciar o jogo
      ↓
Explorar o mundo
      ↓
Realizar atividades
      ↓
Receber progresso
      ↓
Cumprir metas
      ↓
Receber recompensas
      ↓
Desbloquear novas possibilidades
      ↓
Continuar progredindo
```

Ao mesmo tempo, o jogo deverá apresentar uma identidade visual própria suficiente para que a experiência não seja apenas uma reprodução da versão desenvolvida durante o curso.

---

# 17. Próximo passo recomendado

Antes de produzir uma grande quantidade de conteúdo, a equipe deverá implementar um **protótipo completo do sistema de metas**.

Esse protótipo deverá conter apenas:

1. uma meta de plantio;
2. um evento de gameplay;
3. atualização de progresso;
4. conclusão da meta;
5. recompensa;
6. interface;
7. salvamento.

Depois que esse fluxo estiver funcionando, ele deverá ser utilizado como modelo para os demais tipos de objetivos.

Isso permite validar a arquitetura antes de investir tempo na criação de dezenas de metas e conteúdos.

---

## Conclusão

O projeto já possui uma base funcional suficientemente grande para que a próxima etapa seja focada menos em "fazer o jogo funcionar" e mais em **definir o que torna Blue Horizon Farm um projeto próprio**.

A prioridade deve ser:

```text
BASE TÉCNICA
      ↓
IDENTIDADE
      ↓
SISTEMA DE METAS
      ↓
PROGRESSÃO
      ↓
CONTEÚDO
      ↓
ARTE
      ↓
POLIMENTO
```

A partir dessa estrutura, cada nova funcionalidade deverá contribuir para a mesma direção: um jogo com identidade própria, código sustentável e uma progressão clara para o jogador.
