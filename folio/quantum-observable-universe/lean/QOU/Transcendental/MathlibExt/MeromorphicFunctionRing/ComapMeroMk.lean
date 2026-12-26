/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.MeromorphicFunctionRing.GoodMapOnComp

set_option autoImplicit false

/-!
# The ring of meromorphic functions on a set: `comap_meroMk`

-- Ref: [garoufalidis-wheeler-modular] Theorem 1.2 (c).

Archimedean step: T3 `comap_meroMk`
-/

open Filter Topology

namespace MeroRing

variable {E E' E'' : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [NormedAddCommGroup E'] [NormedSpace ℂ E'] [NormedAddCommGroup E'']
  [NormedSpace ℂ E'']

/-- **Pullback of meromorphic functions.** -/
def comap {φ : E → E'} {U : Set E} {U' : Set E'} (h : GoodMapOn φ U U') : Mero U' →+* Mero U :=
  Ideal.quotientMap (nullIdeal U)
    { toFun := fun f => ⟨f.1 ∘ φ, fun p hp => (f.2 _ (h p hp).1).comp (h p hp).2⟩
      map_one' := rfl
      map_mul' := fun _ _ => rfl
      map_zero' := rfl
      map_add' := fun _ _ => rfl }
    fun _ hf p hp => (hf _ (h p hp).1).comp (h p hp).2

theorem comap_meroMk {φ : E → E'} {U : Set E} {U' : Set E'} (h : GoodMapOn φ U U') {f : E' → ℂ} (hf : ∀ p ∈ U', MeroAt f p) :
    comap h (meroMk f hf) = meroMk (f ∘ φ) fun p hp => (hf _ (h p hp).1).comp (h p hp).2 := rfl

end MeroRing
