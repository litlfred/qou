import QOU.Core.QWalkDoobTransform
import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# The q-walk heat kernel: Doob factorisation over an abstract exponential

Algebraic part of `Transcendental.MassTheory.QWalkHeatKernel` (archimedean rewrite, owner ruling
2026-12-06, issue #12311). The kernel is `P_t(n) = E(−[2]_q t) · qⁿ · I_{|n|}` for an
exponential-like `E` (`E (a + b) = E a · E b`) and a Bessel-like sequence `I`. Over a commutative
ring with `q` a unit, with no inverse of a non-unit, the Doob factorisation, the diagonal and its
mass dependence are formal. The real instance (`E = exp`, `I = I_n(2t)`) is bridged in the module.
-/

namespace QOU.Core.QWalkKernelFactor

open QOU.Core.QWalkDoobTransform

variable {R : Type*} [CommRing R]

/-- `P_t(n) = E(−[2]_q t) · qⁿ · I_{|n|}`. -/
def kernG (E : R → R) (q : Rˣ) (t : R) (I : ℕ → R) (n : ℤ) : R :=
  E (-(qTwo q * t)) * ((q ^ n : Rˣ) : R) * I n.natAbs

/-- `[2]_1 = 2`. -/
theorem qTwo_one : (qTwo (1 : Rˣ) : R) = 2 := by
  unfold qTwo; simp; norm_num

/-- **Doob factorisation.** `P_t(n) = qⁿ · (E(−([2]_q − 2) t) · P_t^{flat}(n))`. -/
theorem kernG_doob (E : R → R) (hE : ∀ a b, E (a + b) = E a * E b) (q : Rˣ) (t : R)
    (I : ℕ → R) (n : ℤ) :
    kernG E q t I n = ((q ^ n : Rˣ) : R) * (E (-(massTerm q * t)) * kernG E 1 t I n) := by
  unfold kernG
  rw [qTwo_one, one_zpow, show -(qTwo q * t) = -(massTerm q * t) + -(2 * t) by
    unfold massTerm; ring, hE]
  simp; ring

/-- **The diagonal.** `P_t(0) = E(−[2]_q t) · I_0`. -/
theorem kernG_diag (E : R → R) (q : Rˣ) (t : R) (I : ℕ → R) :
    kernG E q t I 0 = E (-(qTwo q * t)) * I 0 := by
  unfold kernG; simp

/-- **The diagonal sees `q` only through the mass.** -/
theorem kernG_diag_doob (E : R → R) (hE : ∀ a b, E (a + b) = E a * E b) (q : Rˣ) (t : R)
    (I : ℕ → R) : kernG E q t I 0 = E (-(massTerm q * t)) * kernG E 1 t I 0 := by
  rw [kernG_doob E hE]; simp

end QOU.Core.QWalkKernelFactor
