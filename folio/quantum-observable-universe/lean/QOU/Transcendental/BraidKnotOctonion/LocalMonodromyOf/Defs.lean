import QOU.Transcendental.MassTheory.KZHolonomy.LocalMonodromy.D1k
import QOU.Transcendental.HeckeTemperleyLieb.KZHolonomy.BraidRep
import BraidKnotOctonion.KZLocalMonodromyAlgebraOf

/-!
# Local monodromy for any residues, step 1: the coefficients near the collision

`QOU.Transcendental.MassTheory.KZHolonomy.LocalMonodromy` proves the local monodromy of the KZ
holonomy at the collision `z₀ = z₁` for the permutation residues `ρ(s_ab) − c`. This chain
restates it for any residue family `Ω` with the 4T relations, permuted by a representation `P`
(`kzBraidRepOf`). The steps that do not see the residues (the half-turn chart, `aSp`, the
geometric series) are used from that chain unchanged.

Along the half-turn the KZ coefficient is `iπ M(u)` with
`M(u) = 2κ Ω₀₁ + 2κ Σ_k (u/(u + a_k) Ω₀ₖ + u/(u − a_k) Ω₁ₖ)`, a power series `Σ Mₙ uⁿ` on
`|u| < 3` with `‖Mₙ‖ ≤ C 3⁻ⁿ` (`norm_Mc_le`) and `M₀ = 2κ Ω₀₁`.

Archimedean step: T2 norm_Mc_le
-/

set_option autoImplicit false

namespace KZHolonomy.LocalMonodromyOf

open Set Complex Finset _root_.KZHolonomy QOU.MathlibExt.Braid QOU.KZ.FuchsianFormal
  QOU.KZ.FuchsianAnalytic QOU.KZ.KZComplex QOU.Mass.KZTwoStrandHecke
open KZHolonomy.LocalMonodromy (aSp three_le_norm_aSp aSp_ne_zero norm_inv_aSp_le spec
  spec_ne_zero spec_ne_one formalSol_sym norm_eArc)

variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]
variable {m : ℕ} (Ω : Fin (m + 2) → Fin (m + 2) → A) (κ : ℂ)

/-- The power-series coefficients of `M(u)`, `McGenOf` at `b k = a_k⁻¹`. -/
noncomputable def Mc : ℕ → A := McGenOf Ω κ (fun k => (aSp k)⁻¹)

/-- The coefficient as a function. -/
noncomputable def Xf (u : ℂ) : A :=
  (2 * κ) • Ω 0 1 + ∑ k : Fin m, (2 * κ) •
    ((u / (u + aSp k)) • Ω 0 (spec k) + (u / (u - aSp k)) • Ω 1 (spec k))

/-- The constant `C` of the geometric bound. -/
noncomputable def Cb : ℝ :=
  ∑ k : Fin m, ‖2 * κ‖ * (‖Ω 0 (spec k)‖ + ‖Ω 1 (spec k)‖)

lemma Cb_nonneg : 0 ≤ Cb Ω κ := by unfold Cb; positivity

lemma norm_Mc_le (n : ℕ) (hn : 0 < n) : ‖Mc Ω κ n‖ ≤ Cb Ω κ * (1 / 3) ^ n := by
  obtain ⟨n, rfl⟩ : ∃ k, n = k + 1 := ⟨n - 1, by omega⟩
  simp only [Mc, McGenOf, Cb, Finset.sum_mul]
  refine (norm_sum_le _ _).trans (Finset.sum_le_sum fun k _ => ?_)
  have hi0 : ‖(aSp k)⁻¹‖ ^ (n + 1) ≤ (1 / 3) ^ (n + 1) :=
    pow_le_pow_left₀ (norm_nonneg _) (norm_inv_aSp_le k) _
  have hi : ‖(aSp k)⁻¹ ^ (n + 1)‖ ≤ (1 / 3) ^ (n + 1) := by rw [norm_pow]; exact hi0
  have hi' : ‖(-1 : ℂ) ^ n * (aSp k)⁻¹ ^ (n + 1)‖ ≤ (1 / 3) ^ (n + 1) := by
    rw [norm_mul, norm_pow, norm_neg, norm_one, one_pow, one_mul]; exact hi
  rw [norm_smul]
  have h2 := norm_sub_le (((-1) ^ n * (aSp k)⁻¹ ^ (n + 1)) • Ω 0 (spec k))
    (((aSp k)⁻¹ ^ (n + 1)) • Ω 1 (spec k))
  rw [norm_smul, norm_smul] at h2
  calc ‖2 * κ‖ * ‖((-1) ^ n * (aSp k)⁻¹ ^ (n + 1)) • Ω 0 (spec k) -
        ((aSp k)⁻¹ ^ (n + 1)) • Ω 1 (spec k)‖
      ≤ ‖2 * κ‖ * ((1 / 3) ^ (n + 1) * ‖Ω 0 (spec k)‖ +
          (1 / 3) ^ (n + 1) * ‖Ω 1 (spec k)‖) := by
        gcongr
        exact h2.trans (add_le_add (by gcongr) (by gcongr))
    _ = _ := by ring

lemma boundedOn_Mc (r : ℝ) (hr : r < 3) : BoundedOn (Mc Ω κ) r := by
  intro s hs0 hs
  refine ⟨‖Mc Ω κ 0‖ + Cb Ω κ, fun k => ?_⟩
  rcases Nat.eq_zero_or_pos k with rfl | hk
  · simp only [pow_zero, mul_one]; linarith [Cb_nonneg Ω κ]
  · have hq : s * (1 / 3) ≤ 1 := by nlinarith
    calc ‖Mc Ω κ k‖ * s ^ k ≤ Cb Ω κ * (1 / 3) ^ k * s ^ k := by
          gcongr; exact norm_Mc_le Ω κ k hk
      _ = Cb Ω κ * (s * (1 / 3)) ^ k := by rw [mul_pow]; ring
      _ ≤ Cb Ω κ * 1 := by
          gcongr
          · exact Cb_nonneg Ω κ
          · exact pow_le_one₀ (by positivity) hq
      _ ≤ _ := by linarith [norm_nonneg (Mc Ω κ 0)]

/-- The normalised formal solution `H(u) = Σ Hₖ uᵏ`, `H₀ = 1`, of `u H' + H M₀ = M H`. -/
noncomputable def Hc (hNR : NonResonant (Mc Ω κ 0)) : ℕ → A := formalSol (Mc Ω κ) hNR

open QOU.KZ.FuchsianConvergence in
lemma boundedOn_Hc (hNR : NonResonant (Mc Ω κ 0)) : BoundedOn (Hc Ω κ hNR) 2 := by
  intro s hs0 hs
  exact bounded_weighted (Mc Ω κ) _ (formalSol_zero _ hNR) (formalSol_isFormalGauge _ hNR)
    (Cb Ω κ) (1 / 3) s (Cb_nonneg Ω κ) (by norm_num) hs0 (by linarith) (norm_Mc_le Ω κ)

end KZHolonomy.LocalMonodromyOf
