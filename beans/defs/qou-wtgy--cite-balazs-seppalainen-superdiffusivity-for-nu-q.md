---
# qou-wtgy
$schema: bean/1.0.0
title: Cite Balazs-Seppalainen superdiffusivity for nu_q bare-only (Markov lens R2)
status: completed
type: task
priority: normal
created_at: 2026-12-04T08:55:32Z
updated_at: 2026-12-22T16:46:04Z
parent: qou-1qhv
---

Survey /mnt/project-files/markov-integrability-lens/survey.md §R2. Balazs, Seppalainen, Ann. Math. 171 (2010) 1237, arXiv:math/0608400: 1-D ASEP at fixed asymmetry has current variance t^{2/3}; Green-Kubo viscosity diverges. So finite nu_q at q0 is bare, not transport (1-D lattice only). Add reference entry, ingest, check no block calls nu_q a chain transport coefficient. Owner sign-off for any content edit. Tier: Derived-tool (cited).

2026-12-04 (PR #11253 audit): grep shows no block calls ν_q a transport coefficient of the chain; ν_q = ħ_q/2 is microscopic. Corpus consistent with Balázs–Seppäläinen; no content change proposed.

## 2026-12-19 — reference and light ingest (PR #15989)

`balazs-seppalainen2010` added (Ann. Math. 171 (2010) 1237-1265, arXiv math/0608400v3); `library/arxiv-math-0608400v3/` recorded by reference (assumed 1991-2003 licence, paraphrased index of Thm 2.2, Cor. 2.3-2.4, Prop. 2.1). PDF on qou-private branch claude/dilog-salvage-pdfs-2026-12-19. No content edit (PR #11253 audit). Complete when #15989 merges.

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

## 2026-12-22 claimed
Thread "Clear stalled milestone items, part 1" (https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE), round-5 lane R5-F6a. Re-measuring on main.

## 2026-12-22 closed: re-checked on main 63191e01e9
PR #15989 is merged; the bib entry and library/arxiv-math-0608400v3/ are on main.
(thread "Clear stalled milestone items, part 1", session https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE)
