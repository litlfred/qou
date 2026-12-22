import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.M21Shift
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.F1Eq
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.SeriesLocated

/-!
# QCalculus.GaroufalidisWheelerConnection — the connection formula of Theorem 1.7(a)

Garoufalidis and Wheeler, *Modular q-holonomic modules*, Theorem 1.7(a), eqs. (30)–(31): for the
`q`-difference equation of the figure-eight knot, the fundamental matrix `U` of Borel resummed
solutions and the fundamental matrix `V` of convergent solutions at `t = ∞` are related by
`V⁻¹ U = M`, with `M` the explicit matrix of theta functions of
`GaroufalidisWheelerFigureEight.lean`.

`connection_formula` proves this for every `(z, u, τ)` in the domain `Valid`. The proof has five
parts, one archimedean step per module:

1. **The Borel transform.** `Bcont τ ξ` is `kernelSeries r ξ / (r²ξ²; r⁴)_∞` with
   `r = e(τ/4)` (`Bcont_eq`), and `kernelSeries` is entire.
2. **The values at the poles.** `kernelSeries r (ε r^{-(2k+1)})`, `ε² = 1`, is a `q`-factorial
   coefficient times a theta value (`kernelSeries_poles`, `kernelSeries_first_pole`).
3. **The logarithmic solution.** The series at `t = 0` and the logarithmic series at `t = ∞`
   agree after multiplication by a theta function (`bilateralSum_eq`, `fMinus1_eq`).
4. **Uniqueness.** `connectionDefect r t λ`, the difference of the two sides of (31) cleared of
   denominators, is entire in `log λ`, quasi-periodic, and vanishes at `λ = t⁻¹` and at every zero
   of the denominator; an entire quotient with that quasi-periodicity is a multiple of one theta
   function (`theta_unique`), so the defect is zero (`connectionDefect_zero`).
5. **Assembly.** Dividing by the denominator gives the first row of `U = V M` (`f1_eq`); the
   second row is the first at `z + τ`, because `M₂₁` is elliptic (`M21_shift`).

Archimedean step: T3 connection_formula

-- Ref: [garoufalidis-wheeler-modular] §1.4, Theorem 1.7(a), eqs. (25)–(31), and Appendix A.
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerConnection

open Filter Topology Finset
open QOU.QCalculus.GaroufalidisWheelerFigureEight MathlibExt.QEulerSeries
open QOU.QCalculus.GaroufalidisWheelerSlash (e e_add e_half e_int e_ne_zero e_one)
open MathlibExt.QPochhammerTheta (jacobiTheta jacobiThetaTerm jacobiTheta_div_q jacobiTheta_mul_q
  jacobiTheta_one)
open QOU.Core.QGammaTower (qPoch)
open QOU.Core.QPochhammerConvolution

/-- **Theorem 1.7(a), (30)–(31)** -/
theorem connection_formula (z u τ : ℂ) (h : Valid z u τ) : (V z u τ)⁻¹ * U z u τ = Mmat z u τ := by
  have e_two : ∀ τ : ℂ, e (τ / 2) = e (τ / 4) ^ 2 := fun τ =>
    ((addChar_pow eChar (τ / 4) 2).trans (congrArg e (by push_cast; ring))).symm
  obtain ⟨hτ, hD, hD', ht, ht', hl, -, -, hV⟩ := h
  have a1 := f1_eq hτ z u hD ht hl
  have a2 := f1_eq hτ (z + τ) u hD' ht' hl
  have b1 := fMinus1_eq hτ ht
  have b2 := fMinus1_eq hτ ht'
  have c := M21_shift hτ z u hD hD' (by rw [← e_two]; exact hl) (ellipticFactor_ne_of_den hτ z u hD)
  have : U z u τ = V z u τ * Mmat z u τ := by
    ext i j
    change U z u τ i j = ∑ k, V z u τ i k * Mmat z u τ k j
    rw [Fin.sum_univ_two]
    unfold U V Mmat
    rw [a1, a2, b1, b2, c]
    fin_cases i <;> fin_cases j <;> simp <;> ring
  rw [this, ← mul_assoc, (V z u τ).nonsing_inv_mul hV, one_mul]

end QOU.QCalculus.GaroufalidisWheelerConnection
