import Mathlib.Algebra.Algebra.Basic
import Mathlib.LinearAlgebra.LinearIndependent.Basic
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Linarith

/-!
# An abstract Markov algebra and a descended trace (NOT the Lean of `prop:categorical-mass-markov`)

**Not the block's Lean (2026-12-11).** The lean.ref of `prop:categorical-mass-markov` is
`QOU.SchurWeyl.CategoricalMassMarkovStatement.categorical_mass_markov`
(`lean/BraidKnotOctonion/CategoricalMassMarkovStatement.lean`). This file is an older, abstract
sibling and proves none of the block's claims.

What it contains: a typeclass `MarkovAlgebra` — a real vector space with a linear form `tr_M`,
an element `one` with `tr_M one = 1`, and a submodule `J1` on which `tr_M` vanishes (all of this
is assumed data, not constructed from the Hecke algebra) — and two elementary consequences:
`markov_descends` (`tr_M` is constant on cosets of `J1`, by linearity) and
`term_one_is_descended_trace` (an absolute value of `tr_M`).

Correction. An earlier version of this docstring said that the relevant quotient is
one-dimensional, spanned by `[1]`. That is false for the quotient of the block: there
`A = H_n(q)/rad`, with `rad` the radical of the Markov trace form at `z = q³/(q²+1)`, is the
product of the at-most-two-row Wedderburn blocks, of dimension the Catalan number `C_n`
(`QOU.SchurWeyl.TraceQuotGeneric.finrank_traceQuot_eq_catalan`), and for `n ≥ 2` the descended
trace is not multiplicative (`QOU.SchurWeyl.MarkovQuotientCounit.no_algHom_eq_quotTrace`), which a
one-dimensional quotient would force. No statement about a GB-filtration ideal `J^1(q)` or a
spectral-sequence page is proved here.

Ref: [kassel1995] Quantum Groups Ch. III; [jones1987] Hecke algebras and Markov traces.
-/

namespace QOU.BraidKnot

universe u

/-- Abstract Hecke-style algebra carrying a Markov trace and a
    confinement filtration ideal `J1` whose elements have zero
    Markov trace.  This is the minimal structural data for
    Term 1 of the mass formula. -/
class MarkovAlgebra (A : Type u) [AddCommGroup A] [Module ℝ A] where
  /-- The Markov trace, an ℝ-linear functional. -/
  tr_M : A →ₗ[ℝ] ℝ
  /-- The GB-filtration submodule `J^1`. -/
  J1 : Submodule ℝ A
  /-- Identity element (the `[1]` class). -/
  one : A
  /-- Markov trace of the unit. -/
  tr_M_one : tr_M one = 1
  /-- Trace vanishes on the confinement ideal. -/
  tr_M_vanishes_on_J1 : ∀ x ∈ J1, tr_M x = 0

namespace MarkovAlgebra

variable {A : Type u} [AddCommGroup A] [Module ℝ A] [MarkovAlgebra A]

/-- **Markov trace descends through the confinement quotient.**

    `tr_M` factors through `A / J^1`, i.e. it depends only on the
    image in the descended quotient.  This is the Lean shadow of
    the spectral-sequence statement
    `tr_M = ⟨tr_M, E_∞^{0,*}⟩`. -/
theorem markov_descends (x y : A) (hxy : x - y ∈ J1 (A := A)) :
    tr_M x = tr_M y := by
  have h : tr_M (x - y) = 0 := tr_M_vanishes_on_J1 _ hxy
  have : tr_M x - tr_M y = 0 := by
    rw [← map_sub]; exact h
  linarith

/-- **Term 1 of the unified mass formula** is the descended-trace
    absolute value `|tr_M T_w|`. -/
def term_one (T_w : A) : ℝ := |tr_M T_w|

/-- **Non-trivial descent property of Term 1.**

    Term 1 is invariant under shifts by elements of the confinement
    ideal J1: adding any `j ∈ J1` to T_w does not change the
    Term-1 value.  This is the spectral-sequence reading
    `Term 1 = ⟨tr_M, E_∞^{0,*}⟩`: only the J1-quotient class of
    T_w contributes. -/
theorem term_one_descends (T_w j : A) (hj : j ∈ J1 (A := A)) :
    term_one (T_w + j) = term_one T_w := by
  unfold term_one
  congr 1
  -- T_w + j ≡ T_w mod J1: their difference is j ∈ J1.
  have h_diff : (T_w + j) - T_w = j := by abel
  exact markov_descends (T_w + j) T_w (by rw [h_diff]; exact hj)

/-- Unit witness: the unit `1 ∈ A` has `tr_M = 1`, so its
    Term-1 contribution is `|1| = 1`. -/
theorem term_one_unit : |tr_M (one : A)| = 1 := by
  rw [tr_M_one]
  exact abs_one

end MarkovAlgebra

end QOU.BraidKnot
