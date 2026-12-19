---
# qou-qs3c
$schema: bean/1.0.0
title: 'Fefferman light-cone q-Minkowski diagonalization, pp-wave Ricci form and non-abelian 1->4 Schur holonomy'
status: todo
type: task
priority: high
parent: qou-spz0
created_at: 2026-12-08T19:02:38Z
updated_at: 2026-12-19T14:40:00Z
---

Scrubbed `qspacetime` Block C: formalize `QOU/Core/FeffermanQMinkowskiContraction.lean` (`2 dz_par odot dsigma = -c_q^2 dtau^2 + q^-2 dz'^2`, `Ric = (hbar_q^2/2) dsigma^2`, reconciled with `FeffermanFibreSourceObstruction.lean` at `hbar_q = 1` and vanishing at `O(hbar_q^2)` as `q -> 1+`) and `QOU/BraidsAndKnots/NonAbelianStellarKronRemainder.lean` (unequal-leg division-free `1->4` `G_0 L_eff` + `[Ring A]` plaquette holonomy remainder `U_ab (1 - H_tri)`, dropping duplicate equal-leg lemma & vacuous stub); record open `3+1D` braided `SO_q(3,1)` and `2<->3` Pachner holonomy interfaces.

Owner-approved scope & prior-art additions (2026-12-08):
- (a) Running $R[z, z^{-1}]$ $1+1\mathrm{D}$ light-cone worked `ex:*` block;
- (b) Fudan Theorem C (`[Ring A]` Gu–Yang non-abelian tetrahedral lasso Bianchi product $\prod_{m=1}^4 W_m H_{f_m} W_m^{-1} = 1$, `yang1974`, `gu-yang1975`);
- (c) Prior art: `turaev-viro1992`, `novikov-dynnikov1997`, `faddeev-reshetikhin-takhtajan1988`, `kulish1993`, `avramidi1995`, `chechin-sakhnenko1998`, `stasheff1963`/`stasheff1992`, `lada-stasheff1993`, `tanaka1975`, `webster1978`, `alpay2001`.

Additional verified outside literature & Stage-`T2`/`T5` anchors (2026-12-08):
- `kashaev-luo-vartanov2016` (`arXiv:1210.8393`, *AHP* 17:1109–1143 — Stage-`T2` `[CommRing R]` Neumann–Zagier dihedral-balance cocycle vs Stage-`T5` hyperbolic-gamma integral for `open:pachner-2-3-holonomy`);
- `baez-fong2018` (*TAC* 33:38, 1158–1222 — division-free `[CommRing R]` Dirichlet–Neumann Lagrangian relations for Kron/Schur black-boxing);
- `ponzano-regge1968`, `barletta-dragomir-duggal2007`, and `doplicher-fredenhagen-roberts1995`.

## 2026-12-15 round-2 reconcile (milestone drain, thread "Drain the stability backlog chores")

Category: math: gist formalisation. Verdict: open; math, goes on theme card G. Checked against origin/main and the merged/closed state of every PR this bean names; no merged PR after this bean's last update settles it. Not re-measured beyond that. Ledger: /mnt/project-files/milestone-drain-2026-12-15/batch-stability-specz-gist-work/reconcile.tsv.

## 2026-12-19 narrowing (thread "Close Lean backing gaps and formalise gists")

Already on main in `QOU/Spacetime/OpenInterfaceClosures.lean` (T2, sorry-free): `fefferman_lightcone_diagonalization` is exactly `2 dz_par ⊙ dσ = −c_q² dτ² + q⁻² dz'²` (with q·q_inv = 1); `kashaev_luo_vartanov_pachner_2_3_angle_cocycle` and `pachner_2_3_regge_action_jump` cover the shaped 2 ↔ 3 Pachner cocycle and its Regge jump ℓ₄₅δ₄₅.
Still open: (a) `Ric = (ħ_q²/2) dσ²` and its reconciliation with `Core/FeffermanFibreSourceObstruction.lean` at ħ_q = 1 (needs a curvature definition; not a ring identity); (b) `NonAbelianStellarKronRemainder` (no file on main; `BraidsAndKnots/StellarTetrahedron.lean` is the nearest neighbour); (c) the 3+1D braided SO_q(3,1) interface.

## 2026-12-19 — bean hygiene (qou-w3yy)

Front matter carried `id: qou-qs3c`, which beans does not read, in place of the `# qou-qs3c` line; replaced (no other change).
