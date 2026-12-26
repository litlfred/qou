import BraidKnotOctonion.WenzlPath.LemmaTwoOne
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# The coefficients `a_d(q)` for real `q ≥ 1` (Wenzl 1988, Lemma 2.1 (iv))

Since `(1 + q) a_d = q + 1/{d}` and `{d} = 1 + q + ⋯ + q^{d-1} ≥ d`, the sequence `a_d` decreases to
`q/(1 + q)`; by `a_{-d} = 1 - a_d` the sequence `a_{-d}` increases to `1/(1 + q)`.

Archimedean step: T3 wenzl_lemma_2_1_iv
-/

set_option autoImplicit false

namespace QOU.WenzlPath.LemmaTwoOne

open Finset Filter Topology

/-- **Wenzl 1988, Lemma 2.1 (iv)**: for real `q ≥ 1` the sequence `(a_d(q))_{d ≥ 1}` is strictly
decreasing with limit `q/(1+q)`, the sequence `(a_{-d}(q))_{d ≥ 1}` is strictly increasing with limit
`1/(1+q)`, and `a_d(q) ≥ 0` for every `d ≠ 0`. -/
theorem wenzl_lemma_2_1_iv (q : ℝˣ) (h1 : 1 ≤ (q : ℝ)) :
    StrictAnti (fun d : ℕ => aCoeff q ((d : ℤ) + 1)) ∧
    Tendsto (fun d : ℕ => aCoeff q ((d : ℤ) + 1)) atTop (𝓝 (q / (1 + q))) ∧
    StrictMono (fun d : ℕ => aCoeff q (-((d : ℤ) + 1))) ∧
    Tendsto (fun d : ℕ => aCoeff q (-((d : ℤ) + 1))) atTop (𝓝 (1 / (1 + q))) ∧
    ∀ d : ℤ, d ≠ 0 → 0 ≤ aCoeff q d := by
  have h0 : 0 < (q : ℝ) := by linarith
  have hs : (1 + (q : ℝ)) ≠ 0 := by linarith
  have hq : IsUnit (1 + (q : ℝ)) := hs.isUnit
  have hu : ∀ d : ℕ, IsUnit (qInt q ((d : ℤ) + 1)) := fun d =>
    (zero_lt_one.trans_le (one_le_qInt h0 d)).ne'.isUnit
  have ho := aCoeff_order h0 hq hu
  have hge : ∀ d : ℕ, (d : ℝ) + 1 ≤ qInt q ((d : ℤ) + 1) := fun d => by
    rw [show (d : ℤ) + 1 = ((d + 1 : ℕ) : ℤ) by push_cast; ring, qInt_natCast]
    calc (d : ℝ) + 1 = ∑ _i ∈ range (d + 1), (1 : ℝ) := by simp
      _ ≤ _ := sum_le_sum fun i _ => one_le_pow₀ h1
  have hy : Tendsto (fun d : ℕ => Ring.inverse (qInt q ((d : ℤ) + 1))) atTop (𝓝 0) := by
    refine squeeze_zero (fun d => ?_) (fun d => ?_) (tendsto_one_div_add_atTop_nhds_zero_nat)
    · rw [Ring.inverse_eq_inv']
      exact inv_nonneg.mpr (zero_le_one.trans (one_le_qInt h0 d))
    · rw [Ring.inverse_eq_inv', one_div]
      exact inv_anti₀ (by positivity) (hge d)
  have ha : ∀ d : ℕ, aCoeff q ((d : ℤ) + 1)
      = (q + Ring.inverse (qInt q ((d : ℤ) + 1))) / (1 + q) := fun d => by
    rw [eq_div_iff hs, mul_comm]
    exact aCoeff_spec hq (hu d)
  have hlim : Tendsto (fun d : ℕ => aCoeff q ((d : ℤ) + 1)) atTop (𝓝 (q / (1 + q))) := by
    simp only [ha]
    simpa using (hy.const_add (q : ℝ)).div_const (1 + (q : ℝ))
  have hneg : ∀ d : ℕ, aCoeff q (-((d : ℤ) + 1)) = 1 - aCoeff q ((d : ℤ) + 1) := fun d => by
    linarith [(wenzl_lemma_2_1_algebraic hq).1 _ (hu d)]
  refine ⟨strictAnti_nat_of_succ_lt fun d => by simpa using (ho d).1, hlim,
    strictMono_nat_of_lt_succ fun d => by simpa using (ho d).2.1, ?_, fun d hd => ?_⟩
  · simp only [hneg]
    have h := hlim.const_sub 1
    rwa [show 1 - (q : ℝ) / (1 + q) = 1 / (1 + q) by rw [eq_div_iff hs, sub_mul, div_mul_cancel₀ _ hs]; ring] at h
  · rcases lt_or_gt_of_ne hd with h | h
    · obtain ⟨n, rfl⟩ : ∃ n : ℕ, d = -((n : ℤ) + 1) := ⟨(-d - 1).toNat, by omega⟩
      exact (ho n).2.2.2
    · obtain ⟨n, rfl⟩ : ∃ n : ℕ, d = (n : ℤ) + 1 := ⟨(d - 1).toNat, by omega⟩
      exact (ho n).2.2.1

end QOU.WenzlPath.LemmaTwoOne
