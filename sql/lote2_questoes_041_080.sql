-- ============================================================================
-- Lote 2: Questões 41 a 80
-- Baseado nos slides e listas de POO Java (Prof. Bruno Ferreira / Java 21)
-- ============================================================================

-- ============================================================================
-- TÓPICO 1: FUNDAMENTOS (Questões 41 a 45)
-- ============================================================================

-- Q41
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(41, 1, 'Multipla Escolha', 'Facil', 0,
'Na Atividade em Sala 09, um exercício pede uma função que receba o ano de nascimento e o ano atual e retorne a idade. Qual assinatura e retorno em Java estão corretos para esse método?',
NULL, NULL,
'public static int calcularIdade(int anoNasc, int anoAtual) { return anoAtual - anoNasc; }',
'Correto! Como o enunciado pede para "calcular e retornar" a idade (um número inteiro), o tipo de retorno deve ser int (não void) e o método precisa da instrução return.',
'Diferencie bem na prova: "mostrar/imprimir dentro do método" costuma usar void + System.out.println; "calcular e retornar" exige um tipo de retorno (int, double, String...) e return.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(41, 'public static void calcularIdade(int anoNasc, int anoAtual) { return anoAtual - anoNasc; }', 0, 'Métodos declarados como void não podem retornar um valor com return expressao;.'),
(41, 'public static int calcularIdade(int anoNasc, int anoAtual) { return anoAtual - anoNasc; }', 1, NULL),
(41, 'public static int calcularIdade(int anoNasc, int anoAtual) { System.out.println(anoAtual - anoNasc); }', 0, 'Um método com tipo de retorno int é obrigado a terminar com return de um valor inteiro, apenas imprimir não satisfaz o compilador.'),
(41, 'public static String calcularIdade() { return anoAtual - anoNasc; }', 0, 'Faltaram os parâmetros de entrada e a subtração de inteiros resulta em int, não em String.');

-- Q42
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(42, 1, 'Pegadinha', 'Medio', 1,
'PEGADINHA DE PARÂMETROS: Observe o método dobrar e a troca de referência em Java abaixo. O que será impresso no console?',
'class Caixa {
    int valor = 10;
}

public class TesteParam {
    static void alterar(int n, Caixa c) {
        n = n * 2;
        c.valor = 50;
        c = new Caixa();
        c.valor = 99;
    }

    public static void main(String[] args) {
        int x = 5;
        Caixa minhaCaixa = new Caixa();
        alterar(x, minhaCaixa);
        System.out.println(x + " - " + minhaCaixa.valor);
    }
}', NULL,
'5 - 50',
'Excelente! Em Java, toda passagem de parâmetro é por valor: para tipos primitivos (int x), copia-se o número 5, então n = n * 2 não muda x. Para objetos, copia-se a referência (endereço): c.valor = 50 altera o mesmo objeto de minhaCaixa; porém, c = new Caixa() apenas faz a cópia local c apontar para outro objeto, deixando minhaCaixa intacta em 50!',
'Regra de ouro: alterar atributos pelo parâmetro (c.valor = 50) afeta o objeto original; reatribuir a variável do parâmetro (c = new Caixa()) nunca muda a variável fora do método.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(42, '10 - 99', 0, 'Nem x muda (primitivo é copiado por valor), nem minhaCaixa passa a apontar para o new Caixa() criado dentro de alterar().'),
(42, '5 - 99', 0, 'Quando o método executa c = new Caixa(), a variável local c passa a apontar para um novo objeto, sem afetar minhaCaixa do main.'),
(42, '5 - 50', 1, NULL),
(42, '10 - 50', 0, 'O parâmetro n recebeu uma cópia do valor 5; multiplicar n por 2 não modifica a variável x do main.');

-- Q43
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(43, 1, 'Multipla Escolha', 'Medio', 0,
'Na Atividade 11a (ConstantesMatematicas e CalculadoraMatematica), como deve ser invocada corretamente a função estática calcularAreaCirculo(double raio) a partir do método main?',
'public class ConstantesMatematicas {
    public static final double PI = 3.14159;
}
public class CalculadoraMatematica {
    public static double calcularAreaCirculo(double raio) {
        return ConstantesMatematicas.PI * raio * raio;
    }
}', NULL,
'double area = CalculadoraMatematica.calcularAreaCirculo(7);',
'Correto! Métodos static pertencem à classe e são chamados usando NomeDaClasse.nomeDoMetodo(...), sem precisar dar new CalculadoraMatematica().',
'Métodos e constantes utilitários (como Math.sqrt(), Math.pow() e CalculadoraMatematica.calcularAreaCirculo()) são declarados static exatamente para serem usados direto pelo nome da classe.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(43, 'double area = CalculadoraMatematica.calcularAreaCirculo(7);', 1, NULL),
(43, 'double area = calcularAreaCirculo(7);', 0, 'Se o main estiver em outra classe (ex.: Principal), chamar sem o nome da classe causa erro de compilação (a menos que haja import static).'),
(43, 'double area = new CalculadoraMatematica.calcularAreaCirculo(7);', 0, 'Não se usa new para chamar um método estático; new serve apenas para chamar construtores de objetos.'),
(43, 'double area = ConstantesMatematicas.calcularAreaCirculo(7);', 0, 'O método calcularAreaCirculo foi definido na classe CalculadoraMatematica, não em ConstantesMatematicas.');

-- Q44
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(44, 1, 'V/F', 'Facil', 0,
'Julgue a afirmação sobre pacotes em Java: "Em um arquivo .java, a declaração package (por exemplo, package prodPlan;) deve aparecer obrigatoriamente antes de qualquer instrução import e antes da declaração da classe, podendo haver apenas comentários antes dela."',
NULL, NULL,
'Verdadeiro',
'Verdadeiro! A estrutura obrigatória de um arquivo fonte Java é: 1) package (se houver), 2) imports (se houver), 3) declaração da(s) classe(s)/interface(s).',
'Inverter a ordem colocando import antes de package gera erro de compilação imediato.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(44, 'Verdadeiro', 1, NULL),
(44, 'Falso', 0, 'A ordem rígida do compilador Java exige que package venha antes de import e antes das classes.');

-- Q45
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(45, 1, 'Multipla Escolha', 'Modo Prova', 0,
'Qual será a saída exata no console ao executar a classe OrdemExecucao abaixo?',
'public class OrdemExecucao {
    static {
        System.out.print("1 ");
    }

    public OrdemExecucao() {
        System.out.print("3 ");
    }

    public static void main(String[] args) {
        System.out.print("2 ");
        new OrdemExecucao();
        new OrdemExecucao();
    }
}', NULL,
'1 2 3 3 ',
'Perfeito! O bloco static executa uma única vez quando a classe é carregada pela JVM (imprime "1 "), antes mesmo do método main começar. Depois o main imprime "2 " e cada new OrdemExecucao() executa o construtor (imprimindo "3 " duas vezes).',
'Blocos/atributos static rodam apenas UMA vez (no carregamento da classe). Construtores rodam TODA vez que um objeto é criado com new.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(45, '2 1 3 1 3 ', 0, 'O bloco static roda apenas uma vez ao carregar a classe, antes do main e antes dos construtores.'),
(45, '1 2 3 3 ', 1, NULL),
(45, '1 3 2 3 ', 0, 'O construtor só executa quando new OrdemExecucao() é chamado dentro do main, ou seja, depois de imprimir "2 ".'),
(45, '2 3 3 ', 0, 'O bloco static não é ignorado: ele sempre executa automaticamente antes do main.');

-- ============================================================================
-- TÓPICO 2: ENCAPSULAMENTO, CONSTRUTORES E SOBRECARGA (Questões 46 a 50)
-- ============================================================================

-- Q46
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(46, 2, 'Multipla Escolha', 'Facil', 0,
'Baseado na classe Aluno da Atividade 10, o professor quer impedir que notas negativas ou maiores que 100 sejam gravadas no objeto. Qual implementação aplica corretamente o encapsulamento?',
'public class Aluno {
    private float notaTrabalho;
    // setter abaixo
}', NULL,
'public void setNotaTrabalho(float nota) { if (nota >= 0 && nota <= 100) { this.notaTrabalho = nota; } }',
'Correto! Com o atributo private e a validação dentro do método public setNotaTrabalho, garantimos que nenhuma classe externa consiga colocar um valor inválido fora da faixa [0, 100].',
'Encapsular não é apenas gerar get/set automáticos na IDE: é proteger o atributo com private e colocar regras de validação nos setters e construtores.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(46, 'public void setNotaTrabalho(float nota) { if (nota >= 0 && nota <= 100) { this.notaTrabalho = nota; } }', 1, NULL),
(46, 'public float notaTrabalho; com um comentário avisando para não colocar nota negativa.', 0, 'Comentários não impedem código externo de alterar um atributo public para -50.'),
(46, 'private void setNotaTrabalho(float nota) { this.notaTrabalho = nota; }', 0, 'Se o setter for private, nenhuma outra classe poderá chamá-lo, além de não validar a faixa [0, 100].'),
(46, 'public float getNotaTrabalho() { return 100; }', 0, 'Retornar um valor fixo no getter não impede que o atributo seja alterado incorretamente e ainda falsifica a leitura.');

-- Q47
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(47, 2, 'Pegadinha', 'Medio', 1,
'PEGADINHA DO CONSTRUTOR COM VOID: Analise atentamente a classe Carro abaixo. O que será impresso ao executar o método main?',
'public class Carro {
    private String modelo = "Sem modelo";

    public void Carro() {
        this.modelo = "Fusca";
    }

    public static void main(String[] args) {
        Carro c = new Carro();
        System.out.println(c.modelo);
    }
}', NULL,
'Sem modelo',
'Caiu direitinho quem achou que era Fusca — mas você acertou! Ao colocar "void" antes de Carro(), ele deixou de ser um construtor e virou um MÉTODO comum chamado Carro(). Como não há construtor explícito, o Java usou o construtor padrão vazio e manteve "Sem modelo"!',
'Regra fundamental: construtor NUNCA tem tipo de retorno (nem void!). Se tiver void, vira um método normal e o compilador nem acusa erro — é uma armadilha silenciosa de prova!');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(47, 'Fusca', 0, 'public void Carro() tem o tipo de retorno void, portanto NÃO é um construtor! Ele não é executado pelo new Carro().'),
(47, 'Sem modelo', 1, NULL),
(47, 'Erro de compilação: construtor não pode ter void.', 0, 'O compilador Java aceita public void Carro() como um método comum (embora dê apenas um aviso em algumas IDEs), e gera o construtor padrão vazio.'),
(47, 'null', 0, 'O atributo já foi inicializado na declaração com "Sem modelo".');

-- Q48
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(48, 2, 'UML para Codigo', 'Medio', 0,
'Observe o diagrama UML da classe ContaBancaria. Qual código Java implementa fielmente os modificadores de acesso, o construtor e a lógica de proteção do método sacar?',
NULL,
'classDiagram
    class ContaBancaria {
        -titular : String
        -saldo : double
        +ContaBancaria(titular : String, saldoInicial : double)
        +getSaldo() double
        +depositar(valor : double) void
        +sacar(valor : double) boolean
    }',
'Atributos titular e saldo como private; construtor e métodos getSaldo, depositar e sacar como public, onde sacar verifica if (valor > 0 && valor <= saldo).',
'Perfeito! No diagrama UML, "-" indica private para titular e saldo, e "+" indica public para o construtor e métodos. O método sacar retorna boolean indicando se o saque foi autorizado (saldo suficiente) ou recusado.',
'Sempre confira o tipo de retorno após os dois pontos no UML: +sacar(valor : double) boolean significa public boolean sacar(double valor).');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(48, 'Atributos titular e saldo como private; construtor e métodos getSaldo, depositar e sacar como public, onde sacar verifica if (valor > 0 && valor <= saldo).', 1, NULL),
(48, 'Atributos titular e saldo como public e método sacar retornando void.', 0, 'No diagrama ambos os atributos têm "-" (private) e sacar retorna boolean.'),
(48, 'Classe ContaBancaria como interface, pois possui métodos sem implementação.', 0, 'Não há estereótipo <<interface>> e o diagrama mostra atributos de instância e construtor, que interfaces não possuem.'),
(48, 'Método ContaBancaria com tipo de retorno void e sem parâmetros.', 0, 'Construtores não têm retorno em Java e o diagrama especifica dois parâmetros: (titular : String, saldoInicial : double).');

-- Q49
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(49, 2, 'Multipla Escolha', 'Dificil', 0,
'Analise a sobrecarga de métodos na classe Conversor abaixo. Qual será a saída impressa no console?',
'public class Conversor {
    static void mostrar(long x) { System.out.print("long "); }
    static void mostrar(double x) { System.out.print("double "); }
    static void mostrar(Integer x) { System.out.print("Integer "); }

    public static void main(String[] args) {
        int a = 10;
        float b = 2.5f;
        mostrar(a);
        mostrar(b);
    }
}', NULL,
'long double ',
'Excelente! Na resolução de sobrecarga, Java prioriza ampliação primitiva (widening) antes de autoboxing! Por isso, int (a) é ampliado para long (não vai para Integer), e float (b) é ampliado para double.',
'Ordem de preferência do compilador Java ao escolher método sobrecarregado: 1º tipo exato -> 2º ampliação primitiva (int->long->float->double) -> 3º autoboxing (int->Integer) -> 4º varargs.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(49, 'Integer double ', 0, 'O compilador escolhe ampliação primitiva (int -> long) antes de fazer autoboxing (int -> Integer).'),
(49, 'long double ', 1, NULL),
(49, 'Erro de compilação: chamada ambígua para mostrar(a).', 0, 'Não há ambiguidade porque long é um tipo primitivo mais próximo de int na hierarquia de ampliação do que double e antes de Integer.'),
(49, 'double double ', 0, 'Como existe uma versão para long, int amplia primeiro para o menor supertipo numérico disponível (long).');

-- Q50
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(50, 2, 'V/F', 'Medio', 0,
'Julgue a afirmação: "Em Java, um construtor pode ser declarado como private (como ocorre na classe java.lang.Math ou no padrão Singleton). Isso impede que outras classes instanciem diretamente objetos dessa classe usando new."',
NULL, NULL,
'Verdadeiro',
'Verdadeiro! Construtores aceitam qualquer modificador de acesso (public, protected, default ou private). Torná-lo private bloqueia new Classe() fora da própria classe.',
'Um ótimo uso de construtor private é em classes que só possuem métodos static (não faz sentido instanciá-las) ou para controlar quantas instâncias existem (Singleton).');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(50, 'Verdadeiro', 1, NULL),
(50, 'Falso', 0, 'Java permite perfeitamente declarar construtores private para impedir instanciação externa.');

-- ============================================================================
-- TÓPICO 3: RELACIONAMENTOS E UML (Questões 51 a 54)
-- ============================================================================

-- Q51
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(51, 3, 'UML para Codigo', 'Medio', 0,
'Baseado na Atividade 11/12 (Garagem e Carro), observe o diagrama UML abaixo com agregação (losango vazio). Como a classe Garagem deve armazenar os carros?',
NULL,
'classDiagram
    class Carro {
        -placa : String
        -modelo : String
        +getPlaca() String
    }
    class Garagem {
        -nome : String
        -carros : Carro[]
        +estacionar(c : Carro) void
        +retirar(placa : String) void
    }
    Garagem "1" o-- "0..*" Carro : abriga',
'Garagem possui um atributo privado Carro[] carros (ou List<Carro>) e recebe instâncias de Carro criadas externamente via estacionar(Carro c).',
'Correto! Na agregação (o--), Garagem apenas abriga objetos Carro que já podem existir independentemente dela (um carro pode entrar e sair da garagem e continuar existindo!).',
'Lembre do significado de o-- (agregação): o carro não é destruído quando sai da garagem; ele é criado fora e passado para estacionar(Carro c).');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(51, 'Garagem possui um atributo privado Carro[] carros (ou List<Carro>) e recebe instâncias de Carro criadas externamente via estacionar(Carro c).', 1, NULL),
(51, 'Garagem deve herdar de Carro usando extends Carro.', 0, 'Garagem "tem" carros (agregação o--), Garagem NÃO "é um" carro (herança).'),
(51, 'Carro deve conter um vetor de Garagem como constante final.', 0, 'A multiplicidade 0..* está do lado de Carro, indicando que uma Garagem abriga vários Carros.'),
(51, 'Garagem não pode ter construtor porque possui associação 0..*.', 0, 'Garagem precisa normalmente de um construtor (inclusive para inicializar o vetor new Carro[5] ou ArrayList<>()).');

-- Q52
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(52, 3, 'Multipla Escolha', 'Medio', 0,
'Analise o enum StatusPedido abaixo com atributo e construtor. O que será impresso no console?',
'public enum StatusPedido {
    PENDENTE(1), PAGO(2), ENVIADO(3);

    private int codigo;

    StatusPedido(int codigo) {
        this.codigo = codigo;
    }

    public int getCodigo() { return codigo; }

    public static void main(String[] args) {
        StatusPedido s = StatusPedido.PAGO;
        System.out.println(s.name() + ":" + s.getCodigo());
    }
}', NULL,
'PAGO:2',
'Correto! Enums em Java são classes especiais que podem ter atributos, métodos e construtores (sempre private, mesmo sem escrever private). StatusPedido.PAGO tem name() = "PAGO" e codigo = 2.',
'Lembre: você não pode chamar new StatusPedido(2) no main; as constantes do enum são criadas uma única vez na definição do próprio enum.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(52, 'PAGO:2', 1, NULL),
(52, 'Erro de compilação: enum não pode ter construtor nem métodos.', 0, 'Em Java, enums podem ter atributos, construtores privados e métodos normalmente.'),
(52, 'Erro de compilação: faltou public no construtor StatusPedido(int codigo).', 0, 'Na verdade, colocar public em construtor de enum é PROIBIDO! Construtores de enum são sempre private (ou sem modificador, que equivale a private).'),
(52, '1:2', 0, 's.name() retorna o nome exato da constante declarada ("PAGO"); quem retornaria o índice 1 seria s.ordinal().');

-- Q53
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(53, 3, 'Pegadinha', 'Dificil', 1,
'PEGADINHA DE REFERÊNCIAS COMPARTILHADAS: Duas vendas foram associadas ao mesmo objeto Cliente. Qual será a saída no console?',
'class Cliente {
    String nome;
    Cliente(String nome) { this.nome = nome; }
}
class Venda {
    Cliente cliente;
    Venda(Cliente cliente) { this.cliente = cliente; }
}
public class Loja {
    public static void main(String[] args) {
        Cliente c = new Cliente("Ana");
        Venda v1 = new Venda(c);
        Venda v2 = new Venda(c);
        v1.cliente.nome = "Ana Maria";
        System.out.println(v2.cliente.nome);
    }
}', NULL,
'Ana Maria',
'Acertou! Tanto v1.cliente quanto v2.cliente apontam para o MESMO objeto Cliente na memória heap (pois só houve um new Cliente("Ana")). Alterar o nome através de v1 reflete imediatamente em v2!',
'Variáveis de objeto em Java guardam referências (ponteiros), não cópias do objeto. Se duas classes associam o mesmo objeto sem cloná-lo, ambas veem as alterações feitas nele.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(53, 'Ana', 0, 'Não foi feita nenhuma cópia do objeto Cliente; v1.cliente e v2.cliente apontam exatamente para a mesma instância na memória.'),
(53, 'Ana Maria', 1, NULL),
(53, 'null', 0, 'O atributo nome nunca recebeu null.'),
(53, 'Erro de compilação: v1 e v2 não podem apontar para o mesmo Cliente.', 0, 'Vários objetos podem referenciar o mesmo objeto livremente (multiplicidade 0..* para 1).');

-- Q54
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(54, 3, 'V/F', 'Facil', 0,
'Julgue a afirmação sobre o Diagrama de Classes UML: "A multiplicidade 1..* em uma associação entre Pedido e ItemPedido indica que um Pedido deve possuir pelo menos um ItemPedido (um ou muitos)."',
NULL, NULL,
'Verdadeiro',
'Verdadeiro! Na notação UML: "1" = exatamente um; "0..1" = zero ou um; "0..*" ou "*" = zero ou muitos; "1..*" = um ou muitos (pelo menos um).',
'Leia a multiplicidade na ponta oposta da seta: Pedido (1) *-- (1..*) ItemPedido significa que 1 Pedido tem de 1 a muitos Itens.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(54, 'Verdadeiro', 1, NULL),
(54, 'Falso', 0, '1..* em UML significa literalmente "no mínimo 1 e no máximo muitos (ilimitado)".');

-- ============================================================================
-- TÓPICO 4: HERANÇA (Questões 55 a 59)
-- ============================================================================

-- Q55
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(55, 4, 'Multipla Escolha', 'Facil', 0,
'Sobre o funcionamento da herança em Java (extends), qual afirmação é VERDADEIRA?',
NULL, NULL,
'Atributos private da superclasse existem no objeto da subclasse, mas não são acessíveis diretamente pelo nome na subclasse (exigem getters/setters ou super).',
'Correto! O encapsulamento private é respeitado até mesmo pelas subclasses. Se a subclasse precisar acessar diretamente um atributo do pai, ele deve ser protected (ou acessado via getters/setters públicos/protegidos).',
'Cuidado com um mito comum: o objeto filho TEM os dados dos atributos private do pai dentro dele na memória, apenas não tem permissão direta de sintaxe para escrever this.atributoPrivadoDoPai.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(55, 'A subclasse herda automaticamente todos os construtores da superclasse, dispensando reescrevê-los.', 0, 'Construtores NÃO são herdados! Cada subclasse precisa definir seus próprios construtores (chamando super(...)).'),
(55, 'Atributos private da superclasse existem no objeto da subclasse, mas não são acessíveis diretamente pelo nome na subclasse (exigem getters/setters ou super).', 1, NULL),
(55, 'Em Java uma subclasse pode usar extends ClasseA, ClasseB para herdar de duas classes.', 0, 'Java não suporta herança múltipla de classes; só pode haver uma classe após extends.'),
(55, 'A palavra super() pode ser chamada em qualquer linha do construtor, inclusive no final.', 0, 'A chamada super(...) deve ser obrigatoriamente a PRIMEIRA instrução do construtor da subclasse.');

-- Q56
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(56, 4, 'Pegadinha', 'Medio', 1,
'PEGADINHA DA POSIÇÃO DO SUPER: O código abaixo tenta inicializar um atributo da subclasse antes de chamar o construtor da superclasse. O que acontece?',
'class Pessoa {
    protected String nome;
    public Pessoa(String nome) { this.nome = nome; }
}

class Estudante extends Pessoa {
    private String curso;

    public Estudante(String nome, String curso) {
        this.curso = curso;
        super(nome);
    }
}', NULL,
'Erro de compilação: a chamada super(nome) precisa ser obrigatoriamente a primeira linha do construtor.',
'Na mosca! Em Java, a superclasse deve ser inicializada antes de a subclasse mexer em seus próprios atributos. Por isso, o compilador exige que super(...) seja a primeira instrução executável do construtor.',
'Se você vir super(...) em qualquer linha que não seja a primeira do construtor, já sabe: erro de compilação na certa!');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(56, 'Compila normalmente porque this.curso não depende de nome.', 0, 'O compilador Java impõe sintaticamente que super(...) seja a primeira instrução do construtor, sem exceções neste padrão.'),
(56, 'Erro de compilação: a chamada super(nome) precisa ser obrigatoriamente a primeira linha do construtor.', 1, NULL),
(56, 'Compila, mas lança RuntimeException ao instanciar Estudante.', 0, 'A ordem de super(...) é verificada estaticamente em tempo de compilação.'),
(56, 'Compila se trocar super(nome) por Pessoa(nome).', 0, 'Não é possível invocar o construtor do pai pelo nome da classe dentro do construtor filho; só via super(...).');

-- Q57
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(57, 4, 'Multipla Escolha', 'Dificil', 0,
'Analise o código com ocultação de membro static e atributo (hiding). Qual será a saída no console?',
'class Pai {
    String tipo = "Pai";
    static void saudar() { System.out.print("OlaPai "); }
}

class Filho extends Pai {
    String tipo = "Filho";
    static void saudar() { System.out.print("OlaFilho "); }
}

public class Teste {
    public static void main(String[] args) {
        Pai obj = new Filho();
        System.out.print(obj.tipo + " ");
        obj.saudar();
    }
}', NULL,
'Pai OlaPai ',
'Excelente! Atributos e métodos static NÃO sofrem polimorfismo (vinculação dinâmica) em Java — eles sofrem apenas ocultação (hiding) e são resolvidos pelo TIPO DA VARIÁVEL (Pai), não pelo objeto instanciado (Filho)!',
'Apenas métodos de instância (sem static) têm polimorfismo! Atributos e métodos static olham para o tipo declarado à esquerda do "=" (Pai obj).');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(57, 'Filho OlaFilho ', 0, 'Isso só aconteceria para métodos de instância. Atributos e métodos static não são polimórficos e usam o tipo da referência (Pai).'),
(57, 'Pai OlaFilho ', 0, 'O método saudar() é static, logo não usa vinculação dinâmica; também resolve pelo tipo da referência Pai.'),
(57, 'Pai OlaPai ', 1, NULL),
(57, 'Erro de compilação: Filho não pode redeclarar tipo nem saudar().', 0, 'O compilador permite ocultar atributos e métodos static, embora não seja boa prática.');

-- Q58
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(58, 4, 'Multipla Escolha', 'Modo Prova', 0,
'Na herança multinível abaixo (A -> B -> C), qual será a saída impressa no console ao criar new C()?',
'class A {
    A() { System.out.print("A "); }
}
class B extends A {
    B() { System.out.print("B "); }
}
class C extends B {
    C() { System.out.print("C "); }
    public static void main(String[] args) {
        new C();
    }
}', NULL,
'A B C ',
'Correto! Mesmo sem escrever super() explicitamente, o compilador insere super() na primeira linha de C() (que chama B()) e na primeira linha de B() (que chama A()). Assim, a execução sobe até o topo e imprime da raiz para a folha: A B C.',
'Cadeia de construtores na herança: sempre constrói do ancestral mais alto (Object -> A -> B) até a classe mais específica (C).');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(58, 'C B A ', 0, 'C() chama B() antes do seu println, e B() chama A() antes do seu println. Logo A imprime primeiro.'),
(58, 'A B C ', 1, NULL),
(58, 'C ', 0, 'Todo construtor de subclasse chama o construtor da superclasse automaticamente via super() implícito.'),
(58, 'Erro de compilação: faltou escrever super() em B e C.', 0, 'Como A e B têm construtores sem parâmetros, o compilador insere super() automaticamente.');

-- Q59
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(59, 4, 'V/F', 'Facil', 0,
'Julgue a afirmação: "Em Java, uma classe pode ter no máximo uma superclasse direta usando extends, porém uma superclasse pode ter quantas subclasses diretas forem necessárias (ex.: Motor e Parafuso ambos herdando de Parte)."',
NULL, NULL,
'Verdadeiro',
'Verdadeiro! Herança simples significa que cada classe filha tem 1 único pai direto. Mas um mesmo pai pode ter vários filhos (como Parte -> Motor e Parafuso na Atividade 14).',
'Pense em árvore genealógica de classes: um pai pode ter muitos filhos, mas em Java cada classe tem apenas um pai direto.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(59, 'Verdadeiro', 1, NULL),
(59, 'Falso', 0, 'Uma superclasse pode ser estendida por quantas subclasses quisermos; a restrição é apenas uma subclasse ter dois pais via extends.');

-- ============================================================================
-- TÓPICO 5: CLASSES ABSTRATAS E INTERFACES (Questões 60 a 63)
-- ============================================================================

-- Q60
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(60, 5, 'Multipla Escolha', 'Facil', 0,
'Uma classe declarada como abstract é obrigada a possuir pelo menos um método abstract?',
NULL, NULL,
'Não. Uma classe abstract pode conter apenas métodos concretos (com corpo), servindo para impedir que seja instanciada diretamente com new.',
'Correto! Por outro lado, o inverso é obrigatório: se uma classe tiver pelo menos UM método abstract, a classe inteira precisa ser declarada abstract!',
'Guarde a assimetria: Método abstract -> obriga classe abstract. Classe abstract -> NÃO obriga ter método abstract.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(60, 'Sim, caso contrário o compilador acusa erro.', 0, 'O compilador só exige abstract na classe se houver método abstract, nunca o contrário.'),
(60, 'Não. Uma classe abstract pode conter apenas métodos concretos (com corpo), servindo para impedir que seja instanciada diretamente com new.', 1, NULL),
(60, 'Sim, e todos os seus atributos também precisam ser abstract.', 0, 'Não existem atributos abstract em Java.'),
(60, 'Não, mas nesse caso ela passa a poder ser instanciada com new.', 0, 'Qualquer classe marcada com abstract nunca pode ser instanciada diretamente com new, mesmo sem métodos abstratos.');

-- Q61
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(61, 5, 'Pegadinha', 'Medio', 1,
'PEGADINHA DA VISIBILIDADE NA INTERFACE: O desenvolvedor implementou a interface Autenticavel abaixo, mas esqueceu o modificador public no método. O que ocorre?',
'interface Autenticavel {
    boolean autenticar(String senha);
}

class Usuario implements Autenticavel {
    boolean autenticar(String senha) {
        return "1234".equals(senha);
    }
}', NULL,
'Erro de compilação: o método na interface é implicitamente public, e na classe Usuario ficou com visibilidade package-private (mais restrita).',
'Pegadinha clássica! Todo método abstrato de uma interface é automaticamente public abstract, mesmo sem você escrever public. Ao implementar na classe, você NÃO pode reduzir a visibilidade — o método precisa ser obrigatoriamente public!',
'Ao implementar uma interface, sempre coloque public na assinatura dos métodos implementados, senão o Java acusa "attempting to assign weaker access privileges".');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(61, 'Compila normalmente porque na interface também não foi escrito public.', 0, 'Mesmo omitido, em interfaces todo método sem static/private é public por padrão.'),
(61, 'Erro de compilação: o método na interface é implicitamente public, e na classe Usuario ficou com visibilidade package-private (mais restrita).', 1, NULL),
(61, 'Compila, mas retorna sempre false.', 0, 'O compilador barra a redução de visibilidade antes da execução.'),
(61, 'Erro de compilação porque a interface não usou a palavra abstract.', 0, 'Em interfaces, a palavra abstract também é implícita e opcional.');

-- Q62
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(62, 5, 'UML para Codigo', 'Dificil', 0,
'Analise o diagrama UML abaixo em que Relatorio implementa duas interfaces. Qual declaração Java está correta e o que é verdadeiro sobre o atributo VERSAO da interface?',
NULL,
'classDiagram
    class Imprimivel {
        <<interface>>
        +VERSAO : int
        +imprimir() void
    }
    class Exportavel {
        <<interface>>
        +exportarPDF() void
    }
    class Relatorio {
        +imprimir() void
        +exportarPDF() void
    }
    Imprimivel <|.. Relatorio
    Exportavel <|.. Relatorio',
'class Relatorio implements Imprimivel, Exportavel; e VERSAO na interface é automaticamente public static final (constante).',
'Perfeito! Interfaces suportam implementação múltipla separada por vírgula (implements Imprimivel, Exportavel), e qualquer campo declarado dentro de uma interface é obrigatoriamente uma constante (public static final).',
'Interfaces não guardam estado de instância! Qualquer variável declarada dentro de uma interface vira automaticamente public static final.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(62, 'class Relatorio implements Imprimivel, Exportavel; e VERSAO na interface é automaticamente public static final (constante).', 1, NULL),
(62, 'class Relatorio extends Imprimivel, Exportavel; e VERSAO é um atributo de instância.', 0, 'Classes usam implements para interfaces, e interfaces não possuem atributos de instância.'),
(62, 'class Relatorio implements Imprimivel implements Exportavel;', 0, 'A sintaxe correta usa a palavra implements uma única vez seguida das interfaces separadas por vírgula.'),
(62, 'Erro de modelagem: em Java uma classe só pode implementar uma única interface.', 0, 'Uma classe pode implementar quantas interfaces precisar.');

-- Q63
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(63, 5, 'V/F', 'Medio', 0,
'Julgue a afirmação: "Em Java, uma interface pode herdar de várias outras interfaces usando extends (ex.: public interface SuperControlador extends Leitor, Gravador), combinando todos os contratos em um só."',
NULL, NULL,
'Verdadeiro',
'Verdadeiro! Diferente de classes (que só estendem 1 classe), uma interface pode usar extends com várias interfaces separadas por vírgula — porque interfaces não herdam estado múltiplo de implementação conflitante.',
'Lembre do trio de palavras: Classe -> extends 1 Classe | Classe -> implements N Interfaces | Interface -> extends N Interfaces.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(63, 'Verdadeiro', 1, NULL),
(63, 'Falso', 0, 'Herança múltipla entre interfaces via extends é totalmente permitida em Java.');

-- ============================================================================
-- TÓPICO 6: POLIMORFISMO E VINCULAÇÃO DINÂMICA (Questões 64 a 67)
-- ============================================================================

-- Q64
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(64, 6, 'Multipla Escolha', 'Medio', 0,
'Baseado no exercício 3 da Atividade 14 (Gerente +10% e Programador +20%), qual será o valor impresso ao executar o laço polimórfico abaixo?',
'abstract class Funcionario {
    protected double salario;
    public Funcionario(double salario) { this.salario = salario; }
    public abstract void aumentaSalario();
    public double getSalario() { return salario; }
}
class Gerente extends Funcionario {
    public Gerente(double s) { super(s); }
    @Override public void aumentaSalario() { salario *= 1.10; }
}
class Programador extends Funcionario {
    public Programador(double s) { super(s); }
    @Override public void aumentaSalario() { salario *= 1.20; }
}
public class Empresa {
    public static void main(String[] args) {
        Funcionario[] equipe = { new Gerente(5000), new Programador(4000) };
        for (Funcionario f : equipe) {
            f.aumentaSalario();
        }
        System.out.println(equipe[0].getSalario() + " | " + equipe[1].getSalario());
    }
}', NULL,
'5500.0 | 4800.0',
'Correto! Por vinculação dinâmica, equipe[0] executa o aumento de 10% do Gerente (5000 * 1.10 = 5500.0) e equipe[1] executa o aumento de 20% do Programador (4000 * 1.20 = 4800.0).',
'A grande vantagem desse código é que o laço for não precisa de nenhum if (f instanceof Gerente) — o polimorfismo despacha automaticamente a regra certa!');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(64, '5000.0 | 4000.0', 0, 'Os salários foram alterados dentro dos métodos aumentaSalario() sobrescritos.'),
(64, '5500.0 | 4800.0', 1, NULL),
(64, '6000.0 | 4400.0', 0, 'Você trocou as porcentagens (20% no Gerente e 10% no Programador).'),
(64, 'Erro de compilação: Funcionario[] não pode armazenar Gerente nem Programador.', 0, 'Por upcasting, um array do supertipo abstract Funcionario[] aceita instâncias de todas as suas subclasses concretas.');

-- Q65
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(65, 6, 'Pegadinha', 'Dificil', 1,
'PEGADINHA DO TIPO DA REFERÊNCIA: Mesmo que o objeto na memória seja um Gerente, o que acontece ao tentar chamar aprovarFerias() usando uma variável do tipo Funcionario?',
'class Funcionario {
    public String getNome() { return "Func"; }
}
class Gerente extends Funcionario {
    public void aprovarFerias() { System.out.println("Ferias aprovadas"); }
}
public class Teste {
    public static void main(String[] args) {
        Funcionario f = new Gerente();
        f.aprovarFerias();
    }
}', NULL,
'Erro de compilação: o compilador olha o tipo declarado da variável f (Funcionario), e Funcionario não possui o método aprovarFerias().',
'Acertou! Em tempo de compilação, o Java valida os métodos disponíveis olhando EXCLUSIVAMENTE para o tipo da variável (Funcionario). Como aprovarFerias() só existe em Gerente, o compilador bloqueia — mesmo que em runtime o objeto seja Gerente!',
'Dica de ouro: Tipo da VARIÁVEL (esquerda) = define quais métodos podem ser chamados. Tipo do OBJETO (new à direita) = define qual @Override executa.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(65, 'Imprime "Ferias aprovadas" porque o objeto real é Gerente.', 0, 'Vinculação dinâmica só escolhe entre implementações de um método que JÁ exista no tipo da referência (Funcionario).'),
(65, 'Erro de compilação: o compilador olha o tipo declarado da variável f (Funcionario), e Funcionario não possui o método aprovarFerias().', 1, NULL),
(65, 'Compila, mas lança NoSuchMethodError em execução.', 0, 'Java é fortemente tipada: ausência de método no tipo da referência é detectada na compilação.'),
(65, 'Compila se colocar @Override em aprovarFerias().', 0, 'Colocar @Override causaria erro também em Gerente, pois não há método aprovarFerias() na superclasse para sobrescrever.');

-- Q66
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(66, 6, 'Multipla Escolha', 'Modo Prova', 0,
'Analise a chamada encadeada de métodos com vinculação dinâmica abaixo. Qual será a saída impressa no console?',
'class Conta {
    public double getTaxa() { return 10.0; }
    public double calcularDesconto() {
        return 100.0 - this.getTaxa();
    }
}
class ContaPremium extends Conta {
    @Override
    public double getTaxa() { return 2.0; }
}
public class Banco {
    public static void main(String[] args) {
        Conta c = new ContaPremium();
        System.out.println(c.calcularDesconto());
    }
}', NULL,
'98.0',
'Excelente! ContaPremium herda calcularDesconto() de Conta. Quando calcularDesconto() executa this.getTaxa(), "this" em execução é uma ContaPremium! Logo, a vinculação dinâmica invoca getTaxa() de ContaPremium (2.0), resultando em 100.0 - 2.0 = 98.0.',
'Esse padrão (Template Method) é muito cobrado em provas: um método herdado da classe pai chama outro método via this; em runtime, ele chama a versão @Override da classe filha!');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(66, '90.0', 0, 'Como o objeto real é ContaPremium, this.getTaxa() dentro de calcularDesconto() chama o @Override de ContaPremium (2.0), não o de Conta (10.0).'),
(66, '98.0', 1, NULL),
(66, 'Erro de compilação: ContaPremium não implementou calcularDesconto().', 0, 'Como calcularDesconto() é concreto em Conta, ContaPremium o herda automaticamente.'),
(66, '2.0', 0, 'O main chama c.calcularDesconto(), que faz 100.0 - 2.0.');

-- Q67
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(67, 6, 'V/F', 'Medio', 0,
'Julgue a afirmação sobre Polimorfismo (slide 13): "Quando declaramos uma variável do tipo de uma interface (ex.: Pagavel p = new Boleto();), também estamos aplicando polimorfismo e vinculação dinâmica ao invocar p.getValorPagamento()."',
NULL, NULL,
'Verdadeiro',
'Verdadeiro! O polimorfismo por subtipo funciona tanto com superclasses (concretas ou abstratas) quanto com interfaces. Em tempo de execução, p.getValorPagamento() executa a versão da classe concreta atribuída a p.',
'Programar voltado para interfaces (Pagavel p = ...) é uma das melhores práticas da Orientação a Objetos!');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(67, 'Verdadeiro', 1, NULL),
(67, 'Falso', 0, 'Interfaces são um dos principais mecanismos para aplicar polimorfismo em Java.');

-- ============================================================================
-- TÓPICO 7: GENERICS E COLLECTIONS (Questões 68 a 71)
-- ============================================================================

-- Q68
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(68, 7, 'Multipla Escolha', 'Facil', 0,
'Conforme o slide 14 (Collections - List), em qual cenário a implementação LinkedList leva vantagem de desempenho sobre a ArrayList?',
NULL, NULL,
'Quando há muitas inserções e remoções nas extremidades (início/fim) ou no meio durante iteração com ListIterator.',
'Correto! ArrayList usa um array interno contíguo (ótimo para ler por índice lista.get(i) em O(1), mas lento para inserir/remover no início pois desloca todos os elementos). Já LinkedList usa nós duplamente encadeados (inserção/remoção nas pontas em O(1)).',
'Resumo de prova: muita leitura aleatória com get(i) -> ArrayList. Muitas inserções/remoções no começo ou fila/deque -> LinkedList.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(68, 'Quando precisamos acessar rapidamente elementos por índice com lista.get(5000).', 0, 'Para acesso por índice aleatório, ArrayList é O(1) e LinkedList é O(n) porque precisa percorrer os nós.'),
(68, 'Quando há muitas inserções e remoções nas extremidades (início/fim) ou no meio durante iteração com ListIterator.', 1, NULL),
(68, 'Quando queremos impedir automaticamente elementos duplicados.', 0, 'Tanto ArrayList quanto LinkedList permitem duplicatas; quem bloqueia duplicatas é Set.'),
(68, 'Quando queremos armazenar tipos primitivos int diretamente sem Wrapper Integer.', 0, 'Nenhuma coleção de Java Collections Framework armazena primitivos diretamente; todas usam Wrappers como Integer.');

-- Q69
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(69, 7, 'Pegadinha', 'Dificil', 1,
'PEGADINHA DE COLEÇÕES (REMOÇÃO NO FOR-EACH): O código abaixo tenta remover os números pares de uma ArrayList enquanto a percorre com for-each. O que acontece ao executar?',
'import java.util.*;

public class RemoveLista {
    public static void main(String[] args) {
        List<Integer> nums = new ArrayList<>(Arrays.asList(1, 2, 3, 4));
        for (Integer n : nums) {
            if (n % 2 == 0) {
                nums.remove(n);
            }
        }
        System.out.println(nums);
    }
}', NULL,
'Lança ConcurrentModificationException em tempo de execução.',
'Excelente! O laço for-each usa um Iterator por baixo dos panos. Chamar nums.remove(n) diretamente na lista enquanto o Iterator está ativo quebra a contagem interna de modificações e dispara ConcurrentModificationException!',
'Para remover itens de uma lista com segurança durante a varredura, use lista.removeIf(n -> n % 2 == 0); ou um Iterator explícito chamando it.remove().');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(69, 'Imprime [1, 3] normalmente.', 0, 'Alterar a estrutura da lista dentro de um for-each causa ConcurrentModificationException.'),
(69, 'Lança ConcurrentModificationException em tempo de execução.', 1, NULL),
(69, 'Erro de compilação: não pode chamar remove() dentro de if.', 0, 'O compilador permite, pois não sabe se a modificação quebrará o iterador; o erro explode ao executar.'),
(69, 'Imprime [1, 3, 4] pulando o 4.', 0, 'Isso ocorreria com for clássico de índice (for (int i = 0; ...)), não com for-each.');

-- Q70
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(70, 7, 'Multipla Escolha', 'Medio', 0,
'Analise o código usando TreeSet abaixo. Qual será exatamente a saída impressa no console?',
'import java.util.*;

public class TesteTreeSet {
    public static void main(String[] args) {
        Set<String> nomes = new TreeSet<>();
        nomes.add("Carlos");
        nomes.add("Ana");
        nomes.add("Bruno");
        nomes.add("Ana");
        System.out.println(nomes);
    }
}', NULL,
'[Ana, Bruno, Carlos]',
'Correto! Por ser um Set, TreeSet elimina a segunda tentativa de inserir "Ana" (sem duplicatas). E por ser uma árvore rubro-negra (Tree), ele mantém os elementos ordenados naturalmente (ordem alfabética para String).',
'Compare os 3 Sets: HashSet (sem ordem) | LinkedHashSet (ordem de inserção) | TreeSet (ordenado via Comparable/Comparator). Todos proíbem duplicatas!');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(70, '[Carlos, Ana, Bruno]', 0, 'Essa seria a ordem de um LinkedHashSet (ordem de inserção). TreeSet ordena os elementos.'),
(70, '[Ana, Bruno, Carlos]', 1, NULL),
(70, '[Ana, Ana, Bruno, Carlos]', 0, 'Set nunca permite elementos duplicados.'),
(70, 'Erro em tempo de execução porque String não implementa Comparable.', 0, 'String implementa Comparable<String> nativamente em ordem alfabética (lexicográfica).');

-- Q71
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(71, 7, 'Pegadinha', 'Modo Prova', 1,
'PEGADINHA DO EQUALS SOBRECARREGADO EM LIST: Observe atentamente o parâmetro do método equals na classe Livro! Qual será a saída de lista.contains(...)?',
'import java.util.*;

class Livro {
    String titulo;
    Livro(String titulo) { this.titulo = titulo; }

    public boolean equals(Livro outro) {
        return this.titulo.equals(outro.titulo);
    }
}

public class Biblioteca {
    public static void main(String[] args) {
        List<Livro> lista = new ArrayList<>();
        lista.add(new Livro("Java"));
        System.out.println(lista.contains(new Livro("Java")));
    }
}', NULL,
'false',
'Pegadinha brilhante de prova! O método escrito foi public boolean equals(Livro outro) — isso é uma SOBRECARGA, não uma sobrescrita de Object.equals(Object)! Como ArrayList.contains() chama equals(Object), ele acaba chamando o método original de Object (que compara endereços com ==), retornando false!',
'Sempre use @Override em cima do método equals! Se você escrever @Override public boolean equals(Livro outro), o compilador avisa na hora que o parâmetro obrigatório é Object, não Livro.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(71, 'true', 0, 'ArrayList.contains() procura por equals(Object o), não por equals(Livro outro). Sem sobrescrever Object.equals(Object), compara referências.'),
(71, 'false', 1, NULL),
(71, 'Erro de compilação porque faltou @Override.', 0, 'Sem @Override o compilador aceita equals(Livro) como uma sobrecarga válida, gerando esse bug silencioso.'),
(71, 'Lança ClassCastException.', 0, 'Não há cast inválido nesse código; apenas Object.equals(Object) retorna false.');

-- ============================================================================
-- TÓPICO 8: TRATAMENTO DE EXCEÇÕES (Questões 72 a 75)
-- ============================================================================

-- Q72
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(72, 8, 'Multipla Escolha', 'Facil', 0,
'Qual exceção é lançada quando um atributo de objeto (como Professor professor na classe LivroDePresenca) não foi instanciado (está null) e o código tenta chamar professor.getNome()?',
NULL, NULL,
'NullPointerException',
'Correto! NullPointerException (uma exceção unchecked filha de RuntimeException) acontece sempre que tentamos acessar atributos ou invocar métodos em uma referência que vale null.',
'Por isso nos slides de Construtores o professor enfatiza instanciar objetos internos e arrays dentro do construtor: para evitar NullPointerException!');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(72, 'NullPointerException', 1, NULL),
(72, 'ArrayIndexOutOfBoundsException', 0, 'ArrayIndexOutOfBoundsException ocorre ao acessar uma posição inválida de um array (ex.: vetor[10] em um vetor de tamanho 10).'),
(72, 'IOException', 0, 'IOException ocorre em falhas de entrada/saída (leitura de arquivos, rede, etc.).'),
(72, 'ClassCastException', 0, 'ClassCastException ocorre ao tentar converter um objeto para uma classe incompatível.');

-- Q73
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(73, 8, 'Pegadinha', 'Modo Prova', 1,
'PEGADINHA DE EXCEÇÃO CHECKED INALCANÇÁVEL: Analise o bloco try/catch abaixo tentando se prevenir contra IOException em um simples println. O que acontece ao compilar?',
'import java.io.IOException;

public class TesteIO {
    public static void main(String[] args) {
        try {
            System.out.println("Ola Java");
        } catch (IOException e) {
            System.out.println("Erro de IO");
        }
    }
}', NULL,
'Erro de compilação: IOException é checked e nenhuma instrução dentro do bloco try pode lançá-la.',
'Acertou! Em Java, o compilador verifica se um bloco try pode realmente lançar uma exceção CHECKED antes de permitir um catch para ela. Como System.out.println não declara throws IOException, o catch (IOException) é inválido (erro: exception IOException is never thrown in body of corresponding try statement).',
'Atenção: essa restrição vale apenas para exceções CHECKED específicas (como IOException, SQLException). Capturar RuntimeException ou Exception genérico sempre compila.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(73, 'Compila e imprime "Ola Java" normalmente.', 0, 'O compilador Java barra catch de exceções checked que não podem ser lançadas pelo corpo do try.'),
(73, 'Erro de compilação: IOException é checked e nenhuma instrução dentro do bloco try pode lançá-la.', 1, NULL),
(73, 'Compila e imprime "Erro de IO".', 0, 'println não lança IOException, e o código nem chega a compilar.'),
(73, 'Lança UnreachableCatchException em execução.', 0, 'Esse erro ocorre exclusivamente em tempo de compilação.');

-- Q74
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(74, 8, 'Multipla Escolha', 'Medio', 0,
'Qual trecho utiliza corretamente throw e throws em um método sacar que lança uma exceção verificada SaldoInsuficienteException?',
NULL, NULL,
'public void sacar(double valor) throws SaldoInsuficienteException { if (valor > saldo) throw new SaldoInsuficienteException("Saldo insuficiente"); }',
'Perfeito! "throws" (no plural) vai na assinatura do método avisando que ele pode repassar a exceção; "throw new ..." (no singular) vai dentro do corpo do método para realmente criar e disparar a exceção.',
'Macete fácil: throwS = na aSSinatura do método; throw = dentro do corpo lançando um "new Excecao()".');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(74, 'public void sacar(double valor) throw SaldoInsuficienteException { if (valor > saldo) throws new SaldoInsuficienteException("Saldo insuficiente"); }', 0, 'Você trocou as palavras: na assinatura é throws (com s) e no disparo do objeto é throw (sem s).'),
(74, 'public void sacar(double valor) throws SaldoInsuficienteException { if (valor > saldo) throw new SaldoInsuficienteException("Saldo insuficiente"); }', 1, NULL),
(74, 'public void sacar(double valor) { if (valor > saldo) throw SaldoInsuficienteException; }', 0, 'Faltou instanciar o objeto exceção com new e faltou declarar throws na assinatura (já que é checked).'),
(74, 'public void sacar(double valor) throws { return new SaldoInsuficienteException(); }', 0, 'Exceções são disparadas com throw, não retornadas com return, e throws exige o nome da classe da exceção.');

-- Q75
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(75, 8, 'V/F', 'Medio', 0,
'Julgue a afirmação sobre Herança e Exceções: "Ao sobrescrever (@Override) um método na subclasse, ela NÃO pode declarar no throws uma exceção checked nova ou mais genérica do que aquelas declaradas pelo método da superclasse."',
NULL, NULL,
'Verdadeiro',
'Verdadeiro! Pelo princípio do polimorfismo, quem chama superClasse.metodo() só está preparado para tratar as exceções declaradas na superclasse. A subclasse pode lançar menos exceções ou subclasses mais específicas, mas nunca uma checked mais ampla.',
'Exemplo: se o pai declara throws IOException, o filho pode declarar throws FileNotFoundException (subclasse) ou nenhuma throws, mas não pode declarar throws Exception.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(75, 'Verdadeiro', 1, NULL),
(75, 'Falso', 0, 'Se a subclasse pudesse lançar novas exceções checked mais amplas, o código polimórfico que usa a superclasse quebraria a segurança do compilador.');

-- ============================================================================
-- TÓPICO 9: LAMBDAS E STREAM API (Questões 76 a 80)
-- ============================================================================

-- Q76
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(76, 9, 'Multipla Escolha', 'Facil', 0,
'Conforme os slides 6 e 7 de "Lambdas e fluxos" (regras de sintaxe de lambdas em Java), qual das expressões lambda abaixo NÃO compila?',
NULL, NULL,
'(a, b) -> return a + b;',
'Correto! Conforme o slide 7: quando você usa a palavra-chave return no corpo da lambda, as chaves { } são OBRIGATÓRIAS: (a, b) -> { return a + b; }. Sem chaves, deve-se omitir o return: (a, b) -> a + b.',
'Regra de ouro da sintaxe lambda: ou usa expressão direta sem chaves e sem return: (x -> x * 2), ou usa bloco completo com chaves, return e ponto-e-vírgula: (x -> { return x * 2; }).');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(76, '(int a, int b) -> a + b', 0, 'Sintaxe 100% válida: parâmetros tipados e expressão única sem chaves nem return.'),
(76, 'x -> x * 2', 0, 'Sintaxe 100% válida: com um único parâmetro sem tipo explícito, os parênteses podem ser omitidos.'),
(76, '() -> System.out.println("Oi")', 0, 'Sintaxe 100% válida: parênteses vazios representam lista de parâmetros vazia.'),
(76, '(a, b) -> return a + b;', 1, NULL);

-- Q77
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(77, 9, 'Multipla Escolha', 'Medio', 0,
'No Exercício 3 da Lista 16 (Análise de Funcionários), pede-se para calcular a soma dos salários apenas dos funcionários do departamento "TI". Qual expressão com Stream API resolve corretamente o problema?',
'class Funcionario {
    public String getDepartamento() { ... }
    public double getSalario() { ... }
}', NULL,
'funcionarios.stream().filter(f -> f.getDepartamento().equals("TI")).mapToDouble(Funcionario::getSalario).sum();',
'Perfeito! Primeiro filtramos quem é de "TI" com filter(...), depois convertemos o fluxo de objetos para um fluxo primitivo de double com mapToDouble(Funcionario::getSalario) e somamos com a operação terminal sum().',
'Streams especializadas (IntStream, DoubleStream, LongStream) possuem métodos matemáticos diretos como sum(), average(), min() e max().');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(77, 'funcionarios.stream().filter(f -> f.getDepartamento().equals("TI")).mapToDouble(Funcionario::getSalario).sum();', 1, NULL),
(77, 'funcionarios.stream().filter(f -> f.getDepartamento() == "TI").sum();', 0, 'Stream<Funcionario> não tem método sum() sem antes extrair o double com mapToDouble, além de comparar String com == ser arriscado.'),
(77, 'funcionarios.stream().map(Funcionario::getSalario).filter(s -> s.equals("TI")).count();', 0, 'Depois do map(getSalario) você já perdeu o departamento e count() conta elementos em vez de somar salários.'),
(77, 'funcionarios.stream().sorted().collect(Collectors.toList());', 0, 'Isso apenas ordenaria funcionários sem filtrar por TI nem somar salários.');

-- Q78
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(78, 9, 'Pegadinha', 'Dificil', 1,
'PEGADINHA DO STREAM CONSUMIDO: O programador guardou um Stream em uma variável e tentou chamar duas operações terminais sobre ela. O que acontece?',
'import java.util.*;
import java.util.stream.*;

public class ReusoStream {
    public static void main(String[] args) {
        List<String> nomes = List.of("Ana", "Bruno", "Carla");
        Stream<String> fluxo = nomes.stream().filter(n -> n.length() > 3);
        System.out.println(fluxo.count());
        fluxo.forEach(System.out::println);
    }
}', NULL,
'Imprime 2 e depois lança IllegalStateException na linha fluxo.forEach(...).',
'Na mosca! Um Stream funciona como um fluxo de uso único (consumível). Assim que uma operação terminal (count()) é executada, o stream é fechado e qualquer nova operação sobre a mesma variável fluxo lança IllegalStateException!',
'Precisa fazer duas consultas nos mesmos dados? Crie um novo stream a partir da coleção original (nomes.stream()...) para cada pipeline.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(78, 'Imprime 2, Bruno e Carla normalmente.', 0, 'Depois que count() fecha o stream, chamar forEach() na mesma referência lança IllegalStateException.'),
(78, 'Imprime 2 e depois lança IllegalStateException na linha fluxo.forEach(...).', 1, NULL),
(78, 'Erro de compilação: não é possível guardar um Stream em variável.', 0, 'Guardar Stream em variável é totalmente permitido na compilação; o erro acontece em execução ao reutilizá-lo.'),
(78, 'Imprime 0 porque filter não foi coletado.', 0, 'count() é uma operação terminal válida e conta "Bruno" e "Carla" (2 elementos).');

-- Q79
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(79, 9, 'Multipla Escolha', 'Modo Prova', 0,
'No Exercício 5 da Lista 16 (Sistema de Biblioteca), queremos calcular o preço médio dos livros usando Streams: livros.stream().mapToDouble(Livro::getPreco).average(). Por que o método average() retorna OptionalDouble em vez de double diretamente?',
NULL, NULL,
'Porque a lista de livros pode estar vazia, e não existe média aritmética quando há zero elementos (OptionalDouble evita divisão por zero ou retorno enganoso).',
'Correto! Operações como average(), min() e max() em Streams podem não ter resultado caso o stream esteja vazio após os filtros. Por isso retornam Optional / OptionalDouble, permitindo tratar com .orElse(0.0) ou .ifPresent(...).',
'Ao usar .average(), .min() ou .max() em Streams, lembre sempre de extrair o valor com segurança usando .orElse(0.0) ou .getAsDouble() (quando tiver certeza que não é vazio).');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(79, 'Porque a lista de livros pode estar vazia, e não existe média aritmética quando há zero elementos (OptionalDouble evita divisão por zero ou retorno enganoso).', 1, NULL),
(79, 'Porque average() retorna uma lista com várias médias diferentes.', 0, 'OptionalDouble guarda no máximo UM único número double (ou fica vazio), não uma lista.'),
(79, 'Porque Java não possui tipo primitivo double.', 0, 'double é um dos tipos primitivos básicos de Java; o OptionalDouble existe apenas para representar presença ou ausência do resultado.'),
(79, 'Porque Lambdas só conseguem trabalhar com strings e não com médias numéricas.', 0, 'Streams numéricos (DoubleStream, IntStream) trabalham diretamente com números primitivos.');

-- Q80
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(80, 9, 'V/F', 'Medio', 0,
'Julgue a afirmação sobre Streams: "A operação intermediária distinct() em uma Stream<Produto> compara os objetos usando equals() e hashCode() para eliminar repetições. Se Produto não sobrescrever esses métodos, dois objetos com mesmo nome e preço continuarão sendo tratados como diferentes."',
NULL, NULL,
'Verdadeiro',
'Verdadeiro! Assim como HashSet, o distinct() da Stream API baseia-se em equals() e hashCode(). Sem sobrescrevê-los na classe Produto, cada new Produto(...) tem identidade própria na memória.',
'Sempre que precisar remover objetos repetidos com distinct() ou colocá-los em HashSet, confira se a classe implementou equals() e hashCode()!');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(80, 'Verdadeiro', 1, NULL),
(80, 'Falso', 0, 'distinct() usa exatamente equals() e hashCode() para saber quando dois elementos do Stream são iguais.');
