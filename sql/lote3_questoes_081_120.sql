-- ============================================================================
-- Lote 3: Questões 81 a 120
-- Baseado nos slides e listas de POO Java (Prof. Bruno Ferreira / Java 21)
-- ============================================================================

-- ============================================================================
-- TÓPICO 1: FUNDAMENTOS (Questões 81 a 84)
-- ============================================================================

-- Q81
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(81, 1, 'Multipla Escolha', 'Facil', 0,
'Qual é o efeito do recurso import static utilizado no início de um arquivo Java, como no exemplo abaixo?',
'import static java.lang.Math.PI;
import static java.lang.Math.sqrt;

public class Calculo {
    public static void main(String[] args) {
        System.out.println(sqrt(16) + PI);
    }
}', NULL,
'Permite usar membros estáticos (constantes e métodos static) de Math diretamente sem escrever "Math." antes.',
'Correto! O import static importa diretamente os membros estáticos públicos da classe especificada, permitindo chamar sqrt(16) e PI sem qualificar com Math.sqrt(16) e Math.PI.',
'Não confunda import comum (importa a classe) com import static (importa os membros static dentro da classe).');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(81, 'Permite usar membros estáticos (constantes e métodos static) de Math diretamente sem escrever "Math." antes.', 1, NULL),
(81, 'Torna os métodos da classe Calculo imutáveis e globais.', 0, 'import static apenas encurta a escrita na chamada de membros estáticos de outra classe; não altera modificadores de Calculo.'),
(81, 'Permite dar new Math() dentro do método main.', 0, 'A classe Math possui construtor privado e não pode ser instanciada mesmo com import static.'),
(81, 'Erro de compilação: em Java só existe import de pacotes, não de métodos.', 0, 'Java suporta import static desde a versão 5 exatamente para constantes e métodos utilitários.');

-- Q82
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(82, 1, 'Pegadinha', 'Medio', 1,
'PEGADINHA DE VARIÁVEL LOCAL VS ATRIBUTO: Analise o código abaixo comparando um atributo da classe com uma variável declarada dentro do método main. O que ocorre ao compilar?',
'public class Escopo {
    int atributo;

    public static void main(String[] args) {
        Escopo e = new Escopo();
        int local;
        System.out.println(e.atributo);
        System.out.println(local);
    }
}', NULL,
'Erro de compilação na linha System.out.println(local); pois variáveis locais não recebem valor padrão automático.',
'Acertou a pegadinha! Atributos de instância (e estáticos) da classe são inicializados automaticamente pelo Java (0, 0.0, false ou null). Já variáveis LOCAIS dentro de métodos NÃO têm valor padrão — o compilador exige atribuição explícita antes da leitura!',
'Regra clássica de Java: atributo na classe = ganha valor padrão (0/null/false). Variável local dentro de método = você é obrigado a inicializar antes de usar!');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(82, 'Imprime 0 e 0.', 0, 'Apenas e.atributo recebe 0 automaticamente; a variável local não recebe valor padrão e barra a compilação.'),
(82, 'Erro de compilação na linha System.out.println(local); pois variáveis locais não recebem valor padrão automático.', 1, NULL),
(82, 'Erro de compilação na linha System.out.println(e.atributo); pois atributo não foi inicializado.', 0, 'Atributos de instância int recebem 0 por padrão quando o objeto é criado com new.'),
(82, 'Imprime 0 e null.', 0, 'int não pode valer null e variáveis locais não inicializadas impedem a compilação.');

-- Q83
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(83, 1, 'Multipla Escolha', 'Dificil', 0,
'Sobre imutabilidade de Strings e o String Pool em Java, qual será a saída do programa abaixo?',
'public class TesteString {
    public static void main(String[] args) {
        String s1 = "Java";
        String s2 = "Java";
        String s3 = new String("Java");
        s1.concat(" 21");
        System.out.println(s1 + " | " + (s1 == s2) + " | " + (s1 == s3));
    }
}', NULL,
'Java | true | false',
'Excelente! Strings são imutáveis: s1.concat(" 21") cria uma nova String descartada, mantendo s1 como "Java". Literais iguais ("Java") apontam para o mesmo endereço no String Pool (s1 == s2 é true), enquanto new String("Java") força um novo objeto fora do pool (s1 == s3 é false).',
'Sempre compare conteúdo de Strings usando s1.equals(s3), nunca "==", porque "==" compara endereços de memória e falha com new String() ou entradas de Scanner.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(83, 'Java 21 | true | false', 0, 'String é imutável: s1.concat(" 21") não altera s1 a menos que você escreva s1 = s1.concat(" 21").'),
(83, 'Java | true | false', 1, NULL),
(83, 'Java | true | true', 0, 'new String("Java") aloca um novo objeto na heap fora do String Pool, logo s1 == s3 é false.'),
(83, 'Java | false | false', 0, 'Literais idênticos no código compartilham a mesma referência no String Pool, tornando s1 == s2 verdadeiro.');

-- Q84
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(84, 1, 'V/F', 'Facil', 0,
'Julgue a afirmação sobre Classes e Objetos (slide 09): "Uma classe funciona como o molde (planta/projeto), enquanto os objetos são instâncias concretas criadas na memória com new, cada uma mantendo seus próprios valores para os atributos de instância."',
NULL, NULL,
'Verdadeiro',
'Verdadeiro! Exatamente como no exemplo dos carros no slide 09: a classe Carro define a estrutura (cor, portas, placa), e cada new Carro() instancia um objeto específico com seus próprios valores.',
'Classe = definição/molde. Objeto = instância criada em memória com estado próprio.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(84, 'Verdadeiro', 1, NULL),
(84, 'Falso', 0, 'Esse é justamente o conceito fundamental de Classe vs Objeto na Orientação a Objetos.');

-- ============================================================================
-- TÓPICO 2: ENCAPSULAMENTO, CONSTRUTORES E SOBRECARGA (Questões 85 a 89)
-- ============================================================================

-- Q85
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(85, 2, 'Multipla Escolha', 'Facil', 0,
'Considere a classe Turma que mantém um array privado String[] alunos = new String[10]. Se criarmos o getter public String[] getAlunos() { return this.alunos; }, por que o encapsulamento ainda pode ser violado?',
NULL, NULL,
'Porque quem chamar getAlunos() recebe a referência direta ao array interno e pode alterar posições como getAlunos()[0] = null fora da classe.',
'Correto! Retornar diretamente a referência de um array ou lista mutável interna permite que código externo modifique o estado do objeto sem passar pelas regras da classe. A proteção ideal é retornar uma cópia (cópia defensiva ou Collections.unmodifiableList).',
'Encapsulamento forte protege inclusive objetos mutáveis internos (arrays, listas, datas) contra alterações externas acidentais.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(85, 'Porque quem chamar getAlunos() recebe a referência direta ao array interno e pode alterar posições como getAlunos()[0] = null fora da classe.', 1, NULL),
(85, 'Porque métodos get em Java nunca podem retornar arrays.', 0, 'Getters podem retornar arrays normalmente; o cuidado é apenas com a mutabilidade da referência retornada.'),
(85, 'Porque arrays em Java são sempre public mesmo dentro da classe.', 0, 'O modificador private vale para a referência do atributo alunos normalmente.'),
(85, 'Porque getters devem retornar sempre void.', 0, 'Getters têm a função de retornar um valor, nunca void.');

-- Q86
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(86, 2, 'Pegadinha', 'Dificil', 1,
'PEGADINHA DO OBJETO AUTO-INSTANCIADO: Observe a classe No abaixo, onde o próprio atributo outro já é instanciado na declaração. O que acontece ao rodar new No() no main?',
'public class No {
    private No proximo = new No();

    public static void main(String[] args) {
        No inicio = new No();
    }
}', NULL,
'Compila normalmente, mas lança StackOverflowError em tempo de execução.',
'Acertou! Inicializadores de instância rodam dentro de cada construtor antes do corpo do construtor. Assim, new No() tenta criar outro new No(), que cria outro new No() infinitamente até estourar a pilha de chamadas (StackOverflowError)!',
'Em estruturas ligadas ou auto-associações (como Pessoa pai/mae ou No proximo), o atributo começa null e só é ligado depois, nunca instanciado com = new MesmaClasse() na declaração!');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(86, 'Erro de compilação: uma classe não pode ter um atributo do mesmo tipo dela.', 0, 'Auto-associação é perfeitamente válida na compilação (ex.: Pessoa pai;). O erro é instanciar infinitamente na declaração.'),
(86, 'Compila normalmente, mas lança StackOverflowError em tempo de execução.', 1, NULL),
(86, 'Cria apenas dois objetos e para automaticamente.', 0, 'Não existe nenhum if parando a criação; o ciclo continua até estourar a memória da pilha.'),
(86, 'Lança NullPointerException.', 0, 'Não há acesso a referência nula, e sim recursão infinita de instanciação.');

-- Q87
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(87, 2, 'UML para Codigo', 'Medio', 0,
'Observe o diagrama UML da classe Livro (baseada no Exercício 5 da Lista 16). Note a ausência de métodos setters. O que essa modelagem garante ao sistema?',
NULL,
'classDiagram
    class Livro {
        -titulo : String
        -autor : String
        -anoPublicacao : int
        -preco : double
        +Livro(titulo : String, autor : String, ano : int, preco : double)
        +getTitulo() String
        +getAutor() String
        +getAnoPublicacao() int
        +getPreco() double
    }',
'Objetos Livro têm seus valores definidos no construtor e não podem ser alterados depois (comportamento imutável após criação).',
'Perfeito! Todos os atributos são private ("-"), inicializados apenas pelo construtor public ("+") e expostos apenas para leitura via getters, sem setters. Esse padrão de classe imutável reduz efeitos colaterais.',
'Quando um diagrama tem atributos "-" (private), construtor completo "+" e somente getters "+" (sem setters), os objetos são somente-leitura após criados.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(87, 'Objetos Livro têm seus valores definidos no construtor e não podem ser alterados depois (comportamento imutável após criação).', 1, NULL),
(87, 'A classe Livro não pode ser instanciada porque não tem setters.', 0, 'Setters não são necessários para instanciar; o construtor já recebe todos os valores iniciais.'),
(87, 'Os atributos são públicos porque existem getters.', 0, 'O sinal "-" no diagrama garante que os atributos continuam private.'),
(87, 'A classe Livro é automaticamente uma interface.', 0, 'Interfaces não possuem atributos de instância nem construtores.');

-- Q88
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(88, 2, 'Multipla Escolha', 'Medio', 0,
'Sobre métodos com quantidade variável de argumentos (varargs) em Java, como public static int somar(String rotulo, int... valores), qual afirmação está correta?',
NULL, NULL,
'O parâmetro varargs (int... valores) deve ser obrigatoriamente o último parâmetro da lista e funciona internamente como um array int[].',
'Correto! Você pode chamar somar("Total", 10, 20, 30) ou somar("Vazio"), e dentro do método "valores" é tratado como int[] (com valores.length). Só é permitido um varargs por método, sempre na última posição.',
'Se tentar colocar varargs antes de outro parâmetro (int... valores, String rotulo), o compilador não consegue saber onde termina a lista variável e dá erro.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(88, 'O parâmetro varargs (int... valores) deve ser obrigatoriamente o último parâmetro da lista e funciona internamente como um array int[].', 1, NULL),
(88, 'Um método pode ter vários parâmetros varargs em qualquer ordem.', 0, 'Só pode existir um varargs por método e ele precisa ser o último parâmetro.'),
(88, 'Varargs exige que o chamador passe pelo menos 1 valor, nunca zero.', 0, 'Pode-se passar zero argumentos para o varargs; nesse caso o array interno terá length == 0.'),
(88, 'Varargs só funciona para objetos String, nunca para tipos primitivos.', 0, 'Funciona tanto para primitivos (int..., double...) quanto para objetos (String..., Produto...).');

-- Q89
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(89, 2, 'V/F', 'Modo Prova', 0,
'Julgue a afirmação sobre encadeamento de construtores: "Em um mesmo construtor Java, é impossível escrever tanto this(...) quanto super(...) explícitos, pois ambos exigem obrigatoriamente ser a primeira instrução do construtor."',
NULL, NULL,
'Verdadeiro',
'Verdadeiro! Se você chamar this(...) na 1ª linha, delega para outro construtor da mesma classe — e esse outro construtor é quem acabará chamando super(...). Logo, nunca há this(...) e super(...) no mesmo construtor.',
'Sempre escolha UM dos dois na 1ª linha do construtor: ou this(...) para outro construtor da própria classe, ou super(...) para a classe pai.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(89, 'Verdadeiro', 1, NULL),
(89, 'Falso', 0, 'Como duas instruções não podem ocupar a 1ª linha ao mesmo tempo, o compilador proíbe ter this(...) e super(...) juntos no mesmo construtor.');

-- ============================================================================
-- TÓPICO 3: RELACIONAMENTOS E UML (Questões 90 a 94)
-- ============================================================================

-- Q90
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(90, 3, 'Multipla Escolha', 'Facil', 0,
'No modelo de um sistema escolar, a classe Turma possui um atributo Professor regente, e a classe Professor possui uma lista List<Turma> turmas. Como classificamos essa associação?',
NULL, NULL,
'Associação bidirecional, pois ambas as classes mantêm referência uma para a outra e podem navegar nos dois sentidos.',
'Correto! Quando Turma conhece Professor e Professor também conhece suas Turmas, a navegação funciona nos dois sentidos (bidirecional). Se apenas Turma conhecesse Professor, seria unidirecional.',
'Na UML, associação unidirecional tem seta em uma ponta (-->); bidirecional costuma ser desenhada com linha simples sem pontas (ou setas nas duas pontas).');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(90, 'Associação bidirecional, pois ambas as classes mantêm referência uma para a outra e podem navegar nos dois sentidos.', 1, NULL),
(90, 'Herança dupla entre Professor e Turma.', 0, 'Não há relação "é-um" entre Professor e Turma; trata-se de associação ("leciona em / tem").'),
(90, 'Composição estática obrigatória.', 0, 'Um professor e uma turma têm ciclos independentes (agregação/associação), e a navegação dupla caracteriza bidirecionalidade.'),
(90, 'Dependência temporária de parâmetro.', 0, 'Como ambas guardam atributos permanentes da outra, é associação, não apenas dependência de método.');

-- Q91
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(91, 3, 'UML para Codigo', 'Modo Prova', 0,
'Na Atividade 14 (pacote prodPlan), a classe Item associa uma Parte e uma quantidade, e o enunciado especifica que seus atributos são acessíveis APENAS às classes do mesmo pacote. Como fica o código Java equivalente ao UML abaixo?',
NULL,
'classDiagram
    class Parte {
        <<abstract>>
        ~codigo : int
        ~nome : String
    }
    class Item {
        ~parte : Parte
        ~quantidade : int
        +Item(parte : Parte, quantidade : int)
        +calcularSubtotal() float
    }
    Item "0..*" --> "1" Parte : referencia',
'package prodPlan; com atributos sem modificador (default/package-private): Parte parte; e int quantidade;',
'Excelente! Na UML, o símbolo "~" representa visibilidade de pacote (package-private / default), que em Java se escreve omitindo public/private/protected. Atenção: se usasse protected ("#"), subclasses de OUTROS pacotes também teriam acesso!',
'Resumo dos 4 símbolos de visibilidade UML: "+" = public | "-" = private | "#" = protected | "~" = package/default (sem modificador).');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(91, 'package prodPlan; com atributos sem modificador (default/package-private): Parte parte; e int quantidade;', 1, NULL),
(91, 'Atributos declarados como private Parte parte; e private int quantidade;', 0, 'private esconderia os atributos até das outras classes do mesmo pacote prodPlan.'),
(91, 'Atributos declarados como protected Parte parte; e protected int quantidade;', 0, 'protected libera acesso também a subclasses fora do pacote; o símbolo "~" significa apenas mesmo pacote (default).'),
(91, 'Item extends Parte com atributos public.', 0, 'A seta (-->) é associação, não herança, e "~" é package-private, não public.');

-- Q92
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(92, 3, 'Pegadinha', 'Medio', 1,
'PEGADINHA DO ENUM NO SWITCH: Observe a sintaxe do case dentro do switch utilizando o enum FormaPagamento abaixo. O que acontece ao tentar compilar?',
'enum FormaPagamento { DINHEIRO, CARTAO, PIX }

public class Caixa {
    public static void main(String[] args) {
        FormaPagamento f = FormaPagamento.PIX;
        switch (f) {
            case FormaPagamento.PIX:
                System.out.println("Via PIX");
                break;
        }
    }
}', NULL,
'Erro de compilação: nos rótulos case de um switch sobre enum, deve-se escrever apenas o nome da constante (case PIX:), sem o nome do enum antes.',
'Boa! Essa pegadinha pega muita gente em prova: quando o switch recebe uma variável do tipo enum, o compilador já sabe o tipo e exige case PIX: (sem FormaPagamento. na frente).',
'Fora do switch usamos FormaPagamento.PIX; dentro do case de um switch sobre enum, usamos apenas case PIX:.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(92, 'Imprime "Via PIX" normalmente.', 0, 'Escrever o prefixo FormaPagamento. dentro do case de um switch gera erro de sintaxe/compilação em Java.'),
(92, 'Erro de compilação: nos rótulos case de um switch sobre enum, deve-se escrever apenas o nome da constante (case PIX:), sem o nome do enum antes.', 1, NULL),
(92, 'Compila, mas não entra no case e não imprime nada.', 0, 'O erro acontece ainda na compilação (an enum switch case label must be the unqualified name of an enumeration constant).'),
(92, 'Erro de compilação: switch não aceita enum em Java.', 0, 'switch aceita enum perfeitamente desde o Java 5, bastando usar o nome simples da constante no case.');

-- Q93
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(93, 3, 'Multipla Escolha', 'Medio', 0,
'No diagrama de classes UML, quando uma classe Impressora possui apenas um método public void imprimirDocumento(Relatorio r), sem ter nenhum atributo do tipo Relatorio, qual relacionamento existe entre Impressora e Relatorio?',
NULL, NULL,
'Dependência (ou relacionamento de uso), representada em UML por uma seta tracejada simples (..>).',
'Correto! Na dependência ("usa um"), a classe Impressora depende momentaneamente de Relatorio apenas durante a execução de um método (como parâmetro, retorno ou variável local), sem mantê-lo como atributo permanente.',
'Não confunda seta tracejada com triângulo (<|.. = implementa interface) com seta tracejada simples (..> = dependência/uso).');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(93, 'Dependência (ou relacionamento de uso), representada em UML por uma seta tracejada simples (..>).', 1, NULL),
(93, 'Composição forte (*--).', 0, 'Composição exige que Impressora guarde Relatorio como atributo permanente e controle seu ciclo de vida.'),
(93, 'Herança (<|--).', 0, 'Receber um objeto como parâmetro de método não cria relação de herança.'),
(93, 'Auto-associação.', 0, 'Auto-associação ocorre quando uma classe se relaciona com ela mesma.');

-- Q94
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(94, 3, 'V/F', 'Facil', 0,
'Julgue a afirmação sobre o método equals(Object obj): "Uma implementação correta de equals() deve sempre verificar se o argumento recebido é null (retornando false) e se pertence ao tipo esperado (com instanceof ou getClass()) antes de fazer o cast, evitando NullPointerException e ClassCastException."',
NULL, NULL,
'Verdadeiro',
'Verdadeiro! Se alguém chamar obj.equals(null), o contrato do Java exige retornar false (nunca lançar NullPointerException), e se passar um objeto de outra classe (obj.equals("texto")), também deve retornar false (nunca ClassCastException).',
'Passo a passo clássico de um equals() seguro: 1) if (this == o) return true; 2) if (o == null || getClass() != o.getClass()) return false; 3) cast e comparação dos campos.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(94, 'Verdadeiro', 1, NULL),
(94, 'Falso', 0, 'Verificar null e tipo compatível antes do cast faz parte do contrato oficial do método Object.equals().');

-- ============================================================================
-- TÓPICO 4: HERANÇA (Questões 95 a 99)
-- ============================================================================

-- Q95
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(95, 4, 'Multipla Escolha', 'Facil', 0,
'Em uma classe Conta, o método public final double getSaldo() possui o modificador final. O que isso significa para a subclasse ContaPoupanca extends Conta?',
NULL, NULL,
'ContaPoupanca herda getSaldo() e pode chamá-lo normalmente, mas NÃO pode sobrescrevê-lo (@Override).',
'Correto! O modificador final em um método garante que sua regra/implementação na superclasse seja definitiva e não possa ser alterada pelas subclasses.',
'Não confunda: método final NÃO impede a classe de ser herdada — ele apenas impede a SOBRESCRITA daquele método específico.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(95, 'ContaPoupanca herda getSaldo() e pode chamá-lo normalmente, mas NÃO pode sobrescrevê-lo (@Override).', 1, NULL),
(95, 'ContaPoupanca não consegue nem sequer chamar getSaldo().', 0, 'A subclasse herda e usa o método final normalmente; apenas não pode alterá-lo com @Override.'),
(95, 'Nenhuma classe pode herdar de Conta se ela tiver um método final.', 0, 'Quem proíbe herança da classe inteira é final na declaração da CLASSE (public final class Conta).'),
(95, 'getSaldo() passa a ser static automaticamente.', 0, 'final e static são modificadores independentes; getSaldo() continua sendo método de instância.');

-- Q96
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(96, 4, 'Pegadinha', 'Dificil', 1,
'PEGADINHA DO MÉTODO PRIVATE NA HERANÇA: Analise o código abaixo com atenção ao modificador private em Base.segredo(). Qual será a saída?',
'class Base {
    private void segredo() {
        System.out.println("Segredo da Base");
    }

    public void revelar() {
        segredo();
    }
}

class Derivada extends Base {
    public void segredo() {
        System.out.println("Segredo da Derivada");
    }

    public static void main(String[] args) {
        Base obj = new Derivada();
        obj.revelar();
    }
}', NULL,
'Segredo da Base',
'Excelente! Métodos private NÃO são herdados e NÃO podem ser sobrescritos! O método segredo() de Derivada é um método totalmente novo e independente. Quando obj.revelar() executa dentro de Base, ele chama diretamente o private segredo() da própria Base.',
'Se um método na superclasse é private, o polimorfismo não atua sobre ele: a superclasse sempre chama sua própria versão privada.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(96, 'Segredo da Derivada', 0, 'Não há sobrescrita porque métodos private não são visíveis nem herdados pela subclasse.'),
(96, 'Segredo da Base', 1, NULL),
(96, 'Erro de compilação: Derivada não pode criar um método chamado segredo().', 0, 'Como o método da Base é private e invisível para Derivada, Derivada pode criar um método com o mesmo nome sem conflito (apenas não será @Override).'),
(96, 'Erro de compilação: obj.revelar() não enxerga Derivada.', 0, 'revelar() é public em Base e pode ser chamado normalmente.');

-- Q97
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(97, 4, 'Multipla Escolha', 'Medio', 0,
'Se criarmos a classe Carro sem sobrescrever o método toString() herdado de Object, o que será impresso ao executar System.out.println(new Carro());?',
NULL, NULL,
'O nome completo da classe seguido de "@" e o código hash em hexadecimal (ex.: Carro@15db9742).',
'Correto! A implementação padrão de Object.toString() retorna getClass().getName() + "@" + Integer.toHexString(hashCode()). Por isso, nos exercícios da disciplina sempre sobrescrevemos toString() para mostrar os dados legíveis do objeto!',
'Sempre que o console imprimir algo como "Aluno@4e50df2e", você já sabe o diagnóstico: esqueceu de sobrescrever toString() na classe Aluno!');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(97, 'Todos os atributos do carro separados por vírgula automaticamente.', 0, 'Java não formata atributos automaticamente no toString() padrão de Object (diferente de records).'),
(97, 'O nome completo da classe seguido de "@" e o código hash em hexadecimal (ex.: Carro@15db9742).', 1, NULL),
(97, 'null', 0, 'new Carro() não é null, então println chama toString() de Object.'),
(97, 'Erro de compilação porque println exige String.', 0, 'PrintStream.println(Object) aceita qualquer objeto e chama String.valueOf(obj), que chama obj.toString().');

-- Q98
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(98, 4, 'UML para Codigo', 'Medio', 0,
'Analise o diagrama UML de herança bancária abaixo. Qual característica de encapsulamento permite que ContaPoupanca acesse saldo diretamente dentro de renderJuros()?',
NULL,
'classDiagram
    class Conta {
        #saldo : double
        +Conta(saldoInicial : double)
        +depositar(valor : double) void
        +getSaldo() double
    }
    class ContaPoupanca {
        -taxaRendimento : double
        +ContaPoupanca(saldoInicial : double, taxa : double)
        +renderJuros() void
    }
    Conta <|-- ContaPoupanca',
'O atributo saldo na superclasse Conta está marcado com "#" (protected), tornando-o acessível diretamente na subclasse ContaPoupanca.',
'Correto! No UML, "#" representa protected, permitindo que subclasses acessem e modifiquem saldo diretamente (ex.: saldo += saldo * taxaRendimento;), enquanto classes externas de outros pacotes ainda ficam bloqueadas.',
'Compare os símbolos: se fosse "-saldo : double" (private), ContaPoupanca precisaria usar depositar(...) ou getter/setter, não conseguiria acessar saldo direto.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(98, 'O atributo saldo na superclasse Conta está marcado com "#" (protected), tornando-o acessível diretamente na subclasse ContaPoupanca.', 1, NULL),
(98, 'Porque herança ignora completamente qualquer modificador private.', 0, 'Herança NÃO ignora private! Só há acesso direto por causa do "#" (protected).'),
(98, 'Porque saldo é um atributo static da classe Conta.', 0, 'Não há indicação de static (sublinhado) e cada conta tem seu próprio saldo.'),
(98, 'Porque ContaPoupanca implementa a interface Conta.', 0, 'A seta com linha contínua (<|--) indica herança (extends) de classe, não interface.');

-- Q99
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(99, 4, 'V/F', 'Medio', 0,
'Julgue a afirmação sobre sobrescrita de métodos (@Override): "Se um método na superclasse é protected, a subclasse pode sobrescrevê-lo alterando sua visibilidade para public, mas nunca para private."',
NULL, NULL,
'Verdadeiro',
'Verdadeiro! Na sobrescrita, a visibilidade pode ser mantida ou AMPLIADA (protected -> public), mas nunca restringida (public -> protected ou protected -> private), pois quebraria o contrato polimórfico da superclasse.',
'Regra da visibilidade no @Override: pode abrir mais a porta, nunca fechar!');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(99, 'Verdadeiro', 1, NULL),
(99, 'Falso', 0, 'Ampliar a visibilidade (protected -> public) é permitido; restringir (protected -> private) é que gera erro de compilação.');

-- ============================================================================
-- TÓPICO 5: CLASSES ABSTRATAS E INTERFACES (Questões 100 a 103)
-- ============================================================================

-- Q100
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(100, 5, 'Multipla Escolha', 'Medio', 0,
'O que caracteriza uma Interface Funcional (@FunctionalInterface) em Java, muito usada com expressões Lambda?',
NULL, NULL,
'Possuir exatamente um único método abstrato (SAM - Single Abstract Method), podendo ter outros métodos default ou static.',
'Correto! Interfaces como Runnable, Comparable, Comparator e Predicate<T> têm exatamente 1 método abstrato, permitindo que uma expressão lambda implemente esse contrato de forma concisa.',
'Se você adicionar um segundo método abstrato a uma interface anotada com @FunctionalInterface, o compilador gera erro na hora!');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(100, 'Possuir exatamente um único método abstrato (SAM - Single Abstract Method), podendo ter outros métodos default ou static.', 1, NULL),
(100, 'Não possuir nenhum método e conter apenas constantes.', 0, 'Interface sem métodos chama-se interface marcadora (marker interface, como Serializable), não funcional.'),
(100, 'Ter obrigatoriamente pelo menos dois métodos abstratos.', 0, 'Com dois métodos abstratos o compilador não saberia qual dos dois a expressão lambda estaria implementando.'),
(100, 'Ser uma classe abstrata com construtor privado.', 0, 'Expressões lambda em Java só implementam interfaces funcionais, nunca classes abstratas.');

-- Q101
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(101, 5, 'Pegadinha', 'Dificil', 1,
'PEGADINHA DE MÉTODOS DEFAULT EM DUAS INTERFACES: A classe Sistema implementa duas interfaces que definem um método default info() idêntico. O que acontece ao tentar compilar?',
'interface A {
    default void info() { System.out.println("Info A"); }
}
interface B {
    default void info() { System.out.println("Info B"); }
}

public class Sistema implements A, B {
    public static void main(String[] args) {
        new Sistema().info();
    }
}', NULL,
'Erro de compilação: conflito de métodos default (A e B definem info()); a classe Sistema é obrigada a sobrescrever info() para resolver a ambiguidade.',
'Acertou! Esse seria o famoso "problema do diamante". Como Java permite implementar múltiplas interfaces com métodos default, o compilador exige que Sistema sobrescreva public void info() explicitamente (podendo escolher chamar A.super.info() ou B.super.info() se quiser).',
'Duas interfaces com o mesmo método default = ambiguidade! Quem implementa as duas precisa sobrescrever o método para desempatar.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(101, 'Imprime "Info A" por ter sido listada primeiro em implements A, B.', 0, 'A ordem em implements não dá prioridade a nenhuma interface; o compilador recusa por ambiguidade.'),
(101, 'Erro de compilação: conflito de métodos default (A e B definem info()); a classe Sistema é obrigada a sobrescrever info() para resolver a ambiguidade.', 1, NULL),
(101, 'Imprime "Info A" e depois "Info B".', 0, 'Java nunca executa os dois métodos automaticamente.'),
(101, 'Erro de compilação porque interfaces não podem ter métodos com corpo.', 0, 'Desde o Java 8, interfaces podem ter métodos com corpo usando default ou static.');

-- Q102
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(102, 5, 'Multipla Escolha', 'Facil', 0,
'Comparando Classes Abstratas e Interfaces em Java, qual afirmação é CORRETA?',
NULL, NULL,
'Classes abstratas podem ter construtores e atributos de instância mutáveis; interfaces não possuem construtores nem atributos de instância (apenas constantes static final).',
'Correto! Por isso usamos classe abstrata quando há estado compartilhado e relação "é-um" forte (ex.: Parte -> codigo, nome, valor), e interface quando queremos definir um contrato de comportamento transversal (ex.: Pagavel, Comparable, Autenticavel).',
'Resumo rápido: Classe Abstrata = pode ter atributos de instância + construtor + métodos concretos/abstratos. Interface = contrato de métodos + constantes.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(102, 'Classes abstratas podem ter construtores e atributos de instância mutáveis; interfaces não possuem construtores nem atributos de instância (apenas constantes static final).', 1, NULL),
(102, 'Nem classes abstratas nem interfaces podem ter métodos com implementação.', 0, 'Classes abstratas podem ter métodos concretos normalmente, e interfaces modernas podem ter métodos default e static.'),
(102, 'Uma classe pode usar extends em várias classes abstratas ao mesmo tempo.', 0, 'Java só permite herdar de 1 classe (abstrata ou concreta) com extends.'),
(102, 'Classes abstratas não podem ser usadas como tipo de variável.', 0, 'Podem sim! Ex.: Parte p = new Motor(); usa Parte como tipo da variável.');

-- Q103
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(103, 5, 'V/F', 'Medio', 0,
'Julgue a afirmação sobre o código: "Runnable r = new Runnable() { public void run() { System.out.println(\"Rodando\"); } }; — Esse trecho compila porque NÃO está instanciando a interface Runnable diretamente, e sim criando e instanciando uma classe anônima que a implementa."',
NULL, NULL,
'Verdadeiro',
'Verdadeiro! O bloco { ... } logo após new Runnable() define na hora uma classe sem nome (anônima) que implementa Runnable e fornece o corpo obrigatório de run().',
'Atenção à diferença visual: new Runnable(); (ponto e vírgula direto) dá erro de compilação; new Runnable() { ... }; (com corpo implementado) cria uma classe anônima válida.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(103, 'Verdadeiro', 1, NULL),
(103, 'Falso', 0, 'Classes anônimas são exatamente a forma clássica pré-lambda de implementar uma interface inline com new Interface() { ... }.');

-- ============================================================================
-- TÓPICO 6: POLIMORFISMO E VINCULAÇÃO DINÂMICA (Questões 104 a 107)
-- ============================================================================

-- Q104
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(104, 6, 'Multipla Escolha', 'Medio', 0,
'Analise a sobrescrita do método fabricar() abaixo utilizando tipo de retorno covariante. Esse código compila e o que imprime?',
'class Parte {
    public String nome() { return "Parte"; }
}
class Motor extends Parte {
    @Override public String nome() { return "Motor V8"; }
}

class Fabrica {
    public Parte fabricar() { return new Parte(); }
}
class FabricaMotor extends Fabrica {
    @Override
    public Motor fabricar() { return new Motor(); }
}

public class Linha {
    public static void main(String[] args) {
        Fabrica f = new FabricaMotor();
        System.out.println(f.fabricar().nome());
    }
}', NULL,
'Compila normalmente e imprime "Motor V8".',
'Perfeito! Em Java, ao sobrescrever um método (@Override), você pode retornar um SUBTIPO do retorno original (Motor é subtipo de Parte) — isso se chama tipo de retorno covariante. E em execução, f.fabricar() retorna Motor, que imprime "Motor V8".',
'Lembre do retorno covariante no @Override: o retorno da subclasse pode ser mais específico (Motor no lugar de Parte), mas nunca um tipo não relacionado (como String).');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(104, 'Erro de compilação: @Override exige que o tipo de retorno seja idêntico (Parte).', 0, 'Java permite retorno covariante (subclasse do tipo original) desde o Java 5.'),
(104, 'Compila normalmente e imprime "Motor V8".', 1, NULL),
(104, 'Compila normalmente e imprime "Parte".', 0, 'Por vinculação dinâmica, f (que guarda FabricaMotor) executa FabricaMotor.fabricar(), retornando um Motor.'),
(104, 'Lança ClassCastException em execução.', 0, 'Todo Motor já é uma Parte, não há nenhum cast inválido.');

-- Q105
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(105, 6, 'Pegadinha', 'Modo Prova', 1,
'PEGADINHA AVANÇADA (MÉTODO SOBRESCRITO NO CONSTRUTOR): Observe o que o construtor da superclasse Pai faz ao chamar um método sobrescrito em Filho. Qual será a saída no console?',
'class Pai {
    Pai() {
        exibir();
    }
    void exibir() {
        System.out.println("Pai");
    }
}

class Filho extends Pai {
    int valor = 42;

    @Override
    void exibir() {
        System.out.println("Filho: " + valor);
    }

    public static void main(String[] args) {
        new Filho();
    }
}', NULL,
'Filho: 0',
'Pegadinha clássica de prova difícil! A ordem de criação é: 1) aloca memória com zeros, 2) roda Pai(), 3) só depois inicializa int valor = 42 em Filho! Como Pai() chama exibir() e o objeto real é Filho, a vinculação dinâmica chama Filho.exibir() ANTES de valor receber 42, imprimindo "Filho: 0"!',
'Boas práticas de Java: NUNCA chame métodos sobrescritáveis dentro de um construtor! Os atributos da subclasse ainda estão zerados enquanto o construtor do pai roda.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(105, 'Filho: 42', 0, 'Quando Pai() executa, os inicializadores de Filho (int valor = 42) ainda NÃO rodaram; valor ainda vale o padrão 0!'),
(105, 'Pai', 0, 'Mesmo chamado dentro de Pai(), exibir() é um método de instância e sofre vinculação dinâmica para o objeto real (Filho).'),
(105, 'Filho: 0', 1, NULL),
(105, 'Erro de compilação porque valor ainda não existe.', 0, 'O código compila normalmente, revelando esse comportamento sutil apenas na execução.');

-- Q106
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(106, 6, 'Multipla Escolha', 'Facil', 0,
'Na Atividade 14 / Slide 13 (FolhaDePagamento), por que é uma boa prática declarar o método registrar(Empregado e) recebendo o supertipo Empregado em vez de criar um método separado para cada cargo?',
NULL, NULL,
'Permite extensibilidade: se surgirem novos cargos (Estagiario, Diretor) herdando de Empregado, FolhaDePagamento continua funcionando sem precisar ser alterada.',
'Correto! Esse é o benefício prático do polimorfismo (Princípio Aberto/Fechado): o código que consome a abstração Empregado funciona automaticamente para qualquer subclasse futura.',
'Em provas discursivas e objetivas, as vantagens clássicas do polimorfismo são: reutilização, extensibilidade e eliminação de cadeias de if/else por tipo.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(106, 'Permite extensibilidade: se surgirem novos cargos (Estagiario, Diretor) herdando de Empregado, FolhaDePagamento continua funcionando sem precisar ser alterada.', 1, NULL),
(106, 'Porque Java proíbe sobrecarga de métodos em classes diferentes de main.', 0, 'Java permite sobrecarga em qualquer classe; evita-se sobrecarregar por subtipo apenas porque o polimorfismo é muito mais limpo e extensível.'),
(106, 'Porque métodos com parâmetro de subclasse são sempre mais lentos.', 0, 'A motivação é design limpo e extensibilidade, não velocidade do parâmetro.'),
(106, 'Porque subtipos não podem ser passados diretamente em argumentos.', 0, 'Subtipos podem ser passados normalmente tanto para parâmetros do próprio tipo quanto do supertipo.');

-- Q107
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(107, 6, 'V/F', 'Medio', 0,
'Julgue a afirmação sobre o operador instanceof: "Se a variável Animal a = null;, a expressão (a instanceof Cachorro) retorna false de forma segura sem lançar NullPointerException."',
NULL, NULL,
'Verdadeiro',
'Verdadeiro! Por especificação da linguagem Java, se o lado esquerdo de instanceof for null, o resultado é sempre false e nenhuma exceção é lançada. Por isso é seguro usar if (o instanceof MinhaClasse) dentro de equals(Object o)!',
'Justamente por retornar false para null, no método equals(Object o) o teste if (o instanceof Produto) já protege tanto contra null quanto contra tipos errados de uma vez só!');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(107, 'Verdadeiro', 1, NULL),
(107, 'Falso', 0, 'instanceof é null-safe em Java: null instanceof QualquerTipo avalia sempre para false.');

-- ============================================================================
-- TÓPICO 7: GENERICS E COLLECTIONS (Questões 108 a 112)
-- ============================================================================

-- Q108
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(108, 7, 'Multipla Escolha', 'Medio', 0,
'Qual é a principal diferença entre as interfaces Comparable e Comparator ao ordenar uma coleção de objetos Produto em Java?',
NULL, NULL,
'Comparable define uma única ordem natural dentro da própria classe (compareTo); Comparator permite criar vários critérios externos de ordenação (compare), ex.: por preço ou por nome.',
'Correto! Por exemplo, Produto implementa Comparable<Produto> ordenando por código (ordem natural), e fora dela usamos Comparator.comparing(Produto::getPreco) quando precisarmos ordenar por preço.',
'Compare os métodos: Comparable<T> tem compareTo(T outro) (1 parâmetro); Comparator<T> tem compare(T a, T b) (2 parâmetros).');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(108, 'Comparable define uma única ordem natural dentro da própria classe (compareTo); Comparator permite criar vários critérios externos de ordenação (compare), ex.: por preço ou por nome.', 1, NULL),
(108, 'Comparable ordena apenas Strings e Comparator ordena apenas inteiros.', 0, 'Ambos usam Generics (<T>) e podem ordenar qualquer classe que criarmos.'),
(108, 'Comparator só funciona em HashSet.', 0, 'HashSet não é ordenado; Comparator é usado em Collections.sort(), List.sort(), TreeSet e TreeMap.'),
(108, 'Não há diferença prática: ambos são sinônimos da mesma interface.', 0, 'São interfaces distintas de pacotes diferentes (java.lang.Comparable e java.util.Comparator).');

-- Q109
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(109, 7, 'Pegadinha', 'Dificil', 1,
'PEGADINHA DA INVARIÂNCIA DE GENERICS: Embora String herde de Object e String[] possa ser atribuído a Object[], o que ocorre na linha comentada abaixo com ArrayList?',
'import java.util.*;

public class TesteGenerics {
    public static void main(String[] args) {
        Object[] arr = new String[3];              // Linha 1
        List<Object> lista = new ArrayList<String>(); // Linha 2
    }
}', NULL,
'A Linha 1 compila, mas a Linha 2 dá erro de compilação porque Generics em Java são invariantes.',
'Excelente! Arrays em Java são covariantes (Object[] aceita String[]), porém Generics são INVARIANTES: List<String> NÃO é subtipo de List<Object>! Se fosse permitido, alguém poderia chamar lista.add(123) colocando um Integer dentro de uma lista de Strings.',
'Se precisar de flexibilidade com subtipos em parâmetros de métodos usando Generics, use wildcards: List<? extends Object> (ou List<?>).');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(109, 'Ambas as linhas compilam normalmente porque String é subclasse de Object.', 0, 'Isso vale para arrays (Linha 1), mas Generics (Linha 2) são invariantes para preservar o type safety.'),
(109, 'A Linha 1 compila, mas a Linha 2 dá erro de compilação porque Generics em Java são invariantes.', 1, NULL),
(109, 'A Linha 2 compila se usar operador diamante new ArrayList<>().', 0, 'Com new ArrayList<>(), o compilador infere ArrayList<Object>, que é outra coisa — você não está criando um ArrayList<String>.'),
(109, 'Ambas dão erro de compilação.', 0, 'Arrays em Java são covariantes, portanto Object[] arr = new String[3] compila normalmente.');

-- Q110
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(110, 7, 'Multipla Escolha', 'Facil', 0,
'Analise o código usando HashMap e getOrDefault abaixo para contar quantas vezes cada departamento aparece. Qual será a saída?',
'import java.util.*;

public class ContagemMap {
    public static void main(String[] args) {
        Map<String, Integer> mapa = new HashMap<>();
        String[] deps = {"TI", "RH", "TI"};
        for (String d : deps) {
            mapa.put(d, mapa.getOrDefault(d, 0) + 1);
        }
        System.out.println(mapa.get("TI") + " | " + mapa.getOrDefault("Vendas", 0));
    }
}', NULL,
'2 | 0',
'Correto! mapa.getOrDefault(d, 0) retorna o valor atual se a chave existir ou 0 se ainda não existir. Assim "TI" acumula 2 e "Vendas" (ausente) retorna o padrão 0 sem NullPointerException.',
'Usar getOrDefault(chave, 0) evita o erro clássico de tentar somar + 1 em cima de um null retornado por mapa.get(chave) quando a chave ainda não existe!');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(110, '2 | 0', 1, NULL),
(110, '2 | null', 0, 'getOrDefault("Vendas", 0) substitui o null por 0 quando a chave não está no mapa.'),
(110, '1 | 0', 0, '"TI" aparece duas vezes no vetor deps, então é incrementado duas vezes (0+1=1, depois 1+1=2).'),
(110, 'Lança NullPointerException ao buscar "Vendas".', 0, 'HashMap.get() e getOrDefault() não lançam exceção quando a chave não existe.');

-- Q111
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(111, 7, 'Multipla Escolha', 'Modo Prova', 0,
'Qual é a diferença de comportamento ao tentar chamar lista.add("D") nas duas listas criadas abaixo com List.of e new ArrayList<>(...)?',
'List<String> fixa = List.of("A", "B", "C");
List<String> mutavel = new ArrayList<>(fixa);', NULL,
'fixa.add("D") lança UnsupportedOperationException (lista imutável), enquanto mutavel.add("D") funciona normalmente.',
'Excelente! Métodos factory como List.of(...) criam listas imutáveis (de tamanho e elementos fixos). Já envolver com new ArrayList<>(fixa) cria uma cópia mutável independente.',
'Atenção em listas de exercícios: Arrays.asList(...) também tem tamanho fixo (add/remove lançam UnsupportedOperationException), mas permite set(). Já List.of(...) não permite nem add, nem remove, nem set, nem null!');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(111, 'fixa.add("D") lança UnsupportedOperationException (lista imutável), enquanto mutavel.add("D") funciona normalmente.', 1, NULL),
(111, 'Ambas permitem chamar add("D") porque implementam a interface List.', 0, 'Nem toda implementação de List suporta add(); listas imutáveis como List.of() lançam UnsupportedOperationException.'),
(111, 'Erro de compilação porque List.of() não pode ser passado ao construtor de ArrayList.', 0, 'ArrayList tem um construtor que aceita qualquer Collection<? extends E>, inclusive List.of().'),
(111, 'mutavel.add("D") também altera a lista fixa.', 0, 'new ArrayList<>(fixa) copia os elementos para um novo array interno independente.');

-- Q112
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(112, 7, 'V/F', 'Medio', 0,
'Julgue a afirmação sobre Maps em Java: "HashMap permite armazenar até uma chave null (além de vários valores null), enquanto TreeMap lança NullPointerException ao tentar inserir uma chave null com ordenação natural."',
NULL, NULL,
'Verdadeiro',
'Verdadeiro! HashMap trata a chave null no balde 0. Já TreeMap precisa chamar compareTo() na chave para posicioná-la na árvore binária ordenada — o que falha com NullPointerException se a chave for null.',
'Lembre dessa diferença clássica entre estruturas baseadas em hash (HashMap/HashSet aceitam 1 null) e baseadas em árvore ordenada (TreeMap/TreeSet rejeitam null).');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(112, 'Verdadeiro', 1, NULL),
(112, 'Falso', 0, 'HashMap aceita uma chave null; TreeMap precisa comparar chaves e lança NullPointerException.');

-- ============================================================================
-- TÓPICO 8: TRATAMENTO DE EXCEÇÕES (Questões 113 a 116)
-- ============================================================================

-- Q113
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(113, 8, 'Multipla Escolha', 'Medio', 0,
'Para que serve a estrutura try-with-resources (try (Scanner sc = new Scanner(System.in)) { ... }) no Java moderno?',
NULL, NULL,
'Garantir que o recurso declarado nos parênteses (que implementa AutoCloseable) seja fechado automaticamente ao fim do try, ocorrendo ou não exceção.',
'Correto! O try-with-resources elimina o boilerplate de fechar recursos no bloco finally e ainda evita que uma exceção no close() mascare a exceção principal.',
'Qualquer classe que implemente java.lang.AutoCloseable (como Scanner, BufferedReader, Connection do JDBC) pode ser aberta dentro dos parênteses do try (...).');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(113, 'Garantir que o recurso declarado nos parênteses (que implementa AutoCloseable) seja fechado automaticamente ao fim do try, ocorrendo ou não exceção.', 1, NULL),
(113, 'Ignorar silenciosamente todas as exceções lançadas dentro do bloco try.', 0, 'try-with-resources não silencia exceções; ele apenas fecha os recursos antes de propagar ou ir para o catch.'),
(113, 'Transformar exceções Checked em Unchecked automaticamente.', 0, 'Se o código ou o close() lançarem exceção checked, você ainda precisa de catch ou throws.'),
(113, 'Substituir o método main do programa.', 0, 'Não tem relação com o ponto de entrada do programa.');

-- Q114
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(114, 8, 'Pegadinha', 'Dificil', 1,
'PEGADINHA DO RETURN NO FINALLY: O método calcular() possui um return no try, outro no catch e outro no finally. Qual valor será impresso no console?',
'public class PegadinhaFinally {
    static int calcular() {
        try {
            int x = 10 / 0;
            return 1;
        } catch (ArithmeticException e) {
            return 2;
        } finally {
            return 3;
        }
    }

    public static void main(String[] args) {
        System.out.println(calcular());
    }
}', NULL,
'3',
'Acertou! Quando o bloco finally contém uma instrução return, ela SOBRESCREVE qualquer return pendente do try ou do catch (e inclusive suprime exceções!). Por isso, nunca se deve colocar return dentro de finally em projetos reais, mas em prova isso cai!',
'Como o finally executa por último antes de devolver o controle ao chamador, o return 3 do finally vence o return 2 do catch.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(114, '2', 0, 'O catch prepara o retorno 2, mas como o finally roda depois e também tem return 3, o valor retornado passa a ser 3.'),
(114, '3', 1, NULL),
(114, '1', 0, 'A divisão 10 / 0 lança ArithmeticException antes da linha return 1.'),
(114, 'Erro de compilação: não pode haver return no catch e no finally juntos.', 0, 'O compilador aceita return no finally (dando apenas warning em IDEs).');

-- Q115
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(115, 8, 'Multipla Escolha', 'Facil', 0,
'Ao criar sua própria classe de exceção personalizada, como public class IdadeInvalidaException extends ... , qual superclasse você deve estender se quiser que ela seja UNCHECKED (não exija throws obrigatório)?',
NULL, NULL,
'RuntimeException',
'Correto! Toda subclasse de RuntimeException é Unchecked (não verificada em compilação). Se estendesse Exception diretamente, ela se tornaria Checked (exigindo try/catch ou throws).',
'Hierarquia resumida: Throwable -> Error (graves da JVM) e Exception. Dentro de Exception, RuntimeException e suas filhas são Unchecked; as demais filhas de Exception são Checked.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(115, 'Exception', 0, 'Estender Exception diretamente cria uma exceção Checked, que obriga try/catch ou throws.'),
(115, 'RuntimeException', 1, NULL),
(115, 'Error', 0, 'Error é reservado para falhas graves da JVM (como OutOfMemoryError), não para regras de negócio da aplicação.'),
(115, 'Object', 0, 'Uma classe que herda apenas de Object não pode ser usada com throw nem catch (precisa herdar de Throwable).');

-- Q116
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(116, 8, 'V/F', 'Medio', 0,
'Julgue a afirmação sobre multi-catch (Java 7+): "No bloco catch (ArithmeticException | NullPointerException e), as exceções listadas não podem ter relação de herança entre si (ex.: não pode escrever catch (ArithmeticException | Exception e)), e o parâmetro e é implicitamente final."',
NULL, NULL,
'Verdadeiro',
'Verdadeiro! No multi-catch você agrupa exceções irmãs/independentes com "|". Se uma fosse subclasse da outra, seria redundante (erro de compilação), e não se pode reatribuir e = ... dentro do bloco.',
'Use multi-catch para evitar código duplicado ao tratar duas exceções independentes da mesma forma.');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(116, 'Verdadeiro', 1, NULL),
(116, 'Falso', 0, 'Ambas as regras do multi-catch estão corretas segundo a especificação do Java 7+.');

-- ============================================================================
-- TÓPICO 9: LAMBDAS E STREAM API (Questões 117 a 120)
-- ============================================================================

-- Q117
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(117, 9, 'Multipla Escolha', 'Facil', 0,
'No Exercício 1 da Lista 16 (Análise de Notas), os valores estão em um array primitivo: double[] notas = {7.5, 4.0, 8.5, 6.0};. Como contar quantos alunos foram aprovados (nota >= 6.0) usando Stream API?',
NULL, NULL,
'long aprovados = Arrays.stream(notas).filter(n -> n >= 6.0).count();',
'Correto! Arrays de tipos primitivos não possuem o método .stream() diretamente (não são Collections). Para criar um DoubleStream a partir de double[], usamos Arrays.stream(notas) (ou DoubleStream.of(notas)).',
'Diferencie: em List/Set usamos colecao.stream(); em arrays tradicionais (double[], int[], String[]) usamos Arrays.stream(array)!');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(117, 'long aprovados = Arrays.stream(notas).filter(n -> n >= 6.0).count();', 1, NULL),
(117, 'long aprovados = notas.stream().filter(n -> n >= 6.0).count();', 0, 'Arrays tradicionais (double[]) não possuem o método .stream() diretamente; isso causa erro de compilação.'),
(117, 'long aprovados = Arrays.stream(notas).map(n -> n >= 6.0).sum();', 0, 'map não filtra os reprovados e não existe sum() para booleanos.'),
(117, 'int aprovados = Collections.stream(notas).count();', 0, 'A classe utilitária Collections não possui método stream() para arrays; quem possui é java.util.Arrays.');

-- Q118
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(118, 9, 'Multipla Escolha', 'Medio', 0,
'No Exercício 3 da Lista 16 (Análise de Funcionários), pede-se para "Verificar se existe algum funcionário com salário superior a R$ 10.000,00" e no Exercício 5 "Verificar se existe algum livro publicado em 2024". Qual operação terminal retorna esse boolean de forma mais direta e eficiente (com curto-circuito)?',
NULL, NULL,
'anyMatch(f -> f.getSalario() > 10000.0)',
'Perfeito! anyMatch(...) é uma operação terminal de curto-circuito: assim que encontra o primeiro elemento que satisfaz a condição, para o processamento imediatamente e retorna true (sem precisar percorrer o resto da lista!).',
'Conheça o trio de verificação booleana da Stream API: anyMatch (pelo menos um), allMatch (todos satisfazem) e noneMatch (nenhum satisfaz).');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(118, 'anyMatch(f -> f.getSalario() > 10000.0)', 1, NULL),
(118, 'filter(f -> f.getSalario() > 10000.0)', 0, 'filter() é intermediária e retorna um Stream<Funcionario>, não um boolean.'),
(118, 'allMatch(f -> f.getSalario() > 10000.0)', 0, 'allMatch() só retorna true se TODOS os funcionários ganharem mais de 10.000, não "algum".'),
(118, 'forEach(f -> f.getSalario() > 10000.0)', 0, 'forEach() retorna void e exige Consumer (não aceita expressão booleana solta).');

-- Q119
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(119, 9, 'Pegadinha', 'Modo Prova', 1,
'PEGADINHA DA VARIÁVEL NA LAMBDA: O código abaixo tenta usar um contador int total = 0 fora da lambda e incrementá-lo dentro de forEach(). O que acontece ao compilar?',
'import java.util.*;

public class SomaErrada {
    public static void main(String[] args) {
        List<Integer> lista = List.of(10, 20, 30);
        int total = 0;
        lista.forEach(n -> total += n);
        System.out.println(total);
    }
}', NULL,
'Erro de compilação: variáveis locais acessadas dentro de uma expressão lambda precisam ser final ou efetivamente finais.',
'Na mosca! Em Java, uma expressão lambda pode LER variáveis locais do escopo externo, desde que elas nunca sejam modificadas (sejam final ou "effectively final"). Tentar fazer total += n dentro da lambda barra na compilação!',
'Nunca acumule resultados mutando uma variável local fora da lambda! Em Streams, use operações funcionais próprias como .mapToInt(n -> n).sum() ou .reduce(0, Integer::sum).');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(119, 'Imprime 60 normalmente.', 0, 'Java proíbe modificar variáveis locais externas dentro de expressões lambda.'),
(119, 'Erro de compilação: variáveis locais acessadas dentro de uma expressão lambda precisam ser final ou efetivamente finais.', 1, NULL),
(119, 'Imprime 0 porque a lambda trabalha em uma cópia de total.', 0, 'O compilador nem permite gerar o programa: acusa "local variables referenced from a lambda expression must be final or effectively final".'),
(119, 'Lança ConcurrentModificationException.', 0, 'Não há modificação na lista, e sim tentativa inválida de modificar variável local na compilação.');

-- Q120
INSERT INTO questoes (id, topico_id, tipo, dificuldade, eh_pegadinha, enunciado, codigo_base, diagrama_uml_ascii_ou_mermaid, resposta_correta, explicacao_acerto, explicacao_erro_dica) VALUES
(120, 9, 'Multipla Escolha', 'Dificil', 0,
'Suponha que cada Venda possua uma List<Item> itens (getItens()). Se temos uma List<Venda> vendas e queremos obter uma única List<Item> contendo todos os itens de todas as vendas em um único fluxo contínuo, qual operação intermediária devemos usar no lugar de map?',
NULL, NULL,
'flatMap(v -> v.getItens().stream())',
'Correto! Se usássemos map(Venda::getItens), teríamos um Stream<List<Item>> (um fluxo de listas aninhadas). Já flatMap(v -> v.getItens().stream()) "achata" todas as listas internas em um único Stream<Item> plano!',
'Memorize a diferença: map = 1 para 1 (transforma cada elemento em outro). flatMap = 1 para muitos + achatamento (transforma cada elemento em um Stream e junta tudo em um só Stream).');

INSERT INTO alternativas (questao_id, texto, eh_correta, motivo_erro_especifico) VALUES
(120, 'map(Venda::getItens)', 0, 'map produziria Stream<List<Item>> (listas dentro do stream), não um fluxo único de Item.'),
(120, 'flatMap(v -> v.getItens().stream())', 1, NULL),
(120, 'distinct()', 0, 'distinct() apenas remove vendas duplicadas, não abre a lista de itens dentro de cada venda.'),
(120, 'sorted(Venda::getItens)', 0, 'sorted() serve para ordenação e não achata coleções aninhadas.');
