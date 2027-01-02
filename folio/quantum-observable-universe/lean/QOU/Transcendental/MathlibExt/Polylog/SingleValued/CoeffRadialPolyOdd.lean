import QOU.Transcendental.MathlibExt.Polylog.SingleValued.CorrectedPolylogRadialTaylor
import QOU.Transcendental.MathlibExt.Polylog.SingleValued.SvPartBoundaryPolylogZero
import MathlibExt.AlternatingConvolution

/-!
# `SingleValued`, `coeff_radialPoly_ramakrishnanCoeff_odd`

One archimedean step of the identification of the `q → 1` limit of the `q`-polylogarithms; the overview is in `SingleValued.lean`.

Archimedean step: T2 coeff_radialPoly_ramakrishnanCoeff_odd
-/

set_option autoImplicit false

namespace Polylog
open Complex Filter Topology Asymptotics

/-- All odd coefficients of the Taylor polynomial of `D_n` at a point of the unit circle vanish. -/
theorem coeff_radialPoly_ramakrishnanCoeff_odd (n : ℕ) {u : ℂ} (hu : ‖u‖ = 1) (h1 : u ≠ 1) {k : ℕ} (hk : Odd k) :
    (radialPoly n (ramakrishnanCoeff n) u).coeff k = 0 := by
  have he : ∀ k : ℕ, (k.factorial : ℝ) * (1 / (k.factorial : ℝ)) = 1 := fun k => mul_one_div_cancel (by exact_mod_cast k.factorial_ne_zero)
  have hc : ∀ m ≤ n, ∀ r ∈ Finset.range m, ramakrishnanCoeff n r * (1 / ((k - r).factorial : ℝ)) = (-1) ^ r * (1 / (r.factorial : ℝ)) * (1 / ((k - r).factorial : ℝ)) :=
    fun m hm r hr => by rw [ramakrishnanCoeff, if_pos ((Finset.mem_range.1 hr).trans_le hm), div_eq_mul_one_div]
  rw [radialPoly, MathlibExt.coeff_sum_monomial]
  rcases lt_trichotomy n k with h | rfl | h
  · rw [if_neg h.not_ge]
  · have hn : ¬Even n := Nat.not_even_iff_odd.2 hk
    have h2 : svPart n 1 = 1 := by rw [svPart, if_neg hn]; simp
    rw [if_pos le_rfl, radialCoeff, MathlibExt.sum_filter_le_self, if_pos rfl, Nat.sub_self, svPart_boundaryPolylog_zero hn hu h1, h2,
      Finset.sum_congr rfl (hc n le_rfl), MathlibExt.sum_alternating_mul_lt he hk.pos, hk.neg_one_pow, ramakrishnanCoeff, if_neg (lt_irrefl _)]
    have : (n.factorial : ℝ) ≠ 0 := by exact_mod_cast n.factorial_ne_zero
    field_simp; ring
  · rw [if_pos h.le, radialCoeff, MathlibExt.sum_filter_le h, if_neg h.ne', add_zero, Finset.sum_congr rfl (hc (k + 1) h),
      MathlibExt.sum_alternating_mul he, if_neg hk.pos.ne', mul_zero]

end Polylog
