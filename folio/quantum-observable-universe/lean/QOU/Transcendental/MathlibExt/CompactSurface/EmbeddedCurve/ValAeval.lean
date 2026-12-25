import QOU.Transcendental.MathlibExt.CompactSurface.EmbeddedCurve.LiftInjective

/-!
# Coordinates that separate points and tangents give a projective curve: `Val.aeval`

One step towards `isCurve_of_embeds`; see `EmbeddedCurve.lean`.

Archimedean step: T3 Val.aeval
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
open Set Filter Topology RiemannRoch
open scoped Manifold ContDiff
open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected

namespace CompactSurface

variable {X : CompactRiemannSurface} {n : ℕ}
variable {z : Fin (n + 1) → Mero X.X} {j : X.X → Fin (n + 1)}

open MvPolynomial in
/-- Values of polynomials. -/
theorem Val.aeval {x : X.X} {F : Fin (n + 1) → Mero X.X} {v : Fin (n + 1) → ℂ}
    (h : ∀ i, Val x (F i) (v i)) (p : MvPolynomial (Fin (n + 1)) ℂ) :
    Val x (MvPolynomial.aeval F p) (eval v p) := by
  induction p using MvPolynomial.induction_on with
  | C a => rw [MvPolynomial.aeval_C, eval_C]; exact Val.const x a
  | add p q hp hq => rw [map_add, map_add]; exact hp.add hq
  | mul_X p i hp => rw [map_mul, map_mul, MvPolynomial.aeval_X, eval_X]; exact hp.mul (h i)

end CompactSurface
