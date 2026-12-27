import QOU.Transcendental.MathlibExt.FigureEightGrowth.QPochAsymptotics.HasSumCLiTwo

/-!
# Uniform asymptotics of the infinite product: `qPochInf_half_eq`

A step of `QPochAsymptotics`.

Archimedean step: T3 qPochInf_half_eq
-/

set_option autoImplicit false

open Complex Filter Topology
open MathlibExt.QPochhammerTheta (qPochInf)
open QOU.MathlibExt (cLiTwo cLiTwoCoeff)

namespace MathlibExt.FigureEightGrowth

/-- `(x e^{-h/2}; e^{-h})_∞ = exp (-Li₂(x)/h + r)` with `r` an explicit series. -/
theorem qPochInf_half_eq {h x : ℂ} (hh : 0 < h.re) (hx : ‖x‖ ≤ 1) :
    ∃ r : ℂ, HasSum (fun m : ℕ => x ^ m / m * cschRem (m * h)) r ∧
      qPochInf (x * exp (-(h / 2))) (exp (-h)) = exp (-(cLiTwo x / h) - r) := by
  obtain ⟨L, hL, he⟩ := qPochInf_half hh hx
  refine ⟨L - cLiTwo x / h, ?_, ?_⟩
  · convert hL.sub ((hasSum_cLiTwo hx).div_const h) using 1
    funext m
    unfold cschRem
    rcases Nat.eq_zero_or_pos m with rfl | hm
    · simp
    · have : h ≠ 0 := by rintro rfl; simp at hh
      have : (m : ℂ) ≠ 0 := by exact_mod_cast hm.ne'
      rw [mul_sub]; congr 1; field_simp
  · rw [he]; congr 1; ring

end MathlibExt.FigureEightGrowth
