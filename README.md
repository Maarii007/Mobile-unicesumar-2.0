#  **Programação para Dispositivos Móveis**

## Nome: ##
Maria Clara Florente Dalapria <br>

## DESAFIO 2: LISTA DE FILMES INTERATIVA ## 
LISTA DE FILMES ESCOLHIDOS:
- O diabo vestre prada;
- Senhor dos anéis;
- A salvação;
- Titanic;
- Bastardos Inglórios;
- Interstellar;
- Dragon Ball Z: A Batalha dos Deuses.

## Resumo da atividade: ##
Para resolver o problema de interatividade, foi implementado o comportamento de toque nos cards de filme utilizando o widget InkWell, que fornece feedback visual nativo do Material Design (efeito ripple).

## Implementações realizadas: ##
- Foi criada a classe FilmeItem com os campos titulo e imageUrl;
- Foi desenvolvida uma interface utilizando ListView para exibir a lista de filmes em formato de cards, com imagem e título organizados com os widgets Container, Column e Text;
- Foi adicionado o widget InkWell em cada card de filme, proporcionando feedback visual ao toque através do efeito ripple e exibindo um SnackBar com o nome do filme selecionado;
- As imagens foram configuradas como assets locais, adicionadas ao projeto e declaradas no pubspec.yaml, sendo carregadas com o Image.asset;
- Foi analisada a questão de desempenho, destacando a necessidade de utilizar o ListView.builder para construção eficiente de listas grandes.