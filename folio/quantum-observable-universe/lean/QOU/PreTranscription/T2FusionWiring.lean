import HeckeTemperleyLieb.KaroubiTLFusion
import QOU.PreTranscription.T2FusionEigenvalueSplit

/-!
# Wiring the Karoubi fusion rule to the twist-eigenvalue labelling (pre-transcription, ring-only)

`KaroubiTLFusion.fusionIsoRect` gives, in the Karoubi envelope of the rectangular
Temperley–Lieb category, `ι(p_{m+1}) ≅ p_{m+2} ⊞ p_m`: the fusion rule
`V₁ ⊗ V_a ≅ V_{a+1} ⊕ V_{a-1}` for `a = m + 1`, with `p_k` the Jones–Wenzl projector of label `k`.
`T2FusionEigenvalueSplit` shows the monodromy exponents on the two summands are `2a` and
`-2a - 4`, they differ, and each forces its label. This file states both facts together, for the
same `a`: the two summands exist, and the exponent each carries is the one that identifies it.
No module, no division; `K` is a commutative ring and `[k]` is a unit for `1 ≤ k ≤ m + 3`.
-/

set_option autoImplicit false

namespace QOU.PreTranscription.FusionWiring

open CategoryTheory CategoryTheory.Limits
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.HeckeTemperleyLieb.KaroubiTLFusion QOU.HeckeTemperleyLieb.KaroubiTLJW
open QOU.PreTranscription.T2FusionEigenvalueSplit

universe u

variable {K : Type u} [CommRing K] (δ : K) (m : ℕ)
  (hg : ∀ k ≤ m + 1 + 1, IsUnit (qint δ (k + 1)))

include hg in
/-- For `a = m + 1`: the fusion isomorphism `ι(p_a) ≅ p_{a+1} ⊞ p_{a-1}` exists, the summand of
label `a + 1` has monodromy exponent `2a`, that of label `a - 1` has `-2a - 4`, and these two
exponents are distinct, each forcing its label among nonnegative labels. -/
theorem fusion_labelled :
    Nonempty (iPR δ m hg ≅ jwR2 δ m hg ⊞ jwR δ m (hg_m m hg)) ∧
    (T2FusionEigenvalueSplit.m ((m : ℤ) + 1) ((m : ℤ) + 1 + 1) = 2 * ((m : ℤ) + 1)) ∧
    (T2FusionEigenvalueSplit.m ((m : ℤ) + 1) ((m : ℤ) + 1 - 1) = -2 * ((m : ℤ) + 1) - 4) ∧
    (T2FusionEigenvalueSplit.m ((m : ℤ) + 1) ((m : ℤ) + 1 + 1) ≠
      T2FusionEigenvalueSplit.m ((m : ℤ) + 1) ((m : ℤ) + 1 - 1)) := by
  refine ⟨⟨fusionIsoRect δ m hg⟩, m_succ _, m_pred _, m_distinct (by positivity)⟩

end QOU.PreTranscription.FusionWiring
