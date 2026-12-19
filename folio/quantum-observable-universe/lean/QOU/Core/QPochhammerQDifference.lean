import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic

/-!
# Path-ordered product of step factors and its q-difference equation

Human statement.  A path-ordered product of the commuting step factors `1 − q^k x` along a path of
`n` steps is the finite q-Pochhammer product `P_n(x) = ∏_{k<n} (1 − q^k x)`.  Shifting the
starting point `x ↦ q x` moves the path by one step, so

* `qPoch_qdifference` : `P_n(q x)·(1 − x) = (1 − q^n x)·P_n(x)` over any commutative ring.
* `qdifference_limit` : if `0 < q < 1` and the partial products converge to `Φ(x)` and `Φ(q x)`
  (HYPOTHESES), then `Φ(q x)·(1 − x) = Φ(x)`.

This is the q-difference equation that the quantum dilogarithm product satisfies (Faddeev–Kashaev);
see Zagier, *The dilogarithm function*, and the corpus disambiguation block
`quantum-dilogarithm-disambiguation`.

Not proved here (named gaps, no class asserted):
1. Convergence of `P_n(x)` to a limit `Φ(x)` (an analytic statement; the hypotheses above carry it).
2. The relation of `Φ` to the bounded `Li₂^q` used by the mass formulae; the corpus block records
   that the naive identification `Φ_q = ∫ ln_q(1+t)/t dt` is FALSE.
3. That the path-ordered exponential of the nonabelian Stokes construction reduces to this
   commuting product (needs the noncommutative q-binomial theorem for `y x = q x y`).

No measured value enters.  The base ring is generic (§7c) except for the limit statement over `ℝ`.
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

/-- Limit form: the q-difference equation passes to the limit. -/
theorem qdifference_limit (q x Φx Φqx : ℝ) (hq0 : 0 < q) (hq1 : q < 1)
    (h1 : Filter.Tendsto (fun n => qPoch q x n) Filter.atTop (nhds Φx))
    (h2 : Filter.Tendsto (fun n => qPoch q (q * x) n) Filter.atTop (nhds Φqx)) :
    Φqx * (1 - x) = Φx := by
  have hqn : Filter.Tendsto (fun n : ℕ => q ^ n) Filter.atTop (nhds 0) :=
    tendsto_pow_atTop_nhds_zero_of_lt_one hq0.le hq1
  have hf : Filter.Tendsto (fun n : ℕ => 1 - q ^ n * x) Filter.atTop (nhds 1) := by
    simpa using (tendsto_const_nhds (x := (1 : ℝ))).sub (hqn.mul_const x)
  have lhs := h2.mul_const (1 - x)
  have rhs := hf.mul h1
  have heq : (fun n => qPoch q (q * x) n * (1 - x)) = fun n => (1 - q ^ n * x) * qPoch q x n :=
    funext (qPoch_qdifference q x)
  rw [heq] at lhs
  have := tendsto_nhds_unique lhs rhs
  simpa using this

end QOU.Core.QPochhammer
