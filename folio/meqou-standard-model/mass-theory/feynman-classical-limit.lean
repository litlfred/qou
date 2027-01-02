-- Classical limit: recovery of the symmetric path integral
-- See QOU/FeynmanPathIntegrals.lean §3 for the full formalization
--
-- Ref: [chari1994guide] Chari & Pressley, "A Guide to Quantum Groups," CUP 1994
-- Ref: [jones1987] §3 (The Markov trace) + §4 (Link polynomials)
--      — Jones, "Hecke algebra representations of braid groups and link
--      polynomials," Ann. Math. 126 (1987). Verified against the
--      published version.

import QOU.StandardModel.FeynmanPathIntegrals

/-!
The q → 1 degeneration of the categorical trace to standard
quantum mechanics:

1. H_n(q) → k[S_n]  (Hecke → symmetric group)
2. tr_M → flat character trace on S_n
3. S_q(K) → S_1(K) = classical action
4. dim_q(V_λ) → 2j+1  (quantum → ordinary dimension)
5. J_K(1) = 1 for all K  (knot discrimination lost)

Lean declarations:
  - `QOU.FeynmanPathIntegrals.ClassicalLimitDegeneration`
  - `QOU.FeynmanPathIntegrals.hecke_degeneration_symmetric`
  - `QOU.FeynmanPathIntegrals.planck_at_one`
  - `QOU.FeynmanPathIntegrals.jones_trace_generator_at_one`
  - `QOU.FeynmanPathIntegrals.q_energy_classical_limit`
  - `QOU.FeynmanPathIntegrals.quantumDim_at_one`
-/


/-! ## §3b-cond conditional-class hypothesis -/

set_option autoImplicit false

namespace QOU.FeynmanClassicalLimit.ConditionalAudit

/-- **§3b-cond hypothesis class** for the reading `rem:classical-limit-functor-question` (formerly `conj:classical-limit-stpart`).

    The classical-limit functor is the standard-part of evaluation at
    `q = 1 + ε`; in that limit the categorical trace degenerates so that
    the Jones polynomial loses all knot-discrimination — `J_K(1) = 1`
    for every knot `K` (clause 4 of `prop:feynman-classical-limit`).

    Content: for a given knot-indexed Jones evaluator `jones K q`, the
    value at `q = 1` is `1` for every knot. The evaluator is a parameter,
    so the class constrains it rather than asserting that some constant
    function exists. (Before 2026-11-16 the field read
    `∃ jonesAtOne : ℕ → ℝ, ∀ K, jonesAtOne K = 1`, which
    `⟨fun _ => 1, fun _ => rfl⟩` proves outright: a carrier that asserted
    nothing.) The full categorical degeneration is in
    `QOU.FeynmanPathIntegrals.ClassicalLimitDegeneration`. -/
-- Ref: [leitner2026] rem:classical-limit-functor-question
class ClassicalLimitStpart (jones : ℕ → ℝ → ℝ) : Prop where
  /-- In the `q → 1` limit every knot's Jones value collapses to `1`. -/
  jones_trivial_at_one : ∀ K : ℕ, jones K 1 = 1

/-- **Conditional on `rem:classical-limit-functor-question`.** At `q = 1` the
    Jones evaluator cannot distinguish two knots. Derived from the class
    hypothesis (both values equal `1`), not assumed. -/
theorem feynman_classical_limit_g3_conditional (jones : ℕ → ℝ → ℝ)
    [inst : ClassicalLimitStpart jones] :
    ∀ K₁ K₂ : ℕ, jones K₁ 1 = jones K₂ 1 := fun K₁ K₂ => by
  rw [inst.jones_trivial_at_one K₁, inst.jones_trivial_at_one K₂]

/-- The class is not trivially inhabited: an evaluator with
    `jones 0 1 = 0` admits no instance. -/
theorem classicalLimitStpart_not_trivial :
    ¬ ClassicalLimitStpart (fun _ _ => (0 : ℝ)) := fun h => by
  have := h.jones_trivial_at_one 0
  norm_num at this

/-- Exact Jones polynomial $J_{T(2, 2K + 1)}(q) = q^K (1 + q^2 - q^{2K + 2})$ of the
$(2, 2K + 1)$ torus-knot family ($K = 0$ unknot, $K = 1$ trefoil $3_1$, $K = 2$ cinquefoil $5_1$). -/
def torusTwoKnotJones (K : ℕ) (q : ℝ) : ℝ :=
  q ^ K * (1 + q ^ 2 - q ^ (2 * K + 2))

/-- Constructive `ClassicalLimitStpart` instance for the $(2, 2K + 1)$ torus-knot Jones family:
$J_{T(2, 2K + 1)}(1) = 1$ for every $K \in \mathbb{N}$. -/
instance instClassicalLimitStpartTorusKnots : ClassicalLimitStpart torusTwoKnotJones where
  jones_trivial_at_one K := by
    simp [torusTwoKnotJones]

/-- Non-triviality certificate: `torusTwoKnotJones` separates the trefoil ($K = 1$, value $-22$)
from the unknot ($K = 0$, value $1$) at $q = 2$, while collapsing both to $1$ at $q = 1$. -/
theorem torusTwoKnotJones_separates_at_two_and_collapses_at_one :
    torusTwoKnotJones 1 2 ≠ torusTwoKnotJones 0 2 ∧
      torusTwoKnotJones 1 1 = torusTwoKnotJones 0 1 := by
  refine ⟨?_, feynman_classical_limit_g3_conditional torusTwoKnotJones 1 0⟩
  simp [torusTwoKnotJones]
  norm_num

end QOU.FeynmanClassicalLimit.ConditionalAudit
