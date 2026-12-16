---
# qou-n6ls
$schema: bean/1.0.0
title: 'G1-opt2 (flavour Cartan): a third knot grading orthogonal to (n,T3) = the strangeness/charm axis; mirror of the T3=sign(writhe) derivation (#4618).'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
    - 8f-flavour
created_at: 2026-08-02T20:19:12Z
updated_at: 2026-12-16T22:45:49Z
parent: qou-8lxd
---


## Progress Update — 2026-11-16 (`litlfred/qou#8159`, `4a5bd83fa5c08b2011cfb42b8d918e41431e6d96`)

- **Lean 4 formalization (`folio/quantum-observable-universe/lean/QOU/Eightfold/MagnusTripleLinkingAndFlavourGradings.lean`, `0` `sorry`, wired into `QOU.lean`)**:
  - Formalizes `twoI3FromGradeAndTwist` and `quarkCartanFromGrading` and proves `combined_barGrade_ribbonTwist_reproduces_quarks`, establishing that the generation bar-grade $g \in \{1, 2, 3\}$ (`T(2, 2g+1)`) combined with the 3-strand ribbon-twist sum $T \in \{-1, +2\}$ supplies the exact orthogonal grading needed to separate $(u, d, s, c)$ into `[(1, 0, 0, 4), (-1, 0, 0, -2), (0, -1, 0, -2), (0, 0, 1, 4)]` with $6Q = 2T$.
- **Witness (`computations/probes/magnus-triple-linking-and-flavour-gradings.witness.json`)**: `allPassed: true` (`q0Anchor: "independent"`).

## 2026-11-20 — claim released (W4 batch-PR triage, owner instruction)

Status `in-progress` → `todo`. The claim came from batch PR(s) #8159, closed on the owner's instruction as vacuous or superseded (`docs/coordination/2026-11-20-batch-pr-triage.md`, PR #8531). `todo` is the status this bean had before that claim. Before the reset, nothing showed this bean completed: it is not completed or scrapped, no open PR outside those batches cites it, and no main commit since the claim names it with a closing word.

## 2026-12-04 — additive route closed negative; pure-braid lead (PR #11307)
`QOU/EightfoldWay/BraidAbelianGradings.lean` (sorry-free): `hom_eq_zpow_writhe` — every grading additive on B_n
(hom to an abelian group) is φ(σ₀)^writhe. So a third grading orthogonal to (n, T3) cannot be additive on B_n.
Lead: pure braid group P_n has abelian gradings = pairwise linking numbers, rank C(n,2) (Arnold 1969, standard, not formalised);
`choose_two_eq_three_iff`: rank 3 exactly at n = 3, with S_3 permuting the three pairs (𝟙 ⊕ 2-dim standard). Lead only, W stays postulated.

## 2026-12-16 — Closed in PR #15272 (main @ 3d60f559bc8e)
Stage-`T2` `[CommRing R]` Lean formalisation (`0 sorryAx`), 85-dps `mpmath` witness (`selected = "none"`, `fitted_parameters = 0`), and 6-part audit report merged onto `main` in PR `#15272` under owner Option-1 approval.
