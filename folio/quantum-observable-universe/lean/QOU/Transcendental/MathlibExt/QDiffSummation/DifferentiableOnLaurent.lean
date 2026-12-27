import QOU.Transcendental.MathlibExt.QDiffSummation.SummableLaurent
import Mathlib.Analysis.Complex.LocallyUniformLimit

/-!
# The sum of a Laurent series is holomorphic

Archimedean step: T1 exists_laurent_sum
-/

set_option autoImplicit false

namespace MathlibExt.QDiffSummation

open Complex Metric

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [CompleteSpace E]

/-- If `‖aₙ‖ rⁿ` is bounded for every `r > 0`, then `∑ aₙ zⁿ` is holomorphic on `ℂ \ {0}`. -/
theorem exists_laurent_sum {a : ℤ → E}
    (ha : ∀ r : ℝ, 0 < r → ∃ C, ∀ n : ℤ, ‖a n‖ * r ^ n ≤ C) :
    ∃ g : ℂ → E, DifferentiableOn ℂ g {0}ᶜ ∧
      ∀ z : ℂ, z ≠ 0 → HasSum (fun n : ℤ => z ^ n • a n) (g z) := by
  have hs : ∀ r : ℝ, 0 < r → Summable fun n : ℤ => ‖a n‖ * r ^ n := fun r hr =>
    summable_of_bounds (fun _ => norm_nonneg _) ha hr
  refine ⟨fun z => ∑' n : ℤ, z ^ n • a n, fun z hz => ?_, fun z hz => ?_⟩
  · have hz' : 0 < ‖z‖ := norm_pos_iff.2 hz
    let s : Set ℂ := {w | ‖z‖ / 2 < ‖w‖} ∩ {w | ‖w‖ < 2 * ‖z‖}
    have hso : IsOpen s := (isOpen_lt continuous_const continuous_norm).inter
      (isOpen_lt continuous_norm continuous_const)
    have hd : DifferentiableOn ℂ (fun w => ∑' n : ℤ, w ^ n • a n) s := by
      refine differentiableOn_tsum_of_summable_norm
        ((hs _ (half_pos hz')).add (hs _ (mul_pos two_pos hz'))) (fun n w hw => ?_) hso
        fun n w hw => ?_
      · have hw0 : w ≠ 0 := norm_pos_iff.1 ((half_pos hz').trans hw.1)
        exact ((differentiableAt_zpow.2 (Or.inl hw0)).smul_const _).differentiableWithinAt
      · have hw0 : 0 < ‖w‖ := (half_pos hz').trans hw.1
        rw [norm_smul, norm_zpow, mul_comm, ← mul_add]
        refine mul_le_mul_of_nonneg_left ?_ (norm_nonneg _)
        have hmono : ∀ {x y : ℝ} {k : ℤ}, 0 ≤ k → 0 ≤ x → x ≤ y → x ^ k ≤ y ^ k := by
          intro x y k hk hx hxy
          lift k to ℕ using hk
          simpa only [zpow_natCast] using pow_le_pow_left₀ hx hxy k
        rcases le_total 0 n with hn | hn
        · exact (hmono hn hw0.le hw.2.le).trans
            (le_add_of_nonneg_left (zpow_nonneg (half_pos hz').le _))
        · refine le_trans ?_ (le_add_of_nonneg_right (zpow_nonneg (mul_pos two_pos hz').le _))
          obtain ⟨m, rfl⟩ : ∃ m : ℤ, n = -m := ⟨-n, (neg_neg n).symm⟩
          rw [zpow_neg, zpow_neg]
          exact inv_anti₀ (zpow_pos (half_pos hz') _)
            (hmono (by omega) (half_pos hz').le hw.1.le)
    have hzs : z ∈ s := ⟨half_lt_self hz', by change ‖z‖ < 2 * ‖z‖; linarith⟩
    exact (hd.differentiableAt (hso.mem_nhds hzs)).differentiableWithinAt
  · refine Summable.hasSum (Summable.of_norm ?_)
    refine (hs _ (norm_pos_iff.2 hz)).congr fun n => ?_
    rw [norm_smul, norm_zpow, mul_comm]

end MathlibExt.QDiffSummation
