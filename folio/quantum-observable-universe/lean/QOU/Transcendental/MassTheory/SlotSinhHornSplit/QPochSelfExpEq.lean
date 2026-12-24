import QOU.Transcendental.MassTheory.SlotSinhHornSplit.OneSubExpPowEq

/-!
# `SlotSinhHornSplit`, step 3 of 4: `qPochSelf_exp_eq`

Split from `QOU.Transcendental.MassTheory.SlotSinhHornSplit` so that each module carries one archimedean step
(issue #12834). The file's overview is in `SlotSinhHornSplit.lean`.

Archimedean step: T3 qPochSelf_exp_eq
-/

set_option autoImplicit false
namespace QOU.Transcendental.SlotSinhHornSplit

open Real Finset QOU.Core.QPochhammerHornSplit

/-- **The horn split at real `q`.** With `p = e^{−s}`, `s > 0`:
`(p²; p²)_n = (2s)ⁿ · p^{Σ_{j≤n} j} · n! · ∏_{j=1}^{n} sinhc(sj)`. -/
theorem qPochSelf_exp_eq {s : ℝ} (hs : 0 < s) (n : ℕ) :
    qPochSelf (Real.exp (-s) ^ 2) n =
      (2 * s) ^ n * Real.exp (-s) ^ (∑ i ∈ range n, (i + 1)) * (n.factorial : ℝ) *
        ∏ i ∈ range n, sinhc (s * (i + 1 : ℕ)) := by
  unfold qPochSelf
  have hterm : ∀ i ∈ range n, 1 - (Real.exp (-s) ^ 2) ^ (i + 1) =
      (2 * s) * Real.exp (-s) ^ (i + 1) * ((i + 1 : ℕ) : ℝ) * sinhc (s * (i + 1 : ℕ)) := by
    intro i _
    rw [one_sub_exp_pow_eq]
    unfold sinhc
    have hpos : (0 : ℝ) < s * ((i + 1 : ℕ) : ℝ) := mul_pos hs (by positivity)
    field_simp
  rw [prod_congr rfl hterm]
  simp only [prod_mul_distrib, prod_const, card_range, prod_pow_eq_pow_sum]
  rw [← Nat.cast_prod, prod_range_add_one_eq_factorial, mul_pow]

end QOU.Transcendental.SlotSinhHornSplit
