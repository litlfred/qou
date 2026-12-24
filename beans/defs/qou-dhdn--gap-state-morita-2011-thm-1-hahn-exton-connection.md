---
# qou-dhdn
$schema: bean/1.0.0
title: 'GAP: state Morita 2011 Thm 1 (Hahn-Exton connection formula) in Lean'
status: completed
type: task
created_at: 2026-11-29T10:14:01Z
updated_at: 2026-12-23T00:30:00Z
parent: qou-5tog
---

Cited result arxiv-1105.1998v3#theorem:1 (eq. (4), p. 3). STATE-ONLY, low priority: the corpus (mass-theory/hahn-exton-connection-prior-art.md) cites it accurately as prior art and uses no step of it, and it is proved for 0<|q|<1 while the corpus works at q>1. A faithful statement needs four new definitions from Mathlib tsum/tprod/jacobiTheta2: infinite q-Pochhammer, 1phi1, theta_p, and Zhang's p-Laplace sum over a spiral. Proof is analytic (Borel-Laplace summation), out of reach. Note the extracted statement in library candidates.json drops the 1/(.)_inf prefactors and theta quotients. Full triage: /mnt/project-files/cited-results-lean-2026-11-28/triage-group1.md section 22.

## 2026-12-22: claimed by thread "Prove cited descent and Bring results in Lean" (https://claude.ai/code/session_01Qmmkt5SFscHwDpFEuB2awc)

Plan: prove it, not only state it. f(t) = sum a_n t^n converges, so Zhang's p-Laplace integral returns f itself and no contour integral is needed. Both sides are Laurent series in t. The coefficients agree by the partial fractions of 1/((A tau;p)_N (B tau;p)_N) at its 2N simple poles, with N -> infinity.

2026-12-22: proved, `QOU.HahnExtonConnection.connection_formula` and `zInf_equation` (axioms propext, Classical.choice, Quot.sound), local branch claude/hahn-exton-connection-1766442, patch /mnt/project-files/milestone-drain-2026-12-22/round5/hahn-exton-connection/. The library extraction had lost the prefactors and theta quotients; corrected in candidates.json. Waits for the owner card.

2026-12-22, later: the first full ratchet run found four series without a rate (coev-routing). Fixed: `f_convergesTo`, `phi11_convergesTo`, `theta_convergesTo`, `U_convergesTo` give located cuts with rate 2^-n. The rerun of all 14 ratchets is clean.

2026-12-22: owner card 22:28Z "Open it, merge when checks pass". PR #17715 (issue #17714), with the merge steward. Close when it merges.

2026-12-23: closed. PR #17715 merged (07d8a0e320): QOU.HahnExtonConnection.connection_formula is on main.
