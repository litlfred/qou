---
# qou-xg15
$schema: bean/1.0.0
title: 'Route 1: q-6j state sums at real q and hyperbolic volume (generalise Turaev-Virelizier)'
status: in-progress
type: task
priority: normal
created_at: 2026-11-25T16:27:59Z
updated_at: 2026-12-31T22:35:00Z
parent: qou-qrrb
targets:
    - 'rem:tv-rt-string-net-root-of-unity-only'
---

Statement: at real q > 1 the asymptotics of q-6j symbols relate to hyperbolic tetrahedron volumes (Taylor-Woodward; Costantino, 6j symbols, hyperbolic structures and the volume conjecture). Test whether a q-6j state sum at q0 DERIVES a volume the corpus assigns (e.g. Vol(4_1) = 2 Cl2(pi/3)). Do not match. Source: turaev-virelizier2010 appendix on 6j-symbols, pp. 69-70 (pre-fusion layer); Costantino and Taylor-Woodward NOT yet ingested. Derived vs cited: the pre-fusion pentagon identity is cited; any volume link must be derived. Scope: TV itself needs fusion (rem:tv-rt-string-net-root-of-unity-only). Corpus-grep the volume-conjecture material first (library 0803219 etc.).
Process (owner 2026-11-25): (1) Lean the PAPER's statement faithfully, in its own setting, with its proof as the template; (2) round-trip check of statement and result (hypotheses, quantifiers, arity): equivalent / stronger / weaker / different; (3) the GENERAL real-q0 / QOU statement as a separate declaration, proving general -> paper where possible; (4) stages: conjectured -> attempted (keep the log) -> proved / refuted (a)/(b), with carriers and no sorry-laundering; (5) provenance in the .md and in -- Ref: keys. Done when: a sorry-free Lean declaration or an honest §3b conjecture carrier, plus a content block (.ts/.md/.lean, with .jsonld regenerated) that validates. Library PDFs go to qou-private.

2026-11-25 handover: created, not started. Stage: conjectured. Literature to ingest first is named in the body (PDFs go to qou-private).

2026-12-31 22:35Z: CLAIMED by the 6j / q-Askey lane, https://claude.ai/code/session_01EucfRpt9tZKHoAX6iuAxzo (swarm item qou-sw31). First step: corpus grep and literature check (Taylor-Woodward is now ingested as arxiv-math-0305113v3; Costantino to check), before any Lean.
