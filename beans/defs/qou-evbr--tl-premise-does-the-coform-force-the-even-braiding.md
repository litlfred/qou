---
# qou-evbr
$schema: bean/1.0.0
title: 'TL premise: does the braiding-natural coform force the standard (even) fibre braiding?'
status: completed
type: task
priority: normal
parent: qou-v2om
created_at: 2026-12-21T13:30:00Z
updated_at: 2026-12-22T10:58:56Z
---

Raised by the round-3 agreement review of PR #16862 (work item qou-3qrv, backlog lane 3, https://claude.ai/code/session_01Qmmkt4tZdcEsisxzAn9VKN).

`prf:h3-markov-wenzl-weights` now says (owner card 2026-12-21, "State the gap honestly"): rank two of the fibre is derived (`fibreRank_eq_two_of_chiral`), but that the fibre braiding is the standard one, on which the q-antisymmetriser of H_3(q) kills V^{⊗3}, is not yet derived; a GL(1|1)-type Hecke braiding is a rank-two chiral counterexample to "rank two alone".

Reviewer's probe (sympy, not in the repo; scope (a), not a proof): with a trivial tensorator, the two-parameter GL(1|1) R-matrix admits NO nondegenerate coform η natural under the braiding (Gröbner basis [1]), while the standard braiding admits one (c² = q⁻¹). So the open premise may follow from the coform already in the axioms.

## Done when
A Lean lemma (ring-first) shows that a rank-two fibre with a braiding-natural nondegenerate coform has the standard braiding (or vanishing q-antisymmetriser on V^{⊗3}), with a narrative proof; then the proof sentence of prf:h3-markov-wenzl-weights is updated (math PR: ask the owner first). Or a sharp counterexample within the axioms.

## 2026-12-21: proved in Lean, PR waits on the owner's card (backlog lane 3, https://claude.ai/code/session_01Qmmkt8HDzHDC9BvCbvJ2tW)
Given a Hecke relation (B - p)(B + s^-1) = 0 with p^4 != 1, over a domain, with a chiral free fibre: s = p^3, B = p + p^-1 (eps >> eta), and the q-antisymmetriser of H_3(q), q = p^2, is zero on V^(x)3. Files (sorry-free, standard axioms; copies in /mnt/project-files/backlog-lanes-2026-12-21-evening/evbr/): MathlibExt/HeckeBraidingSelfDual.lean, QOU/Core/FibreBraidingStandard.lean. Not on any branch yet.
The Hecke relation stays a premise: a diagonal rank-two crossing with eigenvalues t, 1/t, -1/t is natural for a nondegenerate coform (sympy, not Lean; axioms outside condition 5's crossing rule not checked). See qou-x09d item 2.

## 2026-12-22: PR #16993 ready for merge (issue #16992, DR-1161)
Independent agreement review passed (round four). Close this bean when it merges. The Hecke relation is tracked by qou-x09d item 2.
Review notes left open on `prop:h3-markov-wenzl-weights` (statement text, needs the owner): `c` in `[2]_q^{c-1}` is undefined (strand number); the Archimedean paragraph is boilerplate that does not fit; the context file reads as if the parameter were forced without the Hecke premise.

## 2026-12-22T10:58:56Z (thread "Work the backlog, lane 3 of 3 (evening)", https://claude.ai/code/session_01Qmmkt8HDzHDC9BvCbvJ2tW)

PR #16993 merged as c935969e09: both Lean files and the proof wording are on main. Done.
