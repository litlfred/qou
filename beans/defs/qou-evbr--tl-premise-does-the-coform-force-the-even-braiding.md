---
# qou-evbr
$schema: bean/1.0.0
title: 'TL premise: does the braiding-natural coform force the standard (even) fibre braiding?'
status: todo
type: task
priority: normal
parent: qou-v2om
created_at: 2026-12-21T13:30:00Z
updated_at: 2026-12-21T13:30:00Z
---

Raised by the round-3 agreement review of PR #16862 (work item qou-3qrv, backlog lane 3, https://claude.ai/code/session_01Qmmkt4tZdcEsisxzAn9VKN).

`prf:h3-markov-wenzl-weights` now says (owner card 2026-12-21, "State the gap honestly"): rank two of the fibre is derived (`fibreRank_eq_two_of_chiral`), but that the fibre braiding is the standard one, on which the q-antisymmetriser of H_3(q) kills V^{⊗3}, is not yet derived; a GL(1|1)-type Hecke braiding is a rank-two chiral counterexample to "rank two alone".

Reviewer's probe (sympy, not in the repo; scope (a), not a proof): with a trivial tensorator, the two-parameter GL(1|1) R-matrix admits NO nondegenerate coform η natural under the braiding (Gröbner basis [1]), while the standard braiding admits one (c² = q⁻¹). So the open premise may follow from the coform already in the axioms.

## Done when
A Lean lemma (ring-first) shows that a rank-two fibre with a braiding-natural nondegenerate coform has the standard braiding (or vanishing q-antisymmetriser on V^{⊗3}), with a narrative proof; then the proof sentence of prf:h3-markov-wenzl-weights is updated (math PR: ask the owner first). Or a sharp counterexample within the axioms.
