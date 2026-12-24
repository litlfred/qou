import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Division-free forms of the inertia relations (inverse audit)

Each statement holds over any commutative ring `R` with no inverse witness. Where the earlier files
carry an inverse only to *write* a quotient, the relation form below needs none.
-/

set_option autoImplicit false

namespace QOU.Observations.DivisionFreeInertiaRelations

variable {R : Type*} [CommRing R]

/-- Lagrange form of the Dirichlet split: no inverse of `m₁ + m₂`. -/
theorem lagrange_split (m₁ m₂ a b : R) :
    (m₁ + m₂) * (m₁ * a ^ 2 + m₂ * b ^ 2) = m₁ * m₂ * (a + b) ^ 2 + (m₁ * a - m₂ * b) ^ 2 := by
  ring

-- `series_relation` restated the hypothesis `h` as a theorem and derived nothing;
-- retired to fsh-guts/retired-lean/vacuous-batch2/ on 2026-12-15 (owner card
-- "Fix all 30 in batches now"). The statement stays a hypothesis: use `h`.

/-- Chain dispersion: `s = (ω − ω₀)(ω + ω₀)`: no inverse of `ω + ω₀`. -/
theorem omega_sq_sub (ω ω₀ g s : R) (h0 : ω₀ ^ 2 = g) (h : ω ^ 2 = g + s) :
    (ω - ω₀) * (ω + ω₀) = s := by
  linear_combination h - h0

/-- Conductance to ground `g = q + q⁻¹ − 2` without `q⁻¹`: `q g = (q − 1)²`
given `q² + 1 = q d` for the diagonal `d = [2]_q`. -/
theorem ground_conductance (q d g : R) (hd : q * d = q ^ 2 + 1) (hg : g = d - 2) :
    q * g = (q - 1) ^ 2 := by
  rw [hg]; linear_combination hd

/-- Translational inertia as a relation `ħ m = [n]`, with `ħ = (q−1)/q` cleared: `(q−1) m = q [n]`. -/
theorem mTrans_relation (q hb m qn : R) (hh : q * hb = q - 1) (hm : hb * m = qn) :
    (q - 1) * m = q * qn := by
  linear_combination m * (-hh) + q * hm

/-- Shell and chain without `ui`: `u² · shell = u² − 1`, `u · chain = u² − 1`. -/
theorem shell_chain_relations (u shell chain : R) (hs : u ^ 2 * shell = u ^ 2 - 1)
    (hc : u * chain = u ^ 2 - 1) : u ^ 2 * shell = u * chain := by
  rw [hs, hc]

end QOU.Observations.DivisionFreeInertiaRelations
