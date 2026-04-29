#  **Programação para Dispositivos Móveis**

## Nome: ##
Maria Clara Florente Dalapria <br>

## Atividade: LISTA DE FILMES COM ListView ## 
LISTA DE FILMES ESCOLHIDOS:
- O diabo vestre prada;
- Senhor dos anéis;
- A salvação;
- Titanic;
- Bastardos Inglórios;
- Interstellar;
- Dragon Ball Z: A Batalha dos Deuses.

## Resumo da atividade: ##
Para resolver esse problema, foi aplicada uma abordagem mais eficiente utilizando o ListView.builder, que constrói os itens sob demanda. Dessa forma, apenas os elementos visíveis na tela são renderizados, melhorando significativamente a performance da aplicação.

## Implementações realizadas: ##
- Foi criada a classe FilmeItem para representar cada filme, contendo título e imagem;
- Foi desenvolvida uma interface utilizando ListView para exibir uma lista de filmes em formato de cards;
- Cada item da lista apresenta uma imagem e o título do filme, organizados com widgets como Container, Column e Text;
- As imagens foram configuradas como assets locais, sendo adicionadas ao projeto e declaradas no pubspec.yaml;
- Foi utilizado o Image.asset para carregar as imagens corretamente dentro da aplicação;
- A lista de filmes foi populada com múltiplos itens para simular um cenário mais realista;
- Por fim, foi analisada a questão de desempenho, destacando a necessidade de utilizar o ListView.builder para construção eficiente de listas grandes.