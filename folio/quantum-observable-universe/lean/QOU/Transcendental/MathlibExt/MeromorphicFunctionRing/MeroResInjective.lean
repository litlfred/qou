/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.MeromorphicFunctionRing.ComapId

set_option autoImplicit false

/-!
# The ring of meromorphic functions on a set: `meroRes_injective`

-- Ref: [garoufalidis-wheeler-modular] Theorem 1.2 (c).

Archimedean step: T3 `meroRes_injective`
-/

open Filter Topology

namespace MeroRing

variable {E E' E'' : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [NormedAddCommGroup E'] [NormedSpace ℂ E'] [NormedAddCommGroup E'']
  [NormedSpace ℂ E'']

/-- Restriction to a smaller set. -/
def meroRes {U U' : Set E} (h : U ⊆ U') : Mero U' →+* Mero U := comap (goodMapOn_id h)

/-- **Uniqueness of the extension**: restriction to a dense subset is injective. -/
theorem meroRes_injective {U U' : Set E} (h : U ⊆ U') (hd : U' ⊆ closure U) : Function.Injective (meroRes h) := by
  intro a b hab
  obtain ⟨f, hf, rfl⟩ := exists_rep a
  obtain ⟨g, hg, rfl⟩ := exists_rep b
  have h0 := meroMk_eq_meroMk.1 hab
  refine meroMk_eq_meroMk.2 fun p hp => (((hf p hp).add (hg p hp).neg).generically_zero ((mem_closure_iff_frequently.1 (hd hp)).mono fun q hq => ?_)).mono fun x hx => ?_
  · exact (h0 q hq).mono fun x hx => by change f x + -g x = 0; rw [show f x = g x from hx, add_neg_cancel]
  · exact add_neg_eq_zero.1 hx

end MeroRing
