import QOU.Transcendental.HyperbolicVolume.Neumann.Ideal.IdealCoord
import QOU.Transcendental.HyperbolicVolume.Neumann.Tiles.FiniteVertex

/-!
# The stabilizer of an ideal point with a loxodromic element

If the stabilizer of an ideal point contains a loxodromic element, then it has no parabolic element: an element with the derivative `1` there is trivial.

Archimedean step: T1 eq_one_of_row
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory
open QOU.Core.SlTwoEntries QOU.Core.VectorAction
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.DevelopedTets
open QOU.FluidDynamics QOU.HyperbolicVolume Mat2 SLtwo

attribute [local instance] mobiusAction

/-- **No parabolic element with a loxodromic one.** The row vector `x` is an eigenvector of `δ` with the eigenvalue `± 1`, and of `δ'` with an eigenvalue
that does not have the absolute value `1`. -/
theorem eq_one_of_row {Γ : Subgroup SL2C} [Countable Γ] {D : Set (Fin 3 → ℝ)} (h : IsFundamentalDomain Γ D hypVolume)
    (hfree : ∀ γ : Γ, ∀ p ∈ upperHalfSpace, γ • p = p → γ = 1) {x : Fin 2 → ℂ} (hx : x ≠ 0) {δ δ' : Γ} {w w' : ℂ}
    (h1 : rowAct x (δ : SL2C) = w • x) (hw : w ^ 2 = 1) (h2 : rowAct x (δ' : SL2C) = w' • x) (hw' : ‖w'‖ ≠ 1) : δ = 1 := by
  by_contra hδ
  obtain ⟨p, q, hpq⟩ : ∃ p q : ℂ, p * x 1 - q * x 0 = 1 := by
    by_cases h0 : x 0 = 0
    · have h3 : x 1 ≠ 0 := fun e => hx (by funext i; fin_cases i <;> assumption)
      exact ⟨(x 1)⁻¹, 0, by field_simp; ring⟩
    · exact ⟨0, -(x 0)⁻¹, by field_simp; ring⟩
  have key : ∀ {H : SL2C} {γ : Γ} {e : ℂ}, H 1 0 = x 0 → H 1 1 = x 1 → rowAct x (γ : SL2C) = e • x →
      (H * γ * H⁻¹) 1 0 = 0 ∧ (H * γ * H⁻¹) 1 1 = e := fun {H γ e} e0 e1 he => by
    have r0 := congrFun he 0
    have r1 := congrFun he 1
    simp only [rowAct, Pi.smul_apply, smul_eq_mul] at r0 r1
    obtain ⟨i0, i1, i2, i3⟩ := inv_entries H
    have d := det_eq H
    simp only [mul_entry, i0, i1, i2, i3, e0, e1] at d ⊢
    constructor
    · linear_combination x 1 * r0 - x 0 * r1
    · linear_combination (-H 0 1) * r0 + H 0 0 * r1 + e * d
  obtain ⟨a0, a1, a2, a3⟩ := slMk_entries p q (x 0) (x 1) hpq
  obtain ⟨H, hH, hc⟩ := exists_ideal_coord h hfree (H₀ := slMk p q (x 0) (x 1) hpq) ⟨δ, δ.2, fun e => hδ (Subtype.ext e), (key a2 a3 h1).1⟩
  have hH0 := hH 0
  have hH1 := hH 1
  rw [(inv_entries _).1, (inv_entries _).1, a3] at hH0
  rw [(inv_entries _).2.2.1, (inv_entries _).2.2.1, a2, neg_inj] at hH1
  obtain ⟨k1, k2⟩ := key hH1 hH0 h1
  obtain ⟨k3, k4⟩ := key hH1 hH0 h2
  have hd : ∀ B : SL2C, B 1 0 = 0 → B 0 0 * B 1 1 = 1 := fun B hB => by have := det_eq B; rw [hB] at this; linear_combination this
  rcases hc with hc | hc
  · have k5 := hc.diag δ δ.2 k1
    set K := toSL2C H
    have k6 : (K * δ * K⁻¹) 0 0 = w := by
      have := hd _ k1
      rw [k2] at this
      linear_combination w * this - (K * δ * K⁻¹) 0 0 * hw
    have e : K * (δ : SL2C) * K⁻¹ * K = K * δ := by group
    have e00 := congrArg (fun M : SL2C => M 0 0) e
    have e01 := congrArg (fun M : SL2C => M 0 1) e
    have e10 := congrArg (fun M : SL2C => M 1 0) e
    have e11 := congrArg (fun M : SL2C => M 1 1) e
    simp only [mul_entry (K * (δ : SL2C) * K⁻¹) K, k1, k2, k5, k6] at e00 e01 e10 e11
    simp only [mul_entry] at e00 e01 e10 e11
    have d := det_eq K
    have m00 : (δ : SL2C) 0 0 = w := by linear_combination (-K 1 1) * e00 + K 0 1 * e10 + (w - (δ : SL2C) 0 0) * d
    have m10 : (δ : SL2C) 1 0 = 0 := by linear_combination K 1 0 * e00 - K 0 0 * e10 - (δ : SL2C) 1 0 * d
    have m01 : (δ : SL2C) 0 1 = 0 := by linear_combination (-K 1 1) * e01 + K 0 1 * e11 - (δ : SL2C) 0 1 * d
    refine hδ (eq_one_of_upper hfree δ m10 ?_ (z := 0) (by rw [m01]; ring))
    rw [m00]
    have : Complex.normSq w ^ 2 = 1 := by rw [← map_pow, hw, map_one]
    exact (pow_eq_one_iff_of_nonneg (Complex.normSq_nonneg _) two_ne_zero).1 this
  · have := hc.norm δ' δ'.2 k3
    have h3 := congrArg Complex.normSq (hd _ k3)
    rw [k4, map_mul, this, one_mul, map_one, Complex.normSq_eq_norm_sq] at h3
    exact hw' ((pow_eq_one_iff_of_nonneg (norm_nonneg _) two_ne_zero).1 h3)

end QOU.HyperbolicVolume.Neumann
