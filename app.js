const STORAGE_KEY = 'duke_poo_progresso_v1';
const XP_POR_DIFICULDADE = {
  Facil: 10,
  Medio: 20,
  Dificil: 30,
  'Modo Prova': 40,
};
const NIVEIS = [
  [0, 'Iniciante Byte'],
  [100, 'Aprendiz de Classes'],
  [250, 'Cavaleiro do Encapsulamento'],
  [500, 'Mestre do Polimorfismo'],
  [900, 'Domador de Streams'],
  [1500, 'Arquiteto Java'],
];

const state = {
  useApi: false,
  staticDb: null,
  topicos: [],
  gamificacao: null,
  questoes: [],
  indiceAtual: 0,
  alternativaSelecionadaId: null,
  respondida: false,
  modo: 'treino', // 'treino' | 'pegadinhas'
};

const els = {
  hudNivel: document.getElementById('hud-nivel'),
  hudXp: document.getElementById('hud-xp'),
  hudProxXp: document.getElementById('hud-prox-xp'),
  hudXpBar: document.getElementById('hud-xp-bar'),
  hudStreak: document.getElementById('hud-streak'),
  hudTaxa: document.getElementById('hud-taxa'),
  dukeCard: document.getElementById('duke-card'),
  dukeBadge: document.getElementById('duke-badge'),
  dukeSpeech: document.getElementById('duke-speech'),
  dukeDominadas: document.getElementById('duke-dominadas'),
  medalhasCount: document.getElementById('medalhas-count'),
  medalsList: document.getElementById('medals-list'),
  topicsProgress: document.getElementById('topics-progress'),
  tabTreino: document.getElementById('tab-treino'),
  tabPegadinhas: document.getElementById('tab-pegadinhas'),
  tabAbertas: document.getElementById('tab-abertas'),
  pegadinhasTotal: document.getElementById('pegadinhas-total'),
  abertasTotal: document.getElementById('abertas-total'),
  filtroTopico: document.getElementById('filtro-topico'),
  filtroDificuldade: document.getElementById('filtro-dificuldade'),
  filtroTipo: document.getElementById('filtro-tipo'),
  filtroPegadinhas: document.getElementById('filtro-pegadinhas'),
  filtroPendentes: document.getElementById('filtro-pendentes'),
  queueInfo: document.getElementById('queue-info'),
  questionEmpty: document.getElementById('question-empty'),
  questionBody: document.getElementById('question-body'),
  qTopico: document.getElementById('q-topico'),
  qDificuldade: document.getElementById('q-dificuldade'),
  qTipo: document.getElementById('q-tipo'),
  qPegadinha: document.getElementById('q-pegadinha'),
  qJaAcertou: document.getElementById('q-ja-acertou'),
  qNumero: document.getElementById('q-numero'),
  qEnunciado: document.getElementById('q-enunciado'),
  qUmlContainer: document.getElementById('q-uml-container'),
  qUmlRender: document.getElementById('q-uml-render'),
  qUmlRels: document.getElementById('q-uml-rels'),
  qCodeContainer: document.getElementById('q-code-container'),
  qCodigo: document.getElementById('q-codigo'),
  qEditorContainer: document.getElementById('q-editor-container'),
  qEditor: document.getElementById('q-editor'),
  btnResetCodigo: document.getElementById('btn-reset-codigo'),
  qAlternativas: document.getElementById('q-alternativas'),
  btnAnterior: document.getElementById('btn-anterior'),
  btnResponder: document.getElementById('btn-responder'),
  btnProxima: document.getElementById('btn-proxima'),
  feedbackBox: document.getElementById('feedback-box'),
  feedbackTitle: document.getElementById('feedback-title'),
  feedbackSpecific: document.getElementById('feedback-specific'),
  feedbackBody: document.getElementById('feedback-body'),
  btnResetar: document.getElementById('btn-resetar'),
};

function setDukeMood(mood, badge, speech) {
  els.dukeCard.classList.remove('mood-neutral', 'mood-happy', 'mood-motivate', 'mood-pegadinha');
  els.dukeCard.classList.add(`mood-${mood}`);
  els.dukeBadge.textContent = badge;
  els.dukeSpeech.textContent = speech;
}

function renderEstado(estado) {
  state.topicos = estado.topicos;
  state.gamificacao = estado.gamificacao;
  const g = estado.gamificacao;

  els.hudNivel.textContent = g.nivel;
  els.hudXp.textContent = g.xp;
  if (g.proximo_nivel_xp) {
    els.hudProxXp.textContent = `/ ${g.proximo_nivel_xp}`;
    const pct = Math.min(100, Math.round((g.xp / g.proximo_nivel_xp) * 100));
    els.hudXpBar.style.width = `${pct}%`;
  } else {
    els.hudProxXp.textContent = 'MÁX';
    els.hudXpBar.style.width = '100%';
  }

  els.hudStreak.textContent = `${g.streak} 🔥`;
  els.hudTaxa.textContent = `${g.taxa_geral}%`;
  els.dukeDominadas.textContent = `${g.questoes_dominadas} / ${g.total_questoes_banco} dominadas`;
  els.pegadinhasTotal.textContent = g.total_pegadinhas_banco;
  els.abertasTotal.textContent = g.total_abertas_banco || 0;

  // Preencher select de tópicos mantendo seleção atual
  const selAtual = els.filtroTopico.value;
  els.filtroTopico.innerHTML = '<option value="todos">Todos os tópicos</option>';
  estado.topicos.forEach((t) => {
    const opt = document.createElement('option');
    opt.value = String(t.id);
    opt.textContent = `${t.id}. ${t.nome} (${t.total_questoes})`;
    els.filtroTopico.appendChild(opt);
  });
  if (selAtual) {
    els.filtroTopico.value = selAtual;
  }

  // Medalhas
  els.medalhasCount.textContent = g.medalhas.length;
  if (g.medalhas.length === 0) {
    els.medalsList.innerHTML = '<p class="muted-text">Acerte questões nos tópicos para desbloquear medalhas de Bronze, Prata e Ouro.</p>';
  } else {
    els.medalsList.innerHTML = '';
    g.medalhas.forEach((m) => {
      const div = document.createElement('div');
      div.className = 'medal-item';
      div.innerHTML = `
        <span>${escapeHtml(m.topico_nome)}</span>
        <span class="medal-tier medal-${m.nivel}">${m.nivel}</span>
      `;
      els.medalsList.appendChild(div);
    });
  }

  // Progresso por Tópico
  els.topicsProgress.innerHTML = '';
  estado.topicos.forEach((t) => {
    const pctDom = t.total_questoes > 0 ? Math.round((t.questoes_dominadas / t.total_questoes) * 100) : 0;
    const row = document.createElement('div');
    row.className = 'topic-row';
    row.title = t.descricao;
    row.innerHTML = `
      <div class="topic-row-top">
        <span>${t.id}. ${escapeHtml(t.nome.split('(')[0].trim())}</span>
        <span>${t.percentual_acerto}%</span>
      </div>
      <div class="topic-bar"><div class="topic-bar-fill" style="width:${pctDom}%"></div></div>
      <div class="topic-sub">
        <span>${t.questoes_dominadas}/${t.total_questoes} dominadas</span>
        <span>${t.total_tentativas} resp.</span>
      </div>
    `;
    row.addEventListener('click', () => {
      els.filtroTopico.value = String(t.id);
      carregarQuestoes();
    });
    els.topicsProgress.appendChild(row);
  });
}

function renderUmlDiagram(umlText) {
  els.qUmlRender.innerHTML = '';
  els.qUmlRels.innerHTML = '';

  const lines = umlText.split(/\r?\n/).map((l) => l.trim()).filter(Boolean);
  const classes = [];
  const rels = [];
  let currentClass = null;

  for (const line of lines) {
    if (line === 'classDiagram') continue;

    const classStart = line.match(/^class\s+([A-Za-z0-9_]+)\s*\{$/);
    if (classStart) {
      currentClass = { name: classStart[1], stereotype: '', attrs: [], methods: [] };
      classes.push(currentClass);
      continue;
    }

    if (line === '}' && currentClass) {
      currentClass = null;
      continue;
    }

    if (currentClass) {
      if (line.startsWith('<<') && line.endsWith('>>')) {
        currentClass.stereotype = line;
      } else if (line.includes('(')) {
        currentClass.methods.push(line);
      } else {
        currentClass.attrs.push(line);
      }
    } else {
      rels.push(line);
    }
  }

  classes.forEach((cls) => {
    const box = document.createElement('div');
    box.className = 'uml-class-box';

    const header = document.createElement('div');
    header.className = 'uml-class-header';
    if (cls.stereotype) {
      const st = document.createElement('span');
      st.className = 'uml-stereotype';
      st.textContent = cls.stereotype;
      header.appendChild(st);
    }
    header.appendChild(document.createTextNode(cls.name));
    box.appendChild(header);

    const attrSec = document.createElement('div');
    attrSec.className = 'uml-section';
    attrSec.innerHTML = cls.attrs.length
      ? cls.attrs.map((a) => `<div class="uml-member">${escapeHtml(a)}</div>`).join('')
      : '<div class="uml-member muted-text">(sem atributos)</div>';
    box.appendChild(attrSec);

    const methSec = document.createElement('div');
    methSec.className = 'uml-section';
    methSec.innerHTML = cls.methods.length
      ? cls.methods.map((m) => `<div class="uml-member">${escapeHtml(m)}</div>`).join('')
      : '<div class="uml-member muted-text">(sem métodos)</div>';
    box.appendChild(methSec);

    els.qUmlRender.appendChild(box);
  });

  rels.forEach((rel) => {
    const chip = document.createElement('span');
    chip.className = 'uml-rel-chip';
    let label = rel;
    if (rel.includes('<|--')) label = `${rel}  (Herança / extends)`;
    else if (rel.includes('<|..')) label = `${rel}  (Implementa interface)`;
    else if (rel.includes('-->')) label = `${rel}  (Associação)`;
    chip.textContent = label;
    els.qUmlRels.appendChild(chip);
  });
}

function renderQuestaoAtual() {
  els.feedbackBox.classList.add('hidden');
  els.feedbackSpecific.classList.add('hidden');
  state.alternativaSelecionadaId = null;
  state.respondida = false;
  els.btnResponder.disabled = true;

  if (state.questoes.length === 0) {
    els.questionEmpty.classList.remove('hidden');
    els.questionBody.classList.add('hidden');
    return;
  }

  els.questionEmpty.classList.add('hidden');
  els.questionBody.classList.remove('hidden');

  const q = state.questoes[state.indiceAtual];
  els.qTopico.textContent = q.topico_nome;
  els.qDificuldade.textContent = q.dificuldade;
  els.qTipo.textContent = q.tipo;
  els.qNumero.textContent = `Questão ${state.indiceAtual + 1} de ${state.questoes.length} (#${q.id})`;
  els.qEnunciado.textContent = q.enunciado;

  els.qPegadinha.classList.toggle('hidden', !q.eh_pegadinha);
  els.qJaAcertou.classList.toggle('hidden', !q.ja_acertou);

  if (q.eh_pegadinha || state.modo === 'pegadinhas') {
    setDukeMood(
      'pegadinha',
      'Alerta de Pegadinha!',
      'Atenção redobrada! Esse código parece certo, mas esconde uma armadilha clássica de prova.'
    );
  } else {
    setDukeMood(
      'neutral',
      'Modo Treino',
      'Leia o enunciado e o código com calma antes de marcar sua resposta!'
    );
  }

  if (q.diagrama_uml) {
    els.qUmlContainer.classList.remove('hidden');
    renderUmlDiagram(q.diagrama_uml);
  } else {
    els.qUmlContainer.classList.add('hidden');
  }

  if (q.tipo === 'Implemente o Metodo') {
    els.qCodeContainer.classList.add('hidden');
    els.qAlternativas.classList.add('hidden');
    els.qEditorContainer.classList.remove('hidden');
    els.qEditor.value = q.codigo_base || '';
    els.qEditor.disabled = false;
    els.btnResponder.textContent = 'Avaliar Meu Código';
    els.btnResponder.disabled = els.qEditor.value.trim().length === 0;
    setDukeMood(
      'neutral',
      'Mão na massa (Código)',
      'Escreva o método em Java diretamente no editor abaixo respeitando assinatura, modificadores e lógica!'
    );
  } else {
    els.qEditorContainer.classList.add('hidden');
    els.qAlternativas.classList.remove('hidden');
    els.btnResponder.textContent = 'Verificar Resposta';

    if (q.codigo_base) {
      els.qCodeContainer.classList.remove('hidden');
      els.qCodigo.textContent = q.codigo_base;
    } else {
      els.qCodeContainer.classList.add('hidden');
    }

    const letras = ['A', 'B', 'C', 'D', 'E'];
    els.qAlternativas.innerHTML = '';
    q.alternativas.forEach((alt, idx) => {
      const btn = document.createElement('button');
      btn.type = 'button';
      btn.className = 'alt-option';
      btn.dataset.altId = String(alt.id);
      btn.innerHTML = `
        <span class="alt-letter">${letras[idx] || idx + 1}</span>
        <span class="alt-text">${escapeHtml(alt.texto)}</span>
      `;
      btn.addEventListener('click', () => {
        if (state.respondida) return;
        state.alternativaSelecionadaId = alt.id;
        document.querySelectorAll('.alt-option').forEach((b) => b.classList.remove('selected'));
        btn.classList.add('selected');
        els.btnResponder.disabled = false;
      });
      els.qAlternativas.appendChild(btn);
    });
  }

  els.btnAnterior.disabled = state.indiceAtual === 0;
  els.btnProxima.disabled = state.indiceAtual >= state.questoes.length - 1;
}

function lerProgressoLocal() {
  try {
    const raw = localStorage.getItem(STORAGE_KEY);
    return raw ? JSON.parse(raw) : [];
  } catch {
    return [];
  }
}

function salvarProgressoLocal(lista) {
  localStorage.setItem(STORAGE_KEY, JSON.stringify(lista));
}

function calcularNivelLocal(xp) {
  let nivelAtual = NIVEIS[0][1];
  let proxXp = NIVEIS[1][0];
  for (let i = 0; i < NIVEIS.length; i++) {
    if (xp >= NIVEIS[i][0]) {
      nivelAtual = NIVEIS[i][1];
      proxXp = i + 1 < NIVEIS.length ? NIVEIS[i + 1][0] : null;
    }
  }
  return [nivelAtual, proxXp];
}

function montarEstadoLocal() {
  const { topicos, questoes } = state.staticDb;
  const progresso = lerProgressoLocal();
  const qMap = new Map(questoes.map((q) => [q.id, q]));

  const dominadasPorQuestao = new Set();
  const tentativasPorTopico = new Map();
  const acertosPorTopico = new Map();
  const dominadasPorTopico = new Map();

  let xp = 0;
  let streak = 0;
  let melhorStreak = 0;
  let totalAcertos = 0;

  progresso.forEach((p) => {
    const q = qMap.get(p.questao_id);
    if (!q) return;
    tentativasPorTopico.set(q.topico_id, (tentativasPorTopico.get(q.topico_id) || 0) + 1);

    if (p.acertou === 1) {
      totalAcertos += 1;
      streak += 1;
      if (streak > melhorStreak) melhorStreak = streak;
      acertosPorTopico.set(q.topico_id, (acertosPorTopico.get(q.topico_id) || 0) + 1);

      if (!dominadasPorQuestao.has(q.id)) {
        let ganho = XP_POR_DIFICULDADE[q.dificuldade] || 15;
        if (q.eh_pegadinha) ganho += 5;
        xp += ganho;
        dominadasPorQuestao.add(q.id);
        dominadasPorTopico.set(q.topico_id, (dominadasPorTopico.get(q.topico_id) || 0) + 1);
      } else {
        xp += 5;
      }
    } else {
      streak = 0;
    }
  });

  const medalhas = [];
  const topicosResumo = topicos.map((t) => {
    const totalQ = questoes.filter((q) => q.topico_id === t.id).length;
    const tentativas = tentativasPorTopico.get(t.id) || 0;
    const acertos = acertosPorTopico.get(t.id) || 0;
    const dominadas = dominadasPorTopico.get(t.id) || 0;
    const taxa = tentativas > 0 ? Math.round((acertos / tentativas) * 100) : 0;

    let medalha = null;
    if (totalQ > 0 && dominadas >= totalQ && taxa >= 80) medalha = 'Ouro';
    else if (dominadas >= 3 && taxa >= 75) medalha = 'Prata';
    else if (dominadas >= 2 && taxa >= 60) medalha = 'Bronze';

    if (medalha) {
      medalhas.push({ topico_id: t.id, topico_nome: t.nome, nivel: medalha });
    }

    return {
      id: t.id,
      nome: t.nome,
      descricao: t.descricao,
      total_questoes: totalQ,
      questoes_dominadas: dominadas,
      total_tentativas: tentativas,
      total_acertos: acertos,
      percentual_acerto: taxa,
      medalha,
    };
  });

  const [nivel, proximo_nivel_xp] = calcularNivelLocal(xp);
  const totalTentativas = progresso.length;
  const taxaGeral = totalTentativas > 0 ? Math.round((totalAcertos / totalTentativas) * 100) : 0;
  const totalPegadinhas = questoes.filter((q) => q.eh_pegadinha).length;
  const totalAbertas = questoes.filter((q) => q.tipo === 'Implemente o Metodo').length;

  return {
    topicos: topicosResumo,
    gamificacao: {
      xp,
      nivel,
      proximo_nivel_xp,
      streak,
      melhor_streak: melhorStreak,
      total_tentativas: totalTentativas,
      total_acertos: totalAcertos,
      taxa_geral: taxaGeral,
      questoes_dominadas: dominadasPorQuestao.size,
      total_questoes_banco: questoes.length,
      total_pegadinhas_banco: totalPegadinhas,
      total_abertas_banco: totalAbertas,
      medalhas,
    },
  };
}

async function inicializarFonteDeDados() {
  try {
    const res = await fetch('./api/estado');
    const ctype = res.headers.get('content-type') || '';
    if (res.ok && ctype.includes('application/json')) {
      state.useApi = true;
      const data = await res.json();
      renderEstado(data);
      return;
    }
  } catch {
    // Segue para modo estático (GitHub Pages)
  }

  state.useApi = false;
  const resStatic = await fetch('./data/questoes.json');
  state.staticDb = await resStatic.json();
  renderEstado(montarEstadoLocal());
}

async function carregarQuestoes() {
  if (state.useApi) {
    const params = new URLSearchParams();
    params.set('topico_id', els.filtroTopico.value);
    params.set('dificuldade', els.filtroDificuldade.value);
    params.set('tipo', els.filtroTipo.value);
    params.set('apenas_pegadinhas', els.filtroPegadinhas.checked ? '1' : '0');
    params.set('apenas_pendentes', els.filtroPendentes.checked ? '1' : '0');

    const res = await fetch(`./api/questoes?${params.toString()}`);
    const data = await res.json();
    state.questoes = data.questoes;
    state.indiceAtual = 0;
    els.queueInfo.textContent = `${data.total} questão(ões) encontrada(s)`;
    renderQuestaoAtual();
    return;
  }

  const topicoVal = els.filtroTopico.value;
  const difVal = els.filtroDificuldade.value;
  const tipoVal = els.filtroTipo.value;
  const soPeg = els.filtroPegadinhas.checked;
  const soPend = els.filtroPendentes.checked;

  const progresso = lerProgressoLocal();
  const acertadas = new Set(progresso.filter((p) => p.acertou === 1).map((p) => p.questao_id));
  const topicoNomeMap = new Map(state.staticDb.topicos.map((t) => [t.id, t.nome]));

  const filtradas = state.staticDb.questoes
    .filter((q) => (topicoVal === 'todos' ? true : q.topico_id === Number(topicoVal)))
    .filter((q) => (difVal === 'todas' ? true : q.dificuldade === difVal))
    .filter((q) => (tipoVal === 'todos' ? true : q.tipo === tipoVal))
    .filter((q) => (soPeg ? q.eh_pegadinha : true))
    .filter((q) => (soPend ? !acertadas.has(q.id) : true))
    .map((q) => ({
      ...q,
      topico_nome: topicoNomeMap.get(q.topico_id) || 'Tópico',
      ja_acertou: acertadas.has(q.id),
    }));

  state.questoes = filtradas;
  state.indiceAtual = 0;
  els.queueInfo.textContent = `${filtradas.length} questão(ões) encontrada(s)`;
  renderQuestaoAtual();
}

async function enviarResposta() {
  if (state.respondida) return;
  const q = state.questoes[state.indiceAtual];
  const ehAberta = q.tipo === 'Implemente o Metodo';

  if (ehAberta) {
    if (!els.qEditor.value.trim()) return;
  } else {
    if (!state.alternativaSelecionadaId) return;
  }

  let data;
  if (state.useApi) {
    const payload = ehAberta
      ? { questao_id: q.id, codigo_usuario: els.qEditor.value }
      : { questao_id: q.id, alternativa_id: state.alternativaSelecionadaId };

    const res = await fetch('./api/responder', {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify(payload),
    });
    data = await res.json();
  } else if (ehAberta) {
    const codigoUsuario = els.qEditor.value;
    const criterios = q.criterios_codigo || [];
    let passouTodos = criterios.length > 0;
    const criteriosResultado = criterios.map((c) => {
      const ok = new RegExp(c.regex).test(codigoUsuario);
      if (!ok) passouTodos = false;
      return { label: c.label, passou: ok, dica: c.dica || '' };
    });

    const progresso = lerProgressoLocal();
    progresso.push({
      questao_id: q.id,
      acertou: passouTodos ? 1 : 0,
      data_tentativa: new Date().toISOString(),
    });
    salvarProgressoLocal(progresso);

    data = {
      tipo: 'Implemente o Metodo',
      acertou: passouTodos,
      criterios_resultado: criteriosResultado,
      resposta_correta: q.resposta_correta,
      explicacao_acerto: q.explicacao_acerto,
      explicacao_erro_dica: q.explicacao_erro_dica,
      estado: montarEstadoLocal(),
    };
  } else {
    const escolhida = q.alternativas.find((a) => a.id === state.alternativaSelecionadaId);
    const correta = q.alternativas.find((a) => a.eh_correta);
    const acertou = Boolean(escolhida && escolhida.eh_correta);

    const progresso = lerProgressoLocal();
    progresso.push({
      questao_id: q.id,
      acertou: acertou ? 1 : 0,
      data_tentativa: new Date().toISOString(),
    });
    salvarProgressoLocal(progresso);

    data = {
      tipo: q.tipo,
      acertou,
      alternativa_escolhida_id: state.alternativaSelecionadaId,
      alternativa_correta_id: correta ? correta.id : null,
      resposta_correta: q.resposta_correta,
      explicacao_acerto: q.explicacao_acerto,
      explicacao_erro_dica: q.explicacao_erro_dica,
      motivo_erro_especifico: escolhida ? escolhida.motivo_erro_especifico : null,
      estado: montarEstadoLocal(),
    };
  }

  state.respondida = true;
  els.btnResponder.disabled = true;

  if (ehAberta) {
    els.qEditor.disabled = true;
    els.feedbackBox.classList.remove('hidden', 'ok', 'erro');
    els.feedbackSpecific.classList.add('hidden');

    const checklistHtml = (data.criterios_resultado || [])
      .map(
        (c) => `
        <div class="criterio-item ${c.passou ? 'pass' : 'fail'}">
          <strong>${c.passou ? '✅' : '❌'} ${escapeHtml(c.label)}</strong>
          ${!c.passou && c.dica ? `<div class="criterio-dica">Dica: ${escapeHtml(c.dica)}</div>` : ''}
        </div>
      `
      )
      .join('');

    const solucaoHtml = `
      <div class="ref-solution-wrap">
        <div class="section-caption">Solução Oficial de Referência (Gabarito de Prova)</div>
        <pre class="java-code"><code>${escapeHtml(data.resposta_correta)}</code></pre>
      </div>
    `;

    if (data.acertou) {
      q.ja_acertou = true;
      els.qJaAcertou.classList.remove('hidden');
      els.feedbackBox.classList.add('ok');
      els.feedbackTitle.textContent = 'Código Aprovado! Todos os critérios da prova foram atendidos.';
      els.feedbackBody.innerHTML = `
        <p>${escapeHtml(data.explicacao_acerto)}</p>
        <div class="checklist-criterios">${checklistHtml}</div>
        ${solucaoHtml}
      `;
      setDukeMood(
        'happy',
        'Código Show!',
        'Mandou muito bem na implementação! Compare também seu estilo com a solução oficial abaixo.'
      );
    } else {
      els.feedbackBox.classList.add('erro');
      els.feedbackTitle.textContent = 'Faltaram alguns critérios — Veja a correção linha por linha:';
      els.feedbackBody.innerHTML = `
        <div class="checklist-criterios">${checklistHtml}</div>
        <p><strong>Como pensar na prova:</strong> ${escapeHtml(data.explicacao_erro_dica)}</p>
        ${solucaoHtml}
        <button type="button" class="btn-secondary" id="btn-refazer-codigo" style="margin-top:10px;">Editar e Tentar Novamente</button>
      `;
      document.getElementById('btn-refazer-codigo').addEventListener('click', () => {
        state.respondida = false;
        els.qEditor.disabled = false;
        els.btnResponder.disabled = false;
        els.feedbackBox.classList.add('hidden');
      });
      setDukeMood(
        'motivate',
        'Ajuste e tente de novo!',
        'Veja os itens com ❌ no checklist acima. Você pode clicar em "Editar e Tentar Novamente" para corrigir!'
      );
    }

    renderEstado(data.estado);
    return;
  }

  document.querySelectorAll('.alt-option').forEach((btn) => {
    const id = Number(btn.dataset.altId);
    btn.disabled = true;
    if (id === data.alternativa_correta_id) {
      btn.classList.add('correct');
    } else if (id === data.alternativa_escolhida_id && !data.acertou) {
      btn.classList.add('wrong');
    }
  });

  els.feedbackBox.classList.remove('hidden', 'ok', 'erro');
  if (data.acertou) {
    q.ja_acertou = true;
    els.qJaAcertou.classList.remove('hidden');
    els.feedbackBox.classList.add('ok');
    els.feedbackTitle.textContent = 'Resposta Correta! Excelente domínio de POO.';
    els.feedbackBody.textContent = data.explicacao_acerto;
    setDukeMood(
      'happy',
      'Mandou bem!',
      'Isso aí! Você aplicou o conceito certo e ganhou XP. Vamos para a próxima!'
    );
  } else {
    els.feedbackBox.classList.add('erro');
    els.feedbackTitle.textContent = 'Resposta Incorreta — Veja onde foi a falha:';
    if (data.motivo_erro_especifico) {
      els.feedbackSpecific.classList.remove('hidden');
      els.feedbackSpecific.textContent = `Por que sua escolha está errada: ${data.motivo_erro_especifico}`;
    }
    els.feedbackBody.innerHTML = `
      <strong>Como pensar para acertar na prova:</strong> ${escapeHtml(data.explicacao_erro_dica)}<br><br>
      <strong>Resposta esperada:</strong> ${escapeHtml(data.resposta_correta)}
    `;
    setDukeMood(
      'motivate',
      'Não desanime!',
      'Errar agora no treino garante o acerto na prova. Leia a explicação detalhada abaixo!'
    );
  }

  renderEstado(data.estado);
}

function trocarModo(modo) {
  state.modo = modo;
  els.tabTreino.classList.toggle('active', modo === 'treino');
  els.tabPegadinhas.classList.toggle('active', modo === 'pegadinhas');
  els.tabAbertas.classList.toggle('active', modo === 'abertas');

  if (modo === 'pegadinhas') {
    els.filtroPegadinhas.checked = true;
    els.filtroPegadinhas.disabled = true;
    els.filtroTipo.disabled = false;
    if (els.filtroTipo.value === 'Implemente o Metodo') els.filtroTipo.value = 'todos';
  } else if (modo === 'abertas') {
    els.filtroPegadinhas.checked = false;
    els.filtroPegadinhas.disabled = false;
    els.filtroTipo.value = 'Implemente o Metodo';
    els.filtroTipo.disabled = true;
  } else {
    els.filtroPegadinhas.disabled = false;
    els.filtroPegadinhas.checked = false;
    els.filtroTipo.disabled = false;
    if (els.filtroTipo.value === 'Implemente o Metodo') els.filtroTipo.value = 'todos';
  }
  carregarQuestoes();
}

function escapeHtml(str) {
  return String(str)
    .replace(/&/g, '&amp;')
    .replace(/</g, '&lt;')
    .replace(/>/g, '&gt;')
    .replace(/"/g, '&quot;');
}

// Eventos
els.tabTreino.addEventListener('click', () => trocarModo('treino'));
els.tabPegadinhas.addEventListener('click', () => trocarModo('pegadinhas'));
els.tabAbertas.addEventListener('click', () => trocarModo('abertas'));

els.qEditor.addEventListener('input', () => {
  if (!state.respondida) {
    els.btnResponder.disabled = els.qEditor.value.trim().length === 0;
  }
});

els.qEditor.addEventListener('keydown', (e) => {
  if (e.key === 'Tab') {
    e.preventDefault();
    const start = els.qEditor.selectionStart;
    const end = els.qEditor.selectionEnd;
    els.qEditor.value = els.qEditor.value.substring(0, start) + '    ' + els.qEditor.value.substring(end);
    els.qEditor.selectionStart = els.qEditor.selectionEnd = start + 4;
  }
});

els.btnResetCodigo.addEventListener('click', () => {
  const q = state.questoes[state.indiceAtual];
  if (!q) return;
  els.qEditor.value = q.codigo_base || '';
  els.qEditor.disabled = false;
  state.respondida = false;
  els.feedbackBox.classList.add('hidden');
  els.btnResponder.disabled = els.qEditor.value.trim().length === 0;
});

[els.filtroTopico, els.filtroDificuldade, els.filtroTipo, els.filtroPegadinhas, els.filtroPendentes].forEach((el) => {
  el.addEventListener('change', carregarQuestoes);
});

els.btnResponder.addEventListener('click', enviarResposta);
els.btnAnterior.addEventListener('click', () => {
  if (state.indiceAtual > 0) {
    state.indiceAtual -= 1;
    renderQuestaoAtual();
  }
});
els.btnProxima.addEventListener('click', () => {
  if (state.indiceAtual < state.questoes.length - 1) {
    state.indiceAtual += 1;
    renderQuestaoAtual();
  }
});

els.btnResetar.addEventListener('click', async () => {
  if (!confirm('Deseja zerar todo o seu histórico de XP, streak e acertos?')) return;
  if (state.useApi) {
    const res = await fetch('./api/resetar', { method: 'POST' });
    const data = await res.json();
    renderEstado(data.estado);
  } else {
    localStorage.removeItem(STORAGE_KEY);
    renderEstado(montarEstadoLocal());
  }
  carregarQuestoes();
});

// Inicialização
(async () => {
  await inicializarFonteDeDados();
  await carregarQuestoes();
})();
