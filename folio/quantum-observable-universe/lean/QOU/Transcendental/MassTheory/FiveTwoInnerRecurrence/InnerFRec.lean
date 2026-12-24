import QOU.Transcendental.MassTheory.FiveTwoInnerRecurrence.QPochZNeZero

/-!
# `FiveTwoInnerRecurrence`, step 4 of 6: `innerF_rec`

Split from `QOU.Transcendental.MassTheory.FiveTwoInnerRecurrence` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoInnerRecurrence.lean`.

Archimedean step: T1 innerF_rec
-/

namespace QOU.Knot.FiveTwoHorn
open Real QOU.Archimedean QOU.Knot.FigureEightVolume

/-- The inner (j-)sum of Ohtsuki's 5₂ sum, completed to the full range:
`F(y) = Σ_{j<N} y^j / (ζ;ζ)_j²`. -/
noncomputable def innerF (N : ℕ) (y : ℂ) : ℂ :=
  ∑ j ∈ Finset.range N, y ^ j / qPochZ N j ^ 2

/-- **The cyclic recurrence.** On `y^N = 1`,
`(1 − y)F(y) − 2F(ζy) + F(ζ²y) = −1/N²`. -/
theorem innerF_rec {N : ℕ} (hN : N ≠ 0) {y : ℂ} (hy : y ^ N = 1) :
    (1 - y) * innerF N y - 2 * innerF N (zetaN N * y) + innerF N (zetaN N ^ 2 * y)
      = -1 / (N : ℂ) ^ 2 := by
  obtain ⟨M, rfl⟩ : ∃ M, N = M + 1 := ⟨N - 1, by omega⟩
  set z := zetaN (M + 1)
  set c : ℕ → ℂ := fun j => 1 / qPochZ (M + 1) j ^ 2 with hc
  have hshift : ∀ j, j < M → c (j + 1) * (1 - z ^ (j + 1)) ^ 2 = c j := by
    intro j hj
    have h1 := qPochZ_ne_zero (N := M + 1) (j := j) (by omega)
    have h2 := qPochZ_ne_zero (N := M + 1) (j := j + 1) (by omega)
    have h3 : (1 - z ^ (j + 1)) ≠ 0 := by
      intro h0; apply h2; rw [show qPochZ (M + 1) (j + 1) = qPochZ (M + 1) j * (1 - z ^ (j + 1)) from QOU.Core.geomPoch_sub_succ z j, h0, mul_zero]
    simp only [hc]
    rw [show qPochZ (M + 1) (j + 1) = qPochZ (M + 1) j * (1 - z ^ (j + 1)) from QOU.Core.geomPoch_sub_succ z j]; field_simp
    all_goals exact div_self (pow_ne_zero 2 h3)
  have hF : ∀ w : ℂ, innerF (M + 1) w = ∑ j ∈ Finset.range (M + 1), c j * w ^ j := by
    intro w; unfold innerF; refine Finset.sum_congr rfl (fun j _ => ?_); simp only [hc]; ring
  have hend : c M = 1 / ((M + 1 : ℕ) : ℂ) ^ 2 := by
    have he := qPochZ_endpoint (N := M + 1) (by omega)
    rw [Nat.add_sub_cancel] at he
    simp only [hc]; rw [he]
  -- combine termwise
  have hterm : ∀ j, (1 - y) * (c j * y ^ j) - 2 * (c j * (z * y) ^ j) + c j * (z ^ 2 * y) ^ j
      = c j * (1 - z ^ j) ^ 2 * y ^ j - y * (c j * y ^ j) := by
    intro j; rw [mul_pow, mul_pow, ← pow_mul, mul_comm 2 j, pow_mul]; ring
  rw [hF, hF, hF, Finset.mul_sum, Finset.mul_sum, ← Finset.sum_sub_distrib, ← Finset.sum_add_distrib]
  rw [Finset.sum_congr rfl (fun j _ => hterm j), Finset.sum_sub_distrib, ← Finset.mul_sum]
  rw [Finset.sum_range_succ' (fun j => c j * (1 - z ^ j) ^ 2 * y ^ j)]
  simp only [pow_zero, sub_self, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow,
    mul_zero, zero_mul, add_zero]
  rw [Finset.sum_range_succ (fun j => c j * y ^ j)]
  have hs : ∑ j ∈ Finset.range M, c (j + 1) * (1 - z ^ (j + 1)) ^ 2 * y ^ (j + 1)
      = y * ∑ j ∈ Finset.range M, c j * y ^ j := by
    rw [Finset.mul_sum]; refine Finset.sum_congr rfl (fun j hj => ?_)
    rw [hshift j (Finset.mem_range.mp hj)]; ring
  rw [hs, hend]
  have hyM : y * y ^ M = 1 := by rw [← pow_succ']; exact hy
  linear_combination (-1 / ((M + 1 : ℕ) : ℂ) ^ 2) * hyM

end QOU.Knot.FiveTwoHorn
