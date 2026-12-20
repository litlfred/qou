import Mathlib.Tactic

/-!
# Path-ordered product of step factors and its q-difference equation

Human statement.  A path-ordered product of the commuting step factors `1 − q^k x` along a path of
`n` steps is the finite q-Pochhammer product `P_n(x) = ∏_{k<n} (1 − q^k x)`.  Shifting the
starting point `x ↦ q x` moves the path by one step, so

* `qPoch_qdifference` : `P_n(q x)·(1 − x) = (1 − q^n x)·P_n(x)` over any commutative ring.
* The limit form (if `0 < q < 1` and the partial products converge to `Φ(x)` and `Φ(q x)`,
  then `Φ(q x)·(1 − x) = Φ(x)`) is analysis over `ℝ`; it lives in
  `QOU.Transcendental.Core.QPochhammerQDifferenceReal` behind the transcendental boundary.

This is the q-difference equation that the quantum dilogarithm product satisfies (Faddeev–Kashaev);
see Zagier, *The dilogarithm function*, and the corpus disambiguation block
`quantum-dilogarithm-disambiguation`.

Not proved here (named gaps, no class asserted):
1. Convergence of `P_n(x)` to a limit `Φ(x)` (an analytic statement; the hypotheses above carry it).
2. The relation of `Φ` to the bounded `Li₂^q` used by the mass formulae; the corpus block records
   that the naive identification `Φ_q = ∫ ln_q(1+t)/t dt` is FALSE.
3. That the path-ordered exponential of the nonabelian Stokes construction reduces to this
   commuting product (needs the noncommutative q-binomial theorem for `y x = q x y`).

No measured value enters.  The base ring is generic (§7c).
-/

set_option autoImplicit false

namespace QOU.Core.QPochhammer

/-- Finite q-Pochhammer product `∏_{k<n} (1 − q^k x)`. -/
def qPoch {R : Type*} [CommRing R] (q x : R) : ℕ → R
  | 0 => 1
  | (n + 1) => qPoch q x n * (1 - q ^ n * x)

theorem qPoch_qdifference {R : Type*} [CommRing R] (q x : R) :
    ∀ n : ℕ, qPoch q (q * x) n * (1 - x) = (1 - q ^ n * x) * qPoch q x n := by
  intro n
  induction n with
  | zero => simp [qPoch]
  | succ n ih =>
    simp only [qPoch]
    have e : qPoch q (q * x) n * (1 - q ^ n * (q * x)) * (1 - x)
        = (qPoch q (q * x) n * (1 - x)) * (1 - q ^ (n + 1) * x) := by ring
    rw [e, ih]
    ring

end QOU.Core.QPochhammer
