import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Algebra.Ring.Defs
import MathlibExt.QuantumSixJ.QInt

/-!
# The Reeb second difference on the fusion graph of Rep U_q(sl2)

Issue #13793. Generic commutative ring `R`, `q * qi = 1`, no division, no measured value.

The fusion graph of `- ⊗ V₁` on the simples `V₀, V₁, …` is the path `n ~ n±1` (Clebsch–Gordan).
The quantum dimensions satisfy `d (n+1) = [n+1]` with `[n+2] = (q+qi)[n+1] - [n]`.

* `qint_lap`: for `n ≥ 1` the path Laplacian of the quantum dimensions is the Reeb pressure:
  `d(n+1) + d(n-1) - 2 d(n) = (q + qi - 2) d(n)`. So the quantum dimension vector is an
  eigenvector of the path Laplacian with eigenvalue `P = q + qi - 2`, i.e. `Q = -P = 2 - [2]`
  (part (f) of `discrete-quantum-pressure`).
* `qint_reeb`: `(q - qi) [n] = q^n - qi^n`, so `[n]` is the difference of the two Reeb
  amplitudes `q^n` and `qi^n`, each an eigenvector of the second difference with eigenvalue `P`
  (`ReebPressureIterated`, `BondLengthFromPressure.reebPressure_eq`).

Scope (a): ring-level identities only. That the bond length is read from this eigenvalue is not claimed.
-/

set_option autoImplicit false

namespace QOU.FluidDynamics.ReebPressureFusionGraph

open MathlibExt.QuantumSixJ (qInt sub_mul_qInt)

variable {R : Type*} [CommRing R]

/-- Path Laplacian of the quantum dimensions at vertex `n+1` (neighbours `n`, `n+2`): eigenvalue `P`. -/
theorem qint_lap (q qi : R) (n : ℕ) :
    qInt (q + qi) (n + 2) + qInt (q + qi) n - 2 * qInt (q + qi) (n + 1)
      = (q + qi - 2) * qInt (q + qi) (n + 1) := by
  simp only [qInt]; ring

theorem qint_reeb (q qi : R) (h : q * qi = 1) (n : ℕ) :
    (q - qi) * qInt (q + qi) n = q ^ n - qi ^ n :=
  sub_mul_qInt q qi h n

end QOU.FluidDynamics.ReebPressureFusionGraph
