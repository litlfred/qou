import QOU.Transcendental.MathlibExt.Polylog.SingleValued.CorrectedPolylogRadialTaylor
import MathlibExt.ExpMulEvenCoefficients

/-!
# `SingleValued`, `coeff_radialPoly_ramakrishnanCoeff_odd`

One archimedean step of the identification of the `q → 1` limit of the `q`-polylogarithms; the overview is in `SingleValued.lean`.

Archimedean step: T2 coeff_radialPoly_ramakrishnanCoeff_odd
-/

set_option autoImplicit false

namespace Polylog
open Complex Filter Topology Asymptotics

/-- `Re (u / (1 - u)) = -1/2` on the unit circle. -/
theorem svPart_boundaryPolylog_zero {n : ℕ} (hn : ¬Even n) {u : ℂ} (hu : ‖u‖ = 1) (h1 : u ≠ 1) :
    svPart n (boundaryPolylog 0 u) = -(1 / 2) := by
  have hs : u.re * u.re + u.im * u.im = 1 := by
    rw [← normSq_apply, normSq_eq_norm_sq, hu, one_pow]
  have hr : 1 - u.re ≠ 0 := by
    have h2 := one_sub_mem_slitPlane hu h1
    intro h
    have h3 : u.im = 0 := by nlinarith [mul_self_nonneg u.im]
    rw [mem_slitPlane_iff] at h2
    simp [h, h3] at h2
  rw [svPart, if_neg hn, reLm_coe, boundaryPolylog, div_re]
  have h4 : normSq (1 - u) = 2 * (1 - u.re) := by rw [normSq_apply]; simp; linear_combination hs
  rw [h4]
  simp
  field_simp
  linear_combination -hs

theorem svPart_one (n : ℕ) : svPart n 1 = if Even n then 0 else 1 := by
  unfold svPart; split_ifs <;> simp

theorem sum_filter_le {n k : ℕ} (hk : k < n) (f : ℕ → ℝ) :
    ∑ r ∈ (Finset.range n).filter (· ≤ k), f r = ∑ r ∈ Finset.range (k + 1), f r :=
  Finset.sum_congr (by ext; simp; omega) fun _ _ => rfl

theorem sum_filter_le_self (n : ℕ) (f : ℕ → ℝ) :
    ∑ r ∈ (Finset.range n).filter (· ≤ n), f r = ∑ r ∈ Finset.range n, f r :=
  Finset.sum_congr (by ext; simp; omega) fun _ _ => rfl

theorem sum_neg_one_pow_real {k : ℕ} (hk : 0 < k) :
    ∑ r ∈ Finset.range (k + 1), ((-1) ^ r / (r.factorial : ℝ)) * (1 / ((k - r).factorial : ℝ)) = 0 := by
  have := congrArg (fun x : ℚ => (x : ℝ)) (MathlibExt.sum_neg_one_pow_div_factorial hk)
  push_cast at this
  exact this

/-- The same sum without its last term. -/
theorem sum_neg_one_pow_real' {k : ℕ} (hk : 0 < k) :
    ∑ r ∈ Finset.range k, ((-1) ^ r / (r.factorial : ℝ)) * (1 / ((k - r).factorial : ℝ)) = -((-1) ^ k / k.factorial) := by
  have := sum_neg_one_pow_real hk
  rw [Finset.sum_range_succ, Nat.sub_self, Nat.factorial_zero, Nat.cast_one, div_one, mul_one] at this
  linarith

/-- All odd coefficients of the Taylor polynomial of `D_n` at a point of the unit circle vanish. -/
theorem coeff_radialPoly_ramakrishnanCoeff_odd (n : ℕ) {u : ℂ} (hu : ‖u‖ = 1) (h1 : u ≠ 1) {k : ℕ} (hk : Odd k) :
    (radialPoly n (ramakrishnanCoeff n) u).coeff k = 0 := by
  rcases lt_trichotomy n k with h | rfl | h
  · exact coeff_radialPoly_of_lt n _ u h
  · have hn : ¬Even n := Nat.not_even_iff_odd.2 hk
    rw [coeff_radialPoly n _ u le_rfl, sum_filter_le_self, if_pos rfl, Nat.sub_self, svPart_boundaryPolylog_zero hn hu h1, svPart_one,
      if_neg hn, Finset.sum_congr rfl fun r hr => by rw [ramakrishnanCoeff, if_pos (Finset.mem_range.1 hr)], sum_neg_one_pow_real' hk.pos,
      hk.neg_one_pow, ramakrishnanCoeff, if_neg (lt_irrefl _)]
    have : (n.factorial : ℝ) ≠ 0 := by exact_mod_cast n.factorial_ne_zero
    field_simp; ring
  · rw [coeff_radialPoly n _ u h.le, sum_filter_le h, if_neg h.ne', add_zero, Finset.sum_congr rfl fun r hr => by
      rw [ramakrishnanCoeff, if_pos (by have := Finset.mem_range.1 hr; omega)], sum_neg_one_pow_real hk.pos, mul_zero]

end Polylog
