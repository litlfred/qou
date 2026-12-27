import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleBump
import QOU.Transcendental.HyperbolicVolume.Neumann.UnfoldSum
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.SeparatedBall
import Mathlib.Analysis.Calculus.BumpFunction.FiniteDimension

/-!
# `exists_good_ball`

A good ball at a point of `ℍ³`, for the partition of unity.

Archimedean step: T1 exists_good_ball
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set Metric Filter Topology Function
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

attribute [local instance] mobiusAction

/-- A good ball at a point of `ℍ³`, for the partition of unity. -/
theorem exists_good_ball {Γ : Subgroup SL2C} [Countable Γ] {D : Set (Fin 3 → ℝ)} (h : IsFundamentalDomain Γ D hypVolume)
    (hfree : ∀ γ : Γ, ∀ p ∈ upperHalfSpace, γ • p = p → γ = 1) {ι : Type*} {c : ι → ℝ → Fin 3 → ℝ} (hcU : ∀ j x, c j x ∈ upperHalfSpace)
    {Λ : Set (Fin 3 → ℝ)} (hΛ : ∀ p, p ∈ Λ ↔ ∃ j x, ∃ γ : Γ, p = γ • c j x) (hΛo : IsOpen (upperHalfSpace \ Λ))
    {W : (Fin 3 → ℝ) → Fin 3 → ℂ} {ρ : ι → ℝ → ℂ} (hP : ∀ j x, Nonempty (PoleChart W Λ (c j) (ρ j) x)) {p : Fin 3 → ℝ} (hp : p ∈ upperHalfSpace) :
    ∃ (q : Fin 3 → ℝ) (r : ℝ), 0 < r ∧ (∃ γ : Γ, γ • p = q) ∧ ball q r ⊆ upperHalfSpace ∧ (∀ γ : Γ, ∀ x ∈ ball q r, γ • x ∈ ball q r → γ = 1) ∧
      (ball q r ∩ Λ = ∅ ∨ ∃ j x₀, ∃ P : PoleChart W Λ (c j) (ρ j) x₀, ball q r ⊆ P.Ψ.target ∧
        ∀ x, ![x, 0, 0] ∈ P.Ψ.source ∩ P.Ψ ⁻¹' ball q r → |x - x₀| < 1 / 4) := by
  by_cases hpΛ : p ∈ Λ
  · obtain ⟨j, x, γ, rfl⟩ := (hΛ p).1 hpΛ
    obtain ⟨P⟩ := hP j x
    have h1 : c j x ∈ P.Ψ.target := by rw [← P.curve x P.mem]; exact P.Ψ.map_source P.mem
    have h2 : P.Ψ.symm (c j x) = ![x, 0, 0] := by rw [← P.curve x P.mem]; exact P.Ψ.left_inv P.mem
    have h3 : {q | q ∈ P.Ψ.target ∧ |P.Ψ.symm q 0 - x| < 1 / 4} ∈ 𝓝 (c j x) := by
      have h4 : ContinuousAt (fun q => |P.Ψ.symm q 0 - x|) (c j x) :=
        ((((continuous_apply 0).continuousAt.comp (P.Ψ.continuousAt_symm h1))).sub continuousAt_const).abs
      filter_upwards [P.Ψ.open_target.mem_nhds h1, h4.eventually_lt_const (show |P.Ψ.symm (c j x) 0 - x| < 1 / 4 by rw [h2]; simp)] with q a b
        using ⟨a, b⟩
    obtain ⟨ε, h0, hε⟩ := Metric.mem_nhds_iff.1 h3
    obtain ⟨r, ⟨h5, h6⟩, h7⟩ := ((eventually_ball_separated h hfree (hcU j x)).and (Ioo_mem_nhdsGT h0)).exists
    refine ⟨c j x, r, h7.1, ⟨γ⁻¹, inv_smul_smul γ _⟩, h5, h6, .inr ⟨j, x, P, fun q hq => (hε (ball_subset_ball h7.2.le hq)).1, fun y hy => ?_⟩⟩
    have h8 := (hε (ball_subset_ball h7.2.le hy.2)).2
    rw [P.Ψ.left_inv hy.1] at h8
    simpa using h8
  · obtain ⟨ε, h0, hε⟩ := Metric.isOpen_iff.1 hΛo p ⟨hp, hpΛ⟩
    obtain ⟨r, ⟨h5, h6⟩, h7⟩ := ((eventually_ball_separated h hfree hp).and (Ioo_mem_nhdsGT h0)).exists
    exact ⟨p, r, h7.1, ⟨1, one_smul _ p⟩, h5, h6, .inl (eq_empty_of_forall_notMem fun q hq => (hε (ball_subset_ball h7.2.le hq.1)).2 hq.2)⟩

end QOU.HyperbolicVolume.Neumann
