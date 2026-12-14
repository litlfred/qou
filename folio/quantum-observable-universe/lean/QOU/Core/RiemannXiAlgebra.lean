import Mathlib.NumberTheory.LSeries.RiemannZeta
import Mathlib.Analysis.SpecialFunctions.Gamma.Deligne

/-!
# Riemann's `ξ`: the definition and its algebraic identities

Moved out of `QOU.Transcendental.Zeta.WeilPositivity` by the per-theorem strangler (names and
namespace unchanged): the definition of `ξ` from Mathlib's completed zeta function, its value
at `0` and `1`, its relation to `Λ` off `s = 0, 1`, and the critical-line reflection
`1 - conj ρ = ρ`. None uses a limit, a derivative or an integral.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Zeta.Weil

open Complex ComplexConjugate

/-- Riemann's `ξ(s) = ½ s (s - 1) Λ(s)`, written with the entire part `Λ₀` of Mathlib's
completed zeta function: `Λ(s) = Λ₀(s) - 1/s - 1/(1 - s)` gives `s(s-1)Λ(s) = s(s-1)Λ₀(s) + 1`. -/
noncomputable def riemannXi (s : ℂ) : ℂ := (s * (s - 1) * completedRiemannZeta₀ s + 1) / 2

/-- Off `s = 0, 1`, `ξ(s) = ½ s (s - 1) Λ(s)`. -/
theorem riemannXi_eq {s : ℂ} (hs0 : s ≠ 0) (hs1 : s ≠ 1) :
    riemannXi s = s * (s - 1) * completedRiemannZeta s / 2 := by
  have h1 : (1 : ℂ) - s ≠ 0 := sub_ne_zero.mpr (Ne.symm hs1)
  rw [riemannXi, completedRiemannZeta_eq]
  congr 1
  rw [one_div, one_div]
  have e1 := mul_inv_cancel₀ hs0
  have e2 := mul_inv_cancel₀ h1
  linear_combination (s - 1) * e1 - s * e2

/-- `ξ(0) = ξ(1) = 1/2`. -/
theorem riemannXi_zero : riemannXi 0 = 1 / 2 := by simp [riemannXi]
theorem riemannXi_one : riemannXi 1 = 1 / 2 := by simp [riemannXi]

/-- On the critical line, `1 - conj ρ = ρ`. -/
lemma one_sub_conj_of_re_half {ρ : ℂ} (h : ρ.re = 1 / 2) : 1 - conj ρ = ρ := by
  apply Complex.ext <;> simp [h]; norm_num

end QOU.Transcendental.Zeta.Weil
