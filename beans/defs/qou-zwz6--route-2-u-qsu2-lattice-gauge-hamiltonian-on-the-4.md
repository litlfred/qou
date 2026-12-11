---
# qou-zwz6
$schema: bean/1.0.0
title: 'Route 2: U_q(su2) lattice gauge Hamiltonian on the 4-valent Bring graph at real q (generalise Levin-Wen)'
status: completed
type: task
priority: normal
created_at: 2026-11-25T16:27:59Z
updated_at: 2026-11-28T15:48:15Z
parent: qou-qrrb
---

Statement: combinatorial quantisation (Alekseev-Grosse-Schomerus, Buffenoir-Roche) gives a Hamiltonian lattice gauge theory for U_q(su2) at generic q. Is it well defined on the Bring {5,4} graph at real q0, and what is its ground space? Source: levin2005 §4.2 pp. 6-8 (the hypotheses that fail: finite labels, trivalent). AGS and BR not ingested. Scope: infinite label set, so trace-class / normalisability must be shown, not assumed.
Process (owner 2026-11-25): (1) Lean the PAPER's statement faithfully, in its own setting, with its proof as the template; (2) round-trip check of statement and result (hypotheses, quantifiers, arity): equivalent / stronger / weaker / different; (3) the GENERAL real-q0 / QOU statement as a separate declaration, proving general -> paper where possible; (4) stages: conjectured -> attempted (keep the log) -> proved / refuted (a)/(b), with carriers and no sorry-laundering; (5) provenance in the .md and in -- Ref: keys. Done when: a sorry-free Lean declaration or an honest §3b conjecture carrier, plus a content block (.ts/.md/.lean, with .jsonld regenerated) that validates. Library PDFs go to qou-private.

2026-11-25 handover: created, not started. Stage: conjectured. Literature to ingest first is named in the body (PDFs go to qou-private).

- **2026-11-28 (merge-steward)**: Landed PR `#10048` (`claude/drain-8we6-7gfc-zwz6-proton-pin-20261128` @ `83dc8b7357c4`) onto `origin/main` at `e0f750bade22763287d295bb305f1bf9b526087f` (`MISSING: 0`). Marked `completed`.
