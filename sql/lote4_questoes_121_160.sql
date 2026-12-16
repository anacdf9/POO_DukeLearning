-- ============================================================================
-- Lote 4: Questões 121 a 160
-- Baseado nos slides e listas de POO Java (Prof. Bruno Ferreira / Java 21)
-- ============================================================================

-- ============================================================================
-- TÓPICO 1: FUNDAMENTOS (Questões 121 a 124)
-- ============================================================================

-- Q121
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(121, 1, 'Multipla Escolha', 'Facil', 0,
'No Exercício POO Inicial (cálculo de IMC e fórmula de Lorentz), o aluno escreveu (175 - 150) / 4 esperando obter 6.25. Qual será o resultado armazenado em double x = (175 - 150) / 4; e por quê?',
NULL, NULL,
'6.0, porque 25 / 4 envolve dois operandos int, realizando divisão inteira antes de converter para double.',
'Correto! Em Java, uma operação entre dois inteiros (25 / 4) sempre produz um inteiro (6, descartando a parte decimal .25) antes de atribuir ao double (6.0). Para ter divisão real, pelo menos um operando deve ser ponto flutuante: 4.0 ou (double).',
'Pegadinha clássica de cálculos matemáticos em Java: sempre coloque .0 nos divisores constantes (ex.: / 4.0 ou / 2.5) para não perder as casas decimais!');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(121, '6.25, porque a variável x é do tipo double.', 0, 'O tipo da variável à esquerda do "=" só é convertido DEPOIS que a expressão da direita (int / int) é calculada.'),
(121, '6.0, porque 25 / 4 envolve dois operandos int, realizando divisão inteira antes de converter para double.', 1, NULL),
(121, 'Erro de compilação: não pode atribuir divisão de int a um double.', 0, 'Conversão implícita de int para double (widening) é permitida em Java.'),
(121, '7.0, porque Java arredonda divisões para cima.', 0, 'Divisão inteira em Java trunca (descarta) a parte fracionária, não arredonda.');

-- Q122
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(122, 1, 'Pegadinha', 'Medio', 1,
'PEGADINHA DO CACHE DE INTEGER: Analise a comparação com == entre classes Wrapper Integer abaixo. Qual será exatamente a saída no console?',
'public class TesteWrapper {
    public static void main(String[] args) {
        Integer a = 100;
        Integer b = 100;
        Integer x = 200;
        Integer y = 200;
        System.out.println((a == b) + " | " + (x == y));
    }
}', NULL,
'true | false',
'Acertou a pegadinha! Java mantém um cache interno de objetos Integer para valores de -128 a 127. Assim, 100 reutiliza a mesma referência (a == b é true), mas 200 cria dois objetos distintos na heap (x == y é false)!',
'Regra definitiva: NUNCA use "==" para comparar objetos Wrapper (Integer, Double, Long). Sempre use .equals()!');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(122, 'true | true', 0, 'O cache do Integer vai apenas de -128 a 127; para 200 são criadas duas instâncias diferentes.'),
(122, 'false | false', 0, 'Entre -128 e 127, o autoboxing reutiliza instâncias em cache, tornando a == b verdadeiro.'),
(122, 'true | false', 1, NULL),
(122, 'Erro de compilação: Integer não aceita ==.', 0, 'O operador == compila para quaisquer duas referências do mesmo tipo, mas compara endereços.');

-- Q123
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(123, 1, 'Multipla Escolha', 'Medio', 0,
'Na Atividade 10 (#6 - Conversor de Celsius para Fahrenheit) e na Atividade 11a (Calculadora), por que os métodos de conversão matemática costumam ser declarados como static?',
NULL, NULL,
'Porque realizam cálculos puros que dependem apenas dos parâmetros recebidos, sem precisar guardar estado em atributos de um objeto.',
'Correto! Quando uma operação não depende de atributos individuais de uma instância (como converter 30°C para °F ou calcular raiz quadrada), declará-la static permite chamá-la direto pela classe sem alocar objetos desnecessários.',
'Pergunte-se sempre: "Esse método precisa dos atributos de um objeto específico?" Se não precisa, ele é um ótimo candidato a static.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(123, 'Porque realizam cálculos puros que dependem apenas dos parâmetros recebidos, sem precisar guardar estado em atributos de um objeto.', 1, NULL),
(123, 'Porque métodos de instância sem static não podem receber parâmetros double.', 0, 'Métodos de instância aceitam qualquer tipo de parâmetro normalmente.'),
(123, 'Porque static permite sobrescrever o método em subclasses.', 0, 'É o oposto: métodos static NÃO participam de sobrescrita polimórfica.'),
(123, 'Porque Java proíbe operadores matemáticos dentro de métodos não estáticos.', 0, 'Qualquer método em Java pode realizar operações matemáticas.');

-- Q124
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(124, 1, 'V/F', 'Facil', 0,
'Julgue a afirmação sobre gerenciamento de memória em Java: "Quando um objeto instanciado com new deixa de possuir qualquer referência apontando para ele (por exemplo, a variável recebeu null ou saiu de escopo), ele se torna elegível para ser removido automaticamente pelo Garbage Collector da JVM."',
NULL, NULL,
'Verdadeiro',
'Verdadeiro! Diferente de linguagens como C/C++ (que usam free/delete manual), o Java possui o coletor de lixo (Garbage Collector) que libera automaticamente objetos inalcançáveis na memória heap.',
'Em Java você cria objetos com new e não precisa destruí-los manualmente: basta não manter referências inúteis apontando para eles.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(124, 'Verdadeiro', 1, NULL),
(124, 'Falso', 0, 'O Garbage Collector da JVM é justamente o mecanismo responsável por liberar objetos sem referências ativas.');

-- ============================================================================
-- TÓPICO 2: ENCAPSULAMENTO, CONSTRUTORES E SOBRECARGA (Questões 125 a 129)
-- ============================================================================

-- Q125
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(125, 2, 'Multipla Escolha', 'Facil', 0,
'Na Atividade 12 (#7 - classe Pessoa com nome, idade, calcularIdadeEmMeses() e idadeEm2050()), onde devemos colocar a validação "idade >= 0" para garantir que nenhum objeto Pessoa nasça ou fique com idade negativa?',
NULL, NULL,
'No construtor (ou chamando o próprio setIdade dentro do construtor) e no método setIdade(int idade).',
'Correto! Validar apenas no setter não protege o objeto caso o construtor receba -5 diretamente; e validar apenas no construtor não protege alterações futuras via setter. Chamar setIdade(idade) dentro do construtor centraliza a regra sem duplicar código!',
'Dica limpa de implementação: no construtor, chame this.setIdade(idade); para reutilizar a validação já escrita no setter.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(125, 'Apenas no método main antes de chamar o construtor.', 0, 'Se outra classe instanciar Pessoa sem passar pelo seu main, a validação seria furada. A regra pertence à própria classe Pessoa.'),
(125, 'No construtor (ou chamando o próprio setIdade dentro do construtor) e no método setIdade(int idade).', 1, NULL),
(125, 'Dentro do método getIdade().', 0, 'Getter serve apenas para ler o atributo; validar lá não impede que o valor inválido entre no objeto.'),
(125, 'Basta declarar o atributo idade como private int idade; sem nenhuma verificação.', 0, 'private esconde o acesso direto, mas se o setter ou construtor não tiver if, valores negativos ainda passarão.');

-- Q126
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(126, 2, 'UML para Codigo', 'Medio', 0,
'Baseado na Atividade 10 (#4 - Equação do 2º grau), leia o diagrama UML abaixo. Qual código Java respeita todas as assinaturas e o encapsulamento definidos no diagrama?',
NULL,
'classDiagram
    class EquacaoSegundoGrau {
        -a : double
        -b : double
        -c : double
        +EquacaoSegundoGrau(a : double, b : double, c : double)
        +calcularDelta() double
        +calcularRaizes() String
    }',
'Atributos private double a, b, c; construtor public com 3 parâmetros double; métodos public double calcularDelta() e public String calcularRaizes().',
'Perfeito! Todos os atributos são "-" (private), o construtor e os dois métodos são "+" (public) e seus retornos após os dois pontos correspondem a double e String.',
'Preste atenção em UML aos parâmetros e retornos: calcularDelta() retorna double (usado internamente e fora), enquanto calcularRaizes() retorna uma String descritiva.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(126, 'Atributos private double a, b, c; construtor public com 3 parâmetros double; métodos public double calcularDelta() e public String calcularRaizes().', 1, NULL),
(126, 'Atributos public double a, b, c; e calcularRaizes() retornando void.', 0, 'Os atributos têm "-" (private) e calcularRaizes() tem tipo de retorno String no diagrama.'),
(126, 'Classe sem construtor, inicializando a, b, c via método calcularDelta().', 0, 'O diagrama exige explicitamente o construtor +EquacaoSegundoGrau(a : double, b : double, c : double).'),
(126, 'Métodos privados calcularDelta() e calcularRaizes().', 0, 'O símbolo "+" antes dos métodos significa public, não private.');

-- Q127
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(127, 2, 'Pegadinha', 'Dificil', 1,
'PEGADINHA DA ORDEM DE INICIALIZAÇÃO: A classe Ciclo possui bloco static, bloco de inicialização de instância { } e construtor. Qual será a saída exata ao executar o main?',
'public class Ciclo {
    { System.out.print("Inst "); }
    static { System.out.print("Static "); }

    public Ciclo() {
        System.out.print("Constr ");
    }

    public static void main(String[] args) {
        System.out.print("Main ");
        new Ciclo();
    }
}', NULL,
'Static Main Inst Constr ',
'Excelente! A ordem fixa da JVM é: (1) blocos static no carregamento da classe -> (2) main começa -> (3) ao dar new Ciclo(), rodam primeiro os blocos de inicialização de instância { } e SÓ DEPOIS o corpo do construtor!',
'Ordem de inicialização na mesma classe: Static (1x no carregamento) -> Instância { } (antes do construtor) -> Construtor.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(127, 'Main Static Constr Inst ', 0, 'O bloco static roda antes mesmo do main iniciar, e o bloco de instância roda antes do corpo do construtor.'),
(127, 'Static Main Constr Inst ', 0, 'Blocos de inicialização de instância { } sempre executam ANTES do corpo do construtor.'),
(127, 'Static Main Inst Constr ', 1, NULL),
(127, 'Inst Static Main Constr ', 0, 'O bloco de instância { } não roda antes de existir um new Ciclo() no main.');

-- Q128
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(128, 2, 'Multipla Escolha', 'Medio', 0,
'Analise os dois métodos sobrecarregados abaixo e a chamada calcular(10, 20) no main. O que acontece ao tentar compilar?',
'public class TesteAmbiguo {
    static void calcular(int a, double b) { System.out.println("1"); }
    static void calcular(double a, int b) { System.out.println("2"); }

    public static void main(String[] args) {
        calcular(10, 20);
    }
}', NULL,
'Erro de compilação: a chamada calcular(10, 20) é ambígua entre as duas assinaturas.',
'Correto! Como 10 e 20 são ambos int, o compilador pode ampliar o 2º argumento para double (casando com a versão 1) OU ampliar o 1º argumento para double (casando com a versão 2). Como nenhuma é mais específica que a outra, ocorre erro de ambiguidade!',
'Para resolver a ambiguidade na chamada, basta deixar explícito qual parâmetro é double: calcular(10, 20.0);.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(128, 'Imprime "1", pois foi declarado primeiro.', 0, 'A ordem de declaração dos métodos na classe nunca serve como critério de desempate em Java.'),
(128, 'Erro de compilação: a chamada calcular(10, 20) é ambígua entre as duas assinaturas.', 1, NULL),
(128, 'Imprime "2" por usar sobrecarga reversa.', 0, 'Ambas exigem exatamente 1 ampliação int -> double, portanto empatam na especificidade.'),
(128, 'Erro de compilação nos dois métodos porque ambos têm (int, double).', 0, 'A declaração dos métodos em si é válida (a ordem dos tipos difere: int,double vs double,int); o erro está apenas na chamada ambígua calcular(10, 20).');

-- Q129
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(129, 2, 'V/F', 'Facil', 0,
'Julgue a afirmação sobre Java 16+/21 (versão usada nas listas de Streams): "Ao declarar public record ProdutoDTO(String nome, double preco) {}, o Java gera automaticamente atributos private final, construtor canônico, métodos de leitura (nome(), preco()), equals(), hashCode() e toString()."',
NULL, NULL,
'Verdadeiro',
'Verdadeiro! O record foi criado justamente para eliminar código repetitivo de classes portadoras de dados imutáveis (DTOs/entidades simples).',
'Observe um detalhe de sintaxe do record: os getters não têm prefixo "get", chamam-se diretamente nome() e preco().');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(129, 'Verdadeiro', 1, NULL),
(129, 'Falso', 0, 'Todas essas características são geradas automaticamente pelo compilador para um record em Java.');

-- ============================================================================
-- TÓPICO 3: RELACIONAMENTOS E UML (Questões 130 a 134)
-- ============================================================================

-- Q130
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(130, 3, 'UML para Codigo', 'Dificil', 0,
'Baseado na Atividade 11 (#4 - Supermercado) e Atividade 12 (#9 - Vendas), observe o diagrama UML abaixo com associação e composição. O que o diagrama determina sobre Pedido e ItemPedido?',
NULL,
'classDiagram
    class Cliente {
        -nome : String
    }
    class Produto {
        -nome : String
        -preco : double
        +getPreco() double
    }
    class ItemPedido {
        -produto : Produto
        -quantidade : int
        +getSubtotal() double
    }
    class Pedido {
        -cliente : Cliente
        -itens : List~ItemPedido~
        +calcularTotal() double
    }
    Pedido "0..*" --> "1" Cliente : comprador
    Pedido "1" *-- "1..*" ItemPedido : contem
    ItemPedido "0..*" --> "1" Produto : refere',
'Pedido conhece 1 Cliente (que existe independente do Pedido) e é composto por 1 ou mais ItemPedido (cada ItemPedido aponta para 1 Produto e calcula seu subtotal).',
'Leitura impecável do UML! A composição (*--) entre Pedido e ItemPedido mostra que os itens pertencem ao ciclo de vida do Pedido, enquanto Cliente e Produto existem independentemente no cadastro do supermercado.',
'Note como a classe intermediária ItemPedido resolve o relacionamento N:N entre Pedido e Produto guardando a quantidade comprada naquele pedido!');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(130, 'Pedido conhece 1 Cliente (que existe independente do Pedido) e é composto por 1 ou mais ItemPedido (cada ItemPedido aponta para 1 Produto e calcula seu subtotal).', 1, NULL),
(130, 'ItemPedido herda de Pedido e Produto herda de Cliente.', 0, 'Não existe nenhuma seta de herança (<|--) nesse diagrama; todas as relações são associações e composição.'),
(130, 'Um Pedido pode existir com zero itens, pois a multiplicidade em ItemPedido é 1..*.', 0, '1..* significa NO MÍNIMO 1 item, não zero.'),
(130, 'Se o Pedido for excluído, todos os objetos Produto do supermercado também devem ser destruídos.', 0, 'A composição (*--) liga Pedido a ItemPedido, não a Produto (que tem associação simples -->).');

-- Q131
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(131, 3, 'Multipla Escolha', 'Facil', 0,
'Na Atividade 12 (#8 - Jogo do mapa 32x32 com flor mágica), por que modelamos a classe Mundo contendo o tabuleiro e a posição da Flor, em vez de deixar uma matriz solta dentro do método main?',
NULL, NULL,
'Para encapsular o estado do mundo (mapa e flor) e suas regras de busca dentro de objetos coesos, deixando o main apenas para interação com o jogador.',
'Correto! Na POO, o main atua apenas como ponto de entrada/interface com o usuário, enquanto o estado (mapa 32x32, flor) e o comportamento (tentarPosicao(x, y)) ficam encapsulados na classe de domínio Mundo.',
'Esse é o objetivo da aula 09 ("Natural e Manutenível"): modelar o problema com classes que representam os conceitos do mundo real do domínio.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(131, 'Para encapsular o estado do mundo (mapa e flor) e suas regras de busca dentro de objetos coesos, deixando o main apenas para interação com o jogador.', 1, NULL),
(131, 'Porque Java proíbe declarar matrizes bidimensionais dentro do método main.', 0, 'Java permite declarar matrizes no main normalmente, mas não é uma boa organização orientada a objetos.'),
(131, 'Porque a classe Mundo herda automaticamente da classe Flor.', 0, 'Mundo TEM uma Flor (composição/associação), não É uma Flor (herança).'),
(131, 'Porque o método main não aceita laços for.', 0, 'main aceita qualquer estrutura de repetição.');

-- Q132
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(132, 3, 'Pegadinha', 'Medio', 1,
'PEGADINHA DO VETOR DE OBJETOS PARCIALMENTE PREENCHIDO: Na Atividade 11 (#6 e #9), o vetor tem tamanho fixo (new Carro[5]), mas só inserimos 2 carros. O que acontece ao rodar o laço for-each abaixo?',
'class Carro {
    String placa;
    Carro(String p) { this.placa = p; }
}
public class Garagem {
    public static void main(String[] args) {
        Carro[] vagas = new Carro[5];
        vagas[0] = new Carro("ABC-1234");
        vagas[1] = new Carro("XYZ-9876");
        for (Carro c : vagas) {
            System.out.println(c.placa);
        }
    }
}', NULL,
'Imprime ABC-1234, XYZ-9876 e depois lança NullPointerException na posição 2.',
'Acertou! Criar new Carro[5] aloca apenas 5 espaços de referência inicializados como null — ele NÃO cria 5 carros! Ao chegar em vagas[2] (que vale null), acessar c.placa lança NullPointerException!',
'Lembre do slide 10 (LivroDePresenca.imprimirChamada): quando percorre um array de objetos com posições vazias, SEMPRE faça if (c != null) antes de usar o objeto!');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(132, 'Imprime ABC-1234, XYZ-9876 e para automaticamente sem erro.', 0, 'O for-each percorre TODAS as 5 posições do array, inclusive as posições 2, 3 e 4 que valem null.'),
(132, 'Imprime ABC-1234, XYZ-9876 e depois lança NullPointerException na posição 2.', 1, NULL),
(132, 'Imprime null nas 3 últimas linhas.', 0, 'System.out.println(c) imprimiria null, mas c.placa tenta acessar um campo de um objeto null, lançando NullPointerException.'),
(132, 'Erro de compilação: faltou preencher todas as 5 posições.', 0, 'Arrays não exigem preenchimento total para compilar.');

-- Q133
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(133, 3, 'Multipla Escolha', 'Medio', 0,
'Analise o enum Operacao abaixo onde cada constante implementa o método abstrato executar. Qual será a saída?',
'enum Operacao {
    SOMA {
        @Override double executar(double a, double b) { return a + b; }
    },
    SUB {
        @Override double executar(double a, double b) { return a - b; }
    };

    abstract double executar(double a, double b);

    public static void main(String[] args) {
        System.out.println(Operacao.SOMA.executar(8, 2));
    }
}', NULL,
'10.0',
'Correto! Em Java, um enum pode declarar métodos abstratos e cada constante do enum fornece sua própria implementação polimórfica (eliminando switch/if para comportamento por constante!).',
'Enums em Java são classes completas e poderosas — cada constante pode até sobrescrever métodos próprios.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(133, '10.0', 1, NULL),
(133, 'Erro de compilação: enum não pode ter método abstract.', 0, 'Pode sim, desde que todas as constantes do enum implementem esse método abstrato.'),
(133, '6.0', 0, 'A chamada no main foi em Operacao.SOMA (8 + 2 = 10.0), não em SUB.'),
(133, '10', 0, 'Como o retorno do método é double, println imprime 10.0.');

-- Q134
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(134, 3, 'V/F', 'Medio', 0,
'Julgue a afirmação sobre convenções visuais em Diagramas de Classes UML: "Na notação UML padrão, um nome de classe ou método em itálico (ou com <<abstract>>) indica elemento abstrato, enquanto um atributo ou método sublinhado indica membro static (de classe)."',
NULL, NULL,
'Verdadeiro',
'Verdadeiro! Itálico = abstract (sem implementação direta / não instanciável); Sublinhado = static (pertence à classe, não à instância).',
'Sempre que vir um método sublinhado em um diagrama de prova (ex.: +calcularArea(r : double) : double), lembre-se: na hora de codar em Java, coloque static!');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(134, 'Verdadeiro', 1, NULL),
(134, 'Falso', 0, 'Essas são exatamente as convenções oficiais da especificação UML.');

-- ============================================================================
-- TÓPICO 4: HERANÇA (Questões 135 a 139)
-- ============================================================================

-- Q135
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(135, 4, 'Multipla Escolha', 'Facil', 0,
'Na Atividade 14 (#4 - prodPlan), Parte(int codigo, String nome, float valor) é a superclasse de Motor, que acrescenta potencia, corrente e rpm. Qual é a implementação correta do construtor de Motor?',
NULL, NULL,
'public Motor(int cod, String nome, float valor, float pot, float corr, int rpm) { super(cod, nome, valor); this.potencia = pot; this.corrente = corr; this.rpm = rpm; }',
'Correto! Conforme pedido na especificação da atividade, Motor recebe primeiro os parâmetros da superclasse Parte (repassando-os via super(cod, nome, valor) na 1ª linha) e depois inicializa os seus próprios atributos.',
'Nunca tente atribuir super.codigo = cod sem chamar super(cod, nome, valor) quando a superclasse não tem construtor vazio!');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(135, 'public Motor(int cod, String nome, float valor, float pot, float corr, int rpm) { super(cod, nome, valor); this.potencia = pot; this.corrente = corr; this.rpm = rpm; }', 1, NULL),
(135, 'public Motor(float pot, float corr, int rpm) { this.potencia = pot; this.corrente = corr; this.rpm = rpm; }', 0, 'Faltou receber e repassar os 3 parâmetros exigidos pelo construtor de Parte via super(...).'),
(135, 'public Motor(int cod, String nome, float valor, float pot, float corr, int rpm) { this.potencia = pot; super(cod, nome, valor); }', 0, 'super(...) precisa ser obrigatoriamente a PRIMEIRA linha do construtor.'),
(135, 'public Motor(...) { Parte(cod, nome, valor); }', 0, 'Em Java não se chama o construtor do pai pelo nome Parte(...), e sim com a palavra-chave super(...).');

-- Q136
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(136, 4, 'Pegadinha', 'Dificil', 1,
'PEGADINHA DO PROTECTED ENTRE PACOTES DIFERENTES: Base está no pacote A com protected int x = 10;. Sub está no pacote B e herda de Base. Analise as duas linhas dentro de um método de Sub. Qual NÃO compila?',
'package a;
public class Base {
    protected int x = 10;
}

package b;
import a.Base;
public class Sub extends Base {
    public void testar() {
        System.out.println(this.x); // Linha 1
        Base b = new Base();
        System.out.println(b.x);    // Linha 2
    }
}', NULL,
'A Linha 1 compila, mas a Linha 2 dá erro de compilação porque uma subclasse em outro pacote só acessa protected via sua própria herança (this / Sub), não através de uma instância direta do pai (Base).',
'Pegadinha sutil de certificação e provas avançadas! Fora do pacote da superclasse, a subclasse Sub só enxerga o campo protected herdado quando acessado por meio de uma referência do tipo Sub (ou this), jamais através de uma referência genérica Base!',
'Lembre-se: no mesmo pacote funciona tudo; em pacotes diferentes, protected só libera acesso à parte herdada na própria subclasse (this.x ou subRef.x).');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(136, 'Ambas compilam porque Sub herda de Base.', 0, 'Em pacotes diferentes, Sub não pode acessar b.x através de uma referência direta do tipo Base.'),
(136, 'A Linha 1 compila, mas a Linha 2 dá erro de compilação porque uma subclasse em outro pacote só acessa protected via sua própria herança (this / Sub), não através de uma instância direta do pai (Base).', 1, NULL),
(136, 'Nenhuma compila porque protected só funciona dentro do mesmo pacote.', 0, 'protected funciona entre pacotes diferentes justamente pela relação de herança (como na Linha 1).'),
(136, 'Apenas a Linha 1 falha porque falta super.x.', 0, 'this.x acessa o campo herdado de Base normalmente.');

-- Q137
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(137, 4, 'Multipla Escolha', 'Dificil', 0,
'No Java 17/21, para que serve declarar uma classe como sealed (selada), como em public sealed class Forma permits Circulo, Quadrado {}?',
NULL, NULL,
'Controlar explicitamente quais classes têm permissão para estender Forma, impedindo herança não autorizada.',
'Correto! Classes sealed ficam no meio-termo entre classes abertas (qualquer um pode dar extends) e classes final (ninguém pode dar extends). Apenas as classes listadas em permits podem herdar dela (devendo ser final, sealed ou non-sealed).',
'Recurso moderno do Java 17+: sealed + permits restringe a hierarquia de herança para um conjunto fechado e conhecido de subclasses.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(137, 'Controlar explicitamente quais classes têm permissão para estender Forma, impedindo herança não autorizada.', 1, NULL),
(137, 'Permitir que Forma herde de múltiplas classes ao mesmo tempo.', 0, 'Java continua com herança simples de classes; permits lista quem pode SER FILHA de Forma, não seus pais.'),
(137, 'Substituir a palavra abstract, tornando possível dar new Forma().', 0, 'sealed não substitui abstract; inclusive uma classe pode ser abstract sealed ao mesmo tempo.'),
(137, 'Tornar todos os atributos da classe imutáveis.', 0, 'Quem garante imutabilidade de campos é final ou record, não sealed.');

-- Q138
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(138, 4, 'Multipla Escolha', 'Modo Prova', 0,
'Qual afirmação descreve corretamente o papel de Object.equals() e Object.toString() em uma hierarquia de classes Java?',
NULL, NULL,
'Ambas as assinaturas nascem em java.lang.Object e podem ser sobrescritas (@Override) em qualquer classe para comparar conteúdo e formatar texto legível.',
'Correto! Como toda classe herda direta ou indiretamente de Object, todas possuem toString(), equals(Object), hashCode() e getClass(). Sobrescrevê-las personaliza o comportamento para o domínio do problema.',
'Cuidado ao sobrescrever equals: o parâmetro DEVE ser Object (não a subclasse), mantendo exatamente a assinatura herdada de java.lang.Object.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(138, 'Ambas as assinaturas nascem em java.lang.Object e podem ser sobrescritas (@Override) em qualquer classe para comparar conteúdo e formatar texto legível.', 1, NULL),
(138, 'São métodos static da classe System.', 0, 'São métodos de instância definidos na classe raiz java.lang.Object.'),
(138, 'Só existem nas classes que escrevem explicitamente extends Object.', 0, 'Quando não escrevemos extends, o compilador insere extends Object automaticamente.'),
(138, 'São marcados como final em Object e não podem ser sobrescritos.', 0, 'getClass(), wait() e notify() são final em Object, mas toString(), equals() e hashCode() existem justamente para serem sobrescritos.');

-- Q139
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(139, 4, 'V/F', 'Facil', 0,
'Julgue a afirmação: "Assim como ocorre com this, a palavra reservada super não pode ser utilizada dentro de métodos declarados como static (como o método main)."',
NULL, NULL,
'Verdadeiro',
'Verdadeiro! Tanto this quanto super referem-se à instância atual do objeto em execução. Como métodos static não pertencem a nenhuma instância, usar this ou super dentro deles causa erro de compilação.',
'Dentro de métodos static (como main), só é possível acessar membros static diretamente ou criar um objeto com new para usar seus métodos.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(139, 'Verdadeiro', 1, NULL),
(139, 'Falso', 0, 'Métodos static não têm referência de objeto (sem this e sem super).');

-- ============================================================================
-- TÓPICO 5: CLASSES ABSTRATAS E INTERFACES (Questões 140 a 143)
-- ============================================================================

-- Q140
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(140, 5, 'UML para Codigo', 'Modo Prova', 0,
'Baseado na Atividade 14 (#2 - FormaGeometrica), analise o diagrama UML abaixo combinando herança de classe abstrata e implementação de interface. Qual implementação de Circulo está 100% correta?',
NULL,
'classDiagram
    class Desenhavel {
        <<interface>>
        +desenhar() void
    }
    class FormaGeometrica {
        <<abstract>>
        #cor : String
        +FormaGeometrica(cor : String)
        +calcularArea() double*
    }
    class Circulo {
        -raio : double
        +Circulo(cor : String, raio : double)
        +calcularArea() double
        +desenhar() void
    }
    FormaGeometrica <|-- Circulo
    Desenhavel <|.. Circulo',
'public class Circulo extends FormaGeometrica implements Desenhavel { private double raio; public Circulo(String cor, double raio) { super(cor); this.raio = raio; } @Override public double calcularArea() { return Math.PI * raio * raio; } @Override public void desenhar() { ... } }',
'Excelente! Essa questão reúne 4 regras de uma vez: ordem extends antes de implements, construtor chamando super(cor), implementação obrigatória do método abstrato calcularArea() e implementação obrigatória como public do método desenhar() da interface!',
'Checklist de classe concreta com herança + interface: 1) extends antes de implements; 2) super(...) para o pai; 3) implementar todos os métodos abstratos da classe pai e da(s) interface(s) como public.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(140, 'public class Circulo extends FormaGeometrica implements Desenhavel { private double raio; public Circulo(String cor, double raio) { super(cor); this.raio = raio; } @Override public double calcularArea() { return Math.PI * raio * raio; } @Override public void desenhar() { ... } }', 1, NULL),
(140, 'public class Circulo implements Desenhavel extends FormaGeometrica { ... }', 0, 'A ordem das palavras-chave está invertida: extends deve vir sempre antes de implements.'),
(140, 'public class Circulo extends FormaGeometrica, Desenhavel { ... }', 0, 'Para a interface Desenhavel usa-se implements, não extends.'),
(140, 'public class Circulo extends FormaGeometrica implements Desenhavel { private double raio; public Circulo(String cor, double raio) { this.cor = cor; this.raio = raio; } }', 0, 'Faltou chamar super(cor) na 1ª linha do construtor (pois FormaGeometrica não tem construtor vazio) e faltou implementar calcularArea() e desenhar().');

-- Q141
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(141, 5, 'Multipla Escolha', 'Medio', 0,
'Desde o Java 9, uma interface pode conter métodos private. Qual é a utilidade prática de um método private dentro de uma interface?',
NULL, NULL,
'Permitir que dois ou mais métodos default (ou static) dentro da própria interface compartilhem código auxiliar sem expô-lo às classes implementadoras.',
'Correto! Quando interfaces ganharam métodos default no Java 8, às vezes havia lógica repetida entre dois métodos default. No Java 9 surgiram métodos private em interfaces justamente para evitar duplicação interna sem vazar o helper na API pública.',
'Métodos private em interfaces servem exclusivamente de apoio interno para os métodos default/static daquela mesma interface.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(141, 'Permitir que dois ou mais métodos default (ou static) dentro da própria interface compartilhem código auxiliar sem expô-lo às classes implementadoras.', 1, NULL),
(141, 'Obrigar as classes implementadoras a sobrescreverem esse método privado.', 0, 'Métodos private não são visíveis nem herdados por quem implementa a interface.'),
(141, 'Transformar a interface em uma classe concreta instanciável.', 0, 'Interfaces continuam não podendo ser instanciadas diretamente com new.'),
(141, 'Substituir o construtor da interface.', 0, 'Interfaces continuam sem construtores.');

-- Q142
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(142, 5, 'Pegadinha', 'Dificil', 1,
'PEGADINHA DA CONSTANTE AMBÍGUA EM INTERFACES: Duas interfaces declaram a constante TAXA. A classe Servico implementa ambas e tenta imprimir TAXA diretamente. O que acontece?',
'interface A { int TAXA = 5; }
interface B { int TAXA = 10; }

public class Servico implements A, B {
    public static void main(String[] args) {
        System.out.println(TAXA);
    }
}', NULL,
'Erro de compilação: a referência a TAXA é ambígua (existe em A e em B), exigindo qualificar como A.TAXA ou B.TAXA.',
'Boa! Como constantes em interfaces são public static final, herdar duas constantes com o mesmo nome causa ambiguidade se você tentar acessá-la sem o nome da interface (A.TAXA ou B.TAXA).',
'Sempre acesse constantes de interfaces prefixando o nome da interface: A.TAXA — fica mais legível e evita qualquer ambiguidade!');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(142, 'Imprime 10 porque B foi listada por último.', 0, 'Nenhuma interface sobrescreve a constante da outra; o compilador acusa ambiguidade.'),
(142, 'Erro de compilação: a referência a TAXA é ambígua (existe em A e em B), exigindo qualificar como A.TAXA ou B.TAXA.', 1, NULL),
(142, 'Imprime 15 (soma automática).', 0, 'Constantes não são somadas.'),
(142, 'Erro de compilação porque interfaces não podem declarar int TAXA = 5;.', 0, 'Interfaces podem declarar constantes normalmente (que viram public static final).');

-- Q143
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(143, 5, 'V/F', 'Facil', 0,
'Julgue a afirmação: "Se uma classe abstrata implementa uma interface (ex.: abstract class PagamentoBase implements Pagavel), ela não é obrigada a implementar todos os métodos da interface — a obrigação recairá sobre as primeiras subclasses concretas que herdarem dela."',
NULL, NULL,
'Verdadeiro',
'Verdadeiro! Por ser abstract, a classe PagamentoBase pode implementar parte dos métodos da interface (ex.: o que for comum a todos os pagamentos) e deixar os restantes para suas subclasses concretas (Boleto, Pix).',
'Somente classes CONCRETAS (não abstratas) são obrigadas a ter 100% dos métodos herdados/contratados implementados.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(143, 'Verdadeiro', 1, NULL),
(143, 'Falso', 0, 'Classes abstratas podem implementar parcialmente uma interface e delegar o restante às subclasses concretas.');

-- ============================================================================
-- TÓPICO 6: POLIMORFISMO E VINCULAÇÃO DINÂMICA (Questões 144 a 147)
-- ============================================================================

-- Q144
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(144, 6, 'Multipla Escolha', 'Medio', 0,
'No Java 16+, foi introduzido o Pattern Matching para instanceof. Qual trecho mostra o uso válido que testa o tipo e já declara a variável convertida automaticamente?',
NULL, NULL,
'if (parte instanceof Motor m) { System.out.println(m.getRpm()); }',
'Correto! Se parte for uma instância de Motor, a variável m já nasce convertida para o tipo Motor dentro do escopo do if, eliminando a linha redundante Motor m = (Motor) parte;!',
'Esse recurso deixa o código de polimorfismo + downcasting muito mais limpo e seguro.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(144, 'if (parte instanceof Motor m) { System.out.println(m.getRpm()); }', 1, NULL),
(144, 'if (Motor m instanceof parte) { System.out.println(m.getRpm()); }', 0, 'A ordem está invertida: o objeto vem sempre à esquerda de instanceof e o tipo à direita.'),
(144, 'if (parte == Motor m) { System.out.println(m.getRpm()); }', 0, 'Não se usa == para verificar tipo de classe em Java.'),
(144, 'if (parte instanceof Motor) { System.out.println(parte.getRpm()); }', 0, 'Sem dar um nome à variável de padrão (m) ou fazer cast, parte continua com tipo estático Parte e não enxerga getRpm().');

-- Q145
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(145, 6, 'Pegadinha', 'Dificil', 1,
'PEGADINHA SOBRECARGA VS POLIMORFISMO: Observe os dois métodos sobrecarregados atender(...) na classe Clinica. Qual será a saída impressa no console?',
'class Animal {}
class Cachorro extends Animal {}

public class Clinica {
    static void atender(Animal a) { System.out.print("Animal "); }
    static void atender(Cachorro c) { System.out.print("Cachorro "); }

    public static void main(String[] args) {
        Animal pet = new Cachorro();
        atender(pet);
    }
}', NULL,
'Animal ',
'Pegadinha clássica de nível avançado! Escolha entre métodos SOBRECARREGADOS (atender(Animal) vs atender(Cachorro)) é feita em TEMPO DE COMPILAÇÃO olhando o tipo declarado da variável (Animal pet), e NÃO o objeto em memória (new Cachorro()). Só haveria vinculação dinâmica se atender() fosse um método sobrescrito DENTRO de Animal/Cachorro!',
'Diferença fundamental de prova: Sobrescrita (@Override) -> decidida em EXECUÇÃO pelo objeto (new ...). Sobrecarga (overload) -> decidida na COMPILAÇÃO pelo tipo da variável!');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(145, 'Cachorro ', 0, 'Aqui não há sobrescrita (@Override), e sim SOBRECARGA de métodos estáticos! A sobrecarga sempre olha o tipo estático da variável pet (Animal).'),
(145, 'Animal ', 1, NULL),
(145, 'Animal Cachorro ', 0, 'Apenas um dos dois métodos sobrecarregados é chamado.'),
(145, 'Erro de compilação: chamada ambígua.', 0, 'Não há ambiguidade porque o tipo declarado de pet é exatamente Animal.');

-- Q146
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(146, 6, 'Multipla Escolha', 'Facil', 0,
'Por que devemos sempre usar a anotação @Override ao sobrescrever um método da superclasse (como toString(), equals() ou calcularSalario())?',
NULL, NULL,
'Para que o compilador verifique se existe realmente um método com aquela assinatura exata na superclasse/interface, evitando erros silenciosos de digitação ou sobrecarga acidental.',
'Correto! Por exemplo, se você digitar tostring() com "s" minúsculo ou equals(Produto p) em vez de equals(Object o), @Override faz o compilador apontar o erro imediatamente em vez de criar um método novo que nunca será chamado pelo polimorfismo.',
'Use @Override como um cinto de segurança contra bugs silenciosos de assinatura!');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(146, 'Para que o compilador verifique se existe realmente um método com aquela assinatura exata na superclasse/interface, evitando erros silenciosos de digitação ou sobrecarga acidental.', 1, NULL),
(146, 'Porque sem @Override o código Java nunca compila.', 0, '@Override é opcional para compilar, mas altamente recomendado como verificação de segurança.'),
(146, 'Para transformar o método da superclasse em abstract automaticamente.', 0, '@Override não modifica a superclasse.'),
(146, 'Para impedir que o método seja chamado por objetos da subclasse.', 0, '@Override indica exatamente a substituição do comportamento para os objetos da subclasse.');

-- Q147
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(147, 6, 'V/F', 'Modo Prova', 0,
'Julgue a afirmação sobre Vinculação Dinâmica (Dynamic Binding): "Na vinculação estática (early binding), a decisão de qual código chamar acontece em tempo de compilação (ex.: métodos static, private ou sobrecargas); já na vinculação dinâmica (late binding), a decisão ocorre em tempo de execução com base na classe real do objeto instanciado."',
NULL, NULL,
'Verdadeiro',
'Verdadeiro! Essa distinção define exatamente o mecanismo interno do polimorfismo em Java: métodos de instância não-privados e não-finais usam despacho dinâmico (tabela de métodos virtuais) em tempo de execução.',
'Vinculação estática = compilação (static, private, final, sobrecarga). Vinculação dinâmica = execução (@Override polimórfico).');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(147, 'Verdadeiro', 1, NULL),
(147, 'Falso', 0, 'A definição de vinculação estática vs vinculação dinâmica está inteiramente correta.');

-- ============================================================================
-- TÓPICO 7: GENERICS E COLLECTIONS (Questões 148 a 152)
-- ============================================================================

-- Q148
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(148, 7, 'Multipla Escolha', 'Medio', 0,
'Considere o método abaixo usando wildcard delimitado superior (? extends Number). Por que a linha lista.add(10); NÃO compila?',
'import java.util.*;

public class WildcardTeste {
    static void processar(List<? extends Number> lista) {
        Number n = lista.get(0); // Funciona
        lista.add(10);           // Erro de compilação!
    }
}', NULL,
'Porque lista pode ser na verdade uma List<Double> ou List<Float>; adicionar um Integer (10) quebraria a segurança de tipos da lista original.',
'Correto! Em List<? extends Number>, você sabe que tudo que SAI de lá é pelo menos um Number (leitura segura!), mas o compilador não sabe qual subtipo específico de Number a lista aceita na entrada, bloqueando .add(...) (exceto null).',
'Lembre do acrônimo PECS (Producer Extends, Consumer Super): se você só LÊ/consome itens da lista -> ? extends T. Se você INSERIR itens na lista -> ? super T.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(148, 'Porque lista pode ser na verdade uma List<Double> ou List<Float>; adicionar um Integer (10) quebraria a segurança de tipos da lista original.', 1, NULL),
(148, 'Porque Integer não herda de Number.', 0, 'Integer, Double, Float e Long herdam todos de java.lang.Number.'),
(148, 'Porque wildcards ? só funcionam com String.', 0, 'Wildcards funcionam com qualquer classe ou interface.'),
(148, 'Porque List<? extends Number> também proíbe chamar lista.get(0).', 0, 'A leitura lista.get(0) retornando Number funciona perfeitamente!');

-- Q149
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(149, 7, 'Pegadinha', 'Modo Prova', 1,
'PEGADINHA DO OBJETO MUTADO NO HASHSET: O objeto Produto foi inserido em um HashSet usando seu campo codigo no hashCode() e equals(). Depois, o campo codigo foi alterado! O que imprime set.contains(p)?',
'import java.util.*;

class Prod {
    int codigo;
    Prod(int c) { this.codigo = c; }
    @Override public int hashCode() { return Objects.hash(codigo); }
    @Override public boolean equals(Object o) {
        return o instanceof Prod p && this.codigo == p.codigo;
    }
}

public class TesteHash {
    public static void main(String[] args) {
        Set<Prod> set = new HashSet<>();
        Prod p = new Prod(10);
        set.add(p);
        p.codigo = 99;
        System.out.println(set.contains(p));
    }
}', NULL,
'false',
'Pegadinha de mestre! Quando p entrou no HashSet, foi guardado no balde referente ao hashCode de 10. Ao mudar p.codigo = 99, o hashCode() de p mudou! Agora set.contains(p) procura no balde do 99 — mas o objeto ficou preso no balde do 10, retornando false!',
'Regra vital para HashSet e chaves de HashMap: os campos usados em equals() e hashCode() devem ser IMUTÁVEIS (final) enquanto o objeto estiver na coleção!');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(149, 'true', 0, 'Embora seja a mesma referência p, o HashSet calcula o novo hashCode(99) e procura no balde errado da tabela hash!'),
(149, 'false', 1, NULL),
(149, 'Lança ConcurrentModificationException.', 0, 'Alterar um campo interno do objeto não dispara ConcurrentModificationException; o objeto apenas fica "perdido" no balde antigo.'),
(149, 'Erro de compilação: objeto em HashSet não pode ter atributo mutável.', 0, 'O compilador não impede isso — justamente por isso é um bug tão perigoso em Java.');

-- Q150
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(150, 7, 'Multipla Escolha', 'Facil', 0,
'Qual coleção da Java Collections Framework é indicada para representar uma fila de atendimento FIFO (First-In, First-Out — o primeiro a entrar é o primeiro a sair) usando métodos como offer() e poll()?',
NULL, NULL,
'Queue (implementada por LinkedList ou ArrayDeque)',
'Correto! Queue<T> modela filas FIFO: offer() adiciona no fim da fila e poll() retira do início (ou retorna null se estiver vazia). ArrayDeque e LinkedList são implementações comuns.',
'Resumo das 4 famílias de Collections: List (sequência com índice, aceita repetidos), Set (conjunto sem repetidos), Queue/Deque (fila FIFO / pilha LIFO) e Map (pares chave -> valor).');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(150, 'Queue (implementada por LinkedList ou ArrayDeque)', 1, NULL),
(150, 'HashSet', 0, 'HashSet não preserva ordem de chegada e não possui poll().'),
(150, 'HashMap', 0, 'HashMap armazena pares chave-valor sem ordem garantida de chegada.'),
(150, 'TreeSet', 0, 'TreeSet ordena os elementos pelo valor (Comparable), não pela ordem de chegada na fila.');

-- Q151
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(151, 7, 'Multipla Escolha', 'Dificil', 0,
'Analise a assinatura do método genérico abaixo: public static <T extends Comparable<T>> T maior(T a, T b). Qual é a função de <T extends Comparable<T>> antes do retorno T?',
NULL, NULL,
'Declarar o parâmetro de tipo genérico T do método e restringi-lo a tipos que implementem Comparable<T> para poder chamar a.compareTo(b) dentro do método.',
'Perfeito! Em métodos genéricos, o <T ...> vem antes do tipo de retorno. Usar "extends Comparable<T>" (note que em Generics usa-se extends até para interfaces!) garante ao compilador que T possui o método compareTo().',
'Pegadinha de sintaxe em Generics: mesmo quando o limite é uma interface (como Comparable), sempre escrevemos <T extends Comparable<T>>, nunca implements!');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(151, 'Declarar o parâmetro de tipo genérico T do método e restringi-lo a tipos que implementem Comparable<T> para poder chamar a.compareTo(b) dentro do método.', 1, NULL),
(151, 'Indicar que o método retorna uma List de elementos T.', 0, 'O tipo de retorno do método é apenas T (um único elemento), não List<T>.'),
(151, 'Erro de sintaxe: interfaces em Generics devem usar implements em vez de extends.', 0, 'Em bounded type parameters de Generics, Java usa sempre a palavra extends, tanto para classes quanto para interfaces.'),
(151, 'Impedir que String ou Integer sejam passados para o método.', 0, 'Tanto String quanto Integer implementam Comparable, logo ambos são aceitos!');

-- Q152
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(152, 7, 'V/F', 'Medio', 0,
'Julgue a afirmação: "Collections.unmodifiableList(listaOriginal) cria apenas uma visão não-modificável sobre listaOriginal; se alguém adicionar um item diretamente em listaOriginal, a visão refletirá a mudança. Já List.copyOf(listaOriginal) cria uma cópia imutável totalmente independente."',
NULL, NULL,
'Verdadeiro',
'Verdadeiro! unmodifiableList(orig) funciona como uma "vitrine de vidro" sobre a lista original: quem segura a vitrine não muda, mas quem segura orig ainda consegue mudar. List.copyOf(orig) (Java 10+) copia os elementos para uma nova coleção imutável.',
'Se quiser imutabilidade real e isolada contra alterações na lista original, prefira List.copyOf(listaOriginal).');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(152, 'Verdadeiro', 1, NULL),
(152, 'Falso', 0, 'Essa distinção entre visão não-modificável (unmodifiableList) e cópia imutável (List.copyOf) é exata.');

-- ============================================================================
-- TÓPICO 8: TRATAMENTO DE EXCEÇÕES (Questões 153 a 156)
-- ============================================================================

-- Q153
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(153, 8, 'Multipla Escolha', 'Facil', 0,
'Na hierarquia de Throwable em Java, por que erros como StackOverflowError e OutOfMemoryError herdam de Error e não de Exception?',
NULL, NULL,
'Porque representam falhas graves da Máquina Virtual Java (JVM) das quais a aplicação normalmente não consegue se recuperar de forma segura com try/catch.',
'Correto! Throwable se divide em Error (problemas críticos da JVM/recursos) e Exception (condições excepcionais da aplicação que podem e devem ser tratadas ou previstas).',
'Regra de boas práticas: nunca capture Throwable nem Error no código de aplicação comum.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(153, 'Porque representam falhas graves da Máquina Virtual Java (JVM) das quais a aplicação normalmente não consegue se recuperar de forma segura com try/catch.', 1, NULL),
(153, 'Porque Error é uma exceção Checked que exige throws no método main.', 0, 'Subclasses de Error são Unchecked (não exigem throws nem try/catch).'),
(153, 'Porque Error só acontece em erros de sintaxe na compilação.', 0, 'Erros de sintaxe impedem até gerar o programa; Error ocorre em tempo de execução na JVM.'),
(153, 'Porque Error não herda de Throwable.', 0, 'Tanto Error quanto Exception herdam diretamente de java.lang.Throwable.');

-- Q154
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(154, 8, 'Pegadinha', 'Medio', 1,
'PEGADINHA DO FINALLY COM SYSTEM.EXIT: Analise o trecho abaixo. O texto "Bloco finally" será impresso no console?',
'public class TesteExit {
    public static void main(String[] args) {
        try {
            System.out.println("Iniciando");
            System.exit(0);
        } finally {
            System.out.println("Bloco finally");
        }
    }
}', NULL,
'Não: imprime apenas "Iniciando", pois System.exit(0) encerra imediatamente o processo da JVM antes de chegar ao finally.',
'Acertou! Apesar de ensinarmos que "finally sempre executa", há duas exceções famosas: quando ocorre System.exit(...) encerrando a JVM ou quando falta energia/processo é morto pelo sistema operacional.',
'System.exit(0) desliga a JVM na hora — nada depois dele (nem o finally) roda.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(154, 'Sim, imprime "Iniciando" e depois "Bloco finally", pois finally sempre executa.', 0, 'System.exit(0) encerra o processo da JVM imediatamente, sendo o caso clássico em que o finally NÃO executa.'),
(154, 'Não: imprime apenas "Iniciando", pois System.exit(0) encerra imediatamente o processo da JVM antes de chegar ao finally.', 1, NULL),
(154, 'Erro de compilação: System.exit(0) não pode ficar dentro de try.', 0, 'Compila normalmente.'),
(154, 'Lança InterruptedException no finally.', 0, 'System.exit(0) apenas finaliza o programa com código de status 0.');

-- Q155
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(155, 8, 'Multipla Escolha', 'Medio', 0,
'Em um menu de console (como nos exercícios da Atividade 10 e 12), o usuário digitou "abc" quando o programa chamou Integer.parseInt(entrada). Qual exceção ocorre e qual é sua categoria?',
NULL, NULL,
'NumberFormatException, que é Unchecked (herda de IllegalArgumentException -> RuntimeException).',
'Correto! Integer.parseInt("abc") lança NumberFormatException. Mesmo sendo Unchecked, vale envolvê-la em um try/catch para pedir que o usuário digite um número válido em vez de quebrar o menu!',
'Exceções Unchecked também podem (e muitas vezes devem) ser tratadas com try/catch quando vêm de entrada externa do usuário, como parseInt() ou leitura com Scanner.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(155, 'NumberFormatException, que é Unchecked (herda de IllegalArgumentException -> RuntimeException).', 1, NULL),
(155, 'IOException, que é Checked.', 0, 'IOException é para leitura/gravação de arquivos ou fluxos de E/S, não para conversão de String em int.'),
(155, 'ClassCastException, que é Checked.', 0, 'ClassCastException é Unchecked e ocorre em casts inválidos de objetos, não em Integer.parseInt.'),
(155, 'ParseException, obrigando throws no main.', 0, 'Integer.parseInt lança NumberFormatException (Unchecked), não exige throws.');

-- Q156
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(156, 8, 'V/F', 'Dificil', 0,
'Julgue a afirmação sobre boas práticas em Exceções: "Capturar uma exceção e passar a exceção original como causa ao lançar outra (ex.: throw new DadosInvalidosException(\"Falha ao ler\", e);) preserva o histórico completo da pilha de erro via getCause()."',
NULL, NULL,
'Verdadeiro',
'Verdadeiro! Esse padrão chama-se encadeamento de exceções (exception chaining) e evita engolir a causa real do problema durante a depuração.',
'Nunca deixe um bloco catch (Exception e) {} vazio sem registrar ou relançar — isso esconde bugs difíceis de rastrear.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(156, 'Verdadeiro', 1, NULL),
(156, 'Falso', 0, 'Passar a causa original no construtor da nova exceção é justamente a prática recomendada de exception chaining.');

-- ============================================================================
-- TÓPICO 9: LAMBDAS E STREAM API (Questões 157 a 160)
-- ============================================================================

-- Q157
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(157, 9, 'Multipla Escolha', 'Medio', 0,
'No Exercício 2 da Lista 16 (Controle de Estoque), pede-se para "Exibir os produtos ordenados pelo preço, do menor para o maior". Qual chamada ordena corretamente a Stream<Produto>?',
NULL, NULL,
'produtos.stream().sorted(Comparator.comparingDouble(Produto::getPreco)).forEach(System.out::println);',
'Correto! Como Produto pode não implementar Comparable (ou queremos ordenar especificamente por preço), passamos um Comparator ao método sorted(...) usando Comparator.comparingDouble(Produto::getPreco). Se quiséssemos do maior para o menor, bastaria adicionar .reversed().',
'Lembre: chamar .sorted() SEM argumento exige que a classe implemente Comparable; com argumento, passamos Comparator.comparing...(...).');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(157, 'produtos.stream().sorted(Comparator.comparingDouble(Produto::getPreco)).forEach(System.out::println);', 1, NULL),
(157, 'produtos.stream().filter(Produto::getPreco).forEach(System.out::println);', 0, 'filter() espera uma condição boolean (Predicate), não um valor numérico de preço, e não ordena os elementos.'),
(157, 'produtos.stream().mapToDouble(Produto::getPreco).sorted().forEach(...);', 0, 'Isso ordenaria e imprimiria apenas os números dos preços, perdendo o nome e a quantidade do Produto!'),
(157, 'produtos.stream().distinct(Produto::getPreco);', 0, 'distinct() não aceita parâmetros nem ordena elementos.');

-- Q158
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(158, 9, 'Multipla Escolha', 'Dificil', 0,
'No Exercício 3 da Lista 16, pede-se: "Encontrar o funcionário com maior salário". Qual pipeline Stream retorna diretamente o objeto Funcionario (ou Optional<Funcionario>) com maior salário?',
NULL, NULL,
'Optional<Funcionario> top = funcionarios.stream().max(Comparator.comparingDouble(Funcionario::getSalario));',
'Excelente! O método terminal max(Comparator) percorre o fluxo comparando os objetos pelo critério informado e devolve o objeto Funcionario vencedor embrulhado em Optional<Funcionario> (caso a lista esteja vazia).',
'Cuidado com um erro comum: usar mapToDouble(getSalario).max() te dá apenas o VALOR do maior salário (ex.: 8000.0), mas perde qual é o objeto Funcionario (Gustavo)! Para manter o objeto, use stream().max(Comparator.comparingDouble(...)).');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(158, 'Optional<Funcionario> top = funcionarios.stream().max(Comparator.comparingDouble(Funcionario::getSalario));', 1, NULL),
(158, 'double top = funcionarios.stream().mapToDouble(Funcionario::getSalario).max().orElse(0);', 0, 'Esse código encontra apenas o número 8000.0 (salário), mas não retorna o objeto Funcionario (nome, departamento, idade).'),
(158, 'Funcionario top = funcionarios.stream().filter(f -> f.getSalario()).findFirst().get();', 0, 'filter exige condição boolean, e findFirst não ordena para pegar o maior.'),
(158, 'List<Funcionario> top = funcionarios.stream().count();', 0, 'count() retorna long com a quantidade de itens.');

-- Q159
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(159, 9, 'Pegadinha', 'Modo Prova', 1,
'PEGADINHA DO COLLECTORS.TOMAP COM CHAVES REPETIDAS: Na Lista 16 (Exercício 4 - Análise de Vendas), Ana fez 3 vendas diferentes. O que acontece ao tentar coletar usando Collectors.toMap(Venda::getVendedor, Venda::getValor) sem função de junção (merge)?',
'Map<String, Double> faturamento = vendas.stream()
    .collect(Collectors.toMap(Venda::getVendedor, Venda::getValor));', NULL,
'Lança IllegalStateException (Duplicate key) em tempo de execução assim que encontra a segunda venda da vendedora Ana.',
'Acertou a pegadinha! Diferente de HashMap.put() (que sobrescreve chaves repetidas silenciosamente), Collectors.toMap(keyMapper, valueMapper) lança IllegalStateException se duas vendas tiverem a mesma chave! Para somar chaves repetidas, use o 3º argumento de merge: Collectors.toMap(Venda::getVendedor, Venda::getValor, Double::sum) ou Collectors.groupingBy(..., summingDouble(...)).',
'Sempre que usar Collectors.toMap() e puder haver chaves repetidas, passe a função de resolução de colisão no 3º parâmetro (ex.: Double::sum)!');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(159, 'Soma automaticamente as vendas da Ana.', 0, 'Collectors.toMap com apenas 2 argumentos NÃO soma colisões; ele exige um 3º argumento (ex.: Double::sum) ou groupingBy.'),
(159, 'Sobrescreve o valor com a última venda da Ana sem dar erro.', 0, 'Embora HashMap.put faça isso, Collectors.toMap(k, v) dispara intencionalmente IllegalStateException em chaves duplicadas.'),
(159, 'Lança IllegalStateException (Duplicate key) em tempo de execução assim que encontra a segunda venda da vendedora Ana.', 1, NULL),
(159, 'Erro de compilação: toMap não aceita method reference.', 0, 'Method references como Venda::getVendedor compilam normalmente; o problema acontece só na execução ao repetir a chave.');

-- Q160
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(160, 9, 'Multipla Escolha', 'Facil', 0,
'Qual expressão abaixo usa Referência de Método (Method Reference ::) de forma equivalente à expressão lambda: lista.forEach(nome -> System.out.println(nome)); ?',
NULL, NULL,
'lista.forEach(System.out::println);',
'Correto! Quando uma expressão lambda apenas pega o argumento recebido e o repassa diretamente para um método existente sem modificações, podemos substituí-la por uma Method Reference usando "::" (System.out::println).',
'Exemplos comuns de :: nas listas: Produto::getNome (equivalente a p -> p.getNome()) e System.out::println (equivalente a x -> System.out.println(x)).');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(160, 'lista.forEach(System.out::println);', 1, NULL),
(160, 'lista.forEach(System.out->println());', 0, 'O operador de method reference em Java é dois-pontos duplo (::), sem parênteses no final.'),
(160, 'lista.forEach(System.out.println());', 0, 'Colocar () invoca println imediatamente em vez de passar a função como referência para forEach.'),
(160, 'lista.forEach(::System.out.println);', 0, 'Os dois-pontos duplos ficam entre o objeto/classe e o nome do método (System.out::println), não antes.');
