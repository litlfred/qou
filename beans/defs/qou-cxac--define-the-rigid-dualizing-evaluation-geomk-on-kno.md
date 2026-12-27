---
# qou-cxac
$schema: bean/1.0.0
title: 'Define the rigid dualizing evaluation Geom(K) on knot complements for conj:geom-yekutieli-alignment'
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - mass-theory
created_at: 2026-12-11T20:47:32Z
updated_at: 2026-12-15T12:45:00Z
parent: b9cj
targets:
    - 'conj:geom-yekutieli-alignment'
---

Owner card 2026-12-11 ("Apply all"). The placeholder class GeomYekutieliAlignmentContext (fields assumed the conclusion, namespace mismatch QOU.BraidKnot in QOU/BraidsAndKnots) was retired to fsh-guts; the block has no Lean ref and reads as a conjecture with a heuristic argument. Missing: the pairing <omega_A, S^3 \ K>_Frob, the algebraic Vol_q and CS_q of a braid, and a derivation of Geom = Vol_q/hbar^2 + CS_q hbar^2. Done when these are defined and the identity is proved or refuted.

## 2026-12-15 — re-measured, still open (milestone drain round 2, conjectures slice; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Checked against main 129211883 and the 124 PRs merged since 2026-12-14 20:00Z: no merged PR or main commit since then names this bean or its labels; nothing in it is done or superseded.
Theme: structural carriers and constructions (card G2).


## 2026-12-27 16:55Z claimed ("Drain the exposition backlog lane")
Working on it. The text says Vol_q(β) = tr_M(β) vanishes identically for torus braids. That looks false: at q = 1 the normalised trace of a braid whose closure has c components is (1/2)^(n-c), never zero.

## 2026-12-27 refuted, PR #20903 (awaiting merge)
Refuted in Lean: `QOU.Torsion.BraidTraceNeverZero.massClass_eq_one` (every braid class has mass 1 when q^2 - q + 1 = 0), so `braidTrace_ne_zero`: no braid has trace zero, and the torus and unknot cases of the conjecture fail. Owner card tap 16:49:43Z "Replace it, merge when checks pass": conj:geom-yekutieli-alignment, conj:geom-universality and rem:geometric-invariant-piecewise go to fsh-guts `retired-blocks/geom-invariant`. Close this bean when the PR merges. Left over: docstrings in computations/ (_li_2_q_util.py and others) still cite the retired labels.

## 2026-12-27 done
PR #20903 merged. The stale labels in three computations/ docstrings (_li_2_q_util.py, c_alpha_alpha_categorical_via_jones_markov.py, m_p_borromean_verification_50dps.py) go into the next PR of this lane.
