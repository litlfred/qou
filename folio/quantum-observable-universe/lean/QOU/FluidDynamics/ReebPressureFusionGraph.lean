import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Algebra.Ring.Defs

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

variable {R : Type*} [CommRing R]

/-- Division-free q-integers: `[0]=0`, `[1]=1`, `[n+2] = (q+qi)[n+1] - [n]`. -/
def qint (q qi : R) : ℕ → R
  | 0 => 0
  | 1 => 1
  | (n + 2) => (q + qi) * qint q qi (n + 1) - qint q qi n

/-- Path Laplacian of the quantum dimensions at vertex `n+1` (neighbours `n`, `n+2`): eigenvalue `P`. -/
theorem qint_lap (q qi : R) (n : ℕ) :
    qint q qi (n + 2) + qint q qi n - 2 * qint q qi (n + 1)
      = (q + qi - 2) * qint q qi (n + 1) := by
  simp only [qint]; ring

theorem qint_reeb (q qi : R) (h : q * qi = 1) (n : ℕ) :
    (q - qi) * qint q qi n = q ^ n - qi ^ n := by
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    match n, ih with
    | 0, _ => simp [qint]
    | 1, _ => simp [qint]
    | (m + 2), ih =>
      have h1 := ih (m + 1) (by omega)
      have h0 := ih m (by omega)
      simp only [qint]
      have e : (q - qi) * ((q + qi) * qint q qi (m + 1) - qint q qi m)
          = (q + qi) * ((q - qi) * qint q qi (m + 1)) - (q - qi) * qint q qi m := by ring
      rw [e, h1, h0]
      have : q ^ (m + 2) - qi ^ (m + 2) = (q + qi) * (q ^ (m + 1) - qi ^ (m + 1)) - (q ^ m - qi ^ m) := by
        linear_combination (qi ^ m - q ^ m) * h
      exact this.symm

end QOU.FluidDynamics.ReebPressureFusionGraph
