/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.HeckeTowerWitnessStrict
import HeckeTemperleyLieb.MarkovTraceRadical

/-!
# The presented tower's Markov trace is not faithful

Bean `qou-5nu1`. Non-faithfulness was machine-checked for the colimit trace
(`HeckeColimitNotFaithful.not_isFaithful_trLim`) and for `wtrace` on `H_n`
(`OcneanuTraceNotFaithful.exists_nonzero_wtrace_orthogonal`). For the
**presented** tower `HeckeTower K h` with its trace `heckeTowerMarkovTrace`
it was prose only. This file proves it.

## The argument

`towerTrace = ocneanuTrace ∘ collapse`, and `collapse` sends every generator to
the same `sigma`. So `a = σ₀ - σ₁` lies in `ker collapse`, and then `a * b` does
too for every `b`; the trace of `a * b` is therefore `0`, i.e. `a ∈ rad`. This
part holds for every commutative ring `R`, every `h` and every root `z` of
`z² = h z + 1`.

The work is showing `a ≠ 0`. A commutative target cannot do it
(`HeckeTowerWitnessStrict.eq_of_braid_of_comm`). The non-commutative separator
`towerToColimit` can: it sends `a` to `g 0 - g 1` in the colimit, and
`g 1 ∉ H 1` (`gLim_notMem_H`) while `g 0 ∈ H 1`. That step needs a
characteristic-zero field, `h = q - q⁻¹`, `q ≠ 0` and `q` not a root of unity.

The Markov parameter `z` plays no role: the trace is non-faithful for **every**
admissible `z`. At generic `(R, h)` (any nontrivial commutative ring, any `h`) the same
conclusion is `HeckeTowerGenericStrict.not_isFaithful_generic` (bean `qou-styr`), which
separates `σ₀` from `σ₁` with the coset representation instead of the colimit.
-/

namespace QOU.SchurWeyl.HeckeTowerNotFaithful

open QOU.MathlibExt.HeckeTowerWitness QOU.MathlibExt.MarkovTraceRadical
open QOU.SchurWeyl.HeckeTowerWitnessStrict
open QOU.SchurWeyl QOU.SchurWeyl.Hecke QOU.SchurWeyl.HeckeInclusion
  QOU.SchurWeyl.HeckeDirectedSystem QOU.SchurWeyl.HeckeColimit

/-- **`σ₀ - σ₁` is in the radical of the presented tower trace**, over any
commutative ring, for any `h` and any root `z` of the Hecke quadratic: the trace
factors through `collapse`, which identifies the two generators. -/
theorem twGen_sub_mem_rad {R : Type*} [CommRing R] (h z : R)
    (hz : z * z = h * z + 1) :
    twGen h 0 - twGen h 1 ∈ rad (heckeTowerMarkovTrace h z hz) := by
  intro b
  change towerTrace h z ((twGen h 0 - twGen h 1) * b) = 0
  rw [towerTrace_apply, map_mul, map_sub, collapse_twGen, collapse_twGen, sub_self,
    zero_mul, map_zero]

variable {K : Type*} [Field K] [CharZero K] {q : K}

/-- **`σ₀ ≠ σ₁` in the presented tower** at `h = q - q⁻¹`, generic `q`:
`towerToColimit` sends them to `g 0 ∈ H 1` and `g 1 ∉ H 1`. -/
theorem twGen_zero_ne_one (hq0 : q ≠ 0) (hq2 : GenericParameter.NotRootOfUnity q) :
    twGen (q - q⁻¹) 0 ≠ twGen (q - q⁻¹) 1 := by
  intro heq
  have h01 : gLim K q q⁻¹ 0 = gLim K q q⁻¹ 1 := by
    rw [← towerToColimit_twGen hq0 0, ← towerToColimit_twGen hq0 1, heq]
  exact gLim_notMem_H hq0 hq2 1 (h01 ▸ gLim_mem K q q⁻¹ 0)

/-- **The presented tower's Markov trace is not faithful** at `h = q - q⁻¹`,
generic `q`, for every root `z` of `z² = h z + 1`. Witness: `σ₀ - σ₁`. -/
theorem not_isFaithful_heckeTowerMarkovTrace (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) (z : K)
    (hz : z * z = (q - q⁻¹) * z + 1) :
    ¬ IsFaithful (heckeTowerMarkovTrace (q - q⁻¹) z hz) :=
  not_isFaithful _ (twGen_sub_mem_rad (q - q⁻¹) z hz)
    (sub_ne_zero.mpr (twGen_zero_ne_one hq0 hq2))

/-- The canonical root `z = q`: `q² = (q - q⁻¹) q + 1`. -/
theorem q_isRoot (hq0 : q ≠ 0) : q * q = (q - q⁻¹) * q + 1 := by
  rw [sub_mul, inv_mul_cancel₀ hq0]; ring

/-- **Non-faithfulness at the canonical Markov parameter `z = q`.** -/
theorem not_isFaithful_heckeTowerMarkovTrace_q (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) :
    ¬ IsFaithful (heckeTowerMarkovTrace (q - q⁻¹) q (q_isRoot hq0)) :=
  not_isFaithful_heckeTowerMarkovTrace hq0 hq2 q (q_isRoot hq0)

end QOU.SchurWeyl.HeckeTowerNotFaithful
