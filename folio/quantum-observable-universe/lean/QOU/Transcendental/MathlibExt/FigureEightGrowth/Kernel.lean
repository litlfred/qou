import QOU.Transcendental.MathlibExt.FigureEightGrowth.Kernel.NormCschRemLePrime

/-!
# The kernel `1/(2 sinh (s/2)) - 1/s`

On a ray in the right half-plane the kernel is at most `C t` and at most `C / t`.

Source: H. Murakami, *The colored Jones polynomial, the Chern–Simons invariant, and the Reidemeister
torsion of the figure-eight knot* [murakami-h2011]. The proof here is not the one of the source,
which uses an integral of the quantum dilogarithm.

Archimedean step: T3 exists_cschRem_ray
-/

set_option autoImplicit false

open Complex Filter Topology
open MathlibExt.QPochhammerTheta (qPochInf)
open QOU.MathlibExt (cLiTwo)

namespace MathlibExt.FigureEightGrowth

/-- the bound on a ray -/
theorem exists_cschRem_ray {ξ : ℂ} (hξ : 0 < ξ.re) :
    ∃ C : ℝ, 0 < C ∧ ∀ t : ℝ, 0 < t → ‖cschRem (t * ξ)‖ ≤ C * t ∧ ‖cschRem (t * ξ)‖ ≤ C / t := by
  have hp : 0 < ‖ξ‖ := hξ.trans_le (re_le_norm ξ)
  refine ⟨‖ξ‖ + 2 / ξ.re + 2 * ‖ξ‖ ^ 2 / ξ.re, by positivity, fun t ht => ?_⟩
  have hr : ((t : ℂ) * ξ).re = t * ξ.re := by simp
  have hn : ‖(t : ℂ) * ξ‖ = t * ‖ξ‖ := by simp [abs_of_pos ht]
  have a := norm_cschRem_le' (s := t * ξ) (by rw [hr]; positivity)
  rw [hr] at a
  have a' : 2 / (t * ξ.re) = 2 / ξ.re / t := by field_simp
  constructor
  · by_cases h : t * ‖ξ‖ ≤ 1
    · have := norm_cschRem_le (s := t * ξ) (by rw [hr]; positivity) (by rw [hn]; exact h)
      rw [hn] at this
      have h3 : 0 ≤ (2 / ξ.re + 2 * ‖ξ‖ ^ 2 / ξ.re) * t := by positivity
      nlinarith
    · push_neg at h
      refine a.trans ?_
      have h3 : 2 / (t * ξ.re) ≤ 2 * ‖ξ‖ ^ 2 / ξ.re * t := by
        rw [div_le_iff₀ (by positivity)]
        have : 2 * ‖ξ‖ ^ 2 / ξ.re * t * (t * ξ.re) = 2 * (t * ‖ξ‖) ^ 2 := by field_simp
        rw [this]; nlinarith
      have h4 : 0 ≤ (‖ξ‖ + 2 / ξ.re) * t := by positivity
      nlinarith
  · refine a.trans ?_
    rw [a']
    gcongr
    have : 0 ≤ 2 * ‖ξ‖ ^ 2 / ξ.re := by positivity
    linarith

end MathlibExt.FigureEightGrowth
