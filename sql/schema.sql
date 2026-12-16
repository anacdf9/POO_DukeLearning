-- ============================================================================
-- Schema Relacional Normalizado (SQLite) - Plataforma de Treino POO em Java
-- ============================================================================

PRAGMA foreign_keys = ON;

DROP TABLE IF EXISTS progresso_usuario;
DROP TABLE IF EXISTS alternativas;
DROP TABLE IF EXISTS questoes;
DROP TABLE IF EXISTS topicos;

-- 1. Tópicos da disciplina de POO (9 módulos principais)
CREATE TABLE topicos (
    id INTEGER PRIMARY KEY,
    nome TEXT NOT NULL UNIQUE,
    descricao TEXT NOT NULL
);

-- 2. Questões de prova, lista, UML, pegadinhas e implementação aberta de código
-- tipo: 'Multipla Escolha' | 'V/F' | 'UML para Codigo' | 'Pegadinha' | 'Implemente o Metodo'
-- dificuldade: 'Facil' | 'Medio' | 'Dificil' | 'Modo Prova'
CREATE TABLE questoes (
    id INTEGER PRIMARY KEY,
    topico_id INTEGER NOT NULL,
    tipo TEXT NOT NULL CHECK (tipo IN ('Multipla Escolha', 'V/F', 'UML para Codigo', 'Pegadinha', 'Implemente o Metodo')),
    dificuldade TEXT NOT NULL CHECK (dificuldade IN ('Facil', 'Medio', 'Dificil', 'Modo Prova')),
    eh_pegadinha INTEGER NOT NULL DEFAULT 0 CHECK (eh_pegadinha IN (0, 1)),
    enunciado TEXT NOT NULL,
    codigo_base TEXT,
    diagrama_uml_ascii_ou_mermaid TEXT,
    resposta_correta TEXT NOT NULL,
    explicacao_acerto TEXT NOT NULL,
    explicacao_erro_dica TEXT NOT NULL,
    criterios_codigo TEXT,
    FOREIGN KEY (topico_id) REFERENCES topicos(id) ON DELETE CASCADE
);

-- 3. Alternativas de cada questão fechada, com feedback específico por erro
CREATE TABLE alternativas (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    questao_id INTEGER NOT NULL,
    texto TEXT NOT NULL,
    eh_correta INTEGER NOT NULL DEFAULT 0 CHECK (eh_correta IN (0, 1)),
    motivo_erro_especifico TEXT,
    FOREIGN KEY (questao_id) REFERENCES questoes(id) ON DELETE CASCADE
);

-- 4. Histórico de tentativas e progresso do usuário
CREATE TABLE progresso_usuario (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    questao_id INTEGER NOT NULL,
    acertou INTEGER NOT NULL CHECK (acertou IN (0, 1)),
    data_tentativa TEXT NOT NULL DEFAULT (datetime('now', 'localtime')),
    FOREIGN KEY (questao_id) REFERENCES questoes(id) ON DELETE CASCADE
);

-- Índices para acelerar filtros dinâmicos por tópico, dificuldade, tipo e pegadinhas
CREATE INDEX idx_questoes_topico ON questoes(topico_id);
CREATE INDEX idx_questoes_filtros ON questoes(dificuldade, tipo, eh_pegadinha);
CREATE INDEX idx_alternativas_questao ON alternativas(questao_id);
CREATE INDEX idx_progresso_questao ON progresso_usuario(questao_id);
