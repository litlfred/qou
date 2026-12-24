import Mathlib.Tactic
import MathlibExt.PairwiseCumulantVanishing

/-!
# A binding table whose triples exceed their pairs is not pairwise-additive

`PairwiseCumulantVanishing` proves the general fact: a pairwise-additive binding
map has identically vanishing connected three- and four-body cumulants, for
**every** bond functional, and `not_isPairwise_of_b3_ne_zero` is its falsifiable
form.

This file states the instance the light-nuclear comparison uses, over symbolic
hypotheses and with no measured value in it. The table is **uniform**: every
pair has one binding `e₂`, every triple one binding `t` (the shape of the
isospin-averaged A = 2, 3 data). For such a table

* `b3_eq_of_uniform` — the connected three-body cumulant is `t - 3 e₂`;
* `uniform_isPairwise_iff` — the table is pairwise-additive exactly when
  `t = 3 e₂` and the four-body entry is `6 e₂`;
* `ame_b3_ne_zero`, `ame_not_isPairwise` — so a uniform table with **triple
  excess** `t ≠ 3 e₂` (property X) is not pairwise-additive.

Whether the measured table has property X is a question about data, and it is
answered outside Lean: `computations/ame_binding_not_pairwise_check.py` reads
the AME2020 binding energies from `library/ame-2020/values.json`, forms
`e₂ = B(²H)` and `t = (B(³H) + B(³He))/2`, and checks `t ≠ 3 e₂` exactly
(`b₃ = t - 3 e₂ ≈ +1.426 MeV`, many standard uncertainties from zero). Measured
values stay out of formal proofs (`req:content-lifecycle#no-measured-values-in-proofs`,
bean qou-fjpw (b)); the earlier revision that built the table from AME literals
is kept in the git history and the Recycle Bin.

Base ring: any commutative ring.
-/

namespace QOU.MassTheory.AmeBindingNotPairwise

open PairwiseCumulantVanishing

variable {R : Type*} [CommRing R]

/-- **Property of the table, not of the data:** every pair of `M` has binding
`e₂` and every triple binding `t`. -/
structure UniformTable (M : BindingMap R) (e₂ t : R) : Prop where
  pair : ∀ i j : Fin 4, M.pair i j = e₂
  triple : ∀ i j k : Fin 4, M.triple i j k = t

/-- The connected three-body cumulant of a uniform table is the triple excess
`t - 3 e₂`, for every triple. -/
theorem b3_eq_of_uniform {M : BindingMap R} {e₂ t : R} (h : UniformTable M e₂ t)
    (i j k : Fin 4) : M.b3 i j k = t - 3 * e₂ := by
  simp only [BindingMap.b3, h.pair, h.triple]
  ring

/-- A uniform table is pairwise-additive exactly when it has no triple excess and
its four-body entry is the sum of its six pairs. -/
theorem uniform_isPairwise_iff {M : BindingMap R} {e₂ t : R} (h : UniformTable M e₂ t) :
    M.IsPairwise ↔ t = 3 * e₂ ∧ M.quad = 6 * e₂ := by
  have hs : M.pairSum = 6 * e₂ := by
    simp only [BindingMap.pairSum, h.pair]
    ring
  constructor
  · rintro ⟨h3, h4⟩
    refine ⟨?_, by rw [h4, hs]⟩
    have := h3 0 1 2
    rw [h.pair, h.pair, h.pair, h.triple] at this
    rw [this]
    ring
  · rintro ⟨ht, hq⟩
    refine ⟨fun i j k => ?_, by rw [hq, hs]⟩
    rw [h.pair, h.pair, h.pair, h.triple, ht]
    ring

/-- With a triple excess, every connected three-body cumulant is nonzero. -/
theorem ame_b3_ne_zero {M : BindingMap R} {e₂ t : R} (h : UniformTable M e₂ t)
    (hx : t ≠ 3 * e₂) (i j k : Fin 4) : M.b3 i j k ≠ 0 := by
  rw [b3_eq_of_uniform h]
  exact sub_ne_zero.mpr hx

/-- **A uniform binding table with a triple excess is not pairwise-additive** —
so no bond functional, the Cauchy-forced logarithm included, assembles it. The
light-nuclear data are checked for the hypothesis `t ≠ 3 e₂` in
`computations/ame_binding_not_pairwise_check.py`. -/
theorem ame_not_isPairwise {M : BindingMap R} {e₂ t : R} (h : UniformTable M e₂ t)
    (hx : t ≠ 3 * e₂) : ¬ M.IsPairwise :=
  not_isPairwise_of_b3_ne_zero (ame_b3_ne_zero h hx 0 1 2)

end QOU.MassTheory.AmeBindingNotPairwise
