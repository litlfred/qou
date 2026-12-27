import QOU.Transcendental.MathlibExt.Polylog.SingleValued.ReflectedPolylogInv

/-!
# `SingleValued`, `reflectedPolylog_eq_sum`

One archimedean step of the identification of the `q → 1` limit of the `q`-polylogarithms; the overview is in `SingleValued.lean`.

Archimedean step: T2 reflectedPolylog_eq_sum
-/

set_option autoImplicit false

namespace Polylog
open Complex Filter Topology Asymptotics

/-- If `c(x) eˣ` is even below degree `n`, with coefficients `b`, and the last coefficient is adjusted, the corrected function on the disc is the
combination of the functions `log ^ i · D_{n-i}` with coefficients `b`. -/
theorem correctedPolylog_eq_sum {n : ℕ} {c b : ℕ → ℝ}
    (hc : ∀ r < n, c r = ∑ i ∈ (Finset.range (r + 1)).filter Even, b i * ((-1) ^ (r - i) / ((r - i).factorial : ℝ)))
    (hcn : ¬Even n → c n = ∑ i ∈ (Finset.range n).filter Even, b i * (1 / (2 * ((n - i).factorial : ℝ)))) (z : ℂ) :
    correctedPolylog n c z =
      ∑ i ∈ (Finset.range n).filter Even, b i * Real.log ‖z‖ ^ i * correctedPolylog (n - i) (ramakrishnanCoeff (n - i)) z := by
  have hp : ∀ i ∈ (Finset.range n).filter Even, svPart (n - i) = svPart n := fun i hi => by
    obtain ⟨h1, h2⟩ := Finset.mem_filter.1 hi
    have h3 : Even (n - i) ↔ Even n := by rw [Nat.even_sub (Finset.mem_range.1 h1).le]; simp [h2]
    simp only [svPart, h3]
  set l := Real.log ‖z‖
  have hr : ∀ i ∈ (Finset.range n).filter Even, b i * l ^ i * correctedPolylog (n - i) (ramakrishnanCoeff (n - i)) z =
      svPart n (∑ r ∈ Finset.range n, (((if i ≤ r then b i * ((-1) ^ (r - i) / ((r - i).factorial : ℝ)) else 0) * l ^ r : ℝ) : ℂ) * polylog (n - r) z) +
        svPart n ((b i * (1 / (2 * ((n - i).factorial : ℝ))) * l ^ n : ℝ) : ℂ) := fun i hi => by
    have hin := (Finset.mem_range.1 (Finset.mem_filter.1 hi).1)
    rw [correctedPolylog, hp i hi, ← svPart_ofReal_mul, mul_add, map_add]
    congr 2
    · conv_rhs => rw [show n = i + (n - i) by omega, Finset.sum_range_add]
      rw [Finset.sum_eq_zero (s := Finset.range i), zero_add, Finset.mul_sum]
      · refine Finset.sum_congr rfl fun r hr => ?_
        rw [ramakrishnanCoeff, if_pos (Finset.mem_range.1 hr), if_pos (Nat.le_add_right _ _), Nat.add_sub_cancel_left,
          show i + (n - i) - (i + r) = n - i - r by omega]
        push_cast; ring
      · intro r hr
        rw [if_neg (by have := Finset.mem_range.1 hr; omega)]; simp
    · rw [ramakrishnanCoeff, if_neg (lt_irrefl _), ← ofReal_mul]
      congr 1
      have : l ^ n = l ^ i * l ^ (n - i) := by rw [← pow_add, Nat.add_sub_cancel' hin.le]
      rw [this]; ring
  rw [Finset.sum_congr rfl hr, Finset.sum_add_distrib, ← map_sum, Finset.sum_comm, correctedPolylog, map_add]
  congr 1
  · congr 1
    refine Finset.sum_congr rfl fun r hr => ?_
    rw [← Finset.sum_mul, ← ofReal_sum, ← Finset.sum_mul]
    congr 3
    rw [hc r (Finset.mem_range.1 hr), ← Finset.sum_filter, Finset.filter_filter]
    refine Finset.sum_congr ?_ fun _ _ => rfl
    ext i
    have := Finset.mem_range.1 hr
    simp only [Finset.mem_filter, Finset.mem_range]
    constructor
    · rintro ⟨h1, h2⟩; exact ⟨by omega, h2, by omega⟩
    · rintro ⟨h1, h2, h3⟩; exact ⟨by omega, h2⟩
  · by_cases h : Even n
    · have h0 : ∀ x : ℝ, svPart n (x : ℂ) = 0 := fun x => by rw [svPart, if_pos h]; simp
      simp only [h0, Finset.sum_const_zero]
    · rw [← map_sum, ← ofReal_sum, hcn h, Finset.sum_mul]

/-- The same on the whole plane. -/
theorem reflectedPolylog_eq_sum {n : ℕ} {c b : ℕ → ℝ}
    (hc : ∀ r < n, c r = ∑ i ∈ (Finset.range (r + 1)).filter Even, b i * ((-1) ^ (r - i) / ((r - i).factorial : ℝ)))
    (hcn : ¬Even n → c n = ∑ i ∈ (Finset.range n).filter Even, b i * (1 / (2 * ((n - i).factorial : ℝ)))) (z : ℂ) :
    reflectedPolylog n c z = ∑ i ∈ (Finset.range n).filter Even, b i * Real.log ‖z‖ ^ i * singleValued (n - i) z := by
  simp only [reflectedPolylog, singleValued]
  split_ifs with h
  · exact correctedPolylog_eq_sum hc hcn z
  · rw [correctedPolylog_eq_sum hc hcn, Finset.mul_sum]
    refine Finset.sum_congr rfl fun i hi => ?_
    obtain ⟨h1, h2⟩ := Finset.mem_filter.1 hi
    have h3 : (-1 : ℝ) ^ (n + 1) = (-1) ^ (n - i + 1) := by
      conv_lhs => rw [show n + 1 = i + (n - i + 1) by have := Finset.mem_range.1 h1; omega, pow_add, h2.neg_one_pow, one_mul]
    rw [norm_inv, Real.log_inv, h2.neg_pow, h3]; ring

end Polylog
