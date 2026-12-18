# Framed trace on a cyclic A = 3 word (EXPLORATION, 2026-12-13)

Scope (a). Exploration only; nothing wired; raw stays default; the owner decides adoption. Follows Addendum 5/6 of `2026-12-12-framed-trace-low-nuclides.md` (framed trace is word-blind on tree bond graphs, word-sensitive once there is a cycle).
Preregistration (written before the run): `computations/probes/framed_trace_low_nuclides/PREREGISTRATION_cycle.md`. Probe: `framed_cycle_nuclide.py`, output `framed_cycle_nuclide.out.json`.

## The candidate word
Production A = 3: chain bonds at generators 2 and 5. Candidate adds a third bond between nucleons 1 and 3 by moving the nucleon-3 strand left across nucleon 2 (generators 5, 4, 3), placing the pair's production bond letter at generator 2, and undoing the move (3^-1, 4^-1, 5^-1). Bond graph is a triangle. This is a constructed word, not derived from the corpus; one word, no alternatives tried.

## Result (alpha ln(tr_free/tr_atom), MeV; error against AME2020 binding)
| nuclide | B_AME | chain raw | chain framed | triangle raw | triangle framed |
|---|--:|--:|--:|--:|--:|
| 3H | 8.4818 | 6.6967 (-21.0 %) | 5.9065 (-30.4 %) | 8.8536 (+4.4 %) | 8.3642 (-1.39 %) |
| 3He | 7.7180 | 4.9323 (-36.1 %) | 5.9065 (-23.5 %) | 7.1090 (-7.9 %) | 8.1528 (+5.63 %) |

Control (framing N = 0 reproduces raw) 0.0 on all four words. Preregistered checks: (2) chain framed = 5.906 for both, confirmed; (3) triangle framed differs and 3H, 3He no longer coincide (8.364 vs 8.153), confirmed; (4) triangle framed has smaller absolute binding error than chain framed on both nuclides (1.39 vs 30.4 %, 5.63 vs 23.5 %), confirmed.

## How to read it
* This is not evidence that the nucleus is a triangle. The candidate adds a third bond to a two-bond chain, and more bonds add binding by construction; the comparison is confounded with bond count. A fair control would add a third bond without a cycle (not possible on 3 nucleons with a tree), so the cycle effect and the bond-count effect are not separated here.
* The framed triangle inverts the isospin order (3He above 3H by 0.19 MeV, AME has 3H above 3He by 0.76). The pair letters differ (pn letter closes the cycle in both), so this is a property of the word, not of Coulomb.
* Selection against the target: the word was fixed before the run and not varied, but it was chosen because it is the smallest cyclic one; accuracy here is a diagnostic, not a reason to adopt (derivational cleanliness ranks first).
* Mass-error columns, A >= 4 clusters (where a cycle needs a choice among several bond graphs) and the Coulomb term were not run.

## Options for the owner
1. Leave raw default and keep this as an exploration record. Cost none.
2. Define which bond graph a nucleus has (a derived rule, not a choice by fit) before using any cyclic word. This is the actual blocker. Commits to a new construction.
Recommendation (judgement): option 2 before any adoption; the 1.4 % figure should not be quoted as a prediction.
