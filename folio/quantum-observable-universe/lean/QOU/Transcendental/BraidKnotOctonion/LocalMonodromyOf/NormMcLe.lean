import QOU.Transcendental.BraidKnotOctonion.LocalMonodromyOf.Defs

/-!
# Local monodromy for any residues: the geometric bound `‖Mₙ‖ ≤ C 3⁻ⁿ`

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


end KZHolonomy.LocalMonodromyOf
