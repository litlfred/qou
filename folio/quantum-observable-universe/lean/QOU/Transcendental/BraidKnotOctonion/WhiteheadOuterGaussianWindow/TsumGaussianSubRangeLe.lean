import QOU.Transcendental.BraidKnotOctonion.WhiteheadOuterGaussianWindow.RangeSumGaussianLeTwo

/-!
# `WhiteheadOuterGaussianWindow`, step 6 of 17: `tsum_gaussian_sub_range_le`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadOuterGaussianWindow` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadOuterGaussianWindow.lean`.

Archimedean step: T2 tsum_gaussian_sub_range_le
-/

namespace QOU.MathlibExt
open _root_.MathlibExt
open Real

/-- Lattice points outside `[0, L)` are at distance `≥ L/2` from the centre `L/2`,
so the full sum exceeds the window sum by at most `e^{−a(L/2)²/2}` times the
half-rate lattice sum. -/
theorem tsum_gaussian_sub_range_le {a : ℝ} (ha : 0 < a)
    (hq : Real.exp (-(π ^ 2 / (a / 2))) ≤ 1 / 3) (L : ℕ) :
    (∑' n : ℤ, Real.exp (-a * ((n : ℝ) - (L : ℝ) / 2) ^ 2))
        - ∑ n ∈ Finset.range L, Real.exp (-a * ((n : ℝ) - (L : ℝ) / 2) ^ 2)
      ≤ Real.exp (-(a * ((L : ℝ) / 2) ^ 2 / 2)) * (2 * Real.sqrt (π / (a / 2))) := by
  set c : ℝ := (L : ℝ) / 2 with hc
  set f : ℤ → ℝ := fun n => Real.exp (-a * ((n : ℝ) - c) ^ 2) with hf
  set g : ℤ → ℝ := fun n => Real.exp (-(a / 2) * ((n : ℝ) - c) ^ 2) with hg
  have ha2 : 0 < a / 2 := by linarith
  have hfs : Summable f := summable_gaussian_shift a c ha
  have hgs : Summable g := summable_gaussian_shift (a / 2) c ha2
  set F : Finset ℤ := (Finset.range L).map ⟨((↑) : ℕ → ℤ), Nat.cast_injective⟩ with hF
  have hsumF : ∑ n ∈ Finset.range L, Real.exp (-a * ((n : ℝ) - c) ^ 2) = ∑ n ∈ F, f n := by
    rw [hF, Finset.sum_map]; simp [hf]
  rw [hsumF, ← hfs.sum_add_tsum_compl (s := F), add_sub_cancel_left]
  have hout : ∀ x : ↑((F : Set ℤ)ᶜ), f x ≤ Real.exp (-(a * c ^ 2 / 2)) * g x := by
    rintro ⟨n, hn⟩
    have hn' : n ∉ F := hn
    have hfar : c ^ 2 ≤ ((n : ℝ) - c) ^ 2 := by
      have hc0 : 0 ≤ c := by rw [hc]; positivity
      rcases lt_or_ge n 0 with h0 | h0
      · have : (n : ℝ) ≤ -1 := by exact_mod_cast (show n ≤ -1 by omega)
        nlinarith
      · have hL : (L : ℤ) ≤ n := by
          by_contra hlt
          push_neg at hlt
          apply hn'
          rw [hF, Finset.mem_map]
          refine ⟨n.toNat, ?_, ?_⟩
          · rw [Finset.mem_range]; omega
          · simp [Int.toNat_of_nonneg h0]
        have : (L : ℝ) ≤ (n : ℝ) := by exact_mod_cast hL
        nlinarith
    simp only [hf, hg]
    rw [← Real.exp_add]
    exact Real.exp_le_exp.mpr (by nlinarith)
  calc ∑' x : ↑((F : Set ℤ)ᶜ), f x
      ≤ ∑' x : ↑((F : Set ℤ)ᶜ), Real.exp (-(a * c ^ 2 / 2)) * g x :=
        Summable.tsum_le_tsum hout (hfs.subtype _) ((hgs.subtype _).mul_left _)
    _ = Real.exp (-(a * c ^ 2 / 2)) * ∑' x : ↑((F : Set ℤ)ᶜ), g x := tsum_mul_left
    _ ≤ Real.exp (-(a * c ^ 2 / 2)) * (2 * Real.sqrt (π / (a / 2))) := by
        refine mul_le_mul_of_nonneg_left ?_ (Real.exp_pos _).le
        refine le_trans (Summable.tsum_subtype_le g _ (fun _ => (Real.exp_pos _).le) hgs) ?_
        exact tsum_gaussian_le_two ha2 hq

end QOU.MathlibExt
