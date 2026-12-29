---
# qou-afb4
$schema: bean/1.0.0
title: 'The bound for charged matter with spin 1/2, where loops carry signs'
status: in-progress
type: task
priority: high
created_at: 2026-12-29T21:10:00Z
updated_at: 2026-12-29T22:12:00Z
parent: qou-afb0
---

Branch claude/fine-structure-remainder-bound-2026-12-29. Thread "Bound the fine-structure constant's correction series". Notes: /mnt/project-files/fine-structure-bound-2026-12-29/.

## 2026-12-29
Upper side proved for loops of either sign, with the sum of the sizes of the loops (one_loop_ceiling); weaker than one loop. Open: choose the lattice form of the spin 1/2 strand, compute that sum, and prove a lower side.

Owner tap 2026-12-29 21:20Z: "Not yet, do spin 1/2 first" (no PR before this).

Result: a finite ceiling X1(m, d) holds for the Wilson form in every order and every volume on open hypercubic boxes (proof in the audit, by hand; Lean for its inputs: gap_in_every_field, hop_norm, average_ceiling). It has no numerical use at q0. On a finite lattice the series for the averaged weight converges, with a proved error (order_n_error). It replaces the sum of sizes, not shown finite at a small gap.

Open: whether the averaged response stays below the one-loop value. It fails field by field on a ring (ring_exceeds_one_loop), and held in 80 exact cases after averaging. Also open: the lower side (reflection positivity), and A4*.

The spin 1/2 work is on branch claude/fine-structure-spin-half-2026-12-29, on top of the branch of PR 21611. Another session opened that PR 32 seconds after the tap above; this thread did not.

Owner tap 2026-12-29 21:32Z: "Add spin 1/2 to it". Pushed to PR 21611 (head cb5b62aee30); no merge go-ahead in this thread. Another session is watching that PR.

## 2026-12-29, one-loop ceiling (PR https://github.com/litlfred/qou/pull/21618)
Proved by hand for a very heavy Wilson strand (m >= 20921 in four dimensions, crude) in every volume, t g <= 1/2. Open for a light strand: no counterexample in 35 box/mass pairs at four couplings, nor in 40 larger pairs at first order. Obstruction: long loops carry both signs.

## 2026-12-29 (afb4 thread, A₄*)

PR 21623 (stacked on 21611). One-loop spin-1/2 C at q0 on A₄*, Wilson r=1, equal physical gap: 0.443 (spinless 0.1009; grid 96). Walk-by-walk sizes ceiling diverges at q0 (corner row sum 6.6118 > δ_f = 5.17; Lean SpinorLoopCeiling.lean), finite only for q ≥ 2.66. Lower side: BFS 1979 Thm 2.3 on hypercubic RP lattices; open on A₄*. Still open: finite spin-1/2 ceiling on A₄* (group walks by phase / centred gauge); RP of the projector hop on A₄*; is dressed_ceiling (PR 21622) near one loop for spin 1/2. Keep open.

Small mass (PR 21618, docs/audits/2026-12-29-fine-structure-spin-half-small-mass.md): for every bare mass m > 0 the response stays close to the loops damped by their own photon, uniformly in the volume, once t G < 1, G the supremum of the second derivative over all fields. By hand, checked by an independent agent. No usable constant at q0 (crude G about 8e11). Obstruction at m <= 0: the determinant can vanish and change sign. The ceiling P <= X for a light strand stays open.

## 2026-12-29 22:12Z (afb4 thread): dressed ceiling, PR 21626 (merged)

With signed weights X = one loop, so P ≤ one loop ⇔ X_ν ≤ X. Monte Carlo, 4⁴ antiperiodic A₄* torus, δ_f = 5.165: X_ν/X = 0.981, 0.901, 0.663 at t = 0.092, 0.5, 2; P below X_ν. P ≤ X_ν holds on every finite torus once loops are grouped by holonomy class (PR 21622 thread). Open: volume-uniform bound on the grouped sum at q₀ (small torus has m_s L < 1); 6⁴ run not finished. Keep open.
