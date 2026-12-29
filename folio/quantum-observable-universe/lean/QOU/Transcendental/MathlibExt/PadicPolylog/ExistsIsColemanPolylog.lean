/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import MathlibExt.PadicPolylog.CohomologicalEquation
import QOU.Transcendental.MathlibExt.PadicPolylog.ColemanFormula
import QOU.Transcendental.MathlibExt.PadicPolylog.ExistsMomentRigid
import QOU.Transcendental.MathlibExt.PadicPolylog.SummablePolylog

/-!
# Functions with Coleman's two properties exist

Archimedean step: T3 `exists_isColemanPolylog`

So the theorems on `IsColemanPolylog` are not empty. On the open unit disc take the series. On `‖z‖
≥ 1` solve `Li_n(z) - Li_n(z^p) / p^n = ∫ x^{-n} dμ_z` on the orbits of `z ↦ z^p`. Coleman's
function is the one that is also locally analytic; the theorems here do not use this, and at roots
of unity all these functions agree.

-- Ref: [besser2000] library/arxiv-math-0006051v1, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.PadicPolylog

open Finset PadicInt Filter Topology

variable {p : ℕ} [hp : Fact p.Prime] {R : Type*} [NormedCommRing R] [NormOneClass R]
  [NormedAlgebra ℚ_[p] R]
variable [IsUltrametricDist R] [CompleteSpace R]

/-- Coleman's two properties can be satisfied: over a field there is a function `Li_n` with them,
for every `n ≥ 1`. By `IsColemanPolylog.hasMoment` its values at roots of unity are determined. -/
theorem exists_isColemanPolylog (hmul : ∀ x y : R, ‖x * y‖ = ‖x‖ * ‖y‖) {n : ℕ} (hn : 1 ≤ n) :
    ∃ Li : R → R, IsColemanPolylog p n Li := by
  have hpw (z : R) (m : ℕ) : ‖z ^ m‖ = ‖z‖ ^ m := by
    induction m with
    | zero => simp
    | succ m ih => rw [pow_succ, hmul, ih, pow_succ]
  let Y := {z : R // 1 ≤ ‖z‖}
  let φ : Y → Y := fun z => ⟨z.1 ^ p, by rw [hpw]; exact one_le_pow₀ z.2⟩
  have hp1 : (1 : ℝ) < p := by exact_mod_cast hp.out.one_lt
  have hM (z : R) : ∃ m, ∀ u, ‖z‖ ≤ 1 → ‖u‖ ≤ 1 → u * (1 - z) = 1 →
      HasMoment (invPow p n) z u m := by
    by_cases h0 : ‖z‖ ≤ 1 ∧ ∃ u : R, ‖u‖ ≤ 1 ∧ u * (1 - z) = 1
    · obtain ⟨hz, v, hv, hvz⟩ := h0
      obtain ⟨m, hm⟩ := exists_hasMoment (R := R) (invPow p n) hz hv
      refine ⟨m, fun u _ _ huz => ?_⟩
      have : u = v := by linear_combination v * huz - u * hvz
      rw [this]; exact hm
    · exact ⟨0, fun u hz hu huz => absurd ⟨hz, u, hu, huz⟩ h0⟩
  choose M hM using hM
  obtain ⟨h, hh⟩ := exists_sub_smul_comp_eq (Field.toIsField ℚ_[p]) φ (((p : ℚ_[p]) ^ n)⁻¹)
    (fun N hN h1 => by
      have := congrArg norm h1
      rw [norm_pow, norm_inv, norm_pow, Padic.norm_p, norm_one, ← inv_pow, inv_inv] at this
      exact (one_lt_pow₀ (one_lt_pow₀ hp1 (by omega)) (by omega)).ne' this)
    (fun z : Y => M z.1)
  let S : R → R := fun z =>
    ∑' k : ℕ, algebraMap ℚ_[p] R (((k + 1 : ℕ) : ℚ_[p]) ^ n)⁻¹ * z ^ (k + 1)
  have hex (z : R) : ∃ L : R, (∀ hz : 1 ≤ ‖z‖, L = h ⟨z, hz⟩) ∧ (‖z‖ < 1 → L = S z) := by
    by_cases hz : 1 ≤ ‖z‖
    · exact ⟨h ⟨z, hz⟩, fun _ => rfl, fun h' => absurd h' (not_lt.2 hz)⟩
    · exact ⟨S z, fun h' => absurd h' hz, fun _ => rfl⟩
  choose Li hY hS using hex
  refine ⟨Li, fun z hz => ?_, ?_⟩
  · rw [hS z hz]; exact (summable_polylog n hz).hasSum
  obtain ⟨c, hc, hc'⟩ := exists_moment_rigid (R := R) (invPow p n)
  refine ⟨c, hc, fun z u hz hu hzu => ?_⟩
  refine hc' z u hz hu hzu _ ?_
  by_cases h1 : 1 ≤ ‖z‖
  · have h2 : 1 ≤ ‖z ^ p‖ := by rw [hpw]; exact one_le_pow₀ h1
    have h3 := hh ⟨z, h1⟩
    rw [Algebra.smul_def] at h3
    have h4 : Li z - algebraMap ℚ_[p] R ((p : ℚ_[p]) ^ n)⁻¹ * Li (z ^ p) = M z := by
      rw [← h3, hY z h1, hY _ h2]
    rw [h4]
    exact hM z u hz hu hzu
  · have h1' := not_le.1 h1
    have h2 : ‖z ^ p‖ < 1 := by
      rw [hpw]; exact pow_lt_one₀ (norm_nonneg _) h1' hp.out.ne_zero
    rw [hS z h1', hS _ h2]
    exact hasMoment_series_sub_series h1' hu hzu (summable_polylog n h1').hasSum
      (summable_polylog n h2).hasSum

end MathlibExt.PadicPolylog
