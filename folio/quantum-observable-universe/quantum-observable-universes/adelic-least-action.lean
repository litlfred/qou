import Mathlib.RingTheory.Valuation.Basic

/-!
# QOU.LeastAction.AdelicLeastAction — `conj:adelic-least-action`

The least-action conjecture read at every place of a field `K` (the case meant is
`K = ℚ(q)`). A place is given by an additive valuation `v : K → WithTop ℤ`; the action of
a word `w` at `v` is `-v (tr w)`, so minimising the action is maximising `v (tr w)`.
At the place `q = ∞` the valuation is `-deg_q` and the statement is
`conj:least-action-principle`.

This is a **conjecture carrier**: a content-bearing class with no instance. Its content is
that one selected word is optimal simultaneously at every place in the given set (the
non-cancelling places of the `.md`). Nothing here is proved, and no measured value enters.

Mathlib-only, standalone. LaTeX label: `conj:adelic-least-action`.
-/

namespace QOU.LeastAction.AdelicLeastAction

/-- **Least action at every place (conjecture).** For a field `K`, a set `places` of additive
valuations on `K` (the non-cancelling places), a finite feasible set `F` of words, the trace
map `tr : ι → K`, and the selected word `sel`: the selected word is feasible, and at every
place in `places` its trace has the largest valuation over `F`, that is, the least action
`-v (tr w)`. -/
class LeastActionAtEveryPlace {K ι : Type*} [Field K]
    (places : Set (AddValuation K (WithTop ℤ))) (F : Finset ι) (tr : ι → K) (sel : ι) :
    Prop where
  sel_mem : sel ∈ F
  least_at_every_place : ∀ v ∈ places, ∀ w ∈ F, v (tr w) ≤ v (tr sel)

end QOU.LeastAction.AdelicLeastAction
