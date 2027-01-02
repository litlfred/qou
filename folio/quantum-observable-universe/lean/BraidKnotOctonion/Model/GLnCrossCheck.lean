/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import BraidKnotOctonion.Model.GLnTrace
import BraidKnotOctonion.MarkovTraceInstance

/-!
# `QOU.OrientedSkein.Model.GLnCrossCheck` — at `n = 2` the closure trace is the convention-`D` trace

Cross-check for dispatch B of PR #7705 (bean `qou-slck`).  For `n = 2` the loop value of the
`GL_n` model (`QOU.OrientedSkein.Model.GLnTrace`) is `[2]_q = q + q⁻¹`, the curl is `q²`, so the
Markov parameter of its closure trace is

`z = q² / (q + q⁻¹) = q³ / (q² + 1) = z_D`,

the convention-`D` parameter of the corpus.  `QOU.SchurWeyl.MarkovTraceInstance` proved that the
Ocneanu-weighted seminormal trace `wtrace` is a Markov trace with parameter `z_D`.  By uniqueness of
the Markov trace (`HeckeCoset.markovTrace_unique`) the two coincide at every level of the Hecke
tower: the normalised closure of the `R²` quantum trace, computed in `ModuleCat K` through the
oriented-skein left trace, equals `wtrace` (`closure_eq_wtrace_two`).

The hypotheses are those of `ocneanuMarkovTrace`: `q ≠ 0`, `q` not a root of unity, `q² + 1 ≠ 0`
and `q²` not a root of unity.

## Scope

This is a comparison of two traces on the abstract tower `QOU.SchurWeyl.Hecke K q q⁻¹ m`.  It is
not a comparison with `QOU.IwahoriHecke.TensorMarkovModel`, whose trace is defined on the
presented algebra `Pres N (q - q⁻¹) 1`; no map between the two presentations is in the tree.

Sorry-free; no axioms beyond Lean/Mathlib's.
-/

namespace QOU.OrientedSkein.GLn

open CategoryTheory MonoidalCategory QOU.SchurWeyl

universe u

/-- Transport a Markov trace family along an equality of Markov parameters. -/
def castMarkov {R : Type*} [CommRing R] {q qi z z' : R} (T : HeckeCoset.MarkovTraceFamily R q qi z)
    (hz : z = z') : HeckeCoset.MarkovTraceFamily R q qi z' where
  tr := T.tr
  tr_one := T.tr_one
  tr_cyclic := T.tr_cyclic
  tr_incl := T.tr_incl
  tr_markov := hz ▸ T.tr_markov

variable {K : Type u} [CommRing K]

theorem sum_wt_two (q qi : K) : (∑ i, wt 2 q qi i) = q + qi := by
  simp [wt, W, Fin.sum_univ_two]

/-- **The `n = 2` closure trace is the convention-`D` Markov trace.**  For every level `m` and
every `x ∈ H_{m+1}(q)`, `[2]_q^{-(m+1)}` times the closure of `ρ_m(x)` on `(K²)^{⊗(m+1)}` equals
the Ocneanu-weighted seminormal trace `wtraceOf` of `x`. -/
theorem closure_eq_wtrace_two (q qi : K) (hqi : q * qi = 1)
    (hq2 : GenericParameter.GenericUnits q)
    (hq21 : IsUnit (q ^ 2 + 1)) (hgen : ∀ i : ℕ, 0 < i → IsUnit (1 - (q ^ 2 : K) ^ i))
    (m : ℕ) (x : Hecke K q qi m) :
    Ring.inverse (q + qi) ^ (m + 1) *
        unitScalar K ((leftTrace (n := 2) q qi hqi).fullTr (m + 1)
          ((crossing (n := 2) q qi hqi).revAction m x).asHom) =
      _root_.QOU.SchurWeyl.SeminormalRep.wtraceOf q qi hqi hq2 m x := by
  have hqi_unit : IsUnit qi := IsUnit.of_mul_eq_one_right q hqi
  have hd_eq : q + qi = (q ^ 2 + 1) * qi := by linear_combination -q * hqi
  have hdU : IsUnit (q + qi) := hd_eq ▸ hq21.mul hqi_unit
  have hd : (∑ i, wt 2 q qi i) * Ring.inverse (q + qi) = 1 := by
    rw [sum_wt_two, Ring.mul_inverse_cancel _ hdU]
  have hz : q ^ 2 * Ring.inverse (q + qi) = q ^ 3 * Ring.inverse (q ^ 2 + 1) := by
    have ed := Ring.mul_inverse_cancel _ hdU
    have e2 := Ring.mul_inverse_cancel _ hq21
    linear_combination (-q ^ 2 * Ring.inverse (q + qi) * Ring.inverse (q ^ 2 + 1)) * hqi
      - (q ^ 2 * Ring.inverse (q + qi)) * e2
      + (q ^ 3 * Ring.inverse (q ^ 2 + 1)) * ed
  have key := HeckeCoset.markovTrace_unique
    (castMarkov (markovFamily (n := 2) q qi hqi (Ring.inverse (q + qi)) hd) hz)
    (_root_.QOU.SchurWeyl.SeminormalRep.ocneanuMarkovTraceOf q qi hqi hq2 hq21 hgen) m x
  exact key

end QOU.OrientedSkein.GLn
