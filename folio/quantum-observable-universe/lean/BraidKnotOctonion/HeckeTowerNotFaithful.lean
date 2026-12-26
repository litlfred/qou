/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import HeckeTemperleyLieb.HeckeTowerGenericStrict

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
too for every `b`; the trace of `a * b` is therefore `0`, i.e. `a ∈ rad`. And
`a ≠ 0`, because the coset representation separates `σ₀` from `σ₁`
(`HeckeTowerGenericStrict.twGen_zero_ne_one`). Both steps hold over every nontrivial
commutative ring and at every `h`; this file reads them at `h = q - q⁻¹` for a unit `q`
(`q⁻¹ = Ring.inverse q`). No characteristic, no genericity of `q`, and the trace is
non-faithful for **every** admissible Markov parameter `z`.
-/

namespace QOU.SchurWeyl.HeckeTowerNotFaithful

open QOU.MathlibExt.HeckeTowerWitness QOU.MathlibExt.MarkovTraceRadical
open QOU.MathlibExt

/-- **`σ₀ - σ₁` is in the radical of the presented tower trace**, over any
commutative ring, for any `h` and any root `z` of the Hecke quadratic: the trace
factors through `collapse`, which identifies the two generators. -/
theorem twGen_sub_mem_rad {R : Type*} [CommRing R] (h z : R)
    (hz : z * z = h * z + 1) :
    twGen h 0 - twGen h 1 ∈ rad (heckeTowerMarkovTrace h z hz) :=
  HeckeTowerGenericStrict.twGen_sub_mem_rad h z hz

variable {K : Type*} [CommRing K] {q : K}

/-- **`σ₀ ≠ σ₁` in the presented tower** at `h = q - q⁻¹`, for every `q` in a nontrivial
commutative ring. -/
theorem twGen_zero_ne_one [Nontrivial K] :
    twGen (q - Ring.inverse q) 0 ≠ twGen (q - Ring.inverse q) 1 :=
  HeckeTowerGenericStrict.twGen_zero_ne_one _

/-- **The presented tower's Markov trace is not faithful** at `h = q - q⁻¹`, for every root
`z` of `z² = h z + 1`. Witness: `σ₀ - σ₁`. -/
theorem not_isFaithful_heckeTowerMarkovTrace [Nontrivial K] (z : K)
    (hz : z * z = (q - Ring.inverse q) * z + 1) :
    ¬ IsFaithful (heckeTowerMarkovTrace (q - Ring.inverse q) z hz) :=
  HeckeTowerGenericStrict.not_isFaithful_generic _ z hz

/-- The canonical root `z = q`: `q² = (q - q⁻¹) q + 1`, for a unit `q`. -/
theorem q_isRoot (hq : IsUnit q) : q * q = (q - Ring.inverse q) * q + 1 := by
  linear_combination Ring.inverse_mul_cancel q hq

/-- **Non-faithfulness at the canonical Markov parameter `z = q`.** -/
theorem not_isFaithful_heckeTowerMarkovTrace_q [Nontrivial K] (hq : IsUnit q) :
    ¬ IsFaithful (heckeTowerMarkovTrace (q - Ring.inverse q) q (q_isRoot hq)) :=
  not_isFaithful_heckeTowerMarkovTrace q (q_isRoot hq)

end QOU.SchurWeyl.HeckeTowerNotFaithful
