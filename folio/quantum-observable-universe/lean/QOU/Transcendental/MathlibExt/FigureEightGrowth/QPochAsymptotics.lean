import QOU.Transcendental.MathlibExt.FigureEightGrowth.QPochAsymptotics.SumMinBound

/-!
# Uniform asymptotics of the infinite product

For `h = ξ/N` with `Re ξ > 0`, `(x e^{-h/2}; e^{-h})_∞ = exp (-Li₂(x)/h - r)`, where `r` is bounded
on
the closed unit disc and `O(1/N)` on each smaller disc.

Source: H. Murakami, *The colored Jones polynomial, the Chern–Simons invariant, and the Reidemeister
torsion of the figure-eight knot* [murakami-h2011]. The proof here is not the one of the source,
which uses an integral of the quantum dilogarithm.

Archimedean step: T3 qPochInf_half_asymp
-/

set_option autoImplicit false

open Complex Filter Topology
open MathlibExt.QPochhammerTheta (qPochInf)
open QOU.MathlibExt (cLiTwo cLiTwoCoeff)

namespace MathlibExt.FigureEightGrowth

/-- **Uniform asymptotics of the infinite product**, for `h = ξ/N`: on the closed unit disc
the remainder is bounded, and on a smaller disc it is `O(1/N)`. -/
theorem qPochInf_half_asymp {ξ : ℂ} (hξ : 0 < ξ.re) :
    ∃ C : ℝ, 0 < C ∧ ∀ N : ℕ, 0 < N → ∀ x : ℂ, ‖x‖ ≤ 1 →
      ∃ r : ℂ, qPochInf (x * exp (-(ξ / N / 2))) (exp (-(ξ / N))) =
          exp (-(cLiTwo x / (ξ / N)) - r) ∧ ‖r‖ ≤ C ∧ (‖x‖ < 1 → ‖r‖ ≤ C / N / (1 - ‖x‖)) := by
  obtain ⟨C, hC, hb⟩ := exists_cschRem_ray hξ
  refine ⟨4 * C, by positivity, fun N hN x hx => ?_⟩
  have hN' : (0 : ℝ) < N := by exact_mod_cast hN
  have hh : 0 < (ξ / N).re := by
    rw [← Complex.ofReal_natCast, Complex.div_ofReal_re]; positivity
  obtain ⟨r, hr, he⟩ := qPochInf_half_eq hh hx
  have key : ∀ m : ℕ, m ≠ 0 → ‖cschRem (m * (ξ / N))‖ ≤ C * (m / N) ∧
      ‖cschRem (m * (ξ / N))‖ ≤ C / (m / N) := fun m hm => by
    have hm' : (0 : ℝ) < m := by exact_mod_cast Nat.pos_of_ne_zero hm
    have := hb (m / N) (by positivity)
    have e : (((m / N : ℝ)) : ℂ) * ξ = m * (ξ / N) := by push_cast; ring
    rwa [e] at this
  refine ⟨r, he, ?_, fun hx1 => ?_⟩
  · obtain ⟨hs, hs4⟩ := sum_min_bound N hN
    rw [← hr.tsum_eq]
    refine (tsum_of_norm_bounded (hs.hasSum.mul_left C) fun m => ?_).trans (by nlinarith)
    rcases eq_or_ne m 0 with rfl | hm
    · simp
    · have hm' : (0 : ℝ) < m := by exact_mod_cast Nat.pos_of_ne_zero hm
      rw [if_neg hm, norm_mul, norm_div, norm_pow, Complex.norm_natCast,
          mul_min_of_nonneg _ _ hC.le]
      have h1 : ‖x‖ ^ m / m ≤ 1 / m := by gcongr; exact pow_le_one₀ (norm_nonneg _) hx
      refine le_min ?_ ?_
      · refine (mul_le_mul h1 (key m hm).1 (norm_nonneg _) (by positivity)).trans (le_of_eq ?_)
        field_simp
      · refine (mul_le_mul h1 (key m hm).2 (norm_nonneg _) (by positivity)).trans (le_of_eq ?_)
        field_simp
  · rw [← hr.tsum_eq]
    have hg := (hasSum_geometric_of_lt_one (norm_nonneg x) hx1).mul_left (C / N)
    refine (tsum_of_norm_bounded hg fun m => ?_).trans ?_
    · rcases eq_or_ne m 0 with rfl | hm
      · simp; positivity
      · have hm' : (0 : ℝ) < m := by exact_mod_cast Nat.pos_of_ne_zero hm
        rw [norm_mul, norm_div, norm_pow, Complex.norm_natCast]
        refine (mul_le_mul_of_nonneg_left (key m hm).1 (by positivity)).trans (le_of_eq ?_)
        field_simp
    · rw [← div_eq_mul_inv]
      have : 0 < 1 - ‖x‖ := by linarith
      gcongr
      linarith

end MathlibExt.FigureEightGrowth
