import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# QOU.Core.FormalPeriods — the formal periods of the four anchors

The transcendental side of every QOU result goes through a comparison between the de Rham
realisation (algebraic, pre-archimedean) and the Betti realisation (loops in `X(ℂ)`, only at
the archimedean place). Kontsevich–Zagier and Nori: **formal periods** are the functions on the
torsor `Isom^⊗(H_dR, H_B)`; a number is the evaluation at the one comparison point that `ℂ`
provides. This file states, over an arbitrary commutative ring `A` of formal periods, the
period matrices of the anchors and the algebraic relations they satisfy. No evaluation, no
analysis: this is the pre-archimedean twin of each anchor.

* **Tate, `ℚ(1)` (anchor A1).** One symbol `ϖ` (standing for `π`; `2πi` up to the unit `2i`),
  a `1 × 1` period matrix.
* **Mixed Tate, Kummer (anchor A2).** For `a > 0` rational, the matrix
  `[[1, log a], [0, ϖ]]`: unipotent part `log`, Tate part `ϖ` (`det_kummer`). `log` is a
  homomorphism from `ℚ_{>0}^×` (`kummer_mul`: the matrices of `a` and `b` compose to the
  matrix of `ab` up to the Tate factor).
* **Elliptic (anchor A3).** For the Legendre family, the matrix `[[K, K′], [K − E, E′]]`
  (complete elliptic integrals of the first and second kind at `λ` and `1 − λ`).
  **Legendre's relation is a determinant:** `2 · det = ϖ` (`legendre_iff_det`), because
  `Λ² H¹(E) = ℚ(−1)` is Tate. So A3 reduces to A1 through the determinant.

The evaluations (`ϖ ↦ π`, `log a ↦ Real.log a`, `K ↦ K(λ)`, …) are the anchors themselves and
are not in this file. Grothendieck's period conjecture says they are injective: every
relation among periods is a formal one.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Core.FormalPeriods

open Matrix

variable {A : Type*} [CommRing A]

/-- **Mixed Tate (Kummer) period matrix** of `log a`, with Tate period `ϖ`. -/
def kummer (L ϖ : A) : Matrix (Fin 2) (Fin 2) A := !![1, L; 0, ϖ]

/-- Its determinant is the Tate period: the graded piece is `ℚ(1)`. -/
theorem det_kummer (L ϖ : A) : (kummer L ϖ).det = ϖ := by
  simp [kummer, det_fin_two]

/-- **`log` is additive on the unipotent part.** The unipotent Kummer matrices
`[[1, L], [0, 1]]` compose by adding `L`: `log(ab) = log a + log b`. -/
theorem kummer_mul (La Lb : A) : kummer La 1 * kummer Lb 1 = kummer (La + Lb) 1 := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [kummer, Matrix.mul_apply, Fin.sum_univ_two]
  ring

/-- **Elliptic period matrix** of the Legendre family. -/
def ellipticMatrix (K K' E E' : A) : Matrix (Fin 2) (Fin 2) A := !![K, K'; K - E, E']

/-- **Legendre's relation is a determinant.** `E K′ + E′ K − K K′ = ϖ/2` (the classical
form, divided-power style: `2(EK′ + E′K − KK′) = ϖ`) holds iff `2 · det = ϖ`. -/
theorem legendre_iff_det (K K' E E' ϖ : A) :
    2 * (E * K' + E' * K - K * K') = ϖ ↔ 2 * (ellipticMatrix K K' E E').det = ϖ := by
  have : (ellipticMatrix K K' E E').det = E * K' + E' * K - K * K' := by
    simp [ellipticMatrix, det_fin_two]; ring
  rw [this]

/-- **The elliptic anchor reduces to the Tate anchor.** If Legendre holds, the elliptic
determinant and the Kummer determinant are the same Tate period. -/
theorem elliptic_det_eq_tate (K K' E E' L ϖ : A)
    (h : 2 * (E * K' + E' * K - K * K') = ϖ) :
    2 * (ellipticMatrix K K' E E').det = (kummer L ϖ).det := by
  rw [det_kummer]; exact (legendre_iff_det K K' E E' ϖ).mp h

end QOU.Core.FormalPeriods
