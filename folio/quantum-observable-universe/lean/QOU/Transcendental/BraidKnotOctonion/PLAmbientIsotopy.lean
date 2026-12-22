/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.PLPolygonalLink
import QOU.Core.PLPolygonParam
import Mathlib.Topology.Algebra.Order.Floor
import Mathlib.Topology.Algebra.Module.Basic
import Mathlib.Topology.UnitInterval
import Mathlib.Topology.Homeomorph.Defs

set_option autoImplicit false

/-!
# Ambient isotopy of polygonal links (issue #8902, stage 2, part 3)

Owner ruling 2026-11-21: stage 2 compares Δ-equivalence with **topological** ambient isotopy
first; a PL version and the proof that the two agree come later.

## What is a DEFINITION here

* `hat x = max 0 (1 - |x|)` — the tent function.
* `Polygon.param P : ℝ → E` — the standard parametrization of a polygon, of period `1`:
  on `[k/N, (k+1)/N]` (`N = n + 1` vertices) it runs linearly from `v k` to `v (k+1)`. It is
  written as `∑ₖ hat (N · fract t - k) • w k` with `w = v 0, …, v n, v 0`, so continuity is a
  finite sum of continuous terms.
* `OrientedReparam φ` — `φ : ℝ → ℝ` continuous, strictly increasing, `φ (t + 1) = φ t + 1`:
  the lift of an orientation-preserving homeomorphism of the circle.
* `AmbientIsotopy L L'` — a family `H t` (`t ∈ [0, 1]`) of homeomorphisms of `E`, with
  `(t, x) ↦ H t x` and `(t, x) ↦ (H t)⁻¹ x` both continuous (a level-preserving homeomorphism
  of `[0, 1] × E`), `H 0 = id`, and a bijection `e` of components such that `H 1 ∘ param (L.comp i)` is an
  orientation-preserving reparametrization of `param (L'.comp (e i))`.
* `AmbientIsotopic L L'` — such an isotopy exists.

## What is a THEOREM here

* `continuous_hat`, `Polygon.continuous_param` — the parametrization is continuous.
* `Polygon.param_add_one`, `Polygon.param_zero` — it has period `1` and starts at `v 0`.
* `Polygon.pathRaw_piece`, `Polygon.range_param` — on `[i/N, (i+1)/N]` it is the segment from
  `v i` to `v (i+1)`, and its image is exactly the polygon's point set.
* `OrientedReparam.comp`, `.surjective`, `.symm` — oriented reparametrizations compose, are
  onto, and have oriented inverses.
* `AmbientIsotopic.refl`, `.symm`, `.trans` — ambient isotopy is an equivalence relation.
  Transitivity runs both isotopies at once, `t ↦ K t ∘ H t`; symmetry uses `t ↦ H (1 - t) ∘ (H 1)⁻¹`.
* `Polygon.param_rotate`, `Polygon.param_rotateBy` — re-indexing shifts the parameter by `r / N`.
* `AmbientIsotopy.ofRelabel`, `AmbientIsotopic.of_relabel` — **a `relabel` move is an ambient
  isotopy** (with `H t = id`).

## What is NOT proved here

* That a `delta` move is an ambient isotopy: proved in `PLDeltaMove.lean`
  (`DeltaEquiv.ambientIsotopic`), and as a PL ambient isotopy in `PLDeltaPoly.lean`.
* That ambient isotopic links are Δ-equivalent (the converse; open in this PR).

Archimedean step: T3 `continuous_hat`. The remaining 9 statement(s) of this file are one per module in the `PLAmbientIsotopy/` chain; import `QOU.Transcendental.BraidKnotOctonion.PLAmbientIsotopy.AmbientIsotopicOfRelabel` for all of them.

-/

namespace QOU.MathlibExt.PL

open Set Int

/-! The tent function `hat`, the parametrization `Polygon.param` and all of their algebraic
properties (`pathRaw_piece`, `range_param`, `param_rotate`, …) live in
`QOU.Core.PLPolygonParam`; they use only the ordered field `ℝ` and its floor. Only the
continuity statements stay here. -/

export QOU.Core.PLPolygonParam (hat hat_zero hat_of_one_le_abs hat_of_mem_Icc
  hat_sub_one_of_mem_Icc)

theorem continuous_hat : Continuous hat :=
  continuous_const.max (continuous_const.sub continuous_abs)

variable {E : Type*} [AddCommGroup E] [Module ℝ E] [TopologicalSpace E]
  [IsTopologicalAddGroup E] [ContinuousSMul ℝ E]

namespace Polygon

export QOU.Core.PLPolygonParam (closedV pathRaw param pathRaw_zero pathRaw_one param_add_one
  param_zero closedV_castSucc closedV_succ pathRaw_piece range_param exists_piece param_add_int
  param_rotate rotateBy_n param_rotateBy)

variable (P : Polygon ℝ E)

theorem continuous_pathRaw : Continuous P.pathRaw :=
  continuous_finset_sum _ fun _ _ =>
    (continuous_hat.comp ((continuous_const.mul continuous_id).sub continuous_const)).smul
      continuous_const

theorem continuous_param : Continuous P.param :=
  ContinuousOn.comp_fract'' P.continuous_pathRaw.continuousOn
    (by rw [pathRaw_zero, pathRaw_one])

end Polygon

/-- The lift of an orientation-preserving homeomorphism of the circle `ℝ / ℤ`. -/
structure OrientedReparam (φ : ℝ → ℝ) : Prop where
  continuous : Continuous φ
  strictMono : StrictMono φ
  add_one : ∀ t, φ (t + 1) = φ t + 1

namespace OrientedReparam

section

variable {φ : ℝ → ℝ} (h : OrientedReparam φ)
include h

lemma add_nat (t : ℝ) (n : ℕ) : φ (t + n) = φ t + n := by
  induction n with
  | zero => simp
  | succ n ih =>
    push_cast
    rw [← add_assoc, h.add_one, ih, add_assoc]

lemma sub_nat (t : ℝ) (n : ℕ) : φ (t - n) = φ t - n := by
  have := h.add_nat (t - n) n
  rw [sub_add_cancel] at this
  linarith

/-- An oriented reparametrization is onto. -/
theorem surjective : Function.Surjective φ := by
  intro y
  set n := ⌈|y - φ 0|⌉₊
  have hn : |y - φ 0| ≤ n := Nat.le_ceil _
  have h1 := h.sub_nat 0 n
  have h2 := h.add_nat 0 n
  rw [zero_sub] at h1
  rw [zero_add] at h2
  obtain ⟨hl, hr⟩ := abs_le.mp hn
  exact intermediate_value_univ (-(n : ℝ)) n h.continuous ⟨by linarith, by linarith⟩

end


end OrientedReparam
end QOU.MathlibExt.PL
