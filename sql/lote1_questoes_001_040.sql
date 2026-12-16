-- ============================================================================
-- Lote 1: Tópicos (1 a 9) + Questões 1 a 40
-- Baseado nos slides e listas de POO Java (Prof. Bruno Ferreira / Java 21)
-- ============================================================================

-- TÓPICOS DA PLATAFORMA
INSERT INTO topicos (id, nome, descricao) VALUES
(1, 'Fundamentos (Classes, Objetos, Pacotes, this, static)', 'Diferença entre classe e objeto, instanciação com new, pacotes, referência this e membros estáticos.'),
(2, 'Encapsulamento, Construtores e Sobrecarga', 'Modificadores private/public, getters e setters, construtores, construtor padrão e sobrecarga (overload).'),
(3, 'Relacionamentos e Leitura de Diagramas UML', 'Associação, agregação, composição, auto-associação, enums e leitura de diagramas de classes UML (+, -, #).'),
(4, 'Herança (extends, super, protected, final, Object)', 'Reutilização com extends, chamada super(...), visibilidade protected, final e métodos da classe Object.'),
(5, 'Classes Abstratas e Interfaces (abstract, implements)', 'Modelagem com classes abstratas, métodos abstratos, interfaces, contratos e impossibilidade de instanciação direta.'),
(6, 'Polimorfismo e Vinculação Dinâmica (@Override, instanceof)', 'Sobrescrita (@Override), referência polimórfica, dynamic binding, upcasting, downcasting e instanceof.'),
(7, 'Generics e Collections (List, Set, Map, Comparable)', 'Operador diamante <>, ArrayList, LinkedList, HashSet, TreeSet, HashMap, equals/hashCode e Collections.sort.'),
(8, 'Tratamento de Exceções (try, catch, finally, throw, throws)', 'Hierarquia Throwable, checked vs unchecked, ordem dos blocos catch, finally, throw e throws.'),
(9, 'Lambdas e Stream API (filter, map, collect, groupingBy)', 'Expressões lambda, pipelines lazy, operações intermediárias e terminais, imutabilidade e Streams com coleções.');

-- ============================================================================
-- TÓPICO 1: FUNDAMENTOS (Questões 1 a 5)
-- ============================================================================

-- Q1
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(1, 1, 'Multipla Escolha', 'Facil', 0,
'Analise a classe Cliente inspirada na lista de atributos estáticos. Qual será a saída exata no console ao executar o método main?',
'public class Cliente {
    private static int contador = 0;
    private int id;
    private String nome;

    public Cliente(String nome) {
        contador++;
        this.id = contador;
        this.nome = nome;
    }

    public String toString() {
        return id + " - " + nome;
    }

    public static void main(String[] args) {
        Cliente c1 = new Cliente("Ana");
        Cliente c2 = new Cliente("Bruno");
        Cliente c3 = new Cliente("Carla");
        System.out.println(c1 + " | " + c3);
    }
}', NULL,
'1 - Ana | 3 - Carla',
'Correto! O atributo static contador pertence à classe Cliente (é compartilhado por todos os objetos). Cada vez que new Cliente(...) executa o construtor, contador é incrementado (1, 2, 3) e copiado para o atributo de instância this.id de cada objeto.',
'Lembre-se da diferença entre atributo de classe (static) e atributo de instância (sem static). O contador é único e compartilhado entre c1, c2 e c3, enquanto id pertence individualmente a cada instância.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(1, '1 - Ana | 3 - Carla', 1, NULL),
(1, '1 - Ana | 1 - Carla', 0, 'Você tratou contador como atributo de instância (sem static). Como contador é static, ele não zera a cada new Cliente().'),
(1, '3 - Ana | 3 - Carla', 0, 'O atributo id NÃO é static. Mesmo que contador chegue a 3, c1 guardou 1 no seu próprio id durante o primeiro construtor.'),
(1, 'Erro de compilação porque toString() não pode usar id sem static.', 0, 'Métodos de instância como toString() podem acessar livremente tanto atributos de instância quanto atributos static.');

-- Q2
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(2, 1, 'Pegadinha', 'Medio', 1,
'PEGADINHA DE PROVA: O código abaixo da classe CadernoNotas tenta exibir o nome do curso usando um método utilitário. O que acontece ao tentar compilar?',
'public class CadernoNotas {
    private String cursoNome = "POO Java";

    public static void exibirCurso() {
        System.out.println("Curso: " + cursoNome);
    }

    public static void main(String[] args) {
        exibirCurso();
    }
}', NULL,
'Erro de compilação: um método static não pode acessar diretamente o atributo de instância cursoNome.',
'Na mosca! Métodos static pertencem à classe e existem antes mesmo de qualquer objeto ser criado com new. Por isso, dentro de exibirCurso() (static) o compilador não sabe de qual objeto viria cursoNome (não existe referência this).',
'Sempre que vir um método static tentando ler um atributo ou chamar um método sem static diretamente, acenda o alerta! Sem uma instância (objeto), não há acesso a membros de instância.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(2, 'Imprime "Curso: POO Java" normalmente.', 0, 'Mesmo tendo valor inicial "POO Java", cursoNome é um atributo de instância (não é static) e exige um objeto para existir em memória.'),
(2, 'Erro de compilação: um método static não pode acessar diretamente o atributo de instância cursoNome.', 1, NULL),
(2, 'Imprime "Curso: null" porque o construtor não foi chamado.', 0, 'O erro acontece antes mesmo da execução, ainda na compilação (non-static variable cursoNome cannot be referenced from a static context).'),
(2, 'Lança NullPointerException em tempo de execução.', 0, 'Java bloqueia esse acesso na compilação, não deixando nem gerar o bytecode para executar.');

-- Q3
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(3, 1, 'Multipla Escolha', 'Facil', 0,
'Qual é a função exata da palavra reservada this dentro do método setNome abaixo?',
'public class Professor {
    private String nome;

    public void setNome(String nome) {
        this.nome = nome;
    }
}', NULL,
'Diferenciar o atributo de instância nome do parâmetro local nome do método.',
'Exato! Quando o parâmetro tem o mesmo nome do atributo da classe (sombreamento/shadowing), this.nome referencia o atributo do objeto atual, enquanto nome sem this referencia o parâmetro recebido pelo método.',
'Se você escrevesse apenas nome = nome;, o método atribuiria o parâmetro a si mesmo e o atributo do objeto continuaria null!');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(3, 'Diferenciar o atributo de instância nome do parâmetro local nome do método.', 1, NULL),
(3, 'Transformar o atributo nome em uma constante global da classe.', 0, 'Constantes em Java usam static final, não this.'),
(3, 'Chamar o construtor da superclasse Object automaticamente.', 0, 'Quem chama o construtor da superclasse é super(), não this.atributo.'),
(3, 'Criar uma nova instância de Professor na memória heap.', 0, 'Quem cria nova instância é o operador new; this aponta para o objeto que já está executando o método.');

-- Q4
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(4, 1, 'V/F', 'Facil', 0,
'Julgue a afirmação sobre constantes estáticas em Java (como na classe ConstantesMatematicas): "Um atributo declarado como public static final double PI = 3.14159; pode ser acessado diretamente por ConstantesMatematicas.PI sem instanciar um objeto e não pode ter seu valor alterado após a inicialização."',
NULL, NULL,
'Verdadeiro',
'Verdadeiro! static permite o acesso direto via nome da classe (sem new), public permite o acesso de fora da classe e final impede qualquer reatribuição de valor.',
'Revise os modificadores: static = pertence à classe (não precisa de objeto); final = valor constante, não pode ser modificado depois de atribuído.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(4, 'Verdadeiro', 1, NULL),
(4, 'Falso', 0, 'A afirmação está correta: static dispensa instância (ConstantesMatematicas.PI) e final torna o valor imutável.');

-- Q5
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(5, 1, 'Multipla Escolha', 'Medio', 0,
'Considere duas classes no pacote br.edu.escola: Aluno (sem modificador public na classe, ou seja, package-private) e Principal. Se uma terceira classe Teste estiver no pacote br.edu.outro, o que ocorre ao tentar importar e instanciar Aluno?',
'package br.edu.escola;
class Aluno {
    public String nome;
}', NULL,
'Erro de compilação: a classe Aluno só é visível dentro do pacote br.edu.escola.',
'Correto! Quando uma classe é declarada sem modificador de acesso (nem public), ela tem visibilidade de pacote (package-private / default). Classes de outros pacotes não conseguem enxergá-la nem importá-la.',
'Atenção à visibilidade padrão (sem modificador): mesmo que o atributo nome seja public, se a classe Aluno não for public, nenhum outro pacote consegue acessá-la.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(5, 'Compila normalmente porque o atributo nome é public.', 0, 'A visibilidade da classe vem antes da visibilidade dos atributos. Se a classe é invisível fora do pacote, não é possível acessá-la.'),
(5, 'Erro de compilação: a classe Aluno só é visível dentro do pacote br.edu.escola.', 1, NULL),
(5, 'Compila, mas lança IllegalAccessException ao rodar.', 0, 'Controle de visibilidade de pacotes e modificadores de acesso é verificado em tempo de compilação pelo javac.'),
(5, 'Compila se usar import br.edu.escola.*;', 0, 'O import com asterisco continua respeitando os modificadores de acesso e não enxerga classes package-private de outro pacote.');

-- ============================================================================
-- TÓPICO 2: ENCAPSULAMENTO, CONSTRUTORES E SOBRECARGA (Questões 6 a 10)
-- ============================================================================

-- Q6
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(6, 2, 'Pegadinha', 'Medio', 1,
'PEGADINHA CLÁSSICA: Analise a classe CadernoNotas3 e o método main abaixo. Qual será o resultado da compilação?',
'public class CadernoNotas3 {
    private String cursoNome;

    public CadernoNotas3(String nome) {
        this.cursoNome = nome;
    }

    public static void main(String[] args) {
        CadernoNotas3 c = new CadernoNotas3();
    }
}', NULL,
'Erro de compilação: ao criar um construtor com parâmetro, o compilador deixa de fornecer o construtor padrão sem parâmetros.',
'Excelente! O Java só gera o construtor padrão vazio automaticamente se a classe NÃO declarar nenhum construtor. A partir do momento em que você cria CadernoNotas3(String nome), chamar new CadernoNotas3() sem declará-lo explicitamente causa erro de compilação.',
'Regra de ouro de prova: declarou um construtor com parâmetros? O construtor vazio padrão some! Se precisar dele, escreva public CadernoNotas3() {} explicitamente (sobrecarga).');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(6, 'Cria o objeto com cursoNome = null.', 0, 'Isso só aconteceria se existisse um construtor sem parâmetros. Como você definiu um construtor com String, o compilador não gera mais o padrão.'),
(6, 'Erro de compilação: ao criar um construtor com parâmetro, o compilador deixa de fornecer o construtor padrão sem parâmetros.', 1, NULL),
(6, 'Compila e chama o construtor com nome = "".', 0, 'Java nunca preenche parâmetros de construtores automaticamente com string vazia.'),
(6, 'Erro em tempo de execução por falta de setter.', 0, 'Construtores não dependem de setters, e a ausência de construtor compatível é erro de compilação.');

-- Q7
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(7, 2, 'Multipla Escolha', 'Facil', 0,
'No código do slide de Construtores (LivroDePresenca), por que o vetor alunos e o objeto professor são instanciados dentro do construtor?',
'public class LivroDePresenca {
    private String[] alunos;
    private Professor professor;

    public LivroDePresenca() {
        alunos = new String[10];
        professor = new Professor();
    }
}', NULL,
'Garantir que o objeto já nasça com o vetor e o atributo compostos inicializados, evitando NullPointerException.',
'Correto! Instanciar arrays e objetos internos no construtor assegura que, assim que new LivroDePresenca() terminar, alunos e professor não sejam null e possam receber dados sem NullPointerException.',
'Se um atributo for um array ou outro objeto e não for inicializado no construtor (ou na declaração), qualquer tentativa de acessar alunos[0] ou professor.getNome() dará NullPointerException.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(7, 'Porque Java proíbe declarar arrays como atributos de classe.', 0, 'É perfeitamente permitido declarar arrays como atributos; o problema é deixá-los sem instância (null).'),
(7, 'Garantir que o objeto já nasça com o vetor e o atributo compostos inicializados, evitando NullPointerException.', 1, NULL),
(7, 'Para que os atributos se tornem static automaticamente.', 0, 'Inicializar no construtor não torna atributos static; eles continuam pertencendo a cada instância.'),
(7, 'Porque construtores são obrigados a retornar um array.', 0, 'Construtores nunca possuem tipo de retorno.');

-- Q8
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(8, 2, 'Pegadinha', 'Dificil', 1,
'PEGADINHA DE SOBRECARGA (OVERLOAD): O programador tentou criar dois métodos calcular na classe Matematica, mudando apenas o tipo de retorno. Esse código compila?',
'public class Matematica {
    public int calcular(int a, int b) {
        return a + b;
    }

    public double calcular(int a, int b) {
        return (a + b) / 2.0;
    }
}', NULL,
'Não compila: sobrecarga exige diferença na lista de parâmetros (quantidade, tipo ou ordem), não apenas no tipo de retorno.',
'Acertou em cheio! A assinatura de um método em Java para sobrecarga considera o nome e a lista de parâmetros (quantidade, tipos ou ordem dos tipos). Mudar somente o tipo de retorno (int vs double) gera erro de método duplicado.',
'Para fazer sobrecarga (overload) válida, altere a quantidade, o tipo ou a ordem dos parâmetros. O tipo de retorno sozinho não diferencia métodos para o compilador!');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(8, 'Sim, porque um retorna int e o outro retorna double.', 0, 'Na hora da chamada (ex.: calcular(2, 3);), o compilador não consegue saber qual dos dois você quer apenas pelo retorno.'),
(8, 'Não compila: sobrecarga exige diferença na lista de parâmetros (quantidade, tipo ou ordem), não apenas no tipo de retorno.', 1, NULL),
(8, 'Compila se um dos métodos for private.', 0, 'Modificador de acesso também não faz parte da assinatura para sobrecarga.'),
(8, 'Compila e executa sempre o segundo método.', 0, 'Java não permite dois métodos com mesma assinatura na mesma classe; nem sequer compila.');

-- Q9
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(9, 2, 'V/F', 'Facil', 0,
'Julgue a afirmação sobre Encapsulamento: "Deixar os atributos de uma classe como private e expor métodos public get e set permite validar os dados antes de alterá-los, protegendo o estado interno do objeto."',
NULL, NULL,
'Verdadeiro',
'Verdadeiro! Esse é o objetivo central do encapsulamento: esconder os detalhes internos (private) e controlar o acesso por meio de métodos públicos (ex.: impedir idade negativa dentro do setIdade).',
'Pense no encapsulamento como uma proteção: se o atributo fosse public, qualquer código externo poderia colocar um valor inválido (como saldo = -9999 ou idade = -5).');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(9, 'Verdadeiro', 1, NULL),
(9, 'Falso', 0, 'Encapsular com private + getters/setters existe exatamente para proteger os dados e permitir validações na entrada.');

-- Q10
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(10, 2, 'Multipla Escolha', 'Modo Prova', 0,
'Analise os construtores sobrecarregados da classe Cachorro (inspirada na Atividade 12). O que será impresso no console?',
'public class Cachorro {
    private String nome;
    private int idade;

    public Cachorro() {
        this("Sem Nome", 1);
    }

    public Cachorro(String nome) {
        this(nome, 2);
    }

    public Cachorro(String nome, int idade) {
        this.nome = nome;
        this.idade = idade;
    }

    public static void main(String[] args) {
        Cachorro c1 = new Cachorro();
        Cachorro c2 = new Cachorro("Rex");
        System.out.println(c1.nome + ":" + c1.idade + " / " + c2.nome + ":" + c2.idade);
    }
}', NULL,
'Sem Nome:1 / Rex:2',
'Perfeito! O uso de this(...) chama outro construtor da própria classe (encadeamento de construtores). c1 chama Cachorro() -> this("Sem Nome", 1). c2 chama Cachorro("Rex") -> this("Rex", 2).',
'Quando um construtor usa this(argumentos), ele delega a inicialização para outro construtor da mesma classe. Lembre que this(...) precisa ser a primeira instrução do construtor!');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(10, 'Sem Nome:1 / Rex:2', 1, NULL),
(10, 'null:0 / Rex:0', 0, 'Os construtores usam this(...) para repassar valores padrão (1 e 2) ao construtor de dois parâmetros, não deixando null nem 0.'),
(10, 'Erro de compilação: construtor não pode chamar outro construtor.', 0, 'Pode sim! A chamada this(...) é um recurso padrão do Java, desde que seja a primeira linha do construtor.'),
(10, 'Sem Nome:2 / Rex:1', 0, 'Você inverteu as idades passadas em this("Sem Nome", 1) e this(nome, 2).');

-- ============================================================================
-- TÓPICO 3: RELACIONAMENTOS E UML (Questões 11 a 15)
-- ============================================================================

-- Q11
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(11, 3, 'Multipla Escolha', 'Facil', 0,
'Conforme os slides de Relacionamentos, qual é a principal diferença conceitual entre Agregação e Composição?',
NULL, NULL,
'Na composição, o objeto todo é responsável pela existência das partes (se o todo morre, as partes perdem sentido); na agregação, as partes podem existir de forma independente.',
'Correto! Ambas expressam relação "todo/parte" (tem-um), mas na composição há dependência forte de ciclo de vida (ex.: Pedido e ItemPedido), enquanto na agregação a parte existe sozinha (ex.: Garagem e Carro, ou Time e Jogador).',
'Dica rápida de prova: losango preenchido (preto) = Composição (parte depende do todo). Losango vazio (branco) = Agregação (parte existe independente do todo).');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(11, 'Na composição, o objeto todo é responsável pela existência das partes (se o todo morre, as partes perdem sentido); na agregação, as partes podem existir de forma independente.', 1, NULL),
(11, 'Na agregação usamos extends, e na composição usamos implements.', 0, 'extends e implements são para herança e interface ("é-um"), não para agregação/composição ("tem-um").'),
(11, 'Na agregação só pode haver 1 objeto, enquanto na composição sempre há um vetor.', 0, 'A multiplicidade (1 ou vários) não define se é agregação ou composição, e sim a dependência de existência.'),
(11, 'Não há diferença: ambos são sinônimos exatos para herança múltipla.', 0, 'Java não possui herança múltipla de classes, e agregação/composição são tipos de associação.');

-- Q12
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(12, 3, 'UML para Codigo', 'Medio', 0,
'Observe o diagrama de classes UML abaixo. Qual implementação em Java traduz corretamente a visibilidade dos atributos, o relacionamento de composição/associação e a assinatura dos métodos?',
NULL,
'classDiagram
    class Cliente {
        -id : int
        -nome : String
        +getNome() String
    }
    class Venda {
        -numero : int
        -cliente : Cliente
        +Venda(numero : int, cliente : Cliente)
        +getCliente() Cliente
    }
    Venda "0..*" --> "1" Cliente : possui',
'Classe Venda com atributos private int numero e private Cliente cliente, além de construtor public Venda(int numero, Cliente cliente) e getter public.',
'Excelente leitura de UML! No diagrama: o sinal "-" indica private e "+" indica public. A seta de Venda para Cliente com multiplicidade "1" mostra que cada Venda possui uma referência para um objeto Cliente.',
'Traduzindo UML para Java: "-" vira private, "+" vira public, "#" vira protected. O nome do atributo vem antes dos dois pontos e o tipo vem depois.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(12, 'Classe Venda com atributos private int numero e private Cliente cliente, além de construtor public Venda(int numero, Cliente cliente) e getter public.', 1, NULL),
(12, 'public class Venda extends Cliente { public int numero; }', 0, 'O diagrama mostra uma seta de associação (-->), não de herança (--|>), e os atributos têm sinal "-" (private), não "+".'),
(12, 'Classe Venda com atributos public int numero e protected Cliente cliente.', 0, 'O sinal "-" no diagrama significa private; protected seria "#" e public seria "+".'),
(12, 'Classe Cliente contendo uma lista privada de Venda como único atributo.', 0, 'Quem guarda a referência -cliente : Cliente é a classe Venda, exatamente como mostra o diagrama.');

-- Q13
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(13, 3, 'Multipla Escolha', 'Medio', 0,
'No exercício da árvore genealógica (Atividade 11), a classe Pessoa possui atributos pai e mae que também são do tipo Pessoa. Como chamamos esse tipo de relacionamento em UML/POO e qual será a saída do código abaixo?',
'public class Pessoa {
    String nome;
    Pessoa pai;
    Pessoa mae;

    public Pessoa(String nome) {
        this.nome = nome;
    }

    public static void main(String[] args) {
        Pessoa p = new Pessoa("Joaozinho");
        p.pai = new Pessoa("Beltrano");
        System.out.println(p.nome + " - Pai: " + p.pai.nome);
    }
}', NULL,
'Auto-associação (ou associação reflexiva); imprime "Joaozinho - Pai: Beltrano".',
'Correto! Quando uma classe possui atributos que apontam para objetos da própria classe (Pessoa tem pai: Pessoa e mae: Pessoa), temos uma auto-associação (ou associação unária/reflexiva).',
'Uma classe pode perfeitamente ter referências a outras instâncias dela mesma! Isso não cria recursão infinita enquanto os atributos começarem como null e forem ligados depois.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(13, 'Auto-associação (ou associação reflexiva); imprime "Joaozinho - Pai: Beltrano".', 1, NULL),
(13, 'Herança circular; causa StackOverflowError ao compilar.', 0, 'Ter um atributo do mesmo tipo da classe é associação, não herança, e não causa loop infinito se o construtor não instanciar new Pessoa() infinitamente.'),
(13, 'Polimorfismo paramétrico; imprime "Joaozinho - Pai: null".', 0, 'Como p.pai recebeu new Pessoa("Beltrano"), p.pai.nome é "Beltrano".'),
(13, 'Composição estática; exige que pai e mae sejam static.', 0, 'Se pai e mae fossem static, todas as pessoas do programa teriam o mesmo pai e a mesma mãe!');

-- Q14
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(14, 3, 'Pegadinha', 'Dificil', 1,
'PEGADINHA DO EQUALS: Analise o trecho abaixo comparando dois objetos Produto que possuem o mesmo código e nome. Qual será a saída no console?',
'public class Produto {
    int codigo;
    String nome;

    public Produto(int codigo, String nome) {
        this.codigo = codigo;
        this.nome = nome;
    }

    public static void main(String[] args) {
        Produto p1 = new Produto(1, "Mouse");
        Produto p2 = new Produto(1, "Mouse");
        System.out.println((p1 == p2) + " | " + p1.equals(p2));
    }
}', NULL,
'false | false',
'Acertou a pegadinha! Como a classe Produto NÃO sobrescreveu o método equals(Object), tanto "==" quanto o equals() herdado de Object comparam os endereços de memória das duas referências (que são objetos diferentes).',
'Cuidado clássico de Java: "==" sempre compara referências (endereços) para objetos. E o equals() padrão de Object TAMBÉM usa "==" se você não o sobrescrever na sua classe!');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(14, 'false | true', 0, 'Seria false | true apenas se Produto tivesse sobrescrito equals() comparando o campo codigo! Sem sobrescrever, Object.equals() compara referências.'),
(14, 'true | true', 0, 'p1 e p2 foram criados com dois new diferentes, logo ocupam endereços diferentes na memória.'),
(14, 'false | false', 1, NULL),
(14, 'true | false', 0, 'O operador == entre objetos distintos criados com new sempre retorna false.');

-- Q15
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(15, 3, 'V/F', 'Facil', 0,
'Sobre enumeradores (enum) em Java (visto nos slides de Relacionamentos): "Um enum define um conjunto fixo e seguro de constantes nomeadas (ex.: enum FormaPagamento { DINHEIRO, CARTAO, PIX }), evitando que sejam passados valores inválidos como strings soltas."',
NULL, NULL,
'Verdadeiro',
'Verdadeiro! O enum garante segurança de tipo em tempo de compilação: só é possível atribuir uma das constantes declaradas no próprio enum.',
'Em vez de usar String tipoPagamento e arriscar erros de digitação ("Cartao" vs "CARTÃO"), usar um enum restringe as opções válidas.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(15, 'Verdadeiro', 1, NULL),
(15, 'Falso', 0, 'Enums servem justamente para representar conjuntos fixos de valores constantes com segurança de tipo.');

-- ============================================================================
-- TÓPICO 4: HERANÇA (Questões 16 a 20)
-- ============================================================================

-- Q16
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(16, 4, 'Pegadinha', 'Medio', 1,
'PEGADINHA DE HERANÇA + CONSTRUTOR: A classe Parte possui apenas um construtor com 3 parâmetros. Ao criar a subclasse Parafuso sem chamar super(...), o que ocorre?',
'public class Parte {
    protected int codigo;
    protected String nome;
    protected float valor;

    public Parte(int codigo, String nome, float valor) {
        this.codigo = codigo;
        this.nome = nome;
        this.valor = valor;
    }
}

public class Parafuso extends Parte {
    private float comprimento;

    public Parafuso(float comprimento) {
        this.comprimento = comprimento;
    }
}', NULL,
'Erro de compilação: o Java tenta inserir super() vazio na primeira linha de Parafuso, mas Parte não possui construtor sem parâmetros.',
'Excelente! Todo construtor de subclasse chama super() implicitamente se você não chamar super(args). Como Parte definiu apenas Parte(int, String, float), o construtor vazio Parte() não existe e o código não compila.',
'Regra infalível: se a superclasse não tem construtor vazio, TODA subclasse é obrigada a chamar super(parametros...) explicitamente na 1ª linha de seu construtor!');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(16, 'Compila e inicializa codigo=0, nome=null e valor=0.0.', 0, 'O construtor padrão de Parte deixou de existir porque ela declarou Parte(int, String, float).'),
(16, 'Erro de compilação: o Java tenta inserir super() vazio na primeira linha de Parafuso, mas Parte não possui construtor sem parâmetros.', 1, NULL),
(16, 'Compila porque atributos protected são inicializados automaticamente sem super.', 0, 'Atributos protected não dispensam a chamada válida a um construtor da superclasse.'),
(16, 'Erro de compilação porque Parte não pode ter construtor com parâmetros.', 0, 'Classes pai podem ter construtores com parâmetros normalmente; a filha é que precisa invocá-lo com super(...).');

-- Q17
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(17, 4, 'Multipla Escolha', 'Facil', 0,
'Conforme o slide "Novo nível de encapsulamento" em Herança, qual é o alcance exato do modificador protected em Java?',
NULL, NULL,
'É acessível dentro da própria classe, por todas as classes do mesmo pacote e pelas subclasses (mesmo em outros pacotes).',
'Perfeito! Muita gente esquece que protected também libera acesso para classes do mesmo pacote, além das subclasses (inclusive de pacotes diferentes).',
'Ordem crescente de visibilidade em Java: private (só a classe) -> default/pacote -> protected (pacote + subclasses) -> public (todos).');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(17, 'É acessível apenas pelas subclasses, nunca por classes do mesmo pacote.', 0, 'Em Java, protected também concede acesso a outras classes que estejam no mesmo pacote.'),
(17, 'É acessível dentro da própria classe, por todas as classes do mesmo pacote e pelas subclasses (mesmo em outros pacotes).', 1, NULL),
(17, 'É idêntico ao public, porém só funciona em métodos.', 0, 'public libera acesso para qualquer pacote, enquanto protected bloqueia classes não-herdeiras de outros pacotes.'),
(17, 'Impede que a subclasse sobrescreva o método.', 0, 'Quem impede sobrescrita é a palavra final, não protected.');

-- Q18
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(18, 4, 'Multipla Escolha', 'Medio', 0,
'Baseado na Atividade 15 (Ingresso e IngressoVIP), qual será a saída impressa no console?',
'public class Ingresso {
    protected double valor;

    public Ingresso(double valor) {
        this.valor = valor;
    }

    public String toString() {
        return "Valor: R$ " + valor;
    }
}

public class IngressoVIP extends Ingresso {
    private double valorAdicional;

    public IngressoVIP(double valor, double valorAdicional) {
        super(valor);
        this.valorAdicional = valorAdicional;
    }

    @Override
    public String toString() {
        return "VIP -> " + super.toString() + " + Adicional: R$ " + valorAdicional + " | Total: R$ " + (valor + valorAdicional);
    }

    public static void main(String[] args) {
        IngressoVIP vip = new IngressoVIP(50.0, 30.0);
        System.out.println(vip);
    }
}', NULL,
'VIP -> Valor: R$ 50.0 + Adicional: R$ 30.0 | Total: R$ 80.0',
'Correto! System.out.println(vip) chama automaticamente o método toString() sobrescrito em IngressoVIP. Dentro dele, super.toString() reutiliza a implementação da classe pai Ingresso.',
'Observe o papel duplo de super: super(valor) chama o construtor do pai, e super.toString() chama o método original da superclasse antes da sobrescrita.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(18, 'VIP -> Valor: R$ 50.0 + Adicional: R$ 30.0 | Total: R$ 80.0', 1, NULL),
(18, 'Valor: R$ 50.0', 0, 'Esse seria o retorno se IngressoVIP não tivesse sobrescrito o método toString().'),
(18, 'Erro de compilação porque super.toString() entra em recursão infinita.', 0, 'Se você chamasse this.toString() ou toString() sem super, aí sim entraria em recursão infinita (StackOverflowError). Com super.toString(), chama o método da classe pai.'),
(18, 'Imprime o endereço de memória do objeto IngressoVIP.', 0, 'Isso só aconteceria se nenhuma das classes tivesse sobrescrito o toString() herdado de Object.');

-- Q19
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(19, 4, 'V/F', 'Medio', 0,
'Julgue a afirmação: "Em Java, uma classe declarada com a palavra reservada final (ex.: public final class Utilitarios) não pode ser estendida (herdada) por nenhuma outra classe, e toda classe que não usa extends herda implicitamente de java.lang.Object."',
NULL, NULL,
'Verdadeiro',
'Verdadeiro! O modificador final em uma classe impede herança (ex.: classe String), em um método impede @Override e em uma variável impede reatribuição. Além disso, Object é a raiz de toda hierarquia em Java.',
'Memorize os três usos de final: na classe = não pode ter filhas; no método = não pode ser sobrescrito; no atributo/variável = constante.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(19, 'Verdadeiro', 1, NULL),
(19, 'Falso', 0, 'Ambas as partes estão corretas: final bloqueia extends e java.lang.Object é a superclasse implícita de qualquer classe sem extends.');

-- Q20
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(20, 4, 'UML para Codigo', 'Modo Prova', 0,
'Analise o diagrama UML da classe Funcionario e suas subclasses Gerente e Programador (inspirado na Atividade 14). Qual trecho declara corretamente a herança e a sobrescrita de aumentaSalario() para Programador (+20%)?',
NULL,
'classDiagram
    class Funcionario {
        #nome : String
        #salario : double
        +Funcionario(nome : String, salario : double)
        +aumentaSalario() void
    }
    class Gerente {
        +aumentaSalario() void
    }
    class Programador {
        +aumentaSalario() void
    }
    Funcionario <|-- Gerente
    Funcionario <|-- Programador',
'public class Programador extends Funcionario { public Programador(String nome, double salario) { super(nome, salario); } @Override public void aumentaSalario() { salario *= 1.20; } }',
'Perfeito! A seta vazia (<|--) representa herança (extends). Como nome e salario têm "#" (protected), Programador pode modificá-los diretamente após repassar o construtor via super(nome, salario).',
'Atenção em prova: verifique sempre se o construtor do pai exige parâmetros! Funcionario exige (nome, salario), então Programador precisa repassá-los com super(nome, salario).');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(20, 'public class Programador extends Funcionario { public Programador(String nome, double salario) { super(nome, salario); } @Override public void aumentaSalario() { salario *= 1.20; } }', 1, NULL),
(20, 'public class Programador implements Funcionario { public void aumentaSalario() { salario *= 1.20; } }', 0, 'Funcionario é uma classe (sem <<interface>>), logo usa-se extends e não implements. Além disso, faltou o construtor com super(...).'),
(20, 'public class Programador extends Funcionario { public void aumentaSalario() { this.salario *= 1.20; } }', 0, 'Faltou o construtor chamando super(nome, salario), pois Funcionario não possui construtor sem parâmetros.'),
(20, 'public class Funcionario extends Programador { ... }', 0, 'Você inverteu a direção da seta de herança! A ponta do triângulo aponta sempre para a superclasse (Funcionario).');

-- ============================================================================
-- TÓPICO 5: CLASSES ABSTRATAS E INTERFACES (Questões 21 a 24)
-- ============================================================================

-- Q21
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(21, 5, 'Pegadinha', 'Facil', 1,
'PEGADINHA CLÁSSICA: Na Atividade 14, Parte é uma classe abstrata e Motor herda de Parte. Analise as 3 linhas no método main abaixo. Qual delas NÃO compila?',
'public abstract class Parte {
    protected int codigo;
    public Parte(int codigo) { this.codigo = codigo; }
    public abstract String toString();
}
public class Motor extends Parte {
    public Motor(int codigo) { super(codigo); }
    public String toString() { return "Motor " + codigo; }
}

// No main:
Parte p1 = new Motor(10);          // Linha A
Parte p2 = new Parte(20);          // Linha B
Motor m1 = new Motor(30);          // Linha C', NULL,
'Apenas a Linha B, pois não é possível instanciar diretamente uma classe abstrata com new.',
'Correto! A Linha A é totalmente válida (referência do tipo abstrato Parte apontando para uma subclasse concreta Motor — polimorfismo!). Já a Linha B tenta dar new Parte(20), o que é proibido em classes abstratas e interfaces.',
'Não confunda declarar uma variável do tipo abstrato (Parte p1 = ...) com instanciar a classe abstrata (new Parte()). Declarar a variável pode; dar new nela diretamente não!');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(21, 'Apenas a Linha A, porque uma variável Parte não pode guardar um Motor.', 0, 'Pode sim! Pelo princípio da substituição/polimorfismo, uma referência da superclasse abstrata pode apontar para qualquer subclasse concreta.'),
(21, 'Apenas a Linha B, pois não é possível instanciar diretamente uma classe abstrata com new.', 1, NULL),
(21, 'As Linhas A e B, pois classe abstrata não pode ter construtor.', 0, 'Classes abstratas PODEM ter construtores! Eles servem para serem chamados pelas subclasses via super(...).'),
(21, 'Nenhuma linha compila porque toString() não pode ser abstract.', 0, 'Uma classe abstrata pode declarar métodos abstratos livremente, inclusive sobrescrevendo métodos de Object.');

-- Q22
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(22, 5, 'UML para Codigo', 'Medio', 0,
'Observe o diagrama UML com estereótipo <<interface>> e classe abstrata. Qual afirmação descreve corretamente a implementação em Java da classe Boleto?',
NULL,
'classDiagram
    class Pagavel {
        <<interface>>
        +getValorPagamento() double
    }
    class Documento {
        <<abstract>>
        #numero : String
        +validar() boolean*
    }
    class Boleto {
        -codigoBarras : String
        +getValorPagamento() double
        +validar() boolean
    }
    Documento <|-- Boleto
    Pagavel <|.. Boleto',
'public class Boleto extends Documento implements Pagavel { ... }',
'Excelente! Em Java, uma classe pode herdar de apenas uma superclasse (extends Documento) e implementar uma ou mais interfaces (implements Pagavel). Note que no UML herança usa linha contínua (<|--) e implementação de interface usa linha tracejada (<|..).',
'Sempre lembre a ordem obrigatória em Java: primeiro extends (se houver), depois implements. Nunca o contrário!');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(22, 'public class Boleto extends Documento implements Pagavel { ... }', 1, NULL),
(22, 'public class Boleto implements Pagavel extends Documento { ... }', 0, 'A ordem das palavras-chave em Java é estrita: extends sempre vem antes de implements.'),
(22, 'public class Boleto extends Documento, Pagavel { ... }', 0, 'Java não permite extends com duas entidades; para interfaces usa-se implements.'),
(22, 'public interface Boleto extends Documento { ... }', 0, 'Uma interface não pode estender uma classe (concreta ou abstrata).');

-- Q23
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(23, 5, 'Multipla Escolha', 'Dificil', 0,
'Considere a classe abstrata FormaGeometrica com um método abstrato calcularArea(). A classe Quadrado herda de FormaGeometrica, mas NÃO implementa calcularArea(). O que é obrigatório fazer para o código compilar?',
'public abstract class FormaGeometrica {
    public abstract double calcularArea();
}

public class Quadrado extends FormaGeometrica {
    private double lado;
}', NULL,
'Implementar o método public double calcularArea() em Quadrado OU declarar a própria classe Quadrado como abstract.',
'Correto! Uma subclasse concreta de uma classe abstrata é obrigada a implementar todos os métodos abstratos herdados. A única alternativa para não implementá-los é tornar a subclasse também abstract.',
'Se uma classe herda métodos abstratos não implementados, ela só tem duas saídas: ou implementa o corpo dos métodos, ou assume que também é abstract.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(23, 'Implementar o método public double calcularArea() em Quadrado OU declarar a própria classe Quadrado como abstract.', 1, NULL),
(23, 'Nada, pois o compilador gera um return 0.0; automático para métodos abstratos.', 0, 'O compilador nunca gera implementações padrão para métodos abstratos.'),
(23, 'Trocar extends por implements na classe Quadrado.', 0, 'FormaGeometrica é uma classe abstrata, não uma interface, logo não se pode usar implements.'),
(23, 'Declarar o atributo lado como static.', 0, 'Atributos estáticos não têm relação com a obrigação de implementar métodos abstratos.');

-- Q24
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(24, 5, 'V/F', 'Medio', 0,
'Julgue a afirmação sobre Interfaces em Java (versões modernas, Java 8+): "Embora tradicionalmente uma interface contenha apenas métodos abstratos sem corpo, versões modernas do Java permitem métodos default (com implementação) e métodos static dentro de interfaces, mas interfaces continuam não podendo ser instanciadas com new diretamente."',
NULL, NULL,
'Verdadeiro',
'Verdadeiro! Exatamente como comentado no slide 13 (Polimorfismo e Interface): versões atuais do Java flexibilizaram a regra adicionando métodos default e static em interfaces, mantendo a proibição de instanciar a interface diretamente (salvo classes anônimas/lambdas).',
'Fique atento a detalhes modernos da linguagem: interfaces aceitam métodos default/static, mas continuam não tendo construtores nem podendo ser instanciadas com new Interface().');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(24, 'Verdadeiro', 1, NULL),
(24, 'Falso', 0, 'A afirmação reflete exatamente os slides: Java 8+ trouxe métodos default e static em interfaces, sem permitir instanciação direta.');

-- ============================================================================
-- TÓPICO 6: POLIMORFISMO E VINCULAÇÃO DINÂMICA (Questões 25 a 28)
-- ============================================================================

-- Q25
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(25, 6, 'Multipla Escolha', 'Medio', 0,
'Baseado no exemplo de FolhaDePagamento (slide 13 - Empregado, EmpregadoAssalariado, EmpregadoHorista), qual será a saída impressa no console?',
'class Empregado {
    public double calcularSalario() { return 0.0; }
}
class EmpregadoAssalariado extends Empregado {
    @Override
    public double calcularSalario() { return 3000.0; }
}
class EmpregadoHorista extends Empregado {
    @Override
    public double calcularSalario() { return 160 * 25.0; }
}
public class Folha {
    public static void main(String[] args) {
        Empregado[] lista = { new EmpregadoAssalariado(), new EmpregadoHorista() };
        double total = 0;
        for (Empregado e : lista) {
            total += e.calcularSalario();
        }
        System.out.println(total);
    }
}', NULL,
'7000.0',
'Perfeito! Esse é o poder da vinculação dinâmica (dynamic binding): mesmo a variável e sendo do tipo Empregado, a JVM decide em tempo de execução chamar calcularSalario() de EmpregadoAssalariado (3000.0) no 1º passo e de EmpregadoHorista (4000.0) no 2º passo.',
'No polimorfismo com @Override, o tipo da variável (Empregado) define QUAIS métodos podem ser chamados na compilação, mas o tipo REAL do objeto instanciado (new ...) define QUAL versão do método roda!');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(25, '0.0', 0, 'Retornaria 0.0 apenas se não houvesse sobrescrita ou vinculação dinâmica (se chamasse sempre o método da classe base Empregado).'),
(25, '7000.0', 1, NULL),
(25, 'Erro de compilação: tipos diferentes no mesmo array Empregado[].', 0, 'Um array de Empregado[] aceita qualquer objeto cuja classe herde de Empregado (upcasting automático).'),
(25, '3000.0', 0, 'O laço for-each percorre os dois elementos: 3000.0 + 4000.0 = 7000.0.');

-- Q26
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(26, 6, 'Pegadinha', 'Dificil', 1,
'PEGADINHA DE POLIMORFISMO + CAST: Analise o código abaixo envolvendo upcasting e downcasting. O que ocorre na compilação e na execução?',
'class Animal { }
class Cachorro extends Animal {
    public void latir() { System.out.println("AUAU"); }
}
class Gato extends Animal {
    public void miar() { System.out.println("MIAU"); }
}

public class Teste {
    public static void main(String[] args) {
        Animal a = new Gato();
        Cachorro c = (Cachorro) a;
        c.latir();
    }
}', NULL,
'Compila normalmente, mas lança ClassCastException em tempo de execução.',
'Excelente! Como a variável "a" tem tipo estático Animal, o compilador permite o cast explícito (Cachorro) a. Porém, em tempo de execução o objeto real na memória é um Gato, e Gato não é um Cachorro — disparando ClassCastException.',
'Antes de fazer downcasting (converter superclasse para subclasse), SEMPRE verifique com instanceof: if (a instanceof Cachorro) { ... }.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(26, 'Erro de compilação na linha Cachorro c = (Cachorro) a;', 0, 'O compilador aceita downcasting explícito de Animal para Cachorro porque Cachorro herda de Animal; o problema só aparece ao executar.'),
(26, 'Compila normalmente, mas lança ClassCastException em tempo de execução.', 1, NULL),
(26, 'Imprime "AUAU" normalmente.', 0, 'O objeto real na memória é um Gato, jamais pode ser transformado em Cachorro.'),
(26, 'Imprime "MIAU" por causa da vinculação dinâmica.', 0, 'A linha do cast falha antes mesmo de tentar chamar latir(), e Gato não tem o método latir().');

-- Q27
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(27, 6, 'Pegadinha', 'Medio', 1,
'PEGADINHA DO @Override + SOBRECARGA: Observe com atenção os parâmetros de emitirSom nas classes abaixo. Qual será a saída?',
'class Animal {
    public void emitirSom(String tom) {
        System.out.println("Animal: " + tom);
    }
}
class Cachorro extends Animal {
    public void emitirSom() {
        System.out.println("Cachorro: AUAU");
    }
}
public class Principal {
    public static void main(String[] args) {
        Animal a = new Cachorro();
        a.emitirSom("alto");
    }
}', NULL,
'Animal: alto',
'Boa! Cachorro não sobrescreveu emitirSom(String tom) — ele criou uma SOBRECARGA emitirSom() sem parâmetros! Como a referência é do tipo Animal, a chamada a.emitirSom("alto") encontra o método de Animal.',
'Para haver sobrescrita (@Override) e polimorfismo, o método da subclasse precisa ter EXATAMENTE a mesma assinatura (nome e parâmetros). Se usar @Override em cima do método errado, o compilador avisa na hora!');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(27, 'Cachorro: AUAU', 0, 'Cachorro.emitirSom() não recebe parâmetros, portanto não sobrescreveu emitirSom(String tom).'),
(27, 'Animal: alto', 1, NULL),
(27, 'Erro de compilação: faltou a anotação @Override.', 0, '@Override não é obrigatório para compilar (embora seja altamente recomendado para evitar esse tipo de bug!).'),
(27, 'Erro de compilação: Animal não pode receber new Cachorro().', 0, 'Upcasting (Animal a = new Cachorro()) é sempre válido na herança.');

-- Q28
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(28, 6, 'Multipla Escolha', 'Modo Prova', 0,
'Qual trecho utiliza corretamente o operador instanceof (incluindo pattern matching do Java moderno ou cast clássico) para acessar um método específico apenas quando o Empregado for Gerente?',
'class Empregado { String nome; }
class Gerente extends Empregado {
    public double getBonus() { return 1000.0; }
}', NULL,
'if (emp instanceof Gerente) { System.out.println(((Gerente) emp).getBonus()); }',
'Correto! Verificar com instanceof antes do cast evita ClassCastException quando emp for outro tipo de empregado (como Programador ou Horista).',
'Sempre proteja um downcasting com instanceof. E lembre: em Java 16+, também existe o pattern matching: if (emp instanceof Gerente g) { g.getBonus(); }.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(28, 'if (emp instanceof Gerente) { System.out.println(((Gerente) emp).getBonus()); }', 1, NULL),
(28, 'if (emp.equals(Gerente)) { System.out.println(emp.getBonus()); }', 0, 'Não se passa nome de classe para equals(), e sem cast a variável emp (tipo Empregado) não enxerga getBonus().'),
(28, 'System.out.println(emp.getBonus());', 0, 'Como emp é do tipo Empregado e getBonus() só existe em Gerente, isso não compila sem cast.'),
(28, 'if (Gerente instanceof emp) { ... }', 0, 'A sintaxe correta é sempre: objeto instanceof TipoClasse.');

-- ============================================================================
-- TÓPICO 7: GENERICS E COLLECTIONS (Questões 29 a 32)
-- ============================================================================

-- Q29
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(29, 7, 'Pegadinha', 'Dificil', 1,
'PEGADINHA DE COLLECTIONS (HashSet): O desenvolvedor criou uma classe Aluno com equals(), mas ESQUECEU de implementar hashCode(). O que será impresso ao verificar o tamanho do HashSet?',
'import java.util.*;

class Aluno {
    String matricula;
    public Aluno(String matricula) { this.matricula = matricula; }

    @Override
    public boolean equals(Object o) {
        if (!(o instanceof Aluno)) return false;
        return this.matricula.equals(((Aluno) o).matricula);
    }
}

public class TesteSet {
    public static void main(String[] args) {
        Set<Aluno> turma = new HashSet<>();
        turma.add(new Aluno("2026A"));
        turma.add(new Aluno("2026A"));
        System.out.println(turma.size());
    }
}', NULL,
'2',
'Acertou a pegadinha clássica! HashSet usa PRIMEIRO o hashCode() para escolher o balde (bucket) na tabela hash, e só chama equals() se os hashCodes coincidirem. Como hashCode() não foi sobrescrito, os dois objetos recebem hashes diferentes de Object e são tratados como distintos!',
'Contrato sagrado de Java: se você sobrescreveu equals(), é OBRIGATÓRIO sobrescrever hashCode() usando os mesmos atributos. Caso contrário, HashSet e HashMap falham silenciosamente!');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(29, '1, porque HashSet não permite duplicados e equals() retorna true.', 0, 'HashSet só chega a chamar equals() quando o hashCode() dos dois objetos é igual! Sem sobrescrever hashCode(), eles caem em baldes diferentes.'),
(29, '2', 1, NULL),
(29, 'Erro de compilação: HashSet exige implementar Comparable.', 0, 'Quem exige Comparable (ou Comparator) é TreeSet / Collections.sort(), não HashSet.'),
(29, 'Lança DuplicateElementException.', 0, 'Set nunca lança exceção ao tentar inserir duplicado; o método add() apenas retorna false.');

-- Q30
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(30, 7, 'Multipla Escolha', 'Medio', 0,
'Conforme o slide "Collections (List - Importante!)", o que é necessário para conseguir ordenar uma List<Produto> usando Collections.sort(lista)?',
NULL, NULL,
'A classe Produto deve implementar a interface Comparable<Produto> (sobrescrevendo compareTo) ou passar um Comparator para sort.',
'Correto! Para Collections.sort(lista) saber qual Produto vem antes de qual, a classe precisa definir sua ordem natural implementando Comparable<Produto> e o método compareTo(Produto outro).',
'Resumo rápido de List: contains() e remove(obj) dependem de equals(); já Collections.sort() depende de Comparable (compareTo) ou Comparator.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(30, 'A classe Produto deve implementar a interface Comparable<Produto> (sobrescrevendo compareTo) ou passar um Comparator para sort.', 1, NULL),
(30, 'Basta sobrescrever o método toString() na classe Produto.', 0, 'toString() serve apenas para converter o objeto em texto para exibição, não para ordenação.'),
(30, 'Trocar ArrayList por HashSet, que ordena automaticamente.', 0, 'HashSet não garante ordenação nenhuma; quem mantém elementos ordenados é TreeSet.'),
(30, 'Implementar apenas equals() e hashCode().', 0, 'equals() verifica igualdade (igual/diferente), mas não diz quem é menor ou maior na ordenação.');

-- Q31
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(31, 7, 'Multipla Escolha', 'Facil', 0,
'Qual é a saída do código abaixo utilizando HashMap?',
'import java.util.*;

public class TesteMap {
    public static void main(String[] args) {
        Map<String, Double> precos = new HashMap<>();
        precos.put("Mouse", 60.0);
        precos.put("Teclado", 120.0);
        precos.put("Mouse", 85.0);
        System.out.println(precos.size() + " - " + precos.get("Mouse"));
    }
}', NULL,
'2 - 85.0',
'Correto! Em um Map, as chaves são únicas. Ao chamar put("Mouse", 85.0) quando a chave "Mouse" já existia, o valor antigo (60.0) é substituído pelo novo (85.0), mantendo size() igual a 2.',
'Diferente de List, Map não aceita chaves repetidas: um segundo put() com a mesma chave sempre atualiza (sobrescreve) o valor associado.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(31, '3 - 60.0', 0, 'Map não duplica chaves; a segunda inserção de "Mouse" sobrescreve o valor anterior.'),
(31, '2 - 85.0', 1, NULL),
(31, '2 - 60.0', 0, 'Quando uma chave repetida é inserida com put(), o valor novo substitui o antigo (fica 85.0).'),
(31, 'Erro em tempo de execução por chave duplicada.', 0, 'HashMap não lança erro ao repetir chave, apenas atualiza o valor.');

-- Q32
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(32, 7, 'V/F', 'Facil', 0,
'Sobre Generics e o operador diamante (<>) no Java: "Ao declarar List<String> nomes = new ArrayList<>(); garantimos segurança de tipo (type safety) em tempo de compilação, impedindo que um Integer seja adicionado e eliminando a necessidade de cast manual ao ler elementos."',
NULL, NULL,
'Verdadeiro',
'Verdadeiro! Sem Generics (raw type), os elementos entravam e saíam como Object exigindo cast arriscado. Com <String> e o operador diamante <>, o compilador valida tudo antes mesmo de rodar.',
'Lembre do exemplo do slide 14 (Bola, Peixe, Guitarra): com Generics, o que entra como Peixe sai como Peixe, sem risco de ClassCastException.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(32, 'Verdadeiro', 1, NULL),
(32, 'Falso', 0, 'Generics existe justamente para dar type safety em tempo de compilação e eliminar casts manuais.');

-- ============================================================================
-- TÓPICO 8: TRATAMENTO DE EXCEÇÕES (Questões 33 a 36)
-- ============================================================================

-- Q33
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(33, 8, 'Pegadinha', 'Medio', 1,
'PEGADINHA CLÁSSICA DE EXCEÇÕES: Observe a ordem dos blocos catch no código abaixo. O que acontece ao tentar compilar?',
'public class Divisao {
    public static void main(String[] args) {
        try {
            int x = 10 / 0;
        } catch (Exception e) {
            System.out.println("Erro geral");
        } catch (ArithmeticException e) {
            System.out.println("Divisao por zero");
        }
    }
}', NULL,
'Erro de compilação: ArithmeticException é subclasse de Exception e o bloco dela nunca poderia ser alcançado.',
'Pegadinha super comum em provas! Como Exception é superclasse de ArithmeticException, o primeiro catch (Exception e) já capturaria qualquer ArithmeticException, tornando o segundo bloco código morto (unreachable catch block).',
'Regra dos blocos catch múltiplos: sempre capture do mais específico (subclasse) para o mais genérico (superclasse, como Exception).');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(33, 'Imprime "Divisao por zero".', 0, 'O código nem sequer compila devido à ordem invertida dos blocos catch.'),
(33, 'Imprime "Erro geral".', 0, 'Mesmo que em runtime Exception capturasse tudo, o compilador Java proíbe catch inalcançável e barra na compilação.'),
(33, 'Erro de compilação: ArithmeticException é subclasse de Exception e o bloco dela nunca poderia ser alcançado.', 1, NULL),
(33, 'Imprime ambos os textos em sequência.', 0, 'No máximo um bloco catch é executado por vez em um try.');

-- Q34
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(34, 8, 'Multipla Escolha', 'Dificil', 0,
'Analise o fluxo com try, catch e finally abaixo. Qual será exatamente a saída no console?',
'public class TesteFinally {
    public static int testar() {
        try {
            int[] v = new int[2];
            return v[5];
        } catch (ArrayIndexOutOfBoundsException e) {
            System.out.println("Catch");
            return 1;
        } finally {
            System.out.println("Finally");
        }
    }

    public static void main(String[] args) {
        System.out.println("Retorno: " + testar());
    }
}', NULL,
'Catch\nFinally\nRetorno: 1',
'Excelente! Ao tentar acessar v[5], ocorre ArrayIndexOutOfBoundsException, desviando para o catch (imprime "Catch"). Antes de o método retornar 1 de fato, o bloco finally SEMPRE é executado (imprime "Finally"), e só então main imprime "Retorno: 1".',
'O bloco finally executa praticamente sempre (havendo exceção ou não, e mesmo havendo return no try ou no catch!).');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(34, 'Catch\nRetorno: 1', 0, 'O bloco finally não é pulado por causa do return 1; no catch! Ele sempre roda antes de sair do método.'),
(34, 'Catch\nFinally\nRetorno: 1', 1, NULL),
(34, 'Finally\nCatch\nRetorno: 1', 0, 'O bloco catch trata a exceção primeiro; o finally roda sempre por último antes do retorno.'),
(34, 'Erro de compilação porque return não pode vir antes de finally.', 0, 'É perfeitamente válido ter return dentro de try ou catch tendo um bloco finally depois.');

-- Q35
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(35, 8, 'Multipla Escolha', 'Medio', 0,
'Qual é a diferença prática entre exceções Checked (verificadas) e Unchecked (não verificadas) no compilador Java?',
NULL, NULL,
'Exceções Checked (filhas diretas de Exception, fora RuntimeException) exigem tratamento com try/catch ou declaração com throws; Unchecked (filhas de RuntimeException) não obrigam.',
'Correto! Exemplos clássicos: IOException e SQLException são Checked (o compilador obriga tratar ou propagar com throws). NullPointerException, ArithmeticException e IllegalArgumentException herdam de RuntimeException e são Unchecked.',
'Diferencie bem throw x throws: throw (sem s) lança uma exceção de verdade (throw new IllegalArgumentException()); throws (com s) vai na assinatura do método avisando quem chama.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(35, 'Exceções Checked (filhas diretas de Exception, fora RuntimeException) exigem tratamento com try/catch ou declaração com throws; Unchecked (filhas de RuntimeException) não obrigam.', 1, NULL),
(35, 'Checked acontecem apenas em loops while, e Unchecked apenas em if.', 0, 'A classificação depende da hierarquia de herança da exceção (Exception vs RuntimeException), não da estrutura de controle.'),
(35, 'Unchecked não podem ser capturadas por blocos try/catch.', 0, 'Você PODE capturar exceções Unchecked com try/catch se quiser; o compilador apenas não te obriga.'),
(35, 'Checked herdam de Error e encerram a JVM imediatamente.', 0, 'Error representa falhas graves da JVM (como OutOfMemoryError) e também não é Checked.');

-- Q36
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(36, 8, 'V/F', 'Modo Prova', 0,
'Analise o código inspirado na Atividade 11a (Calculadora.dividir): "public static double dividir(double a, double b) { return a / b; }". Julgue a afirmação: "Em Java, dividir um número double por 0.0 (ex.: 10.0 / 0.0) NÃO lança ArithmeticException — diferente de divisão inteira (10 / 0) — e retorna Infinity, sendo necessário um if (b == 0) throw new IllegalArgumentException(...) se quisermos barrar a divisão por zero."',
NULL, NULL,
'Verdadeiro',
'Verdadeiro! Essa é uma pegadinha sutil de Java: 10 / 0 (inteiros) lança ArithmeticException, mas 10.0 / 0.0 (ponto flutuante IEEE 754) retorna Infinity (ou NaN para 0.0/0.0). Por isso é importante validar b == 0 manualmente em métodos com double!',
'Fique ligado na diferença entre int e double na divisão por zero em Java: int lança ArithmeticException; double produz Infinity ou NaN.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(36, 'Verdadeiro', 1, NULL),
(36, 'Falso', 0, 'Em ponto flutuante (double), Java segue o padrão IEEE 754 e retorna Infinity em vez de lançar ArithmeticException.');

-- ============================================================================
-- TÓPICO 9: LAMBDAS E STREAM API (Questões 37 a 40)
-- ============================================================================

-- Q37
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(37, 9, 'Pegadinha', 'Medio', 1,
'PEGADINHA CLÁSSICA DA LISTA DE STREAMS: Analise o código abaixo tentando remover números menores que 6 usando stream().filter(). Qual será o tamanho impresso ao final?',
'import java.util.*;

public class NotasStream {
    public static void main(String[] args) {
        List<Double> notas = new ArrayList<>(Arrays.asList(7.5, 4.0, 8.5, 3.5));
        notas.stream()
             .filter(n -> n >= 6.0);
        System.out.println(notas.size());
    }
}', NULL,
'4',
'Acertou em cheio! Há dois motivos importantes aqui: (1) Streams NÃO modificam a coleção original (princípio da imutabilidade); (2) filter() é uma operação intermediária (lazy) e, sem uma operação terminal (como .toList() ou .collect()), o pipeline nem sequer executa!',
'Lembre da questão de reflexão da Lista 16: operações como filter e map criam um novo fluxo de dados e nunca alteram a lista original por si sós.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(37, '2, pois apenas 7.5 e 8.5 passaram no filtro.', 0, 'A Stream não altera a lista original notas! E sem operação terminal (.toList() / .collect()), o filter nem executa.'),
(37, '4', 1, NULL),
(37, '0, pois o stream consome os elementos da lista.', 0, 'O fluxo não esvazia a coleção de origem.'),
(37, 'Erro de compilação porque falta collect() após filter().', 0, 'Embora seja inútil chamar filter() sem terminal, o compilador permite; o retorno apenas fica sendo um Stream<Double> ignorado.');

-- Q38
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(38, 9, 'Multipla Escolha', 'Medio', 0,
'Baseado no Exercício 2 da Lista 16 (Controle de Estoque), qual pipeline Stream retorna uma List<String> contendo apenas os nomes dos produtos com estoque disponível (quantidade > 0)?',
'class Produto {
    private String nome;
    private double preco;
    private int quantidade;
    // construtor e getters omitidos
    public String getNome() { return nome; }
    public int getQuantidade() { return quantidade; }
}', NULL,
'produtos.stream().filter(p -> p.getQuantidade() > 0).map(Produto::getNome).toList();',
'Perfeito! Primeiro filter(p -> p.getQuantidade() > 0) filtra os objetos Produto em estoque; depois map(Produto::getNome) transforma cada Produto em String (seu nome); por fim, toList() (ou collect(Collectors.toList())) materializa a List<String>.',
'Pense no pipeline como uma linha de montagem: stream() abre o fluxo -> filter() seleciona -> map() transforma o tipo -> toList()/collect() fecha e entrega a lista.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(38, 'produtos.stream().filter(p -> p.getQuantidade() > 0).map(Produto::getNome).toList();', 1, NULL),
(38, 'produtos.stream().map(p -> p.getQuantidade() > 0).filter(Produto::getNome).toList();', 0, 'Você inverteu map e filter! map(p -> p.getQuantidade() > 0) transformaria o fluxo em booleanos, e não dá para filtrar por getNome().'),
(38, 'produtos.stream().filter(p -> p.getQuantidade() > 0).toList();', 0, 'Faltou o map(Produto::getNome): esse código retornaria List<Produto> em vez de List<String>.'),
(38, 'produtos.stream().sorted().distinct().count();', 0, 'count() retorna um número long, não uma lista com os nomes.');

-- Q39
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(39, 9, 'Multipla Escolha', 'Modo Prova', 0,
'No desafio do Exercício 4 da Lista 16 (Análise de Vendas), queremos agrupar as vendas por vendedor e calcular a soma do faturamento (getValor()) de cada um em um Map<String, Double>. Qual expressão usa Collectors.groupingBy corretamente?',
'class Venda {
    public String getVendedor() { ... }
    public double getValor() { ... }
}', NULL,
'vendas.stream().collect(Collectors.groupingBy(Venda::getVendedor, Collectors.summingDouble(Venda::getValor)));',
'Excelente! Collectors.groupingBy aceita um classificador (Venda::getVendedor, que vira a chave do Map) e um coletor downstream (Collectors.summingDouble(Venda::getValor), que soma os valores de cada vendedor).',
'Quando precisar de "agrupar por X e somar/contar Y" em Streams, lembre da dupla: Collectors.groupingBy(chave, Collectors.summingDouble(...) ou counting()).');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(39, 'vendas.stream().collect(Collectors.groupingBy(Venda::getVendedor, Collectors.summingDouble(Venda::getValor)));', 1, NULL),
(39, 'vendas.stream().mapToDouble(Venda::getValor).sum();', 0, 'Isso soma o faturamento total geral (retorna um único double), sem agrupar por vendedor.'),
(39, 'vendas.stream().distinct().collect(Collectors.toList());', 0, 'distinct() remove duplicatas mantendo List<Venda>, não agrupa nem soma valores por vendedor.'),
(39, 'vendas.stream().filter(Venda::getVendedor).collect(Collectors.toMap());', 0, 'filter exige um Predicate (boolean), não uma String como getVendedor().');

-- Q40
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(40, 9, 'V/F', 'Facil', 0,
'Sobre Streams em Java: "Operações intermediárias (como filter, map, sorted e distinct) sempre retornam outro Stream e só são executadas quando uma operação terminal (como count, sum, forEach ou collect) é invocada no final do pipeline."',
NULL, NULL,
'Verdadeiro',
'Verdadeiro! Essa característica se chama avaliação preguiçosa (lazy evaluation). Operações intermediárias montam o pipeline, e apenas a operação terminal dispara o processamento dos elementos.',
'Como distinguir na hora da prova: se retorna Stream<T>, é intermediária (lazy); se retorna void, número, boolean, Optional ou coleção (List/Map), é terminal!');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(40, 'Verdadeiro', 1, NULL),
(40, 'Falso', 0, 'Esse comportamento lazy é uma das bases da Stream API, exatamente como perguntado na Questão de Reflexão 3 da Lista 16.');
