import QOU.Transcendental.MassTheory.MobiusMutualChannel.ZeroMeanMutualKernelIntegralZero
import QOU.MassTheory.MobiusEnergy
import MathlibExt.CrossingModelPairLocality
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import QOU.Core.MobiusMutualChannelAlgebra

/-!
# `MobiusMutualChannel`, step 8 of 25: `zeroMeanMutualKernel_not_pos`

Split from `QOU.Transcendental.MassTheory.MobiusMutualChannel` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 zeroMeanMutualKernel_not_pos
-/

set_option autoImplicit false


namespace QOU

open MeasureTheory
namespace LinkEmbedding
variable {M : Type*} {n : ℕ}

/-- **And it genuinely changes sign** — it is not everywhere positive.

    This is what makes the O2 clearance real rather than formal: a kernel whose
    mean is zero cannot be strictly positive throughout, so the subtraction has
    actually moved the channel out of the class `coth` was excluded from. The
    contrast with `mutualIntegrand_pos_of_ne`, which holds with no hypothesis
    whatsoever, is the whole content. -/
theorem zeroMeanMutualKernel_not_pos (L : LinkEmbedding M n)
    {δ : ℝ} (hδ : HasUniformSeparation L δ) {i j : Fin n} (hij : i ≠ j)
    (s : ℝ) (hmeas : Measurable fun t => L.mutualIntegrand i j s t) :
    ¬ (∀ t ∈ Set.Ioo (0:ℝ) 1, 0 < L.zeroMeanMutualKernel i j s t) := by
  intro hpos
  have hint := L.mutualIntegrand_intervalIntegrable hδ hij s 0 1 hmeas
  have hintk : IntervalIntegrable
      (fun t => L.zeroMeanMutualKernel i j s t) volume 0 1 := by
    unfold zeroMeanMutualKernel
    exact hint.sub intervalIntegrable_const
  have hgt : 0 < ∫ t in (0:ℝ)..1, L.zeroMeanMutualKernel i j s t :=
    intervalIntegral.intervalIntegral_pos_of_pos_on hintk hpos (by norm_num)
  rw [L.zeroMeanMutualKernel_integral_zero hδ hij s hmeas] at hgt
  exact lt_irrefl 0 hgt

end LinkEmbedding


/-! ## §6  The measure was an unstated assumption — removed, not documented

§5's O2 theorem integrates against the **flat parameter measure** `ds`. The
literature O'Hara energy does not: its integrand carries the arclength weights
`|γ'(s)||γ'(t)|`, which is exactly what makes it reparametrisation-invariant.
The two coincide only for unit-speed parametrisation, and `LinkEmbedding` carries
no derivative data with which to say so — so §5 silently assumed constant speed.

"Zero mean" is a statement ABOUT A MEASURE, so that assumption is not cosmetic
here: the physically intended one is the charge/arclength density, not `ds`.

The fix is to state O2 against an ARBITRARY density `w` rather than to write the
constant-speed caveat into a docstring. Arclength is then one instance, `w = 1`
recovers §5 exactly, and nothing is assumed that is not named in the hypotheses.
`w` is a bare function, so its integrability and non-degeneracy are carried
explicitly — they cannot be derived from anything `LinkEmbedding` holds. -/

namespace LinkEmbedding


variable {M : Type*} {n : ℕ}


/-- The **`w`-weighted mean** of the mutual integrand over the second
    component's parameter. With `w = |γ'|` this is the arclength mean the
    O'Hara energy actually uses. -/
noncomputable def weightedPairMean (L : LinkEmbedding M n) (i j : Fin n)
    (s : ℝ) (w : ℝ → ℝ) : ℝ :=
  (∫ t in (0:ℝ)..1, L.mutualIntegrand i j s t * w t) / (∫ t in (0:ℝ)..1, w t)

/-- The mutual kernel with its own `w`-weighted mean subtracted. -/
noncomputable def zeroMeanMutualKernelW (L : LinkEmbedding M n) (i j : Fin n)
    (s : ℝ) (w : ℝ → ℝ) (t : ℝ) : ℝ :=
  L.mutualIntegrand i j s t - L.weightedPairMean i j s w

end LinkEmbedding

end QOU
