import QOU.Transcendental.BraidKnotOctonion.LocalMonodromyOf.NormMcLe

/-!
# Local monodromy for any residues: `M` is bounded on `|u| < 3`

Archimedean step: T2 boundedOn_Mc
-/

set_option autoImplicit false

namespace KZHolonomy.LocalMonodromyOf

open Set Complex Finset _root_.KZHolonomy QOU.MathlibExt.Braid QOU.KZ.FuchsianFormal
  QOU.KZ.FuchsianAnalytic QOU.KZ.KZComplex QOU.Mass.KZTwoStrandHecke
open KZHolonomy.LocalMonodromy (aSp three_le_norm_aSp aSp_ne_zero norm_inv_aSp_le spec
  spec_ne_zero spec_ne_one formalSol_sym norm_eArc)

variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]
variable {m : ℕ} (Ω : Fin (m + 2) → Fin (m + 2) → A) (κ : ℂ)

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


end KZHolonomy.LocalMonodromyOf
