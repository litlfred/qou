/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.PLMaps
import Mathlib.Topology.Algebra.Module.FiniteDimension
import Mathlib.Analysis.Normed.Operator.Basic
import Mathlib.Topology.Order.Basic

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

set_option autoImplicit false

/-!
# PL maps are locally conical (issue #8902, stage 2: general position)

The general-position argument for PL ambient isotopies works one point at a time: near any point
`p`, a PL map agrees with its value at `p` plus a positively homogeneous map. So the local picture
at a point is the same at every small scale, and only finitely many local pictures occur.

## What is a THEOREM here

* `exists_ray_mem_polyhedron` — if `p` lies in `{x | ∀ j, φ j x ≤ r j}`, there is `δ > 0` such
  that every ray from `p` whose direction `u` (with `‖u‖ ≤ 1`) satisfies `φ j u ≤ 0` for the
  constraints active at `p` stays in the polyhedron for times in `[0, δ]`.
* `IsPL.exists_conical` — for a PL map `f` and a point `p` there are `δ > 0` and a map `C` with
  `C (c • v) = c • C v` for `c ≥ 0`, such that `f (p + v) = f p + C v` whenever `‖v‖ ≤ δ`.

## What is NOT proved here

* The general-position statement for PL isotopies, and the gluing at event times.

Archimedean step: T3 `exists_ray_mem_polyhedron`. The remaining 2 statement(s) of this file are one per module in the `PLConical/` chain; import `QOU.Transcendental.BraidKnotOctonion.PLConical.IsPLExistsConical` for all of them.

-/

namespace QOU.MathlibExt.PL

open Set Filter Topology

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F]

/-- **Rays stay in a polyhedron for a uniform time.** If `p` satisfies every constraint, rays from
`p` whose direction obeys the constraints active at `p` stay inside for times in `[0, δ]`, with one
`δ` for every direction of norm at most `1`. -/
theorem exists_ray_mem_polyhedron [FiniteDimensional ℝ E] {κ : Type} [Fintype κ]
    (φ : κ → E →ₗ[ℝ] ℝ) (r : κ → ℝ)
    (p : E) (hp : ∀ j, φ j p ≤ r j) :
    ∃ δ > 0, ∀ u : E, ‖u‖ ≤ 1 → (∀ j, φ j p = r j → φ j u ≤ 0) →
      ∀ s ∈ Icc (0 : ℝ) δ, ∀ j, φ j (p + s • u) ≤ r j := by
  let φc : κ → E →L[ℝ] ℝ := fun j => LinearMap.toContinuousLinearMap (φ j)
  have hφc : ∀ j x, φc j x = φ j x := fun _ _ => rfl
  have hj : ∀ j, ∀ᶠ δ in 𝓝[>] (0 : ℝ), φ j p < r j → δ * ‖φc j‖ ≤ r j - φ j p := by
    intro j
    by_cases h : φ j p < r j
    · have ht : Tendsto (fun δ : ℝ => δ * ‖φc j‖) (𝓝 0) (𝓝 0) := by
        have := (tendsto_id : Tendsto (fun δ : ℝ => δ) (𝓝 0) (𝓝 0)).mul_const ‖φc j‖
        simpa only [zero_mul, id_eq] using this
      have hev := (ht.eventually (gt_mem_nhds (sub_pos.mpr h)))
      exact (hev.filter_mono nhdsWithin_le_nhds).mono fun δ hδ _ => hδ.le
    · exact Eventually.of_forall fun δ h' => absurd h' h
  obtain ⟨δ, hδ, hδpos⟩ :=
    ((eventually_all.mpr hj).and self_mem_nhdsWithin).exists
  refine ⟨δ, hδpos, fun u hu hact s hs j => ?_⟩
  rw [map_add, map_smul, smul_eq_mul]
  by_cases ha : φ j p = r j
  · have := mul_nonpos_of_nonneg_of_nonpos hs.1 (hact j ha)
    linarith
  · have hlt : φ j p < r j := lt_of_le_of_ne (hp j) ha
    have h1 : φ j u ≤ ‖φc j‖ := by
      rw [← hφc]
      calc φc j u ≤ |φc j u| := le_abs_self _
        _ = ‖φc j u‖ := (Real.norm_eq_abs _).symm
        _ ≤ ‖φc j‖ * ‖u‖ := (φc j).le_opNorm u
        _ ≤ ‖φc j‖ * 1 := mul_le_mul_of_nonneg_left hu (norm_nonneg _)
        _ = ‖φc j‖ := mul_one _
    have h2 : s * φ j u ≤ δ * ‖φc j‖ :=
      calc s * φ j u ≤ s * ‖φc j‖ := mul_le_mul_of_nonneg_left h1 hs.1
        _ ≤ δ * ‖φc j‖ := mul_le_mul_of_nonneg_right hs.2 (norm_nonneg _)
    have h3 := hδ j hlt
    linarith


end QOU.MathlibExt.PL
