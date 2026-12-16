-- ============================================================================
-- Lote 6: Questões Abertas "Implemente o Metodo" (Questões 201 a 220)
-- Baseado nas provas e atividades de sala de POO Java (Prof. Bruno Ferreira)
-- ============================================================================

-- Q201 (Tópico 1 - Fundamentos)
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica, criterios_codigo) VALUES
(201, 1, 'Implemente o Metodo', 'Facil', 0,
'IMPLEMENTE O MÉTODO (Atividade em Sala 09 #3): Implemente o método estático calcularIdade que recebe o anoNascimento e o anoAtual (ambos int), calcula e retorna a idade da pessoa como int. Caso anoAtual seja menor que anoNascimento, retorne 0.',
'public class PessoaUtil {
    // Implemente o metodo public static int calcularIdade(int anoNascimento, int anoAtual)
    
}', NULL,
'public static int calcularIdade(int anoNascimento, int anoAtual) {
    if (anoAtual < anoNascimento) {
        return 0;
    }
    return anoAtual - anoNascimento;
}',
'Perfeito! Você declarou o método como public static int, validou a borda (anoAtual < anoNascimento retornando 0) e usou return anoAtual - anoNascimento.',
'Lembre-se da diferença entre método com retorno (int + return) e método void (apenas imprime). Confira também a ordem dos parâmetros.',
'[
  {"label": "Assinatura correta: public static int calcularIdade(int ..., int ...)", "regex": "public\\s+static\\s+int\\s+calcularIdade\\s*\\(\\s*int\\s+\\w+\\s*,\\s*int\\s+\\w+\\s*\\)", "dica": "Escreva exatamente: public static int calcularIdade(int anoNascimento, int anoAtual)"},
  {"label": "Tratamento para anoAtual menor que anoNascimento retornando 0", "regex": "if\\s*\\(.*<.*\\)[\\s\\S]*return\\s+0\\s*;", "dica": "Adicione um if verificando se anoAtual < anoNascimento para retornar 0."},
  {"label": "Retorno da diferença entre anoAtual e anoNascimento", "regex": "return\\s+[^;]*-\\s*[^;]+;", "dica": "Use return anoAtual - anoNascimento; ao final do método."}
]');

-- Q202 (Tópico 1 - Fundamentos)
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica, criterios_codigo) VALUES
(202, 1, 'Implemente o Metodo', 'Medio', 0,
'IMPLEMENTE O CONSTRUTOR (Atividade 11a #1): Na classe Cliente abaixo, o atributo id deve ser gerado automaticamente de forma incremental (1, 2, 3...) a cada novo objeto criado, usando o atributo static contador. Implemente o construtor public Cliente(String nome, String endereco).',
'public class Cliente {
    private static int contador = 0;
    private int id;
    private String nome;
    private String endereco;

    // Implemente o construtor public Cliente(String nome, String endereco)
    
}', NULL,
'public Cliente(String nome, String endereco) {
    contador++;
    this.id = contador;
    this.nome = nome;
    this.endereco = endereco;
}',
'Excelente! Como contador é static, ele é compartilhado por todas as instâncias. Ao incrementá-lo no construtor (contador++) e copiar para this.id, cada Cliente ganha um identificador único sequencial.',
'Não esqueça de incrementar o contador estático antes (ou usando ++contador) e usar this.nome = nome; para diferenciar atributo de parâmetro.',
'[
  {"label": "Assinatura do construtor public Cliente(String ..., String ...)", "regex": "public\\s+Cliente\\s*\\(\\s*String\\s+\\w+\\s*,\\s*String\\s+\\w+\\s*\\)", "dica": "Construtores não têm retorno (nem void) e têm o mesmo nome da classe: public Cliente(String nome, String endereco)."},
  {"label": "Incrementa o contador estático e atribui ao id do objeto", "regex": "(contador\\s*\\+\\+|\\+\\+\\s*contador|contador\\s*\\+=\\s*1|contador\\s*=\\s*contador\\s*\\+\\s*1)[\\s\\S]*id\\s*=\\s*contador|id\\s*=\\s*\\+\\+\\s*contador", "dica": "Incremente contador (contador++;) e atribua this.id = contador;."},
  {"label": "Inicializa this.nome e this.endereco", "regex": "this\\.nome\\s*=[\\s\\S]*this\\.endereco\\s*=", "dica": "Atribua this.nome = nome; e this.endereco = endereco;."}
]');

-- Q203 (Tópico 2 - Encapsulamento)
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica, criterios_codigo) VALUES
(203, 2, 'Implemente o Metodo', 'Facil', 0,
'IMPLEMENTE O MÉTODO (Atividade 10 #2): Na classe Aluno, implemente o método public float calculaMedia() que calcula e retorna a média ponderada considerando que prova1 e prova2 têm peso 2.5f cada e trabalho tem peso 2.0f (soma dos pesos = 7.0f).',
'public class Aluno {
    private String nome;
    private float prova1;
    private float prova2;
    private float trabalho;

    // Implemente public float calculaMedia()
    
}', NULL,
'public float calculaMedia() {
    return (prova1 * 2.5f + prova2 * 2.5f + trabalho * 2.0f) / 7.0f;
}',
'Correto! Na média ponderada, multiplica-se cada nota pelo seu respectivo peso e divide-se pela soma total dos pesos (2.5 + 2.5 + 2 = 7.0f).',
'Em Java, literais decimais como 2.5 são double por padrão; para retornar float sem erro de conversão, use o sufixo f (2.5f e 7.0f) ou faça cast (float).',
'[
  {"label": "Assinatura correta: public float calculaMedia()", "regex": "public\\s+float\\s+calculaMedia\\s*\\(\\s*\\)", "dica": "Declare exatamente: public float calculaMedia()."},
  {"label": "Multiplica provas por 2.5 e trabalho por 2", "regex": "prova1\\s*\\*\\s*2\\.5[fF]?[\\s\\S]*prova2\\s*\\*\\s*2\\.5[fF]?[\\s\\S]*trabalho\\s*\\*\\s*2", "dica": "Multiplique prova1 * 2.5f, prova2 * 2.5f e trabalho * 2.0f."},
  {"label": "Divide pela soma dos pesos (7) com return", "regex": "return\\s+\\([^;]+\\)\\s*/\\s*7(\\.0)?[fF]?\\s*;", "dica": "Coloque os termos somados entre parênteses e divida por 7.0f na instrução return."}
]');

-- Q204 (Tópico 2 - Encapsulamento e Construtores)
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica, criterios_codigo) VALUES
(204, 2, 'Implemente o Metodo', 'Medio', 0,
'IMPLEMENTE O MÉTODO (Slide 10 - LivroDePresenca): Implemente o método public void inserirAluno(String nome) para percorrer o array alunos e guardar o nome na primeira posição disponível (igual a null), parando o laço logo após inserir (com break ou return).',
'public class LivroDePresenca {
    private String[] alunos = new String[10];

    // Implemente public void inserirAluno(String nome)
    
}', NULL,
'public void inserirAluno(String nome) {
    for (int i = 0; i < alunos.length; i++) {
        if (alunos[i] == null) {
            alunos[i] = nome;
            break;
        }
    }
}',
'Excelente! O laço verifica posição por posição se alunos[i] == null; ao encontrar a primeira vaga, atribui alunos[i] = nome e interrompe com break (ou return) para não preencher todas as vagas com o mesmo aluno!',
'Se você esquecer o break/return após inserir alunos[i] = nome, o laço vai sobrescrever todas as posições vazias com o mesmo nome!',
'[
  {"label": "Assinatura correta: public void inserirAluno(String nome)", "regex": "public\\s+void\\s+inserirAluno\\s*\\(\\s*String\\s+\\w+\\s*\\)", "dica": "Declare: public void inserirAluno(String nome)."},
  {"label": "Percorre o array alunos usando alunos.length", "regex": "for\\s*\\([^;]*;[^;]*alunos\\.length", "dica": "Use um laço for clássico de 0 até alunos.length para poder atribuir alunos[i]."},
  {"label": "Verifica alunos[i] == null, atribui e interrompe com break ou return", "regex": "if\\s*\\(\\s*alunos\\[\\w+\\]\\s*==\\s*null\\s*\\)[\\s\\S]*alunos\\[\\w+\\]\\s*=\\s*\\w+\\s*;[\\s\\S]*(break|return)\\s*;", "dica": "Dentro do if (alunos[i] == null), faça alunos[i] = nome; e logo depois break; (ou return;)."}
]');

-- Q205 (Tópico 2 - Sobrecarga de Construtores)
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica, criterios_codigo) VALUES
(205, 2, 'Implemente o Metodo', 'Dificil', 0,
'IMPLEMENTE A SOBRECARGA DE CONSTRUTORES (Atividade 12 #1): Na classe Cachorro, implemente DOIS construtores sobrecarregados: um construtor vazio que chama o segundo construtor passando "Sem Nome" e idade 0 via this(...), e o segundo construtor public Cachorro(String nome, int idade).',
'public class Cachorro {
    private String nome;
    private int idade;

    // Implemente os dois construtores sobrecarregados
    
}', NULL,
'public Cachorro() {
    this("Sem Nome", 0);
}

public Cachorro(String nome, int idade) {
    this.nome = nome;
    this.idade = idade;
}',
'Perfeito! O encadeamento de construtores com this("Sem Nome", 0) evita duplicação de lógica e demonstra domínio da sobrecarga (overload) de construtores.',
'Lembre-se: this(...) deve ser sempre a primeira instrução dentro do construtor.',
'[
  {"label": "Construtor vazio public Cachorro() chamando this(...)", "regex": "public\\s+Cachorro\\s*\\(\\s*\\)\\s*\\{\\s*this\\s*\\(", "dica": "No construtor vazio public Cachorro(), chame this(\"Sem Nome\", 0); na primeira linha."},
  {"label": "Construtor completo public Cachorro(String ..., int ...)", "regex": "public\\s+Cachorro\\s*\\(\\s*String\\s+\\w+\\s*,\\s*int\\s+\\w+\\s*\\)", "dica": "Implemente o segundo construtor: public Cachorro(String nome, int idade)."},
  {"label": "Inicializa this.nome e this.idade no construtor completo", "regex": "this\\.nome\\s*=[\\s\\S]*this\\.idade\\s*=", "dica": "Atribua this.nome = nome; e this.idade = idade;."}
]');

-- Q206 (Tópico 3 - Relacionamentos e UML)
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica, criterios_codigo) VALUES
(206, 3, 'Implemente o Metodo', 'Medio', 0,
'IMPLEMENTE A PARTIR DO UML (Atividade 12 #9): Observe o diagrama de Venda e Produto. Implemente o método public double calcularTotal() na classe Venda somando os preços de todos os produtos não nulos do vetor produtos.',
'public class Venda {
    private Produto[] produtos = new Produto[10];

    // Implemente public double calcularTotal()
    
}',
'classDiagram
    class Produto {
        -nome : String
        -preco : double
        +getPreco() double
    }
    class Venda {
        -produtos : Produto[]
        +calcularTotal() double
    }
    Venda "1" o-- "0..*" Produto : contem',
'public double calcularTotal() {
    double total = 0.0;
    for (Produto p : produtos) {
        if (p != null) {
            total += p.getPreco();
        }
    }
    return total;
}',
'Excelente! Como o vetor produtos tem 10 posições e nem todas podem estar preenchidas, a verificação if (p != null) protege contra NullPointerException, e p.getPreco() respeita o encapsulamento de Produto.',
'Nunca acesse p.preco diretamente quando o atributo é private ("-") no UML: use o getter p.getPreco()! E proteja contra posições null do vetor.',
'[
  {"label": "Assinatura correta: public double calcularTotal()", "regex": "public\\s+double\\s+calcularTotal\\s*\\(\\s*\\)", "dica": "Declare exatamente: public double calcularTotal()."},
  {"label": "Verifica p != null antes de chamar getPreco()", "regex": "!=\\s*null", "dica": "Adicione if (p != null) ou if (produtos[i] != null) para evitar NullPointerException nas vagas vazias."},
  {"label": "Usa getPreco() e retorna o total acumulado", "regex": "getPreco\\s*\\(\\s*\\)[\\s\\S]*return\\s+\\w+\\s*;", "dica": "Some p.getPreco() em um acumulador double total e finalize com return total;."}
]');

-- Q207 (Tópico 3 - Relacionamentos / equals)
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica, criterios_codigo) VALUES
(207, 3, 'Implemente o Metodo', 'Medio', 0,
'IMPLEMENTE O MÉTODO EQUALS (Slide 11 e 14): Sobrescreva corretamente o método equals(Object obj) na classe Produto para que dois produtos sejam considerados iguais quando tiverem o mesmo codigo (int). Use @Override e proteja contra null/tipo inválido.',
'public class Produto {
    private int codigo;
    private String nome;

    // Implemente @Override public boolean equals(Object obj)
    
}', NULL,
'@Override
public boolean equals(Object obj) {
    if (this == obj) return true;
    if (!(obj instanceof Produto)) return false;
    Produto outro = (Produto) obj;
    return this.codigo == outro.codigo;
}',
'Perfeito! Você manteve o parâmetro obrigatório Object (evitando sobrecarga acidental), verificou o tipo com instanceof (que já protege contra null!) e comparou os códigos inteiros.',
'Atenção clássica de prova: o parâmetro de equals DEVE ser Object (não Produto), e sempre coloque @Override em cima!',
'[
  {"label": "Usa @Override e assinatura correta equals(Object ...)", "regex": "@Override[\\s\\S]*public\\s+boolean\\s+equals\\s*\\(\\s*Object\\s+\\w+\\s*\\)", "dica": "Escreva @Override acima de public boolean equals(Object obj). O parâmetro deve ser Object, não Produto."},
  {"label": "Verifica tipo/nulo com instanceof ou getClass()", "regex": "(instanceof\\s+Produto|getClass\\s*\\(\\))", "dica": "Use if (!(obj instanceof Produto)) return false; antes do cast."},
  {"label": "Compara o campo codigo entre this e o outro objeto", "regex": "codigo\\s*==\\s*\\w+\\.codigo", "dica": "Faça o cast para Produto e retorne this.codigo == outro.codigo;."}
]');

-- Q208 (Tópico 4 - Herança)
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica, criterios_codigo) VALUES
(208, 4, 'Implemente o Metodo', 'Facil', 0,
'IMPLEMENTE A SUBCLASSE (Atividade 15 #1): Dado que Ingresso tem protected double valor e construtor Ingresso(double valor), implemente na subclasse IngressoVIP o construtor que recebe (valor, valorAdicional) chamando super(valor) e o método toString() retornando "Total VIP: " + (valor + valorAdicional) (ou usando super.toString()).',
'public class IngressoVIP extends Ingresso {
    private double valorAdicional;

    // Implemente o construtor IngressoVIP(double valor, double valorAdicional) e @Override toString()
    
}', NULL,
'public IngressoVIP(double valor, double valorAdicional) {
    super(valor);
    this.valorAdicional = valorAdicional;
}

@Override
public String toString() {
    return super.toString() + " | Total VIP: " + (valor + valorAdicional);
}',
'Muito bem! Chamou super(valor) na 1ª linha do construtor para inicializar a superclasse e sobrescreveu toString() somando valor + valorAdicional.',
'Lembre sempre: super(valor) deve ser a primeira linha do construtor de IngressoVIP.',
'[
  {"label": "Construtor IngressoVIP(double, double) chamando super(...) na 1ª linha", "regex": "public\\s+IngressoVIP\\s*\\(\\s*double\\s+\\w+\\s*,\\s*double\\s+\\w+\\s*\\)\\s*\\{\\s*super\\s*\\(", "dica": "Crie public IngressoVIP(double valor, double valorAdicional) começando com super(valor);."},
  {"label": "Sobrescreve public String toString() somando valor e valorAdicional", "regex": "public\\s+String\\s+toString\\s*\\(\\s*\\)[\\s\\S]*return[\\s\\S]*(valor\\s*\\+\\s*valorAdicional|valorAdicional\\s*\\+\\s*valor)", "dica": "Implemente @Override public String toString() retornando uma String com a soma (valor + valorAdicional)."}
]');

-- Q209 (Tópico 4 - Herança)
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica, criterios_codigo) VALUES
(209, 4, 'Implemente o Metodo', 'Medio', 0,
'IMPLEMENTE O CONSTRUTOR E TOSTRING (Atividade 14 #4 - prodPlan): Motor herda de Parte(int codigo, String nome, float valor) e adiciona float potencia e int rpm. Implemente o construtor de Motor (mantendo a ordem dos parâmetros do pai primeiro) e o método toString() retornando os dados.',
'public class Motor extends Parte {
    private float potencia;
    private int rpm;

    // Implemente o construtor e toString()
    
}', NULL,
'public Motor(int codigo, String nome, float valor, float potencia, int rpm) {
    super(codigo, nome, valor);
    this.potencia = potencia;
    this.rpm = rpm;
}

@Override
public String toString() {
    return "Codigo: " + codigo + ", Nome: " + nome + ", Valor: " + valor + ", Potencia: " + potencia + ", RPM: " + rpm;
}',
'Excelente! Você manteve exatamente a ordem de parâmetros pedida na Atividade 14 (os de Parte primeiro, seguidos dos de Motor), invocando super(codigo, nome, valor) e implementando toString().',
'Confira a ordem dos parâmetros: (int codigo, String nome, float valor, float potencia, int rpm).',
'[
  {"label": "Construtor de Motor com 5 parâmetros na ordem correta", "regex": "public\\s+Motor\\s*\\(\\s*int\\s+\\w+\\s*,\\s*String\\s+\\w+\\s*,\\s*float\\s+\\w+\\s*,\\s*float\\s+\\w+\\s*,\\s*int\\s+\\w+\\s*\\)", "dica": "Receba (int codigo, String nome, float valor, float potencia, int rpm)."},
  {"label": "Chama super(codigo, nome, valor) na primeira linha", "regex": "\\{\\s*super\\s*\\([^,]+,[^,]+,[^)]+\\)\\s*;", "dica": "Na 1ª linha do construtor, chame super(codigo, nome, valor);."},
  {"label": "Implementa public String toString() com return", "regex": "public\\s+String\\s+toString\\s*\\(\\s*\\)[\\s\\S]*return\\s+", "dica": "Sobrescreva public String toString() retornando uma String com os dados do motor."}
]');

-- Q210 (Tópico 5 - Classes Abstratas e Interfaces)
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica, criterios_codigo) VALUES
(210, 5, 'Implemente o Metodo', 'Medio', 0,
'IMPLEMENTE A CLASSE CONCRETA DO UML (Atividade 14 #2): Dada a classe abstrata FormaGeometrica, implemente os métodos abstratos calcularArea() e calcularComprimento() na subclasse Circulo usando Math.PI e o atributo raio.',
'public class Circulo extends FormaGeometrica {
    private double raio;

    public Circulo(double raio) {
        this.raio = raio;
    }

    // Implemente calcularArea() e calcularComprimento()
    
}',
'classDiagram
    class FormaGeometrica {
        <<abstract>>
        +calcularArea() double*
        +calcularComprimento() double*
    }
    class Circulo {
        -raio : double
        +calcularArea() double
        +calcularComprimento() double
    }
    FormaGeometrica <|-- Circulo',
'@Override
public double calcularArea() {
    return Math.PI * raio * raio;
}

@Override
public double calcularComprimento() {
    return 2 * Math.PI * raio;
}',
'Perfeito! Toda subclasse concreta de FormaGeometrica é obrigada a implementar os dois métodos abstratos: área (PI * r²) e comprimento/circunferência (2 * PI * r).',
'Fórmulas geométricas clássicas: área = Math.PI * raio * raio; comprimento = 2 * Math.PI * raio.',
'[
  {"label": "Implementa public double calcularArea() com Math.PI e raio", "regex": "public\\s+double\\s+calcularArea\\s*\\(\\s*\\)[\\s\\S]*return[\\s\\S]*Math\\.PI[\\s\\S]*raio", "dica": "Implemente public double calcularArea() retornando Math.PI * raio * raio (ou Math.pow(raio, 2))."},
  {"label": "Implementa public double calcularComprimento() com 2 * Math.PI * raio", "regex": "public\\s+double\\s+calcularComprimento\\s*\\(\\s*\\)[\\s\\S]*return[\\s\\S]*2[\\s\\S]*Math\\.PI[\\s\\S]*raio", "dica": "Implemente public double calcularComprimento() retornando 2 * Math.PI * raio."}
]');

-- Q211 (Tópico 5 - Interfaces)
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica, criterios_codigo) VALUES
(211, 5, 'Implemente o Metodo', 'Dificil', 0,
'IMPLEMENTE A INTERFACE: A interface Pagavel exige o método public double getValorPagamento(). Implemente esse método na classe Boleto: se o booleano vencido for true, aplique 10% de multa sobre valorBase (* 1.10); caso contrário, retorne valorBase sem multa.',
'public interface Pagavel {
    double getValorPagamento();
}

public class Boleto implements Pagavel {
    private double valorBase;
    private boolean vencido;

    // Implemente public double getValorPagamento()
    
}', NULL,
'@Override
public double getValorPagamento() {
    if (vencido) {
        return valorBase * 1.10;
    }
    return valorBase;
}',
'Excelente! Você lembrou que o método da interface deve ser implementado como public na classe Boleto e aplicou a regra de 10% apenas quando vencido for true.',
'Cuidado clássico de interfaces: o modificador public é obrigatório na classe implementadora!',
'[
  {"label": "Assinatura obrigatória como public double getValorPagamento()", "regex": "public\\s+double\\s+getValorPagamento\\s*\\(\\s*\\)", "dica": "Use obrigatoriamente public double getValorPagamento() (sem public dá erro de compilação!)."},
  {"label": "Verifica se vencido é true e aplica 10% (* 1.10 ou + 0.10 * valorBase)", "regex": "if\\s*\\(\\s*vencido[\\s\\S]*(1\\.1|0\\.1)", "dica": "Verifique if (vencido) e retorne valorBase * 1.10; caso contrário, return valorBase;."}
]');

-- Q212 (Tópico 6 - Polimorfismo)
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica, criterios_codigo) VALUES
(212, 6, 'Implemente o Metodo', 'Medio', 0,
'IMPLEMENTE O MÉTODO POLIMÓRFICO (Atividade 14 #3): Na hierarquia Funcionario -> Gerente e Programador, sobrescreva o método aumentaSalario() na classe Programador para aumentar o atributo protected salario em 20% (* 1.20).',
'public class Programador extends Funcionario {
    public Programador(String nome, double salario) {
        super(nome, salario);
    }

    // Sobrescreva public void aumentaSalario() aumentando salario em 20%
    
}', NULL,
'@Override
public void aumentaSalario() {
    this.salario = this.salario * 1.20;
}',
'Correto! Como salario é protected em Funcionario, Programador pode modificá-lo diretamente com salario *= 1.20 (ou salario = salario * 1.20).',
'Atenção à porcentagem da Atividade 14: Gerente aumenta 10% (* 1.10) e Programador aumenta 20% (* 1.20).',
'[
  {"label": "Assinatura public void aumentaSalario()", "regex": "public\\s+void\\s+aumentaSalario\\s*\\(\\s*\\)", "dica": "Declare @Override public void aumentaSalario()."},
  {"label": "Atualiza salario aumentando em 20%", "regex": "salario\\s*(\\+=\\s*[^;]*0\\.2|\\*=\\s*1\\.2|=\\s*[^;]*salario\\s*\\*\\s*1\\.2|=\\s*[^;]*salario\\s*\\+\\s*[^;]*0\\.2)", "dica": "Atualize o atributo: salario *= 1.20; ou salario = salario * 1.20;."}
]');

-- Q213 (Tópico 6 - Polimorfismo e instanceof)
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica, criterios_codigo) VALUES
(213, 6, 'Implemente o Metodo', 'Modo Prova', 0,
'IMPLEMENTE A FOLHA POLIMÓRFICA (Slide 13): Implemente o método calcularTotalFolha(Empregado[] equipe) somando e.calcularSalario() de cada empregado (ignorando null) e somando ainda e.getBonus() (ou ((Gerente) e).getBonus()) somente quando e for instanceof Gerente.',
'public class FolhaDePagamento {
    // Implemente public double calcularTotalFolha(Empregado[] equipe)
    
}', NULL,
'public double calcularTotalFolha(Empregado[] equipe) {
    double total = 0.0;
    for (Empregado e : equipe) {
        if (e != null) {
            total += e.calcularSalario();
            if (e instanceof Gerente g) {
                total += g.getBonus();
            }
        }
    }
    return total;
}',
'Excelente! Você combinou vinculação dinâmica (e.calcularSalario()) com verificação segura de subtipo (instanceof Gerente) antes de acessar getBonus(), evitando ClassCastException.',
'Em provas, sempre verifique if (e instanceof Gerente) antes de converter para Gerente e chamar getBonus().',
'[
  {"label": "Assinatura public double calcularTotalFolha(Empregado[] equipe)", "regex": "public\\s+double\\s+calcularTotalFolha\\s*\\(\\s*Empregado\\s*\\[\\s*\\]\\s*\\w+\\s*\\)", "dica": "Declare public double calcularTotalFolha(Empregado[] equipe)."},
  {"label": "Soma calcularSalario() polimorficamente", "regex": "calcularSalario\\s*\\(\\s*\\)", "dica": "Chame e.calcularSalario() dentro do laço para somar no total."},
  {"label": "Usa instanceof Gerente para somar getBonus() com segurança", "regex": "instanceof\\s+Gerente[\\s\\S]*getBonus\\s*\\(\\s*\\)", "dica": "Verifique if (e instanceof Gerente) antes de somar getBonus()."},
  {"label": "Retorna o total acumulado", "regex": "return\\s+\\w+\\s*;", "dica": "Finalize o método com return total;."}
]');

-- Q214 (Tópico 7 - Collections e Comparable)
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica, criterios_codigo) VALUES
(214, 7, 'Implemente o Metodo', 'Medio', 0,
'IMPLEMENTE COMPARABLE (Slide 14): Para poder ordenar uma List<Produto> com Collections.sort(), implemente o método public int compareTo(Produto outro) na classe Produto ordenando pelo atributo double preco em ordem crescente (dica: Double.compare).',
'public class Produto implements Comparable<Produto> {
    private String nome;
    private double preco;

    // Implemente @Override public int compareTo(Produto outro)
    
}', NULL,
'@Override
public int compareTo(Produto outro) {
    return Double.compare(this.preco, outro.preco);
}',
'Perfeito! Usar Double.compare(this.preco, outro.preco) é a forma mais segura em Java, pois evita bugs de truncamento que aconteceriam ao fazer (int)(this.preco - outro.preco) quando a diferença é menor que 1 real (ex.: 10.90 - 10.20 = 0.70 -> (int) 0!).',
'Nunca faça return (int) (this.preco - outro.preco)! Diferenças como 0.50 viram 0 no cast para int, quebrando a ordenação. Use sempre Double.compare(this.preco, outro.preco).',
'[
  {"label": "Assinatura correta: public int compareTo(Produto outro)", "regex": "public\\s+int\\s+compareTo\\s*\\(\\s*Produto\\s+\\w+\\s*\\)", "dica": "Implemente @Override public int compareTo(Produto outro)."},
  {"label": "Compara this.preco com outro.preco usando Double.compare ou if/return -1/0/1", "regex": "(Double\\.compare\\s*\\([^,]+,[^)]+\\)|this\\.preco\\s*[<>]|preco\\s*[<>])", "dica": "Use return Double.compare(this.preco, outro.preco); (ou if/else retornando -1, 1 e 0)."}
]');

-- Q215 (Tópico 7 - HashSet equals/hashCode)
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica, criterios_codigo) VALUES
(215, 7, 'Implemente o Metodo', 'Dificil', 0,
'IMPLEMENTE EQUALS E HASHCODE PARA HASHSET: Para que um HashSet<Livro> não permita dois livros com o mesmo isbn (String), implemente ambos os métodos: equals(Object o) e hashCode() usando Objects.equals e Objects.hash.',
'import java.util.Objects;

public class Livro {
    private String isbn;
    private String titulo;

    // Implemente equals(Object o) e hashCode() baseados em isbn
    
}', NULL,
'@Override
public boolean equals(Object o) {
    if (this == o) return true;
    if (!(o instanceof Livro)) return false;
    Livro outro = (Livro) o;
    return Objects.equals(this.isbn, outro.isbn);
}

@Override
public int hashCode() {
    return Objects.hash(isbn);
}',
'Excelente! Implementando tanto equals(Object) quanto hashCode() baseados no mesmo campo isbn, o HashSet passa a identificar corretamente livros duplicados.',
'Lembre sempre do contrato: ambos equals() e hashCode() devem usar exatamente os mesmos atributos (neste caso, isbn).',
'[
  {"label": "Implementa public boolean equals(Object ...)", "regex": "public\\s+boolean\\s+equals\\s*\\(\\s*Object\\s+\\w+\\s*\\)", "dica": "Sobrescreva public boolean equals(Object o) comparando o campo isbn."},
  {"label": "Implementa public int hashCode() usando isbn", "regex": "public\\s+int\\s+hashCode\\s*\\(\\s*\\)[\\s\\S]*return[\\s\\S]*isbn", "dica": "Sobrescreva public int hashCode() retornando Objects.hash(isbn); (ou isbn.hashCode())."}
]');

-- Q216 (Tópico 7 - Map)
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica, criterios_codigo) VALUES
(216, 7, 'Implemente o Metodo', 'Modo Prova', 0,
'IMPLEMENTE COM HASHMAP: Implemente o método contarPorDepartamento(List<String> departamentos) que recebe uma lista de nomes de departamentos (ex.: ["TI", "RH", "TI"]) e retorna um Map<String, Integer> com a quantidade de ocorrências de cada um.',
'import java.util.*;

public class RelatorioRH {
    // Implemente public Map<String, Integer> contarPorDepartamento(List<String> departamentos)
    
}', NULL,
'public Map<String, Integer> contarPorDepartamento(List<String> departamentos) {
    Map<String, Integer> contagem = new HashMap<>();
    for (String dep : departamentos) {
        contagem.put(dep, contagem.getOrDefault(dep, 0) + 1);
    }
    return contagem;
}',
'Perfeito! Instanciar HashMap<>, percorrer a lista e usar contagem.put(dep, contagem.getOrDefault(dep, 0) + 1) resolve a contagem em O(n) de forma limpa.',
'Usar getOrDefault(dep, 0) + 1 evita ter que escrever if (contagem.containsKey(dep)) ... else ...!',
'[
  {"label": "Assinatura public Map<String, Integer> contarPorDepartamento(List<String> ...)", "regex": "public\\s+Map<String,\\s*Integer>\\s+contarPorDepartamento\\s*\\(\\s*List<String>\\s+\\w+\\s*\\)", "dica": "Declare public Map<String, Integer> contarPorDepartamento(List<String> departamentos)."},
  {"label": "Instancia HashMap e preenche a contagem com put", "regex": "new\\s+HashMap<[^>]*>\\s*\\(\\s*\\)[\\s\\S]*\\.put\\s*\\(", "dica": "Crie um HashMap<> e use mapa.put(dep, ...) dentro de um laço."},
  {"label": "Retorna o Map preenchido", "regex": "return\\s+\\w+\\s*;", "dica": "Finalize retornando o mapa criado."}
]');

-- Q217 (Tópico 8 - Tratamento de Exceções)
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica, criterios_codigo) VALUES
(217, 8, 'Implemente o Metodo', 'Facil', 0,
'IMPLEMENTE COM EXCEÇÃO (Atividade 11a #2): Na classe Calculadora, implemente public static double dividir(double a, double b) tratando a divisão por zero: se b == 0, lance throw new IllegalArgumentException("Divisão por zero"); caso contrário retorne a / b.',
'public class Calculadora {
    // Implemente public static double dividir(double a, double b)
    
}', NULL,
'public static double dividir(double a, double b) {
    if (b == 0) {
        throw new IllegalArgumentException("Divisao por zero");
    }
    return a / b;
}',
'Muito bem! Como em Java divisão de double por 0.0 retornaria Infinity sem lançar erro, validar if (b == 0) e disparar throw new IllegalArgumentException(...) protege a regra matemática.',
'Lembre: para lançar a exceção dentro do método usa-se "throw new ..." (sem o "s" no final).',
'[
  {"label": "Assinatura public static double dividir(double a, double b)", "regex": "public\\s+static\\s+double\\s+dividir\\s*\\(\\s*double\\s+\\w+\\s*,\\s*double\\s+\\w+\\s*\\)", "dica": "Declare public static double dividir(double a, double b)."},
  {"label": "Verifica se o divisor b == 0 e usa throw new", "regex": "if\\s*\\([^)]*==\\s*0(\\.0)?\\s*\\)[\\s\\S]*throw\\s+new\\s+\\w+Exception", "dica": "Use if (b == 0) { throw new IllegalArgumentException(\"...\"); }."},
  {"label": "Retorna a / b quando válido", "regex": "return\\s+\\w+\\s*/\\s*\\w+\\s*;", "dica": "Após o if, retorne a / b;."}
]');

-- Q218 (Tópico 8 - Exceção Checked + throws)
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica, criterios_codigo) VALUES
(218, 8, 'Implemente o Metodo', 'Medio', 0,
'IMPLEMENTE EXCEÇÃO CHECKED: Implemente o método public void sacar(double valor) throws SaldoInsuficienteException na classe ContaBancaria. Se valor > saldo, lance SaldoInsuficienteException; senão subtraia valor de saldo.',
'public class ContaBancaria {
    private double saldo;

    // Implemente public void sacar(double valor) throws SaldoInsuficienteException
    
}', NULL,
'public void sacar(double valor) throws SaldoInsuficienteException {
    if (valor > saldo) {
        throw new SaldoInsuficienteException("Saldo insuficiente");
    }
    this.saldo -= valor;
}',
'Excelente! Você declarou throws SaldoInsuficienteException na assinatura (por ser checked), usou throw new no corpo quando valor > saldo e atualizou o saldo quando válido.',
'Não confunda throws (na assinatura do método) com throw (dentro do if para disparar o objeto exceção).',
'[
  {"label": "Assinatura com throws SaldoInsuficienteException", "regex": "public\\s+void\\s+sacar\\s*\\(\\s*double\\s+\\w+\\s*\\)\\s+throws\\s+SaldoInsuficienteException", "dica": "Escreva public void sacar(double valor) throws SaldoInsuficienteException."},
  {"label": "Dispara throw new SaldoInsuficienteException quando valor > saldo", "regex": "if\\s*\\([^)]*>\\s*[^)]*\\)[\\s\\S]*throw\\s+new\\s+SaldoInsuficienteException", "dica": "Dentro de if (valor > saldo), dispare throw new SaldoInsuficienteException(\"...\");."},
  {"label": "Desconta valor do atributo saldo", "regex": "saldo\\s*(-=|=\\s*(this\\.)?saldo\\s*-)", "dica": "Subtraia o valor do saldo: this.saldo -= valor;."}
]');

-- Q219 (Tópico 9 - Lambdas e Stream API)
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica, criterios_codigo) VALUES
(219, 9, 'Implemente o Metodo', 'Medio', 0,
'IMPLEMENTE COM STREAM API (Lista 16 Ex. 2): Implemente o método listarNomesEmEstoque(List<Produto> produtos) retornando uma List<String> apenas com os nomes dos produtos cuja quantidade seja maior que zero, usando .stream(), .filter(), .map() e .toList() (ou collect).',
'import java.util.*;

public class EstoqueService {
    // Implemente public List<String> listarNomesEmEstoque(List<Produto> produtos)
    
}', NULL,
'public List<String> listarNomesEmEstoque(List<Produto> produtos) {
    return produtos.stream()
        .filter(p -> p.getQuantidade() > 0)
        .map(Produto::getNome)
        .toList();
}',
'Perfeito! Pipeline limpo e declarativo: stream() -> filter(quantidade > 0) -> map(getNome) -> toList(), sem alterar a lista original de produtos.',
'Lembre da ordem: primeiro filtre os Produto com getQuantidade() > 0, e só depois transforme em String com map(Produto::getNome).',
'[
  {"label": "Assinatura public List<String> listarNomesEmEstoque(List<Produto> ...)", "regex": "public\\s+List<String>\\s+listarNomesEmEstoque\\s*\\(\\s*List<Produto>\\s+\\w+\\s*\\)", "dica": "Declare public List<String> listarNomesEmEstoque(List<Produto> produtos)."},
  {"label": "Usa .stream() e .filter(...) com getQuantidade() > 0", "regex": "\\.stream\\s*\\(\\s*\\)[\\s\\S]*\\.filter\\s*\\([^)]*getQuantidade\\s*\\(\\s*\\)\\s*>\\s*0", "dica": "Filtre com .filter(p -> p.getQuantidade() > 0)."},
  {"label": "Mapeia para nome com .map(...) e finaliza com .toList() ou .collect(...)", "regex": "\\.map\\s*\\([^)]*getNome[\\s\\S]*(\\.(toList|collect)\\s*\\()", "dica": "Extraia os nomes com .map(Produto::getNome) e colete com .toList() ou .collect(Collectors.toList())."}
]');

-- Q220 (Tópico 9 - Lambdas e Stream API)
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica, criterios_codigo) VALUES
(220, 9, 'Implemente o Metodo', 'Modo Prova', 0,
'IMPLEMENTE O DESAFIO DE STREAMS (Lista 16 Ex. 4): Implemente o método faturamentoPorVendedor(List<Venda> vendas) usando Stream API com Collectors.groupingBy e Collectors.summingDouble para retornar um Map<String, Double> com o total vendido por cada vendedor.',
'import java.util.*;
import java.util.stream.*;

public class VendaService {
    // Implemente public Map<String, Double> faturamentoPorVendedor(List<Venda> vendas)
    
}', NULL,
'public Map<String, Double> faturamentoPorVendedor(List<Venda> vendas) {
    return vendas.stream()
        .collect(Collectors.groupingBy(
            Venda::getVendedor,
            Collectors.summingDouble(Venda::getValor)
        ));
}',
'Brilhante! Essa é exatamente a solução idiomática do desafio da Lista 16: Collectors.groupingBy agrupa pelo nome do vendedor (chave) e Collectors.summingDouble soma o valor das vendas daquele vendedor.',
'Se usasse Collectors.toMap sem função de merge, daria Duplicate key! Com groupingBy(..., summingDouble(...)) o agrupamento e a soma ficam diretos.',
'[
  {"label": "Assinatura public Map<String, Double> faturamentoPorVendedor(List<Venda> ...)", "regex": "public\\s+Map<String,\\s*Double>\\s+faturamentoPorVendedor\\s*\\(\\s*List<Venda>\\s+\\w+\\s*\\)", "dica": "Declare public Map<String, Double> faturamentoPorVendedor(List<Venda> vendas)."},
  {"label": "Usa .stream().collect(Collectors.groupingBy(...))", "regex": "\\.stream\\s*\\(\\s*\\)[\\s\\S]*\\.collect\\s*\\([\\s\\S]*groupingBy", "dica": "Chame vendas.stream().collect(Collectors.groupingBy(...))."},
  {"label": "Agrupa por getVendedor e soma getValor com summingDouble", "regex": "getVendedor[\\s\\S]*summingDouble[\\s\\S]*getValor", "dica": "Passe Venda::getVendedor e Collectors.summingDouble(Venda::getValor) para o groupingBy."}
]');
