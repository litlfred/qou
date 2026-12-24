---
# qou-lz3i
$schema: bean/1.0.0
title: 'Gist §6.2 & §7: Formalize Kenyon critical rhombic conductance D*D factorization on (111) FCC belts and cite Joyce elliptic G_FCC(0) / Brio–Wu'
status: completed
type: task
priority: normal
tags:
    - fcc
    - dec
    - lean
created_at: 2026-12-08T14:04:44Z
updated_at: 2026-12-22T12:45:00Z
parent: qou-o9iw
---

From Gist `35e9fe5c41880fc549b66e553a6bc00b` §6.2 & §7. (1) Formalize Kenyon (Invent. Math. 150, 409–439, 2002, DOI `10.1007/s002220200208`) critical rhombic conductance `Delta = D^* D` factorization on 2D isoradial / `(111)` FCC slices (strictly 2D planar/annular, never misapplied to 3D bulk). (2) Verify and add `kenyon2002`, `joyce1998` (`10.1088/0305-4470/31/22/011`), and `brio-wu1988` (`10.1016/0021-9991(88)90120-9`) to `folio/references/`.

## 2026-12-15 round-2 reconcile (milestone drain, thread "Drain the stability backlog chores")

Category: math: gist formalisation. Verdict: open; math, goes on theme card G. Checked against origin/main and the merged/closed state of every PR this bean names; no merged PR after this bean's last update settles it. Not re-measured beyond that. Ledger: /mnt/project-files/milestone-drain-2026-12-15/batch-stability-specz-gist-work/reconcile.tsv.

## 2026-12-19 part (1) proved, part (2) already on main (thread "Close Lean backing gaps and formalise gists")

- Part (1): `QOU/Core/KenyonDiracLaplacian.lean` (local commit 91a51f8909, not yet pushed; PR on owner card). Kenyon 2002 Lemma 6.1 over any commutative `*`-ring: `D̄*D̄` restricted to vertices is the standard weighted Laplacian (proved equal to the incidence form), restricted to faces is the dual Laplacian with conductances `c'`, and the vertex–face block is `ι · (signed corner count)`, hence zero under the named hypothesis `CornerBalanced` (planar corner property). `isoradial_entries`: `u = α s`, `t = ι α s'` with `α, ι` unitary, `s, s'` self-adjoint, `s s' = 1` gives conductances `s²`, `s'²` with product 1 (Kenyon's `tan θ`, `1/tan θ`). Triangle example proves `CornerBalanced` is satisfiable; a single-edge example shows it is not vacuous. No `Real`, `Matrix` or `classical`; axioms propext, Classical.choice, Quot.sound only.
- Not done: deriving `CornerBalanced` from a rotation-system model of a planar map (stays a hypothesis); the FCC `(111)` belt specialisation.
- Part (2): `kenyon2002`, `joyce1998`, `brio-wu1988` are already in `folio/references/`. Note: this bean's Kenyon DOI `10.1007/s002220200208` differs from the reference file's `10.1007/s00222-002-0249-4`; the latter is the related DOI arXiv lists for math-ph/0202018 (checked 2026-12-19).
- Stays open until the PR merges (and the rotation-system derivation is a follow-on).

Claimed 2026-12-22 by thread "Prove Bragg spacing for crystals" (milestone drain round 4, FCC slice).

## 2026-12-22 (111) specialisation (thread "Prove Bragg spacing for crystals", drain round 4)

Part (1) is on main (145991b4ca, `QOU/Core/KenyonDiracLaplacian.lean`). The FCC (111) step is in PR #17174 (issue #17173): `QOU/Core/KenyonFcc111.lean` proves the (111) layer is the image of a(1,-1,0) + b(0,1,-1), proves corner balance on the triangular torus for every period, and states `kenyon_fcc111`, Lemma 6.1 with no hypothesis on the graph. Strangler clean. Left on this bean after merge: derive `CornerBalanced` for a general planar map from a rotation system.

## 2026-12-22: PR #17174 merged (FCC (111) corner balance). The follow-on, corner balance for every rotation system, is PR #17189 with the steward; close this bean when it merges.

## Completed 2026-12-22: #17189 merged (corner balance for every rotation system). Kenyon Lemma 6.1 needs no graph hypothesis.
