"""
Servidor leve para a Plataforma de Treino de POO em Java (Duke POO Arena).
Utiliza apenas a biblioteca padrão do Python (http.server + sqlite3).
"""

import glob
import json
import mimetypes
import os
import re
import sqlite3
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
from urllib.parse import parse_qs, urlparse

BASE_DIR = os.path.dirname(os.path.abspath(__file__))
DB_PATH = os.path.join(BASE_DIR, "poo_arena.db")
SQL_DIR = os.path.join(BASE_DIR, "sql")
WEB_DIR = BASE_DIR

XP_POR_DIFICULDADE = {
    "Facil": 10,
    "Medio": 20,
    "Dificil": 30,
    "Modo Prova": 40,
}

NIVEIS = [
    (0, "Iniciante Byte"),
    (100, "Aprendiz de Classes"),
    (250, "Cavaleiro do Encapsulamento"),
    (500, "Mestre do Polimorfismo"),
    (900, "Domador de Streams"),
    (1500, "Arquiteto Java"),
]


def get_db():
    conn = sqlite3.connect(DB_PATH)
    conn.row_factory = sqlite3.Row
    conn.execute("PRAGMA foreign_keys = ON;")
    return conn


def init_db():
    """Cria o banco a partir de schema.sql e importa lotes SQL ainda não aplicados."""
    conn = get_db()
    try:
        tabela_existe = conn.execute(
            "SELECT 1 FROM sqlite_master WHERE type='table' AND name='topicos'"
        ).fetchone()

        precisa_migrar = False
        progresso_backup = []
        if tabela_existe:
            cols = [r["name"] for r in conn.execute("PRAGMA table_info(questoes)").fetchall()]
            if "criterios_codigo" not in cols:
                precisa_migrar = True
                progresso_backup = [
                    (r["questao_id"], r["acertou"], r["data_tentativa"])
                    for r in conn.execute(
                        "SELECT questao_id, acertou, data_tentativa FROM progresso_usuario"
                    ).fetchall()
                ]

        if not tabela_existe or precisa_migrar:
            schema_file = os.path.join(SQL_DIR, "schema.sql")
            with open(schema_file, "r", encoding="utf-8") as f:
                conn.executescript(f.read())
            conn.execute("DROP TABLE IF EXISTS lotes_aplicados;")

        conn.execute(
            """
            CREATE TABLE IF NOT EXISTS lotes_aplicados (
                nome_arquivo TEXT PRIMARY KEY,
                aplicado_em TEXT NOT NULL DEFAULT (datetime('now', 'localtime'))
            );
            """
        )

        lotes = sorted(glob.glob(os.path.join(SQL_DIR, "lote*.sql")))
        for caminho in lotes:
            nome = os.path.basename(caminho)
            ja_aplicado = conn.execute(
                "SELECT 1 FROM lotes_aplicados WHERE nome_arquivo = ?", (nome,)
            ).fetchone()
            if not ja_aplicado:
                with open(caminho, "r", encoding="utf-8") as f:
                    conn.executescript(f.read())
                conn.execute(
                    "INSERT INTO lotes_aplicados (nome_arquivo) VALUES (?)", (nome,)
                )

        if progresso_backup:
            conn.executemany(
                "INSERT INTO progresso_usuario (questao_id, acertou, data_tentativa) VALUES (?, ?, ?)",
                progresso_backup,
            )

        conn.commit()
    finally:
        conn.close()


def calcular_nivel(xp):
    nivel_atual = NIVEIS[0][1]
    prox_xp = NIVEIS[1][0]
    for i, (min_xp, titulo) in enumerate(NIVEIS):
        if xp >= min_xp:
            nivel_atual = titulo
            prox_xp = NIVEIS[i + 1][0] if i + 1 < len(NIVEIS) else None
    return nivel_atual, prox_xp


def montar_estado(conn):
    # Estatísticas por tópico
    topicos_rows = conn.execute(
        """
        SELECT
            t.id,
            t.nome,
            t.descricao,
            COUNT(DISTINCT q.id) AS total_questoes,
            COUNT(DISTINCT CASE WHEN p.acertou = 1 THEN q.id END) AS questoes_dominadas,
            COUNT(p.id) AS total_tentativas,
            COALESCE(SUM(p.acertou), 0) AS total_acertos
        FROM topicos t
        LEFT JOIN questoes q ON q.topico_id = t.id
        LEFT JOIN progresso_usuario p ON p.questao_id = q.id
        GROUP BY t.id, t.nome, t.descricao
        ORDER BY t.id;
        """
    ).fetchall()

    topicos = []
    medalhas = []
    for r in topicos_rows:
        tentativas = r["total_tentativas"]
        acertos = r["total_acertos"]
        taxa = round((acertos / tentativas) * 100) if tentativas > 0 else 0
        dominadas = r["questoes_dominadas"]
        total_q = r["total_questoes"]

        medalha = None
        if total_q > 0 and dominadas >= total_q and taxa >= 80:
            medalha = "Ouro"
        elif dominadas >= 3 and taxa >= 75:
            medalha = "Prata"
        elif dominadas >= 2 and taxa >= 60:
            medalha = "Bronze"

        if medalha:
            medalhas.append(
                {
                    "topico_id": r["id"],
                    "topico_nome": r["nome"],
                    "nivel": medalha,
                }
            )

        topicos.append(
            {
                "id": r["id"],
                "nome": r["nome"],
                "descricao": r["descricao"],
                "total_questoes": total_q,
                "questoes_dominadas": dominadas,
                "total_tentativas": tentativas,
                "total_acertos": acertos,
                "percentual_acerto": taxa,
                "medalha": medalha,
            }
        )

    # XP, Streak e resumo geral
    historico = conn.execute(
        """
        SELECT p.acertou, q.dificuldade, q.eh_pegadinha, p.questao_id
        FROM progresso_usuario p
        JOIN questoes q ON q.id = p.questao_id
        ORDER BY p.id ASC;
        """
    ).fetchall()

    xp = 0
    streak = 0
    melhor_streak = 0
    total_tentativas = len(historico)
    total_acertos = 0
    questoes_acertadas_unicas = set()

    for h in historico:
        if h["acertou"] == 1:
            total_acertos += 1
            streak += 1
            if streak > melhor_streak:
                melhor_streak = streak
            # XP completo na primeira vez que acerta a questão; +5 XP de revisão depois
            if h["questao_id"] not in questoes_acertadas_unicas:
                ganho = XP_POR_DIFICULDADE.get(h["dificuldade"], 15)
                if h["eh_pegadinha"] == 1:
                    ganho += 5
                xp += ganho
                questoes_acertadas_unicas.add(h["questao_id"])
            else:
                xp += 5
        else:
            streak = 0

    nivel, proximo_xp = calcular_nivel(xp)
    taxa_geral = round((total_acertos / total_tentativas) * 100) if total_tentativas > 0 else 0

    total_banco = conn.execute("SELECT COUNT(*) FROM questoes").fetchone()[0]
    total_pegadinhas = conn.execute(
        "SELECT COUNT(*) FROM questoes WHERE eh_pegadinha = 1"
    ).fetchone()[0]
    total_abertas = conn.execute(
        "SELECT COUNT(*) FROM questoes WHERE tipo = 'Implemente o Metodo'"
    ).fetchone()[0]

    return {
        "topicos": topicos,
        "gamificacao": {
            "xp": xp,
            "nivel": nivel,
            "proximo_nivel_xp": proximo_xp,
            "streak": streak,
            "melhor_streak": melhor_streak,
            "total_tentativas": total_tentativas,
            "total_acertos": total_acertos,
            "taxa_geral": taxa_geral,
            "questoes_dominadas": len(questoes_acertadas_unicas),
            "total_questoes_banco": total_banco,
            "total_pegadinhas_banco": total_pegadinhas,
            "total_abertas_banco": total_abertas,
            "medalhas": medalhas,
        },
    }


class ArenaHandler(BaseHTTPRequestHandler):
    def _send_json(self, payload, status=200):
        body = json.dumps(payload, ensure_ascii=False).encode("utf-8")
        self.send_response(status)
        self.send_header("Content-Type", "application/json; charset=utf-8")
        self.send_header("Content-Length", str(len(body)))
        self.end_headers()
        self.wfile.write(body)

    def _read_json(self):
        length = int(self.headers.get("Content-Length", 0))
        if length == 0:
            return {}
        raw = self.rfile.read(length).decode("utf-8")
        return json.loads(raw)

    def do_GET(self):
        parsed = urlparse(self.path)
        path = parsed.path

        if path == "/api/estado":
            conn = get_db()
            try:
                self._send_json(montar_estado(conn))
            finally:
                conn.close()
            return

        if path == "/api/questoes":
            params = parse_qs(parsed.query)
            where = []
            args = []

            topico_id = params.get("topico_id", [""])[0]
            if topico_id and topico_id != "todos":
                where.append("q.topico_id = ?")
                args.append(int(topico_id))

            dificuldade = params.get("dificuldade", [""])[0]
            if dificuldade and dificuldade != "todas":
                where.append("q.dificuldade = ?")
                args.append(dificuldade)

            tipo = params.get("tipo", [""])[0]
            if tipo and tipo != "todos":
                where.append("q.tipo = ?")
                args.append(tipo)

            apenas_pegadinhas = params.get("apenas_pegadinhas", ["0"])[0]
            if apenas_pegadinhas == "1":
                where.append("q.eh_pegadinha = 1")

            apenas_pendentes = params.get("apenas_pendentes", ["0"])[0]
            if apenas_pendentes == "1":
                where.append(
                    "q.id NOT IN (SELECT DISTINCT questao_id FROM progresso_usuario WHERE acertou = 1)"
                )

            where_sql = ("WHERE " + " AND ".join(where)) if where else ""

            conn = get_db()
            try:
                rows = conn.execute(
                    f"""
                    SELECT
                        q.id,
                        q.topico_id,
                        t.nome AS topico_nome,
                        q.tipo,
                        q.dificuldade,
                        q.eh_pegadinha,
                        q.enunciado,
                        q.codigo_base,
                        q.diagrama_uml_ascii_ou_mermaid,
                        EXISTS (
                            SELECT 1 FROM progresso_usuario p
                            WHERE p.questao_id = q.id AND p.acertou = 1
                        ) AS ja_acertou
                    FROM questoes q
                    JOIN topicos t ON t.id = q.topico_id
                    {where_sql}
                    ORDER BY q.id ASC;
                    """,
                    args,
                ).fetchall()

                questoes = []
                for r in rows:
                    alts = conn.execute(
                        """
                        SELECT id, texto
                        FROM alternativas
                        WHERE questao_id = ?
                        ORDER BY id ASC;
                        """,
                        (r["id"],),
                    ).fetchall()
                    questoes.append(
                        {
                            "id": r["id"],
                            "topico_id": r["topico_id"],
                            "topico_nome": r["topico_nome"],
                            "tipo": r["tipo"],
                            "dificuldade": r["dificuldade"],
                            "eh_pegadinha": bool(r["eh_pegadinha"]),
                            "enunciado": r["enunciado"],
                            "codigo_base": r["codigo_base"],
                            "diagrama_uml": r["diagrama_uml_ascii_ou_mermaid"],
                            "ja_acertou": bool(r["ja_acertou"]),
                            "alternativas": [
                                {"id": a["id"], "texto": a["texto"]} for a in alts
                            ],
                        }
                    )
                self._send_json({"questoes": questoes, "total": len(questoes)})
            finally:
                conn.close()
            return

        # Servir arquivos estáticos permitidos da raiz
        if path == "/":
            path = "/index.html"

        rel_path = path.lstrip("/")
        permitidos = (
            rel_path in ("index.html", "styles.css", "app.js")
            or rel_path.startswith("assets/")
            or rel_path.startswith("data/")
        )
        safe_path = os.path.normpath(os.path.join(WEB_DIR, rel_path))
        if not permitidos or not safe_path.startswith(WEB_DIR) or not os.path.isfile(safe_path):
            self.send_error(404, "Arquivo nao encontrado")
            return

        mime, _ = mimetypes.guess_type(safe_path)
        with open(safe_path, "rb") as f:
            data = f.read()

        self.send_response(200)
        self.send_header("Content-Type", mime or "application/octet-stream")
        self.send_header("Content-Length", str(len(data)))
        self.end_headers()
        self.wfile.write(data)

    def do_POST(self):
        path = urlparse(self.path).path

        if path == "/api/responder":
            dados = self._read_json()
            questao_id = int(dados.get("questao_id", 0))

            conn = get_db()
            try:
                q = conn.execute(
                    "SELECT * FROM questoes WHERE id = ?", (questao_id,)
                ).fetchone()
                if not q:
                    self._send_json({"erro": "Questão inválida."}, 400)
                    return

                if q["tipo"] == "Implemente o Metodo":
                    codigo_usuario = str(dados.get("codigo_usuario", ""))
                    if not codigo_usuario.strip():
                        self._send_json({"erro": "Digite seu código Java antes de enviar."}, 400)
                        return

                    criterios = json.loads(q["criterios_codigo"] or "[]")
                    resultado_criterios = []
                    passou_todos = len(criterios) > 0
                    for c in criterios:
                        ok = bool(re.search(c["regex"], codigo_usuario))
                        if not ok:
                            passou_todos = False
                        resultado_criterios.append(
                            {
                                "label": c["label"],
                                "passou": ok,
                                "dica": c.get("dica", ""),
                            }
                        )

                    acertou = 1 if passou_todos else 0
                    conn.execute(
                        "INSERT INTO progresso_usuario (questao_id, acertou) VALUES (?, ?)",
                        (questao_id, acertou),
                    )
                    conn.commit()

                    estado = montar_estado(conn)
                    self._send_json(
                        {
                            "tipo": "Implemente o Metodo",
                            "acertou": bool(acertou),
                            "criterios_resultado": resultado_criterios,
                            "resposta_correta": q["resposta_correta"],
                            "explicacao_acerto": q["explicacao_acerto"],
                            "explicacao_erro_dica": q["explicacao_erro_dica"],
                            "estado": estado,
                        }
                    )
                    return

                alternativa_id = int(dados.get("alternativa_id", 0))
                alt = conn.execute(
                    "SELECT * FROM alternativas WHERE id = ? AND questao_id = ?",
                    (alternativa_id, questao_id),
                ).fetchone()
                if not alt:
                    self._send_json({"erro": "Alternativa inválida."}, 400)
                    return

                correta = conn.execute(
                    "SELECT id, texto FROM alternativas WHERE questao_id = ? AND eh_correta = 1",
                    (questao_id,),
                ).fetchone()

                acertou = 1 if alt["eh_correta"] == 1 else 0
                conn.execute(
                    "INSERT INTO progresso_usuario (questao_id, acertou) VALUES (?, ?)",
                    (questao_id, acertou),
                )
                conn.commit()

                estado = montar_estado(conn)
                self._send_json(
                    {
                        "tipo": q["tipo"],
                        "acertou": bool(acertou),
                        "alternativa_escolhida_id": alternativa_id,
                        "alternativa_correta_id": correta["id"] if correta else None,
                        "resposta_correta": q["resposta_correta"],
                        "explicacao_acerto": q["explicacao_acerto"],
                        "explicacao_erro_dica": q["explicacao_erro_dica"],
                        "motivo_erro_especifico": alt["motivo_erro_especifico"],
                        "estado": estado,
                    }
                )
            finally:
                conn.close()
            return

        if path == "/api/resetar":
            conn = get_db()
            try:
                conn.execute("DELETE FROM progresso_usuario;")
                conn.commit()
                self._send_json({"ok": True, "estado": montar_estado(conn)})
            finally:
                conn.close()
            return

        self.send_error(404, "Rota nao encontrada")

    def log_message(self, format, *args):
        # Log conciso no terminal
        print(f"[Duke POO Arena] {self.address_string()} - {format % args}")


if __name__ == "__main__":
    init_db()
    port = int(os.environ.get("PORT", 8080))
    server = ThreadingHTTPServer(("127.0.0.1", port), ArenaHandler)
    print(f"Duke POO Arena rodando em http://127.0.0.1:{port}")
    try:
        server.serve_forever()
    except KeyboardInterrupt:
        print("\nServidor encerrado.")
        server.server_close()
