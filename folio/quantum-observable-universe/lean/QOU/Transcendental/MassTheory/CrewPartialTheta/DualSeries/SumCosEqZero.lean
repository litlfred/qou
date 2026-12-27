import QOU.Transcendental.MassTheory.CrewPartialTheta.RationalTwist

/-!
# Resurgence of partial theta series: the partial theta series and its dual: `sum_cos_eq_zero`

A step of `DualSeries`.

Archimedean step: T2 sum_cos_eq_zero
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

theorem sum_cos_eq_zero {N m : ℕ} (h0 : 0 < m) (h1 : m < N) :
    ∑ l ∈ Finset.range N, cos (2 * π * m * (l : ℤ) / N) = 0 := by
  have hN : (N : ℂ) ≠ 0 := by exact_mod_cast (h0.trans h1).ne'
  have key : ∀ ζ : ℂ, ζ ^ N = 1 → ζ ≠ 1 → ∑ l ∈ Finset.range N, ζ ^ l = 0 := fun ζ h2 h3 => by
    have h4 := geom_sum_mul ζ N
    rw [h2, sub_self] at h4
    exact (mul_eq_zero.1 h4).resolve_right (sub_ne_zero.2 h3)
  have hz : ∀ s : ℂ, s = 1 ∨ s = -1 → ∑ l ∈ Finset.range N, exp (s * (2 * π * I * m / N)) ^ l = 0 :=
    fun s hs => by
      refine key _ ?_ ?_
      · rw [← exp_nat_mul, exp_eq_one_iff]
        rcases hs with rfl | rfl
        · exact ⟨m, by push_cast; field_simp⟩
        · exact ⟨-m, by push_cast; field_simp⟩
      · rw [Ne, exp_eq_one_iff]
        rintro ⟨n, hn⟩
        have hp : (2 * π * I : ℂ) ≠ 0 := by simp [Real.pi_ne_zero]
        have h5 : s * m = n * N := by
          field_simp at hn
          linear_combination hn
        have h6 : (m : ℤ) = n * N ∨ -(m : ℤ) = n * N := by
          rcases hs with rfl | rfl
          · left; have : ((m : ℤ) : ℂ) = ((n * N : ℤ) : ℂ) := by push_cast; linear_combination h5
            exact_mod_cast this
          · right; have : ((-(m : ℤ) : ℤ) : ℂ) = ((n * N : ℤ) : ℂ) := by 
              push_cast; linear_combination h5
            exact_mod_cast this
        have h7 : (N : ℤ) ∣ m := by
          rcases h6 with h | h
          · exact ⟨n, by rw [h]; ring⟩
          · exact ⟨-n, by linear_combination -h⟩
        have := Nat.le_of_dvd h0 (Int.natCast_dvd_natCast.1 h7)
        omega
  have e : ∀ l ∈ Finset.range N, cos (2 * π * m * (l : ℤ) / N) =
      (exp (1 * (2 * π * I * m / N)) ^ l + exp (-1 * (2 * π * I * m / N)) ^ l) / 2 := fun l _ => by
    rw [cos, ← exp_nat_mul, ← exp_nat_mul]
    rw [show (l : ℂ) * (1 * (2 * π * I * m / N)) = 2 * π * m * (l : ℤ) / N * I by push_cast; ring,
      show (l : ℂ) * (-1 * (2 * π * I * m / N)) = -(2 * π * m * (l : ℤ) / N) * I by push_cast; ring]
  rw [Finset.sum_congr rfl e, ← Finset.sum_div, Finset.sum_add_distrib, hz 1 (Or.inl rfl),
    hz (-1) (Or.inr rfl)]
  simp

end MathlibExt.PartialTheta
