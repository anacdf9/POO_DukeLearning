-- ============================================================================
-- Lote 5 (Final): Questões 161 a 200
-- Baseado nos slides e listas de POO Java (Prof. Bruno Ferreira / Java 21)
-- ============================================================================

-- ============================================================================
-- TÓPICO 1: FUNDAMENTOS (Questões 161 a 164)
-- ============================================================================

-- Q161
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(161, 1, 'Multipla Escolha', 'Facil', 0,
'Baseado nos slides de Datas (10a - Datas e Regex), os objetos da API java.time (como LocalDate) são imutáveis. Qual será a saída do código abaixo?',
'import java.time.LocalDate;

public class TesteData {
    public static void main(String[] args) {
        LocalDate hoje = LocalDate.of(2026, 12, 16);
        hoje.plusDays(10);
        System.out.println(hoje);
    }
}', NULL,
'2026-12-16',
'Correto! Por ser imutável, o método plusDays(10) NÃO altera o objeto hoje — ele devolve um NOVO LocalDate (2026-12-26) que foi descartado por não ter sido atribuído a uma variável.',
'Sempre que usar métodos de transformação em String ou LocalDate (plusDays, concat, toUpperCase), lembre-se de guardar o retorno: hoje = hoje.plusDays(10);!');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(161, '2026-12-26', 0, 'LocalDate é imutável; hoje.plusDays(10) retorna uma nova instância sem modificar a variável hoje.'),
(161, '2026-12-16', 1, NULL),
(161, '16/12/2026', 0, 'O toString() padrão de LocalDate segue o formato ISO-8601 (aaaa-MM-dd), não o formato brasileiro sem DateTimeFormatter.'),
(161, 'Erro de compilação: LocalDate não possui plusDays.', 0, 'LocalDate possui plusDays(), plusMonths(), plusYears(), todos retornando um novo LocalDate.');

-- Q162
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(162, 1, 'Pegadinha', 'Medio', 1,
'PEGADINHA DO CURTO-CIRCUITO (&&): Observe o operador lógico && e o pré-incremento ++x abaixo. Qual será exatamente o valor impresso?',
'public class CurtoCircuito {
    public static void main(String[] args) {
        int x = 5;
        if (x > 10 && ++x > 5) {
            System.out.print("Entrou ");
        }
        System.out.println("x=" + x);
    }
}', NULL,
'x=5',
'Acertou a pegadinha! O operador && faz avaliação em curto-circuito: como a 1ª condição (x > 10) já é false, o Java NEM AVALIA o lado direito (++x > 5)! Portanto, ++x nunca executa e x continua valendo 5.',
'Com "&&", se a esquerda for false, a direita não roda. Com "||", se a esquerda for true, a direita também não roda!');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(162, 'Entrou x=6', 0, 'Como x = 5, x > 10 é falso, então nunca entra no if e o curto-circuito impede ++x de rodar.'),
(162, 'x=6', 0, 'Você esqueceu do curto-circuito do &&: quando o primeiro lado do && já é falso, o segundo lado (++x > 5) não é executado!'),
(162, 'x=5', 1, NULL),
(162, 'Entrou x=5', 0, '5 não é maior que 10, logo o bloco do if não executa.');

-- Q163
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(163, 1, 'Multipla Escolha', 'Modo Prova', 0,
'Em um loop que precisa montar um relatório grande de texto com 20.000 linhas em Java, por que devemos preferir StringBuilder em vez de usar "relatorio += linha;" repetidamente?',
NULL, NULL,
'Porque String é imutável (cada += aloca um novo objeto String copiando tudo até então), enquanto StringBuilder modifica um buffer interno mutável de forma muito mais rápida.',
'Excelente! Concatenar String com += dentro de laços grandes gera complexidade quadrática O(n²) de cópias e pressiona o Garbage Collector; StringBuilder resolve em O(n).',
'Sempre use StringBuilder (com .append(...)) quando montar textos longos dentro de laços for/while.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(163, 'Porque String é imutável (cada += aloca um novo objeto String copiando tudo até então), enquanto StringBuilder modifica um buffer interno mutável de forma muito mais rápida.', 1, NULL),
(163, 'Porque String não aceita o operador += dentro de laços for.', 0, 'O operador += funciona em Strings dentro de laços, apenas tem custo alto de memória e tempo em grandes volumes.'),
(163, 'Porque StringBuilder converte automaticamente o texto para JSON.', 0, 'StringBuilder apenas constrói textos em buffer mutável, não formata JSON.'),
(163, 'Porque String só suporta até 255 caracteres.', 0, 'Strings em Java suportam textos muito maiores; o problema é apenas eficiência em concatenações repetidas.');

-- Q164
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(164, 1, 'V/F', 'Facil', 0,
'Julgue a afirmação sobre organização de arquivos Java: "Um mesmo arquivo .java pode declarar mais de uma classe, porém no máximo uma delas pode ser declarada como public, e o nome do arquivo deve coincidir exatamente com o nome dessa classe public."',
NULL, NULL,
'Verdadeiro',
'Verdadeiro! Se um arquivo tiver public class Livro { ... } e class Autor { ... } (sem public), o arquivo deve se chamar obrigatoriamente Livro.java.',
'Boas práticas em projetos reais: crie um arquivo .java separado para cada classe, mantendo o projeto organizado por pacotes.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(164, 'Verdadeiro', 1, NULL),
(164, 'Falso', 0, 'Essa é exatamente a regra do compilador javac para classes top-level em um arquivo fonte .java.');

-- ============================================================================
-- TÓPICO 2: ENCAPSULAMENTO, CONSTRUTORES E SOBRECARGA (Questões 165 a 169)
-- ============================================================================

-- Q165
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(165, 2, 'Multipla Escolha', 'Facil', 0,
'Unindo Encapsulamento (Aula 10) e Regex (Aula 10a), qual validação garante dentro do método setPlaca(String placa) que a placa segue o padrão antigo brasileiro (3 letras maiúsculas, hífen e 4 dígitos, ex.: ABC-1234)?',
NULL, NULL,
'if (placa != null && placa.matches("[A-Z]{3}-\\d{4}")) { this.placa = placa; }',
'Correto! Verificar primeiro placa != null evita NullPointerException e placa.matches("[A-Z]{3}-\\d{4}") valida exatamente 3 letras maiúsculas, hífen e 4 números.',
'Em Java, dentro de strings de código, a barra invertida da regex precisa ser escapada como "\\d" (dígito).');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(165, 'if (placa != null && placa.matches("[A-Z]{3}-\\d{4}")) { this.placa = placa; }', 1, NULL),
(165, 'if (placa.equals("[A-Z]{3}-\\d{4}")) { this.placa = placa; }', 0, 'equals() compara o texto literal "[A-Z]{3}-\\d{4}" em vez de avaliar expressão regular; para regex usa-se matches().'),
(165, 'if (placa == "[A-Z]{3}") { this.placa = placa; }', 0, '== compara endereço de String e não interpreta regex.'),
(165, 'if (placa.length() > 0) { this.placa = placa; }', 0, 'Verificar apenas tamanho maior que zero aceitaria qualquer texto inválido como "123".');

-- Q166
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(166, 2, 'UML para Codigo', 'Medio', 0,
'Analise o diagrama UML da classe Relogio abaixo, com 3 construtores sobrecarregados. Qual chamada no método main é INVÁLIDA (não compila)?',
NULL,
'classDiagram
    class Relogio {
        -hora : int
        -minuto : int
        +Relogio()
        +Relogio(h : int)
        +Relogio(h : int, m : int)
        +getHorario() String
    }',
'Relogio r = new Relogio(10, 30, 45);',
'Correto! O diagrama define construtores com 0, 1 e 2 parâmetros inteiros. Não existe nenhum construtor com 3 parâmetros (hora, minuto, segundo), logo new Relogio(10, 30, 45) não compila.',
'Sempre confira no diagrama UML a quantidade exata e os tipos dos parâmetros de cada construtor sobrecarregado.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(166, 'Relogio r = new Relogio();', 0, 'Existe o construtor +Relogio() sem parâmetros no diagrama.'),
(166, 'Relogio r = new Relogio(14);', 0, 'Existe o construtor +Relogio(h : int) com 1 parâmetro inteiro.'),
(166, 'Relogio r = new Relogio(14, 30);', 0, 'Existe o construtor +Relogio(h : int, m : int) com 2 parâmetros inteiros.'),
(166, 'Relogio r = new Relogio(10, 30, 45);', 1, NULL);

-- Q167
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(167, 2, 'Pegadinha', 'Dificil', 1,
'PEGADINHA DO THIS DENTRO DE THIS(...): O construtor vazio tenta chamar um método de instância calcularPadrao() como argumento de this(...). O que ocorre ao compilar?',
'public class Config {
    private int porta;

    public Config() {
        this(getPortaPadrao());
    }

    public Config(int porta) {
        this.porta = porta;
    }

    private int getPortaPadrao() { return 8080; }
}', NULL,
'Erro de compilação: não é permitido chamar método de instância (sem static) antes de super(...) ou this(...) concluir.',
'Pegadinha avançada clássica! Antes que o objeto termine a chamada a this(...) ou super(...), a referência "this" ainda não está pronta para uso — por isso você não pode chamar um método de instância como getPortaPadrao() ali (só funcionaria se getPortaPadrao() fosse static)!',
'Dentro dos parênteses de this(...) ou super(...), use apenas constantes, parâmetros ou métodos static.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(167, 'Compila e define porta = 8080.', 0, 'Como getPortaPadrao() não é static, ele exige "this" pronto — o que não existe antes de this(...) terminar.'),
(167, 'Erro de compilação: não é permitido chamar método de instância (sem static) antes de super(...) ou this(...) concluir.', 1, NULL),
(167, 'Lança NullPointerException em execução.', 0, 'O erro é capturado pelo compilador javac ("cannot reference this before supertype constructor has been called").'),
(167, 'Compila se getPortaPadrao() for public.', 0, 'A visibilidade não resolve; o método precisaria ser static (não pertencer à instância).');

-- Q168
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(168, 2, 'Multipla Escolha', 'Medio', 0,
'Na classe Pessoa abaixo, o atributo cpf foi declarado como "private final String cpf;" sem receber valor na linha da declaração (blank final). O que é obrigatório para o código compilar?',
'public class Pessoa {
    private final String cpf;
    private String nome;

    public Pessoa(String cpf) { this.cpf = cpf; }
    public Pessoa(String cpf, String nome) { /* ... */ }
}', NULL,
'Todo construtor da classe precisa garantir que cpf seja inicializado exatamente uma vez (diretamente ou chamando this(cpf)).',
'Correto! Um atributo final de instância não recebe valor padrão automático e não pode ficar sem atribuição. Todos os construtores precisam atribuí-lo (ou delegar com this(...) para um construtor que o atribua).',
'Blank final (atributo final sem valor inicial) é excelente para criar identificadores imutáveis como CPF ou matrícula, inicializados uma só vez no construtor.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(168, 'Todo construtor da classe precisa garantir que cpf seja inicializado exatamente uma vez (diretamente ou chamando this(cpf)).', 1, NULL),
(168, 'Criar um método public void setCpf(String cpf) para preencher depois.', 0, 'Atributos final NUNCA podem ser atribuídos dentro de setters comuns — apenas na declaração, bloco de instância ou construtor.'),
(168, 'Nada, pois o compilador inicializa campos final com null automaticamente.', 0, 'Campos final nunca recebem valor padrão implícito; exigem inicialização explícita.'),
(168, 'Declarar cpf como static.', 0, 'Se cpf fosse static, todas as pessoas teriam o mesmo CPF.');

-- Q169
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(169, 2, 'V/F', 'Medio', 0,
'Julgue a afirmação sobre Encapsulamento e Padrão JavaBeans: "No padrão JavaBeans clássico (e nos slides da disciplina), getters começam com get (ou is para boolean) e retornam o tipo do atributo, enquanto setters começam com set, recebem um parâmetro e normalmente retornam void."',
NULL, NULL,
'Verdadeiro',
'Verdadeiro! Exemplos: String getNome(), boolean isAtivo() (ou isPositive()), void setNome(String nome).',
'Seguir essa convenção permite que frameworks e bibliotecas Java reconheçam automaticamente as propriedades das suas classes.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(169, 'Verdadeiro', 1, NULL),
(169, 'Falso', 0, 'Essa é exatamente a convenção padrão de nomenclatura de getters e setters em Java.');

-- ============================================================================
-- TÓPICO 3: RELACIONAMENTOS E UML (Questões 170 a 174)
-- ============================================================================

-- Q170
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(170, 3, 'UML para Codigo', 'Dificil', 0,
'Analise o diagrama UML de uma escola abaixo combinando composição e agregação. Qual descrição traduz corretamente os dois relacionamentos?',
NULL,
'classDiagram
    class Curso {
        -nome : String
        -disciplinas : List~Disciplina~
        +adicionarDisciplina(nome : String) void
    }
    class Disciplina {
        -nome : String
        -professor : Professor
        +setProfessor(p : Professor) void
    }
    class Professor {
        -nome : String
    }
    Curso "1" *-- "1..*" Disciplina : compostaPor
    Disciplina "0..*" o-- "1" Professor : ministradaPor',
'Curso é composto por 1 ou mais Disciplinas (composição *--); cada Disciplina é associada/agregada a 1 Professor que existe independentemente dela (agregação o--).',
'Leitura perfeita! Se o Curso for encerrado, suas Disciplinas (criadas no contexto do curso) deixam de existir (*--); porém o Professor continua existindo na escola e pode ministrar várias outras disciplinas (o--).',
'Observe sempre os dois tipos de losango: *-- (preto/cheio) = composição (parte depende do todo); o-- (branco/vazio) = agregação (parte independente).');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(170, 'Curso é composto por 1 ou mais Disciplinas (composição *--); cada Disciplina é associada/agregada a 1 Professor que existe independentemente dela (agregação o--).', 1, NULL),
(170, 'Professor herda de Disciplina e Disciplina herda de Curso.', 0, 'Não há setas de herança (<|--); os losangos representam composição e agregação.'),
(170, 'Um Professor pode ministrar no máximo 1 Disciplina por causa do "1" do lado de Professor.', 0, 'A multiplicidade do lado de Disciplina é 0..*, indicando que 1 Professor pode aparecer em zero ou muitas Disciplinas.'),
(170, 'Curso guarda diretamente um único Professor sem passar por Disciplina.', 0, 'A relação com Professor parte da classe Disciplina, não diretamente de Curso.');

-- Q171
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(171, 3, 'Multipla Escolha', 'Facil', 0,
'Em um diagrama de classes UML da biblioteca escolar, há uma seta de associação unidirecional saindo de Emprestimo e apontando para Livro (Emprestimo --> Livro). Como isso se traduz no código das duas classes?',
NULL, NULL,
'A classe Emprestimo possui um atributo do tipo Livro (private Livro livro;), mas a classe Livro não possui atributo apontando para Emprestimo.',
'Correto! A ponta da seta indica a direção da navegabilidade: quem aponta (Emprestimo) conhece e guarda o destino (Livro), enquanto Livro permanece desacoplado de Emprestimo.',
'Direção da seta em associação UML = quem guarda o atributo referência!');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(171, 'A classe Emprestimo possui um atributo do tipo Livro (private Livro livro;), mas a classe Livro não possui atributo apontando para Emprestimo.', 1, NULL),
(171, 'A classe Livro possui um atributo Emprestimo, e Emprestimo não conhece Livro.', 0, 'A seta aponta PARA Livro, indicando que Emprestimo conhece Livro, e não o inverso.'),
(171, 'Ambas as classes devem obrigatoriamente guardar referência da outra.', 0, 'Isso seria associação bidirecional, não unidirecional.'),
(171, 'Emprestimo deve estender Livro com extends Livro.', 0, 'Seta aberta simples (-->) é associação, não herança (<|--).');

-- Q172
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(172, 3, 'Pegadinha', 'Medio', 1,
'PEGADINHA DA NAVEGAÇÃO EM CADEIA: Analise o código abaixo onde Cliente tem um Endereco opcional (pode ser null). O que acontece ao rodar o método main?',
'class Endereco { String cidade; }
class Cliente {
    String nome;
    Endereco endereco;
}

public class App {
    public static void main(String[] args) {
        Cliente c = new Cliente();
        c.nome = "Carla";
        System.out.println(c.endereco.cidade);
    }
}', NULL,
'Lança NullPointerException na linha System.out.println(c.endereco.cidade);',
'Acertou! c foi instanciado, então c não é null; porém o atributo c.endereco não foi instanciado (vale null). Tentar acessar .cidade em cima de um endereco null dispara NullPointerException!',
'Em associações opcionais (0..1), antes de encadear chamadas (c.endereco.cidade), verifique sempre se o objeto intermediário é diferente de null!');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(172, 'Imprime "null".', 0, 'Imprimiria null se escrevesse System.out.println(c.endereco). Mas c.endereco.cidade tenta ler um campo de null, lançando NullPointerException.'),
(172, 'Lança NullPointerException na linha System.out.println(c.endereco.cidade);', 1, NULL),
(172, 'Imprime uma string vazia "".', 0, 'Referências de objetos não inicializadas em Java valem null, nunca "".'),
(172, 'Erro de compilação porque falta construtor em Endereco.', 0, 'Como nenhum construtor foi declarado em Endereco, o Java fornece o construtor padrão vazio automaticamente.');

-- Q173
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(173, 3, 'Multipla Escolha', 'Modo Prova', 0,
'Analise o código usando StatusPedido.valueOf("pago") abaixo. O que acontece ao executar?',
'enum StatusPedido { PENDENTE, PAGO, CANCELADO }

public class TesteEnum {
    public static void main(String[] args) {
        StatusPedido s = StatusPedido.valueOf("pago");
        System.out.println(s);
    }
}', NULL,
'Lança IllegalArgumentException em tempo de execução porque valueOf() diferencia maiúsculas de minúsculas (case-sensitive).',
'Correto! O método estático valueOf(String) exige correspondência EXATA de letras maiúsculas/minúsculas ("PAGO"). Passar "pago" em minúsculas lança IllegalArgumentException!',
'Ao converter uma entrada do usuário para enum, normalize antes com .trim().toUpperCase() e trate IllegalArgumentException!');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(173, 'Imprime PAGO normalmente.', 0, 'valueOf() é case-sensitive: "pago" não corresponde a "PAGO".'),
(173, 'Retorna null.', 0, 'valueOf() nunca retorna null quando não encontra a constante; ele lança IllegalArgumentException.'),
(173, 'Lança IllegalArgumentException em tempo de execução porque valueOf() diferencia maiúsculas de minúsculas (case-sensitive).', 1, NULL),
(173, 'Erro de compilação: enum não possui método valueOf().', 0, 'Todo enum em Java ganha automaticamente os métodos estáticos values() e valueOf(String).');

-- Q174
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(174, 3, 'V/F', 'Facil', 0,
'Julgue a afirmação sobre Multiplicidade UML: "Uma associação 0..1 entre Pessoa e CNH (Carteira Nacional de Habilitação) significa que uma Pessoa pode não ter CNH (0) ou ter no máximo uma CNH (1)."',
NULL, NULL,
'Verdadeiro',
'Verdadeiro! 0..1 representa multiplicidade opcional de no máximo um elemento (em Java, o atributo pode valer null quando a pessoa não possui CNH).',
'Compare: "1" = obrigatório ter exatamente 1; "0..1" = opcional (pode ser null ou ter 1).');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(174, 'Verdadeiro', 1, NULL),
(174, 'Falso', 0, '0..1 em UML significa literalmente "zero ou um" (associação opcional de no máximo um objeto).');

-- ============================================================================
-- TÓPICO 4: HERANÇA (Questões 175 a 179)
-- ============================================================================

-- Q175
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(175, 4, 'Multipla Escolha', 'Facil', 0,
'Considere Animal a = new Cachorro(); (onde Cachorro extends Animal). Qual será o resultado de (a instanceof Animal) e (a.getClass() == Animal.class), respectivamente?',
NULL, NULL,
'true e false',
'Correto! "instanceof Animal" verifica compatibilidade na hierarquia ("Cachorro É um Animal? Sim -> true"). Já "a.getClass() == Animal.class" compara a classe exata do objeto instanciado (Cachorro.class != Animal.class -> false)!',
'Dica importante para o método equals(): usar getClass() != o.getClass() impede que subclasse e superclasse sejam consideradas iguais; já instanceof permite.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(175, 'true e true', 0, 'a.getClass() retorna Cachorro.class (a classe real do new), que não é igual a Animal.class.'),
(175, 'true e false', 1, NULL),
(175, 'false e false', 0, 'Como Cachorro herda de Animal, todo Cachorro também é instância de Animal (instanceof retorna true).'),
(175, 'false e true', 0, 'Os resultados estão invertidos.');

-- Q176
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(176, 4, 'Pegadinha', 'Medio', 1,
'PEGADINHA DO CAST ENTRE CLASSES IRMÃS: Gato e Cachorro herdam ambos de Animal. Analise a linha abaixo no main. O erro acontece na compilação ou apenas na execução?',
'class Animal {}
class Gato extends Animal {}
class Cachorro extends Animal {}

public class TesteIrmaos {
    public static void main(String[] args) {
        Gato g = new Gato();
        Cachorro c = (Cachorro) g;
    }
}', NULL,
'Erro de compilação: o compilador já sabe que Gato e Cachorro são classes irmãs sem relação de herança entre si.',
'Acertou! Quando você faz Cachorro c = (Cachorro) g; sendo que g tem tipo estático Gato, o compilador já enxerga que Gato nunca pode ser subclasse de Cachorro e barra na hora (inconvertible types)! Só daria ClassCastException em runtime se g fosse declarado como Animal.',
'Cast entre ramos diferentes da árvore de herança (irmãos: Gato -> Cachorro) é rejeitado já na compilação; cast na mesma linha vertical (Animal -> Cachorro) compila e é checado em runtime.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(176, 'Compila normalmente e lança ClassCastException apenas na execução.', 0, 'Só compilaria se a variável g fosse do tipo Animal! Sendo do tipo Gato, o compilador já vê que Gato e Cachorro são irmãos incompatíveis.'),
(176, 'Erro de compilação: o compilador já sabe que Gato e Cachorro são classes irmãs sem relação de herança entre si.', 1, NULL),
(176, 'Compila e executa normalmente porque ambos são Animal.', 0, 'Um Gato jamais pode ser convertido em Cachorro.'),
(176, 'Lança NullPointerException.', 0, 'g foi instanciado com new Gato(), não é null, e nem compila.');

-- Q177
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(177, 4, 'Multipla Escolha', 'Dificil', 0,
'Analise a ordem completa de blocos static, inicializadores de instância {} e construtores em uma hierarquia Pai -> Filho. Qual será a saída?',
'class Pai {
    static { System.out.print("1 "); }
    { System.out.print("3 "); }
    Pai() { System.out.print("4 "); }
}
class Filho extends Pai {
    static { System.out.print("2 "); }
    { System.out.print("5 "); }
    Filho() { System.out.print("6 "); }

    public static void main(String[] args) {
        new Filho();
    }
}', NULL,
'1 2 3 4 5 6 ',
'Impecável! Primeiro carregam-se as classes de cima para baixo: static do Pai (1) -> static do Filho (2). Depois, ao instanciar new Filho(), constrói-se o Pai completo antes do Filho: instância do Pai (3) -> construtor do Pai (4) -> instância do Filho (5) -> construtor do Filho (6).',
'Regra visual: todos os blocos static sobem primeiro (Pai -> Filho), e depois cada nível constrói {instância} + Construtor começando pelo Pai.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(177, '1 2 3 4 5 6 ', 1, NULL),
(177, '1 3 4 2 5 6 ', 0, 'Todos os blocos static das classes envolvidas rodam antes de iniciar a construção dos blocos de instância.'),
(177, '2 1 5 6 3 4 ', 0, 'A inicialização sempre ocorre da superclasse (Pai) para a subclasse (Filho).'),
(177, '1 2 4 3 6 5 ', 0, 'Os blocos de instância { } sempre rodam ANTES do corpo do construtor da respectiva classe.');

-- Q178
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(178, 4, 'UML para Codigo', 'Modo Prova', 0,
'Analise o diagrama UML de Veiculo, Carro e Moto abaixo. Qual afirmação está 100% de acordo com o diagrama para implementar Moto?',
NULL,
'classDiagram
    class Veiculo {
        #placa : String
        #valorVenal : double
        +Veiculo(placa : String, valor : double)
        +calcularIPVA() double
    }
    class Carro {
        +calcularIPVA() double
    }
    class Moto {
        -cilindradas : int
        +Moto(placa : String, valor : double, cil : int)
        +calcularIPVA() double
    }
    Veiculo <|-- Carro
    Veiculo <|-- Moto',
'Moto extends Veiculo, possui private int cilindradas, construtor chamando super(placa, valor) antes de inicializar this.cilindradas, e sobrescreve @Override public double calcularIPVA().',
'Perfeito! Todos os símbolos batem: "<|--" indica extends, "-" indica private para cilindradas, "#" indica protected em Veiculo, e o construtor de Moto repassa (placa, valor) para super(...).',
'Sempre verifique se a classe base possui construtor com parâmetros no diagrama UML para não esquecer o super(...) nas subclasses.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(178, 'Moto extends Veiculo, possui private int cilindradas, construtor chamando super(placa, valor) antes de inicializar this.cilindradas, e sobrescreve @Override public double calcularIPVA().', 1, NULL),
(178, 'Moto implements Veiculo com protected int cilindradas.', 0, 'Veiculo é uma classe (sem <<interface>>), portanto usa-se extends; e cilindradas tem "-", que significa private.'),
(178, 'Moto extends Carro e recebe apenas cilindradas no construtor.', 0, 'A seta de herança liga Moto diretamente a Veiculo, e o diagrama especifica 3 parâmetros no construtor de Moto.'),
(178, 'Moto não precisa de construtor porque herda Veiculo(String, double) automaticamente.', 0, 'Construtores NÃO são herdados em Java.');

-- Q179
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(179, 4, 'V/F', 'Medio', 0,
'Julgue a afirmação sobre Herança: "Em Java, uma subclasse pode especializar ou estender o comportamento da superclasse adicionando novos membros e sobrescrevendo métodos, mas nunca pode remover ou apagar métodos públicos que herdou da superclasse."',
NULL, NULL,
'Verdadeiro',
'Verdadeiro! Todo objeto da subclasse "é um" objeto da superclasse (Princípio da Substituição de Liskov). Se pudesse apagar métodos públicos do pai, quebraria o polimorfismo.',
'A herança sempre soma ou redefine (sobrescreve), nunca subtrai a interface pública da superclasse.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(179, 'Verdadeiro', 1, NULL),
(179, 'Falso', 0, 'Uma subclasse realmente não pode remover membros herdados da superclasse.');

-- ============================================================================
-- TÓPICO 5: CLASSES ABSTRATAS E INTERFACES (Questões 180 a 183)
-- ============================================================================

-- Q180
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(180, 5, 'Multipla Escolha', 'Medio', 0,
'Em um projeto Java, quando você deve escolher modelar uma base como Classe Abstrata (abstract class) em vez de uma Interface?',
NULL, NULL,
'Quando existe forte relação "é-um" e precisamos compartilhar atributos de instância (estado), construtores ou lógica protegida (protected) entre classes próximas.',
'Correto! Por exemplo, na Atividade 14 (prodPlan), Motor e Parafuso "são" Partes e compartilham os atributos codigo, nome e valor + construtor — cenário perfeito para classe abstrata. Já "Pagavel" ou "Autenticavel" são papéis transversais (interfaces).',
'Classe Abstrata = "o que o objeto É" (com estado compartilhado). Interface = "o que o objeto FAZ" (contrato de capacidade).');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(180, 'Quando existe forte relação "é-um" e precisamos compartilhar atributos de instância (estado), construtores ou lógica protegida (protected) entre classes próximas.', 1, NULL),
(180, 'Quando queremos que uma subclasse herde de duas classes diferentes ao mesmo tempo.', 0, 'Para múltiplos contratos simultâneos devemos usar interfaces (implements A, B), pois classes só permitem 1 extends.'),
(180, 'Quando queremos criar instâncias diretas usando new MinhaClasseAbstrata().', 0, 'Classes abstratas não podem ser instanciadas diretamente com new.'),
(180, 'Quando não podemos usar o modificador public nos métodos.', 0, 'Tanto classes abstratas quanto interfaces usam public normalmente.');

-- Q181
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(181, 5, 'Pegadinha', 'Medio', 1,
'PEGADINHA DA SINTAXE DE MÉTODO ABSTRATO: Analise os dois métodos declarados na classe abstrata abaixo. Por que esse código NÃO compila?',
'public abstract class Documento {
    public abstract void imprimir() {}
    private abstract void validar();
}', NULL,
'Por dois motivos: método abstract NÃO pode ter chaves { } (corpo), e método abstract NÃO pode ser private (pois precisa ser sobrescrito).',
'Acertou os dois erros clássicos de prova! (1) Método abstrato termina imediatamente com ponto e vírgula ";", nunca com "{ }". (2) Não faz sentido ser private abstract porque subclasses não enxergariam para poder sobrescrevê-lo!',
'Checklist de método abstract: sem corpo (termina com ";"), e nunca pode ser private, static nem final!');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(181, 'Apenas porque validar() não tem chaves {}.', 0, 'Na verdade, métodos abstratos NÃO podem ter chaves {}; quem tem erro de sintaxe é imprimir() {} além do private em validar().'),
(181, 'Por dois motivos: método abstract NÃO pode ter chaves { } (corpo), e método abstract NÃO pode ser private (pois precisa ser sobrescrito).', 1, NULL),
(181, 'Apenas porque classe abstrata não pode ter dois métodos abstratos.', 0, 'Uma classe abstrata pode ter quantos métodos abstratos forem necessários.'),
(181, 'Compila normalmente e imprime nada.', 0, 'Ambos os erros impedem a compilação pelo javac.');

-- Q182
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(182, 5, 'Multipla Escolha', 'Dificil', 0,
'O que é uma Interface Marcadora (Marker Interface) em Java, como java.io.Serializable ou java.lang.Cloneable?',
NULL, NULL,
'Uma interface que não declara nenhum método ou constante, servindo apenas como "etiqueta" de metadado para avisar a JVM/bibliotecas que a classe possui determinada capacidade.',
'Correto! Ao declarar class Aluno implements Serializable, você não precisa implementar nenhum método, mas sinaliza à JVM que objetos Aluno podem ser serializados em bytes.',
'Embora hoje muitas marcações usem Anotações (@...), Serializable e Cloneable continuam muito cobradas em provas.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(182, 'Uma interface que não declara nenhum método ou constante, servindo apenas como "etiqueta" de metadado para avisar a JVM/bibliotecas que a classe possui determinada capacidade.', 1, NULL),
(182, 'Uma interface que possui exatamente um método abstrato para lambdas.', 0, 'Interface com 1 método abstrato chama-se Interface Funcional (@FunctionalInterface), não marcadora.'),
(182, 'Uma interface que só pode ser implementada por classes final.', 0, 'Qualquer classe pode implementar uma interface marcadora.'),
(182, 'Um tipo especial de classe abstrata que aceita construtores.', 0, 'Interfaces marcadoras são interfaces comuns (sem construtores).');

-- Q183
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(183, 5, 'V/F', 'Facil', 0,
'Julgue a afirmação: "Em Java, uma interface não permite declarar métodos com o modificador final (nem abstratos nem default), pois interfaces existem para serem implementadas/estendidas."',
NULL, NULL,
'Verdadeiro',
'Verdadeiro! Tentar escrever final void executar(); ou final default void executar() {} dentro de uma interface resulta em erro de compilação.',
'Métodos de interface nunca aceitam final nem protected.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(183, 'Verdadeiro', 1, NULL),
(183, 'Falso', 0, 'Java proíbe expressamente o modificador final em métodos de interfaces.');

-- ============================================================================
-- TÓPICO 6: POLIMORFISMO E VINCULAÇÃO DINÂMICA (Questões 184 a 187)
-- ============================================================================

-- Q184
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(184, 6, 'Multipla Escolha', 'Medio', 0,
'No Java 21 (versão usada na disciplina), o switch ganhou suporte a Pattern Matching por tipo. Analise o código abaixo: qual será a saída se passarmos new Retangulo(3, 4)?',
'sealed interface Forma permits Circulo, Retangulo {}
record Circulo(double r) implements Forma {}
record Retangulo(double l, double a) implements Forma {}

public class Calc {
    static double area(Forma f) {
        return switch (f) {
            case Circulo c -> Math.PI * c.r() * c.r();
            case Retangulo r -> r.l() * r.a();
        };
    }

    public static void main(String[] args) {
        System.out.println(area(new Retangulo(3, 4)));
    }
}', NULL,
'12.0',
'Excelente! Combinando sealed interface + records + switch pattern matching do Java 21, o compilador sabe todos os casos possíveis (sem precisar de default!) e calcula r.l() * r.a() = 3 * 4 = 12.0.',
'O Java moderno combina POO clássica (interfaces e records) com despacho elegante em switch por tipo.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(184, '12.0', 1, NULL),
(184, 'Erro de compilação: switch não aceita objetos Forma em Java.', 0, 'Desde o Java 21, switch aceita objetos com Pattern Matching por classe/record.'),
(184, 'Erro de compilação: faltou o caso default no switch.', 0, 'Como Forma é sealed permits Circulo, Retangulo, o compilador garante exaustividade e dispensa default.'),
(184, '7.0', 0, 'A expressão calcula multiplicação l * a (3 * 4 = 12.0), não soma.');

-- Q185
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(185, 6, 'Pegadinha', 'Modo Prova', 1,
'PEGADINHA DO @Override EM MÉTODO STATIC: O programador colocou @Override em cima do método saudar() na subclasse para tentar sobrescrever o método static da superclasse. O que ocorre?',
'class Pai {
    public static void saudar() { System.out.println("Pai"); }
}
class Filho extends Pai {
    @Override
    public static void saudar() { System.out.println("Filho"); }
}', NULL,
'Erro de compilação: métodos static NÃO podem ser sobrescritos (@Override), apenas ocultados (method hiding).',
'Na mosca! Sem @Override, o código compilaria fazendo apenas method hiding (ocultação). Mas ao colocar @Override, você pede ao compilador que confirme uma sobrescrita polimórfica — e como static não sofre sobrescrita, o compilador acusa erro imediatamente!',
'Mais uma prova de que usar @Override protege contra enganos: @Override só funciona em métodos de instância!');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(185, 'Compila e usa vinculação dinâmica normalmente.', 0, 'Métodos static nunca participam de vinculação dinâmica e rejeitam @Override.'),
(185, 'Erro de compilação: métodos static NÃO podem ser sobrescritos (@Override), apenas ocultados (method hiding).', 1, NULL),
(185, 'Compila se chamar super.saudar().', 0, 'Métodos static pertencem à classe e nem sequer aceitam super.'),
(185, 'Lança UnsupportedOperationException na execução.', 0, 'A anotação @Override é verificada em tempo de compilação.');

-- Q186
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(186, 6, 'Multipla Escolha', 'Facil', 0,
'O que caracteriza o conceito de Upcasting em Java?',
NULL, NULL,
'Converter implicitamente uma referência de subclasse para uma variável do tipo de sua superclasse (ou interface), como Empregado e = new Gerente();.',
'Correto! O upcasting sobe na hierarquia ("subclasse -> superclasse"), é sempre seguro (todo Gerente é um Empregado) e não precisa de parênteses de cast explícito.',
'Compare: Upcasting (Filho -> Pai) = automático e sempre seguro. Downcasting (Pai -> Filho) = exige cast explícito (Filho) e verificação com instanceof.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(186, 'Converter implicitamente uma referência de subclasse para uma variável do tipo de sua superclasse (ou interface), como Empregado e = new Gerente();.', 1, NULL),
(186, 'Converter uma superclasse para uma subclasse usando (Gerente) e.', 0, 'Converter de superclasse para subclasse descendo na hierarquia chama-se Downcasting.'),
(186, 'Converter uma String para inteiro com Integer.parseInt().', 0, 'Isso é conversão/parsing de texto para número, não upcasting de POO.'),
(186, 'Transformar um tipo primitivo double em int perdendo casas decimais.', 0, 'Isso se chama narrowing casting de primitivos.');

-- Q187
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(187, 6, 'V/F', 'Dificil', 0,
'Julgue a afirmação sobre métodos static em Interfaces: "Diferente de métodos default, um método static declarado em uma interface (ex.: interface Util { static void ajuda() {} }) NÃO é herdado pela classe implementadora, devendo ser chamado exclusivamente por Util.ajuda()."',
NULL, NULL,
'Verdadeiro',
'Verdadeiro! Métodos static de interfaces não passam para a classe que faz implements nem podem ser chamados em uma variável de instância — apenas via NomeDaInterface.metodo().',
'Esse design evita conflitos quando uma classe implementa várias interfaces com métodos static de mesmo nome.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(187, 'Verdadeiro', 1, NULL),
(187, 'Falso', 0, 'Métodos static em interfaces pertencem estritamente à própria interface e não são herdados pelas classes implementadoras.');

-- ============================================================================
-- TÓPICO 7: GENERICS E COLLECTIONS (Questões 188 a 192)
-- ============================================================================

-- Q188
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(188, 7, 'Multipla Escolha', 'Facil', 0,
'Um sistema universitário precisa armazenar: (1) o histórico de acessos na ordem em que ocorreram (podendo repetir), (2) os CPFs dos alunos sem permitir duplicatas, e (3) localizar rapidamente um Aluno pela sua matrícula. Quais coleções são as mais adequadas na ordem (1), (2) e (3)?',
NULL, NULL,
'1) ArrayList | 2) HashSet | 3) HashMap',
'Correto! ArrayList mantém ordem e permite repetidos; HashSet garante unicidade sem duplicatas; HashMap associa chave (matrícula) -> valor (Aluno) com busca em O(1).',
'Saber escolher entre List, Set e Map para cada problema é uma das questões mais frequentes de provas de Collections.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(188, '1) ArrayList | 2) HashSet | 3) HashMap', 1, NULL),
(188, '1) HashSet | 2) ArrayList | 3) TreeSet', 0, 'HashSet não mantém ordem de ocorrência nem permite repetição para (1), e ArrayList permite duplicados em (2).'),
(188, '1) HashMap | 2) LinkedList | 3) ArrayList', 0, 'LinkedList não bloqueia CPFs repetidos em (2) e buscar por matrícula em ArrayList é O(n) em vez de O(1) do HashMap.'),
(188, '1) TreeSet | 2) HashMap | 3) LinkedList', 0, 'TreeSet elimina repetições e ordena por valor, quebrando o requisito (1).');

-- Q189
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(189, 7, 'Pegadinha', 'Dificil', 1,
'PEGADINHA DO REMOVE EM LIST<INTEGER>: O programador quer remover o número 20 da lista [10, 20, 30] chamando lista.remove(20). O que realmente acontece?',
'import java.util.*;

public class RemoveInt {
    public static void main(String[] args) {
        List<Integer> lista = new ArrayList<>(List.of(10, 20, 30));
        lista.remove(20);
        System.out.println(lista);
    }
}', NULL,
'Lança IndexOutOfBoundsException porque 20 é int e chama a sobrecarga remove(int index), tentando apagar o índice 20!',
'Pegadinha lendária de Java! A interface List possui duas sobrecargas: remove(int index) e remove(Object o). Como 20 é primitivo int, o compilador escolhe remove(int index) em vez de fazer autoboxing para Integer — estourando IndexOutOfBoundsException!',
'Para remover o OBJETO 20 de uma List<Integer>, escreva explicitamente: lista.remove(Integer.valueOf(20));!');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(189, 'Imprime [10, 30] removendo o número 20.', 0, 'O literal 20 é int primitivo, portanto chama remove(int index) procurando a posição 20, não o valor 20!'),
(189, 'Lança IndexOutOfBoundsException porque 20 é int e chama a sobrecarga remove(int index), tentando apagar o índice 20!', 1, NULL),
(189, 'Erro de compilação: chamada ambígua entre remove(int) e remove(Object).', 0, 'Não há ambiguidade porque correspondência exata (int -> int) sempre vence autoboxing (int -> Integer -> Object).'),
(189, 'Não faz nada e imprime [10, 20, 30].', 0, 'Ao passar índice inválido (20 >= tamanho 3), ArrayList lança IndexOutOfBoundsException.');

-- Q190
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(190, 7, 'Multipla Escolha', 'Facil', 0,
'Dado um Map<String, Double> estoque, qual das formas abaixo percorre corretamente todas as chaves e valores do mapa?',
NULL, NULL,
'for (Map.Entry<String, Double> par : estoque.entrySet()) { System.out.println(par.getKey() + ": " + par.getValue()); }',
'Correto! Map não herda de Collection (não tem for-each direto sobre o mapa), mas oferece entrySet() (pares chave+valor), keySet() (apenas chaves), values() (apenas valores) e também estoque.forEach((k, v) -> ...).',
'Cuidado: tentar fazer for (String s : mapa) diretamente não compila! Sempre use .entrySet(), .keySet() ou .forEach((k, v) -> ...).');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(190, 'for (Map.Entry<String, Double> par : estoque.entrySet()) { System.out.println(par.getKey() + ": " + par.getValue()); }', 1, NULL),
(190, 'for (String k : estoque) { System.out.println(k); }', 0, 'Map não implementa Iterable; você precisa chamar estoque.keySet() ou estoque.entrySet().'),
(190, 'for (int i = 0; i < estoque.size(); i++) { System.out.println(estoque.get(i)); }', 0, 'HashMap não tem índices numéricos posicionais; estoque.get(i) buscaria a chave inteira i e retornaria null em um Map<String, Double>.'),
(190, 'estoque.stream().forEach(System.out::println);', 0, 'Map não possui método .stream() direto; você precisaria de estoque.entrySet().stream().');

-- Q191
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(191, 7, 'Multipla Escolha', 'Modo Prova', 0,
'O que será impresso ao comparar a classe em tempo de execução de dois ArrayLists com tipos genéricos diferentes: System.out.println(new ArrayList<String>().getClass() == new ArrayList<Integer>().getClass()); ?',
NULL, NULL,
'true, por causa do apagamento de tipos (Type Erasure) dos Generics em tempo de compilação.',
'Excelente! Em Java, Generics existem para checagem estática durante a compilação. Ao gerar o bytecode (.class), o compilador apaga os tipos parametrizados (Type Erasure), fazendo ambos serem apenas ArrayList em tempo de execução!',
'Por conta do Type Erasure, em Java também não é permitido escrever new T() nem T[] dentro de uma classe genérica.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(191, 'false, porque um é ArrayList<String> e outro é ArrayList<Integer>.', 0, 'Em runtime (na JVM), ambos são exatamente a mesma classe java.util.ArrayList devido ao Type Erasure.'),
(191, 'true, por causa do apagamento de tipos (Type Erasure) dos Generics em tempo de compilação.', 1, NULL),
(191, 'Erro de compilação: não pode comparar getClass() de dois Generics diferentes.', 0, 'getClass() retorna Class<?>, permitindo comparar com == normalmente.'),
(191, 'Lança ClassCastException.', 0, 'Não há nenhum cast acontecendo na comparação.');

-- Q192
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(192, 7, 'V/F', 'Medio', 0,
'Julgue a afirmação sobre TreeSet: "Ao contrário de HashSet (que usa hashCode() e equals()), o TreeSet decide se dois elementos são duplicados usando compareTo() (ou Comparator.compare() == 0)."',
NULL, NULL,
'Verdadeiro',
'Verdadeiro! Se compareTo() retornar 0 para dois objetos em um TreeSet, ele considera que ocupam a mesma posição na árvore ordenada e não insere o segundo elemento.',
'Por isso é altamente recomendado que compareTo() seja consistente com equals() (retornar 0 sempre que equals() retornar true).');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(192, 'Verdadeiro', 1, NULL),
(192, 'Falso', 0, 'TreeSet baseia tanto a ordenação quanto a detecção de duplicatas exclusivamente em compareTo() / Comparator.');

-- ============================================================================
-- TÓPICO 8: TRATAMENTO DE EXCEÇÕES (Questões 193 a 196)
-- ============================================================================

-- Q193
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(193, 8, 'Multipla Escolha', 'Facil', 0,
'Dentro de um bloco catch (Exception e), qual é a diferença entre chamar e.getMessage() e e.printStackTrace()?',
NULL, NULL,
'getMessage() retorna a String com a mensagem curta do erro; printStackTrace() imprime o tipo da exceção, a mensagem e toda a pilha de chamadas (linhas e métodos) por onde o erro passou.',
'Correto! e.getMessage() é ótimo para exibir uma mensagem amigável ao usuário (ex.: em um JOptionPane), enquanto e.printStackTrace() (ou um logger) ajuda o programador a localizar exatamente a linha do bug.',
'Nunca mostre o stackTrace bruto para o usuário final em telas de produção — use getMessage() amigável e registre o stack trace no log.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(193, 'getMessage() retorna a String com a mensagem curta do erro; printStackTrace() imprime o tipo da exceção, a mensagem e toda a pilha de chamadas (linhas e métodos) por onde o erro passou.', 1, NULL),
(193, 'getMessage() corrige o erro automaticamente e continua o try.', 0, 'Nenhum método de Exception volta para dentro do bloco try que falhou.'),
(193, 'printStackTrace() encerra o computador em caso de erro.', 0, 'printStackTrace() apenas escreve o rastreamento da pilha de execução na saída de erro (System.err).'),
(193, 'Ambos fazem exatamente a mesma coisa.', 0, 'getMessage() devolve apenas uma String (que pode ser null se não foi passada mensagem), sem imprimir nem incluir linhas da pilha.');

-- Q194
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(194, 8, 'Pegadinha', 'Modo Prova', 1,
'PEGADINHA DA ORDEM DE FECHAMENTO NO TRY-WITH-RESOURCES: Dois recursos AutoCloseable (A e B) são declarados nos parênteses do try. Qual será a saída exata no console?',
'class Rec implements AutoCloseable {
    String nome;
    Rec(String n) { this.nome = n; System.out.print("Abre" + n + " "); }
    public void close() { System.out.print("Fecha" + nome + " "); }
}

public class OrdemClose {
    public static void main(String[] args) {
        try (Rec a = new Rec("A"); Rec b = new Rec("B")) {
            System.out.print("Uso ");
        }
    }
}', NULL,
'AbreA AbreB Uso FechaB FechaA ',
'Excelente! Recursos no try-with-resources são fechados na ordem INVERSA à sua abertura (como uma pilha: o último a abrir é o primeiro a fechar), para evitar que um recurso dependente tente usar o outro já fechado!',
'Ordem garantida no try-with-resources: Abre 1º, Abre 2º -> Executa corpo -> Fecha 2º, Fecha 1º.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(194, 'AbreA AbreB Uso FechaA FechaB ', 0, 'O fechamento automático acontece na ordem INVERSA à declaração (FechaB antes de FechaA).'),
(194, 'AbreA AbreB Uso FechaB FechaA ', 1, NULL),
(194, 'AbreA FechaA AbreB FechaB Uso ', 0, 'Os recursos só são fechados ao sair do bloco try, depois de "Uso ".'),
(194, 'Erro de compilação: try só aceita 1 recurso.', 0, 'try-with-resources aceita múltiplos recursos separados por ponto e vírgula (;).');

-- Q195
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(195, 8, 'Multipla Escolha', 'Medio', 0,
'O que acontece ao executar a linha: int[] vetor = new int[-3]; em Java?',
NULL, NULL,
'Compila normalmente, mas lança NegativeArraySizeException em tempo de execução.',
'Correto! O tamanho de um array só é avaliado em tempo de execução pela JVM (poderia ser uma variável vinda do teclado). Quando negativo, dispara NegativeArraySizeException (subclasse de RuntimeException).',
'Sempre valide se o tamanho informado pelo usuário é >= 0 antes de alocar um array new Tipo[tamanho].');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(195, 'Erro de compilação: tamanho de array não pode ser negativo.', 0, 'O compilador aceita expressões int entre colchetes; o valor negativo só é barrado em runtime.'),
(195, 'Compila normalmente, mas lança NegativeArraySizeException em tempo de execução.', 1, NULL),
(195, 'Cria um array vazio de tamanho 0.', 0, 'Java não converte tamanho negativo para 0; lança exceção imediatamente.'),
(195, 'Cria um array de tamanho 3 ignorando o sinal.', 0, 'Java nunca ignora o sinal negativo na alocação de array.');

-- Q196
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(196, 8, 'V/F', 'Dificil', 0,
'Julgue a afirmação sobre sintaxe de try: "É perfeitamente válido escrever um bloco try { ... } finally { ... } sem nenhum bloco catch entre eles (caso desejemos apenas garantir uma limpeza e deixar a exceção subir para quem chamou o método)."',
NULL, NULL,
'Verdadeiro',
'Verdadeiro! Um try tradicional precisa ser seguido por pelo menos um catch OU um finally (ou ambos). Try sem catch e com finally compila e é muito útil quando você não quer tratar a exceção ali, apenas liberar um recurso.',
'O único proibido em try tradicional é deixar o try sozinho sem catch nem finally (exceto no try-with-resources, que já fecha o recurso sozinho!).');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(196, 'Verdadeiro', 1, NULL),
(196, 'Falso', 0, 'try { ... } finally { ... } sem catch é sintaxe válida e bastante usada para limpeza com propagação de exceção.');

-- ============================================================================
-- TÓPICO 9: LAMBDAS E STREAM API (Questões 197 a 200)
-- ============================================================================

-- Q197
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(197, 9, 'Multipla Escolha', 'Facil', 0,
'No Exercício 5 da Lista 16 (Sistema de Biblioteca), pede-se para "Exibir os autores sem repetição" a partir de List<Livro> livros. Qual pipeline Stream resolve exatamente essa tarefa?',
NULL, NULL,
'livros.stream().map(Livro::getAutor).distinct().forEach(System.out::println);',
'Correto! Primeiro map(Livro::getAutor) extrai apenas o nome (String) de cada autor; depois distinct() elimina os autores repetidos; por fim, forEach(System.out::println) imprime cada autor único.',
'A ordem entre map e distinct faz toda a diferença aqui: dois livros diferentes (Java Básico e Algoritmos) do mesmo autor ("João Silva") são objetos Livro distintos, então precisamos extrair o autor com map ANTES de aplicar distinct()!');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(197, 'livros.stream().map(Livro::getAutor).distinct().forEach(System.out::println);', 1, NULL),
(197, 'livros.stream().distinct().map(Livro::getAutor).forEach(System.out::println);', 0, 'Aplicar distinct() antes do map compara objetos Livro inteiros (que têm títulos diferentes), deixando o mesmo autor repetir no final!'),
(197, 'livros.stream().filter(Livro::getAutor).forEach(System.out::println);', 0, 'filter espera um Predicate (boolean), não uma String com o nome do autor.'),
(197, 'livros.stream().map(Livro::getAutor).count();', 0, 'count() retorna apenas a quantidade de livros, sem eliminar duplicados nem exibir os nomes.');

-- Q198
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(198, 9, 'Multipla Escolha', 'Medio', 0,
'Analise o uso da operação terminal reduce abaixo. Qual será o valor impresso no console?',
'import java.util.*;

public class TesteReduce {
    public static void main(String[] args) {
        List<Integer> nums = List.of(1, 2, 3, 4);
        int resultado = nums.stream().reduce(1, (acc, n) -> acc * n);
        System.out.println(resultado);
    }
}', NULL,
'24',
'Correto! O reduce começa com o valor inicial (identidade) acc = 1 e aplica a função acumuladora multiplicando cada elemento: (((1 * 1) * 2) * 3) * 4 = 24.',
'Em reduce(identidade, (acc, elem) -> ...): para soma, a identidade é 0; para multiplicação, a identidade deve ser 1 (se fosse 0, daria sempre 0!).');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(198, '10', 0, 'A lambda usada foi multiplicação (acc * n), não soma (acc + n).'),
(198, '24', 1, NULL),
(198, '1', 0, '1 é apenas o valor inicial; a multiplicação pelos elementos gera 1*1*2*3*4 = 24.'),
(198, '0', 0, 'O valor identidade passado foi 1, não 0.');

-- Q199
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(199, 9, 'Pegadinha', 'Dificil', 1,
'PEGADINHA DO STREAM.OF COM ARRAY PRIMITIVO: O programador quis contar os elementos de um int[] usando Stream.of(nums).count(). Qual será o valor impresso?',
'import java.util.stream.Stream;

public class PegadinhaArrayStream {
    public static void main(String[] args) {
        int[] nums = {10, 20, 30, 40};
        System.out.println(Stream.of(nums).count());
    }
}', NULL,
'1',
'Pegadinha clássica! Como int[] é um tipo primitivo de array (não Integer[]), o método genérico Stream.of(T... values) entende que T é "int[]" e cria um Stream<int[]> contendo UM ÚNICO elemento (o próprio array inteiro)! Para arrays primitivos, deve-se usar Arrays.stream(nums) ou IntStream.of(nums)!',
'Regra de ouro com arrays primitivos (int[], double[]): nunca passe para Stream.of(...); use sempre Arrays.stream(array)!');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(199, '4', 0, 'Seria 4 se nums fosse Integer[] ou se usasse Arrays.stream(nums)! Com Stream.of(int[]), cria-se um Stream<int[]> de tamanho 1.'),
(199, '1', 1, NULL),
(199, '0', 0, 'O Stream possui 1 elemento (a referência do próprio array int[]).'),
(199, 'Erro de compilação: Stream.of não aceita array int[].', 0, 'Como int[] é um Object em Java, ele casa com Stream.of(T t), compilando sem avisos e gerando esse bug.');

-- Q200
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(200, 9, 'Multipla Escolha', 'Modo Prova', 0,
'Fechando com a Questão de Reflexão 5 da Lista 16 ("Java - Arrays, Collections e Stream API"): Em qual situação é mais adequado escolher um laço tradicional (for/while) em vez da Stream API?',
NULL, NULL,
'Quando precisamos manipular índices diretamente, interromper antecipadamente com break/return do método, alterar variáveis locais mutáveis ou lidar com várias exceções checked dentro do laço.',
'Perfeito! Streams brilham em transformações declarativas (filtrar, mapear, agrupar, somar). Já laços tradicionais continuam melhores para controle fino de fluxo (break/continue/return imediato), acesso simultâneo a índices vizinhos (i e i+1) ou tratamento direto de exceções checked!',
'Parabéns por chegar à questão 200! Dominar quando usar POO clássica, laços tradicionais e Streams declarativas é o que diferencia um programador Java completo.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(200, 'Quando precisamos manipular índices diretamente, interromper antecipadamente com break/return do método, alterar variáveis locais mutáveis ou lidar com várias exceções checked dentro do laço.', 1, NULL),
(200, 'Sempre que quisermos apenas filtrar uma lista por um critério simples e coletar os nomes em outra lista.', 0, 'Para filtragem + mapeamento declarativo (filter/map/toList), Streams geralmente ficam muito mais claras e concisas.'),
(200, 'Porque Streams não funcionam com objetos criados pelo programador (como Funcionario ou Livro).', 0, 'Streams funcionam perfeitamente com qualquer classe de objetos via Generics.'),
(200, 'Porque laços tradicionais sempre rodam em paralelo em múltiplos núcleos automaticamente.', 0, 'Laços for tradicionais são sequenciais; inclusive a Stream API é quem facilita paralelismo via .parallelStream().');
