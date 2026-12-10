# Planejamento de conteúdos: Esquenta Matemático (Pet‑AME / UNESPAR)

> Documento de referência da apostila. Consulte sempre antes de escrever ou revisar um capítulo.

## Proposta

Preparar e retomar conteúdos do ensino fundamental e médio para que os alunos cheguem preparados ao conteúdo da faculdade, com foco nas ideias principais do ensino médio, principalmente pré‑cálculo.

## Premissas

* **Público:** calouros de cursos que têm Cálculo I no primeiro semestre. A turma vai ser heterogênea em formação.
* **Objetivo:** consolidar o que o Cálculo I usa de fato, mostrando também onde essas ideias aparecem fora da sala de aula.
* **Fio condutor:** a apostila vai de "manipular expressões" para "entender funções" e termina em "pensar como no Cálculo".

## Capítulos

### Capítulo 1: Números reais e aritmética

* ℕ, ℤ, ℚ, ℝ; irracionalidade de √2 como primeiro contato com demonstração
* Frações, potências com expoente inteiro e racional, radicais
* Racionalização de denominadores
* Intervalos e reta real
* Motivação cotidiana: proporções, porcentagens e notação científica em medidas, como distâncias astronômicas e tamanho de vírus.

### Capítulo 2: Álgebra elementar

* Produtos notáveis e fatoração (diferença de quadrados, cubos, agrupamento)
* Frações algébricas: simplificação, soma e mínimo denominador
* Completar quadrado
* Motivação cotidiana: simplificar uma fórmula antes de usá-la, como em planilhas ou no cálculo de áreas.

### Capítulo 3: Equações e inequações

* 1º e 2º graus, relações de Girard
* Inequações produto e quociente com quadro de sinais
* Equações irracionais e a verificação de raízes estranhas
* Sistemas lineares 2×2 e 3×3
* Motivação cotidiana: comparar planos de celular ou de academia, decidindo a partir de quando um compensa mais; problemas de mistura.

### Capítulo 4: Funções (capítulo central da apostila)

* Plano cartesiano em revisão rápida: pares ordenados, eixos e quadrantes, distância entre dois pontos
* Definição, domínio, contradomínio e imagem; como achar o domínio natural
* Gráficos e teste da reta vertical
* Composição, função injetora, sobrejetora e bijetora, função inversa (e seu gráfico como reflexão em y = x)
* Função par e ímpar, crescimento e decrescimento
* Transformações de gráficos (translação, reflexão, dilatação)
* Funções definidas por partes
* Motivação cotidiana: tarifa de táxi, conta de luz por faixas de consumo, conversão de temperatura e sua inversa.

### Capítulo 5: Funções elementares

* Afim: coeficiente angular como taxa de variação, retas paralelas e perpendiculares, equação ponto‑inclinação
* Quadrática: vértice, forma canônica e máximos e mínimos
* Polinomiais: comportamento nas extremidades e multiplicidade de raízes
* Racionais: assíntotas tratadas de forma intuitiva
* Módulo e raiz: gráficos, com o módulo remetendo ao Apêndice B
* Exponencial: propriedades, gráficos e o número e a partir dos juros compostos
* Logaritmo: inversa da exponencial, propriedades, mudança de base, ln
* Equações e inequações exponenciais e logarítmicas
* Motivação cotidiana: trajetória de uma bola, lucro máximo de um pequeno negócio, juros de cartão de crédito, crescimento de epidemias, meia-vida e datação por carbono, escala Richter, decibéis e pH.

### Capítulo 6: Trigonometria

* Radianos e por que o Cálculo os usa
* Círculo trigonométrico: seno, cosseno, tangente, secante, cossecante e cotangente
* Identidades fundamentais, soma de arcos e arco duplo
* Equações trigonométricas
* Gráficos e transformações (amplitude, período, fase)
* Funções inversas (arcsen, arccos, arctg) com a restrição de domínio
* Motivação cotidiana: som e música, marés, roda-gigante, corrente alternada, medir alturas inacessíveis.

### Capítulo 7: Ponte para o Cálculo (encerramento)

* Sequências, PA e PG, soma de PG infinita como primeira ideia de convergência
* Taxa média de variação e inclinação da reta secante
* Noção intuitiva de limite, com tabelas e gráficos
* A secante virando tangente, como motivação da derivada
* Motivação cotidiana: velocidade média e velocidade "no instante" que o velocímetro mostra; paradoxo de Zenão.

## Apêndices

* **A. Linguagem matemática:** conjuntos e operações, quantificadores (∀, ∃), implicação e equivalência, negação, como ler definições e enunciados, notação de somatório (Σ)
* **B. Módulo e desigualdades (curto):** definição de módulo como distância, equações e inequações modulares simples, desigualdade triangular, leitura de |x − a| < δ como intervalo
* **C. Números complexos (opcional):** introdução, útil para as Engenharias
* **D. Formulário de geometria plana e espacial:** áreas e volumes
* **E. Tabela‑resumo:** identidades e propriedades
* **Gabarito**

## Estrutura padrão de cada capítulo

1. **Motivação:** um exemplo do cotidiano e uma menção de onde o tema aparece no Cálculo
2. **Teoria enxuta**, com definições e propriedades em caixas
3. **Exemplos resolvidos**, do mais simples ao mais elaborado
4. **Erros comuns**, como √(a²+b²) ≠ a + b e (a+b)² ≠ a² + b²
5. **Exercícios** em ordem crescente de dificuldade, numerados em sequência e sem indicação de nível na apostila

## Regras para os exercícios

* Todas as questões da apostila vêm do banco de questões (plugin *question bank*).
* Priorizar questões do **Enem**; incluir outras fontes quando forem interessantes.
* Todo exercício começa com a fonte, por exemplo: **Enem 2023**.
* As respostas vão para o **Gabarito** no fim da apostila.

## Design

* O visual fica todo na classe `esquenta.cls`; cores e fontes devem continuar centralizadas e fáceis de trocar (ver `tema.tex`).

## Fluxo de trabalho

* Escrever um capítulo por vez e aguardar a revisão do autor antes de seguir para o próximo.
