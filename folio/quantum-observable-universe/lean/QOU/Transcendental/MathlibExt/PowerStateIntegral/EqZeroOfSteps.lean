import QOU.Transcendental.MathlibExt.LatticeBlockRecursion
import QOU.Transcendental.QCalculus.GaroufalidisWheelerStateSeries.NormQLt

/-!
# A solution of the two difference equations that decays fast is zero

One step of `PowerStateIntegral.lean`.

The values at `ζ + m b + n b⁻¹` satisfy two recurrences of order three.

Archimedean step: T3 eq_zero_of_steps
-/

set_option autoImplicit false

namespace Complex.Faddeev

open MeasureTheory Filter Topology Set

open QOU.QCalculus.GaroufalidisWheelerSlash (e e_add)

/-- A function that satisfies the difference equations for `b` and `b⁻¹` on a strip and is `o(20⁻ᵏ)` along
`p + k(b⁻¹ − b)` vanishes near the left edge of the strip. -/
theorem eq_zero_of_steps {A D : ℕ} (hAD : A + D = 3) (hA : A ≠ 0) (hD : D ≠ 0) {b ζ : ℂ} (h1 : 0 < b.re)
    (h2 : 0 < b.im) (hire : b⁻¹.re = b.re) (F : ℂ → ℂ)
    (step : ∀ β, β = b ∨ β = b⁻¹ → ∀ z : ℂ, -(7 / 4 * A) * b.re < z.re → z.re + 3 * b.re < 7 / 4 * D * b.re →
      F z - 3 * F (z + β) + 3 * F (z + 2 * β) - F (z + 3 * β) = (-1) ^ A * e (-((z + A * β) * β)) * F (z + A * β))
    (decay : ∀ p : ℂ, Tendsto (fun k : ℕ => (20 : ℝ) ^ k * ‖F (p + k * (b⁻¹ - b))‖) atTop (𝓝 0))
    (l : -(7 / 4 * A) * b.re < ζ.re) (u : ζ.re + 5 * b.re < 7 / 4 * D * b.re) : F ζ = 0 := by
  have hb0 : b ≠ 0 := by rintro rfl; simp at h1
  have A3 : A < 3 := by omega
  obtain ⟨hq, hq'⟩ := QOU.QCalculus.GaroufalidisWheelerFigureEight.norm_q_lt h1 h2
  have pw : ∀ (x : ℂ) (k : ℕ), e (k * x) = e x ^ k := fun x k => by
    unfold e; rw [← exp_nat_mul]; congr 1; ring
  have int : ∀ k : ℤ, e k = 1 := fun k => by
    unfold e; exact exp_eq_one_iff.2 ⟨k, by push_cast; ring⟩
  have sg : ‖((-1 : ℂ)) ^ A‖ = 1 := by simp
  have fin := LatticeRecursion.block_eq_zero_of_recurrence (E := ℂ) (r := 3) (c := 3) (M := 20)
    (a := fun m n => F (ζ + m * b + n * b⁻¹))
    (δ := fun k => ‖e (-((ζ + (A - 1) * b) * b))‖ * ‖e (b ^ 2)‖ ^ k)
    (δ' := fun k => ‖e (-((ζ + A * b⁻¹) * b⁻¹))‖ * ‖e (-1 / b ^ 2)‖ ^ k)
    (by norm_num) (by norm_num) (fun k => by positivity) (fun k => by positivity)
    (fun k j hj => by
      have hj' : (j : ℝ) ≤ 2 := by exact_mod_cast Nat.le_of_lt_succ hj
      have j0 : (0 : ℝ) ≤ j := j.cast_nonneg
      have rr : (ζ + ((-k - 1 : ℤ) : ℂ) * b + ((k + 1 + j : ℤ) : ℂ) * b⁻¹).re = ζ.re + j * b.re := by
        simp [hire]; ring
      have m2 := mul_le_mul_of_nonneg_right hj' h1.le
      have m1 := mul_nonneg j0 h1.le
      have S := step b (Or.inl rfl) (ζ + ((-k - 1 : ℤ) : ℂ) * b + ((k + 1 + j : ℤ) : ℂ) * b⁻¹)
        (by rw [rr]; linarith) (by rw [rr]; linarith)
      have en : ‖e (-((ζ + ((-k - 1 : ℤ) : ℂ) * b + ((k + 1 + j : ℤ) : ℂ) * b⁻¹ + A * b) * b))‖ =
          ‖e (-((ζ + (A - 1) * b) * b))‖ * ‖e (b ^ 2)‖ ^ k := by
        rw [← norm_pow, ← pw, ← norm_mul, ← e_add]
        rw [show -((ζ + ((-k - 1 : ℤ) : ℂ) * b + ((k + 1 + j : ℤ) : ℂ) * b⁻¹ + A * b) * b) =
          -((ζ + (A - 1) * b) * b) + k * b ^ 2 + ((-(k + 1 + j) : ℤ) : ℂ) by push_cast; field_simp; ring, e_add _ (Int.cast _),
          int, mul_one]
      beta_reduce
      rw [← en]
      simp only [Finset.sum_range_succ, Finset.sum_range_zero, zero_add]
      have x0 : ζ + ((-k - 1 + (0 : ℕ) : ℤ) : ℂ) * b + ((k + 1 + j : ℤ) : ℂ) * b⁻¹ =
        ζ + ((-k - 1 : ℤ) : ℂ) * b + ((k + 1 + j : ℤ) : ℂ) * b⁻¹ := by push_cast; ring
      have x1 : ζ + ((-k - 1 + (1 : ℕ) : ℤ) : ℂ) * b + ((k + 1 + j : ℤ) : ℂ) * b⁻¹ =
        ζ + ((-k - 1 : ℤ) : ℂ) * b + ((k + 1 + j : ℤ) : ℂ) * b⁻¹ + b := by push_cast; ring
      have x2 : ζ + ((-k - 1 + (2 : ℕ) : ℤ) : ℂ) * b + ((k + 1 + j : ℤ) : ℂ) * b⁻¹ =
        ζ + ((-k - 1 : ℤ) : ℂ) * b + ((k + 1 + j : ℤ) : ℂ) * b⁻¹ + 2 * b := by push_cast; ring
      have x3 : ζ + ((-k - 1 + (3 : ℕ) : ℤ) : ℂ) * b + ((k + 1 + j : ℤ) : ℂ) * b⁻¹ =
        ζ + ((-k - 1 : ℤ) : ℂ) * b + ((k + 1 + j : ℤ) : ℂ) * b⁻¹ + 3 * b := by push_cast; ring
      rw [x0, x1, x2, x3]
      generalize ζ + ((-k - 1 : ℤ) : ℂ) * b + ((k + 1 + j : ℤ) : ℂ) * b⁻¹ = z at S ⊢
      have E : F (z + 3 * b) = F z - 3 * F (z + b) + 3 * F (z + 2 * b) -
          (-1) ^ A * e (-((z + A * b) * b)) * F (z + A * b) := by linear_combination -S
      have t4 : ‖F (z + A * b)‖ ≤ ‖F z‖ + ‖F (z + b)‖ + ‖F (z + 2 * b)‖ := by
        have n0 := norm_nonneg (F z)
        have n1 := norm_nonneg (F (z + b))
        have n2 := norm_nonneg (F (z + 2 * b))
        obtain rfl | rfl : A = 1 ∨ A = 2 := by omega
        · rw [Nat.cast_one, one_mul]; linarith
        · rw [Nat.cast_ofNat]; linarith
      rw [E]
      refine (norm_sub_le _ _).trans ?_
      have n1 := norm_add_le (F z - 3 * F (z + b)) (3 * F (z + 2 * b))
      have n2 := norm_sub_le (F z) (3 * F (z + b))
      rw [norm_mul, norm_ofNat] at n1 n2
      rw [norm_mul, norm_mul, sg, one_mul]
      have := mul_le_mul_of_nonneg_left t4 (norm_nonneg (e (-((z + A * b) * b))))
      have n0 := norm_nonneg (F z)
      linarith)
    (fun k i hi => by
      have hi' : (i : ℝ) ≤ 2 := by exact_mod_cast Nat.le_of_lt_succ hi
      have i0 : (0 : ℝ) ≤ i := i.cast_nonneg
      have rr : (ζ + ((-k + i : ℤ) : ℂ) * b + ((k : ℤ) : ℂ) * b⁻¹).re = ζ.re + i * b.re := by
        simp [hire]; ring
      have m2 := mul_le_mul_of_nonneg_right hi' h1.le
      have m1 := mul_nonneg i0 h1.le
      have S := step b⁻¹ (Or.inr rfl) (ζ + ((-k + i : ℤ) : ℂ) * b + ((k : ℤ) : ℂ) * b⁻¹)
        (by rw [rr]; linarith) (by rw [rr]; linarith)
      have en : ‖e (-((ζ + ((-k + i : ℤ) : ℂ) * b + ((k : ℤ) : ℂ) * b⁻¹ + A * b⁻¹) * b⁻¹))‖ =
          ‖e (-((ζ + A * b⁻¹) * b⁻¹))‖ * ‖e (-1 / b ^ 2)‖ ^ k := by
        rw [← norm_pow, ← pw, ← norm_mul, ← e_add]
        rw [show -((ζ + ((-k + i : ℤ) : ℂ) * b + ((k : ℤ) : ℂ) * b⁻¹ + A * b⁻¹) * b⁻¹) =
          -((ζ + A * b⁻¹) * b⁻¹) + k * (-1 / b ^ 2) + ((k - i : ℤ) : ℂ) by push_cast; field_simp; ring, e_add _ (Int.cast _),
          int, mul_one]
      beta_reduce
      rw [← en]
      simp only [Finset.sum_range_succ, Finset.sum_range_zero, zero_add]
      have x1 : ζ + ((-k + i : ℤ) : ℂ) * b + ((k + 1 + (0 : ℕ) : ℤ) : ℂ) * b⁻¹ =
        ζ + ((-k + i : ℤ) : ℂ) * b + ((k : ℤ) : ℂ) * b⁻¹ + b⁻¹ := by push_cast; ring
      have x2 : ζ + ((-k + i : ℤ) : ℂ) * b + ((k + 1 + (1 : ℕ) : ℤ) : ℂ) * b⁻¹ =
        ζ + ((-k + i : ℤ) : ℂ) * b + ((k : ℤ) : ℂ) * b⁻¹ + 2 * b⁻¹ := by push_cast; ring
      have x3 : ζ + ((-k + i : ℤ) : ℂ) * b + ((k + 1 + (2 : ℕ) : ℤ) : ℂ) * b⁻¹ =
        ζ + ((-k + i : ℤ) : ℂ) * b + ((k : ℤ) : ℂ) * b⁻¹ + 3 * b⁻¹ := by push_cast; ring
      rw [x1, x2, x3]
      generalize ζ + ((-k + i : ℤ) : ℂ) * b + ((k : ℤ) : ℂ) * b⁻¹ = z at S ⊢
      have E : F z = 3 * F (z + b⁻¹) - 3 * F (z + 2 * b⁻¹) + F (z + 3 * b⁻¹) +
          (-1) ^ A * e (-((z + A * b⁻¹) * b⁻¹)) * F (z + A * b⁻¹) := by linear_combination S
      have t4 : ‖F (z + A * b⁻¹)‖ ≤ ‖F (z + b⁻¹)‖ + ‖F (z + 2 * b⁻¹)‖ + ‖F (z + 3 * b⁻¹)‖ := by
        have n0 := norm_nonneg (F (z + 3 * b⁻¹))
        have n1 := norm_nonneg (F (z + b⁻¹))
        have n2 := norm_nonneg (F (z + 2 * b⁻¹))
        obtain rfl | rfl : A = 1 ∨ A = 2 := by omega
        · rw [Nat.cast_one, one_mul]; linarith
        · rw [Nat.cast_ofNat]; linarith
      rw [E]
      refine (norm_add_le _ _).trans ?_
      have n1 := norm_add_le (3 * F (z + b⁻¹) - 3 * F (z + 2 * b⁻¹)) (F (z + 3 * b⁻¹))
      have n2 := norm_sub_le (3 * F (z + b⁻¹)) (3 * F (z + 2 * b⁻¹))
      rw [norm_mul, norm_mul, norm_ofNat] at n2
      rw [norm_mul, norm_mul, sg, one_mul]
      have := mul_le_mul_of_nonneg_left t4 (norm_nonneg (e (-((z + A * b⁻¹) * b⁻¹))))
      have n0 := norm_nonneg (F (z + 3 * b⁻¹))
      linarith)
    (by simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one (norm_nonneg _) hq).const_mul _)
    (by simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one (norm_nonneg _) hq').const_mul _)
    (fun i j _ _ => (decay (ζ + i * b + j * b⁻¹)).congr fun k => by
      congr 3; push_cast; ring) 0 0 (by norm_num) (by norm_num)
  simpa using fin

end Complex.Faddeev
