import QOU.PreTranscription.T0BraidClosureMarkov
import QOU.PreTranscription.T0FullTwist

/-!
# Stage `T0`: the Reidemeister-I curl is the ribbon twist (Conditional class; instance for ribbon categories in `T0NegativeKinkLemma`)

In a braided pivotal category with a twist `θ` (`T0FullTwist.Twist`), the partial trace of the
crossing `β_{V,V}` over one strand is the curl `κ⁺_V = ptr_V β_{V,V} : V ⟶ V`
(`T0BraidClosureMarkov.ptrRight`).  The ribbon identity says `κ^{±}_V = θ_V^{±1}`.  Nothing here
proves it: it needs the compatibility of `θ` with the pivotal structure, `θ_{V*} = (θ_V)*`.
It is stated as the **Conditional class** `CurlIsTwist`, and the Markov-II
consequences for the open braid are derived from it:

* `ptrRight_stabilise_pos`: `ptr_V (stabilise β β_{V,V}) = β ≫ (X ◁ θ_V)`;
* `ptrRight_stabilise_neg`: `ptr_V (stabilise β β_{V,V}⁻¹) = β ≫ (X ◁ θ_V⁻¹)`.

These are the explicit hypotheses N13 (Markov trace) and N8/N2/N29 (framing, writhe) need.

**Status of the proof (2026-12-12).** The Drinfeld isomorphism `MathlibExt.drinfeldIso` and the
ribbon pivotal structure `QOU.MathlibExt.pivotalOfRibbon` (pivotor `θ ≫ drinfeldIso`, monoidal by
`twist_drinfeld_monoidal`) already exist, sorry-free.  Under that structure the pivotal trace is the
twisted braided closure (`qTrRight_eq_qTrWith_twist`).  What does not exist is the **kink lemma**:
that the Reidemeister-I curl of that closure is `θ_V^{±1}`.  The class below is exactly that
statement, for a given pivotal structure and twist (it fails for an arbitrary pair: both sets are
torsors under monoidal automorphisms of `𝟭 C`, `T0PivotalTorsor`).  For `pivotalOfRibbon` in a
ribbon category it holds: the instance is `T0NegativeKinkLemma.curlIsTwist_ribbon` (2026-12-15),
from `T0KinkLemma` (positive curl) and `T0NegativeKinkLemma` (negative curl).

Scope (a); no ring, no `classical`, no `sorry`.
-/

set_option autoImplicit false

namespace QOU.PreTranscription.T0CurlIsTwist

open CategoryTheory MonoidalCategory BraidedCategory MathlibExt
open QOU.PreTranscription.T0FullTwist QOU.PreTranscription.T0BraidClosureMarkov

universe v u

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [RightRigidCategory C]
  [PivotalCategory C] [BraidedCategory C]

/-- **Conditional class.** For `pivotalOfRibbon` in a ribbon category the instance is
`T0NegativeKinkLemma.curlIsTwist_ribbon`. The positive and negative curls are `θ` and `θ⁻¹`. -/
class CurlIsTwist (T : Twist C) : Prop where
  curl_pos : ∀ V : C, ptrRight (β_ V V).hom = T.θ.hom.app V
  curl_neg : ∀ V : C, ptrRight (β_ V V).inv = T.θ.inv.app V

theorem ptrRight_stabilise_pos (T : Twist C) [CurlIsTwist T] {X V : C} (β : X ⊗ V ⟶ X ⊗ V) :
    ptrRight (stabilise β (β_ V V).hom) = β ≫ (X ◁ T.θ.hom.app V) := by
  rw [ptrRight_stabilise, CurlIsTwist.curl_pos (T := T) V]

theorem ptrRight_stabilise_neg (T : Twist C) [CurlIsTwist T] {X V : C} (β : X ⊗ V ⟶ X ⊗ V) :
    ptrRight (stabilise β (β_ V V).inv) = β ≫ (X ◁ T.θ.inv.app V) := by
  rw [ptrRight_stabilise, CurlIsTwist.curl_neg (T := T) V]

end QOU.PreTranscription.T0CurlIsTwist
