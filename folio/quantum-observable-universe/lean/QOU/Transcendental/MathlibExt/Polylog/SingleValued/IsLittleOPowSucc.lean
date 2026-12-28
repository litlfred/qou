import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.Complex.Basic

/-!
# `SingleValued`, `isLittleO_pow_succ_of_hasDerivAt`

One archimedean step of the identification of the `q → 1` limit of the `q`-polylogarithms; the overview is in `SingleValued.lean`.

Archimedean step: T2 isLittleO_pow_succ_of_hasDerivAt
-/

set_option autoImplicit false

namespace Polylog
open Complex Filter Topology Asymptotics

/-- If `F` tends to `0` at `0` from the left and its derivative is `o(tᵐ)`, then `F` is `o(tᵐ⁺¹)`. -/
theorem isLittleO_pow_succ_of_hasDerivAt {F F' : ℝ → ℂ} {m : ℕ} (h0 : Tendsto F (𝓝[<] 0) (𝓝 0))
    (hd : ∀ t < 0, HasDerivAt F (F' t) t) (ho : F' =o[𝓝[<] 0] fun t : ℝ => t ^ m) :
    F =o[𝓝[<] 0] fun t : ℝ => t ^ (m + 1) := by
  refine isLittleO_iff.2 fun ε hε => ?_
  obtain ⟨δ, hδ, h⟩ := (mem_nhdsLT_iff_exists_Ioo_subset (a := (0 : ℝ))).1 (isLittleO_iff.1 ho hε)
  filter_upwards [Ioo_mem_nhdsLT hδ] with t ht
  have hb : ∀ᶠ s in 𝓝[<] (0 : ℝ), ‖F s - F t‖ ≤ ε * |t| ^ m * |t| := by
    filter_upwards [Ioo_mem_nhdsLT ht.2] with s hs
    have := Convex.norm_image_sub_le_of_norm_hasDerivWithin_le (f := F) (f' := F') (s := Set.Icc t s) (C := ε * |t| ^ m)
      (fun x hx => (hd x (hx.2.trans_lt hs.2)).hasDerivWithinAt) (fun x hx => by
        have h1 : ‖F' x‖ ≤ ε * ‖x ^ m‖ := h ⟨ht.1.trans_le hx.1, hx.2.trans_lt hs.2⟩
        refine h1.trans ?_
        rw [norm_pow, Real.norm_eq_abs]
        have : |x| ≤ |t| := by
          rw [abs_of_neg (hx.2.trans_lt hs.2), abs_of_neg ht.2]; linarith [hx.1]
        gcongr) (convex_Icc t s) (Set.left_mem_Icc.2 hs.1.le) (Set.right_mem_Icc.2 hs.1.le)
    refine this.trans ?_
    rw [Real.norm_eq_abs, abs_of_pos (sub_pos.2 hs.1), abs_of_neg ht.2]
    have h2 : s - t ≤ -t := by linarith [hs.2]
    have h3 : 0 ≤ ε * (-t) ^ m := by have := ht.2; have : 0 ≤ -t := by linarith
                                     positivity
    exact mul_le_mul_of_nonneg_left h2 h3
  have hl : Tendsto (fun s => ‖F s - F t‖) (𝓝[<] 0) (𝓝 ‖0 - F t‖) := (h0.sub_const _).norm
  have := le_of_tendsto hl hb
  rw [zero_sub, norm_neg] at this
  rwa [norm_pow, Real.norm_eq_abs, pow_succ, ← mul_assoc]

end Polylog
