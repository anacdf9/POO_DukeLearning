# Duke POO Arena — Plataforma de Treino de POO em Java

Plataforma web responsiva e gamificada para treinar Programação Orientada a Objetos (POO) em Java no estilo de provas universitárias, com **200 questões** baseadas nos slides, listas e atividades da disciplina.

## Modos de Execução

### 1. Online via GitHub Pages (Estático)
Os arquivos `index.html`, `styles.css`, `app.js`, `assets/duke.png` e `data/questoes.json` ficam na raiz do repositório, permitindo publicação direta no **GitHub Pages** (`Deploy from a branch -> main -> /(root)`), salvando XP, streak e medalhas no `localStorage` do navegador.

### 2. Localmente com Backend Python + SQLite
- **Banco de Dados (SQLite + SQL puro)**: `sql/schema.sql` + `sql/lote1` a `sql/lote5` (200 questões).
- **Backend leve (`server.py`)**: usa apenas `http.server` e `sqlite3` padrão do Python para criar `poo_arena.db` e persistir o progresso na tabela `progresso_usuario`.

```powershell
python server.py
```
Acesse `http://127.0.0.1:8080`.
