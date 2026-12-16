# Duke POO Arena — Plataforma de Treino de POO em Java

Plataforma web responsiva e gamificada para treinar Programação Orientada a Objetos (POO) em Java no estilo de provas universitárias, baseada nos slides, listas e atividades da disciplina.

## Arquitetura Recomendada e Adotada
- **Banco de Dados (SQLite + SQL puro)**: `sql/schema.sql` (schema relacional normalizado com `topicos`, `questoes`, `alternativas` e `progresso_usuario`) + arquivos incrementais `sql/lote1_questoes_001_040.sql`, `lote2...` até completar 200 questões.
- **Backend leve (Python padrão)**: `server.py` usa apenas `http.server` e `sqlite3` (sem dependências externas). Ao iniciar, cria automaticamente `poo_arena.db`, aplica `schema.sql` e importa qualquer novo arquivo `sql/lote*.sql` preservando o histórico de acertos do aluno.
- **Frontend responsivo (HTML/CSS/JS puro)**: `web/index.html`, `web/styles.css` e `web/app.js` com design sóbrio de alto contraste (Nunito + JetBrains Mono), cartões UML renderizados localmente e o mascote oficial **Duke** (`web/assets/duke.png`) reagindo ao desempenho.

## Como rodar localmente
1. No terminal, entre na pasta `poo_java_trainer`:
   ```powershell
   cd poo_java_trainer
   ```
2. Execute o servidor:
   ```powershell
   python server.py
   ```
3. Acesse no navegador: `http://127.0.0.1:8080`
