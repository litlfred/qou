/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BraidKnotOctonion.PLPerturb
import QOU.Transcendental.BraidKnotOctonion.PLPerturb.DeltaEquivOfPreconnected
import BraidKnotOctonion.PLSubdivide

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

set_option autoImplicit false

/-!
# General-position single-corner perturbations and elementary Δ-equivalence (#8902, #9114)

Stage 2 of the piecewise-linear knot-topology build compares PL ambient isotopy with
Reidemeister's combinatorial `Δ`-equivalence (`DeltaEquiv`). Per the 2026-11-22 general-position
design (`#9114`, Burde–Zieschang, *Knots*, Prop. 1.10), perturbing a PL isotopy into general
position separates vertex merges so that:

1. off finitely many event times (`PLTies`), vertex counts are constant and the link evolves
   continuously through simple polygons (`PLPerturb.deltaEquiv_of_preconnected`);
2. at each isolated event time `t₁`, **a single corner is born or dies** at an interior point
   `c₀ ∈ openSegment ℝ a b` of one edge `[a, b]`.

This module proves the three combinatorial-topological theorems needed to cross those general-
position event times without `sorry`:

* **`PolygonalLink.eventually_exists_single_deltaMove`**: around *any* interior point
  `c₀ ∈ openSegment ℝ a b` of the closing edge of component `m` of a simple link `L`, there is a
  full neighbourhood `U ∈ 𝓝 c₀` in the ambient normed space `E` such that *every* `c ∈ U` (on or
  off the line `a b`) satisfies all four hypotheses of `PolygonalLink.deltaMove` and executes a
  **single elementary `Move.delta`** from `L`.
* **`PolygonalLink.eventually_deltaEquiv_cornerBirth` / `..._cornerDeath`**: under simultaneous
  continuous motion of **all** vertices of **all** components near a parameter `x₀` where a new
  corner `c(x)` detaches from `c₀ ∈ openSegment ℝ a₀ b₀` into general position, every nearby
  `N`-vertex realization `L_lo` and `(N_m + 1)`-vertex realization `L_hi` satisfy
  `DeltaEquiv L_lo L_hi`.
* **`PolygonalLink.deltaEquiv_across_cornerBirth_Icc` & `deltaEquiv_of_generalPositionChain`**:
  gluing a fixed-count continuous link family on `[t₀, t₁]` to an `(N_m + 1)`-vertex continuous
  link family on `[t₁, t₂]` across a collinear corner birth at `t₁` yields `DeltaEquiv L₀ L₂`, and
  any finite `ReflTransGen GeneralPositionStep` chain of fixed-count intervals and elementary
  corner births/deaths implies `DeltaEquiv`.

Reference: G. Burde, H. Zieschang, *Knots*, 2nd ed., de Gruyter 2003, Prop. 1.10.

Archimedean step: T3 `left_notMem_segment_of_mem_openSegment`. The remaining 9 statement(s) of this file are one per module in the `PLDeltaEquiv/` chain; import `QOU.Transcendental.BraidKnotOctonion.PLDeltaEquiv.DeltaEquivOfGeneralPositionChain` for all of them.

-/

namespace QOU.MathlibExt.PL

open Set Filter Topology

section AffineOpenSegment

variable {E : Type*} [AddCommGroup E] [Module ℝ E]

/-- If `c` lies in the open segment `(a, b)` with `a ≠ b`, then `a` does not lie in `[b, c]`. -/
theorem left_notMem_segment_of_mem_openSegment {a b c : E} (hab : a ≠ b)
    (hc : c ∈ openSegment ℝ a b) : a ∉ segment ℝ b c := by
  obtain ⟨α, β, hα, hβ, hαβ, rfl⟩ := hc
  rw [segment_eq_image']
  rintro ⟨t, ⟨ht0, ht1⟩, ht⟩
  simp only at ht
  have hba : a - b ≠ 0 := sub_ne_zero.mpr hab
  have key : (1 - t * α) • (a - b) = 0 := by
    have e : (1 - t * α) • (a - b) = a - (b + t • ((α • a + β • b) - b)) := by
      have hβ' : β = 1 - α := by linarith
      rw [hβ']
      module
    rw [e, ht, sub_self]
  have hcoef : 1 - t * α = 0 := (eq_zero_or_eq_zero_of_smul_eq_zero key).resolve_right hba
  have hα1 : α < 1 := by linarith
  nlinarith


end AffineOpenSegment
end QOU.MathlibExt.PL
