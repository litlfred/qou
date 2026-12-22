---
# qou-aiyd
$schema: bean/1.0.0
title: 'Remark interpreting [bufetov2020] at rem:hecke-markov-interpretation'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-08T23:34:22Z
updated_at: 2026-12-22T10:31:06Z
parent: qou-aqfj
---

Record the q-convention check: which of the paper's two q-ranges (convergence of sum q^{-l(w)} vs the later q in [0,1)) applies to Prop 2.3, and whether the substrate q_0 > 1 sits inside it, before the Mallows-measure statement is relied on at q_0.

**From the source**
- Prop. 2.3 (Sec. 2.3) — The Mallows measure is a reversible stationary measure of any random walk on a Hecke algebra of a Coxeter group.
  Use here: Sources the 'targets the Mallows measure' assertion in the probability picture of rem:hecke-markov-interpretation.

Source: `bufetov2020` (bib key; PDF not committed to this repo)
Relevance: **core** — agent assessment, not yet adjudicated.

Raised by `local/paper-relevance-triage`; the ledger row is in `content/bib-qa-verifications.json`.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.


2026-12-15: not fixed in PR #14528; needs the source PDF to verify (arxiv blocked from agent proxy). Left todo.

## 2026-12-22T10:31Z thread "Drain the exposition backlog lane"

Checked against arXiv 2003.02730v1. The paper has two ranges: Section 2.3 needs Σ q^{-l(w)} to converge, which holds for every finite W or for q > 1; [0,1) is assumed only from the sampling part of Section 2.3 on. Prop. 2.3 falls under the first, so on S_n it holds for every q > 0.

Convention: (2.1) reads T_s T_w = (1-q)T_w + qT_{sw} when the length drops, so inversions appear at rate 1 and disappear at rate q_paper, and M(w) ∝ q_paper^{-l(w)}. The remark has rates 1 and q^{-2}, so q_paper = q^{-2} and M(w) ∝ (q²)^{inv(w)}, which is exactly what rem:hecke-markov-interpretation states with Q = q². For q_0 > 1, q_paper lies in (0,1), so the later range applies as well. The remark also says already that the chain K_i has the uniform measure, not the Mallows measure. No text change is needed.
