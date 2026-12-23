import MathlibExt.AlgebraicKOneLocal

/-!
# `GL(R)` is functorial in the ring `R`

`KTheory.mapStableGL_id` and `KTheory.mapStableGL_comp`, for the homomorphism `GL(R) → GL(S)`
induced by a ring homomorphism `R → S`.
-/

universe u

namespace KTheory

variable {R S T : Type u} [Ring R] [Ring S] [Ring T]

theorem mapVec_id : mapVec (RingHom.id R) = AddMonoidHom.id _ :=
  AddMonoidHom.ext fun _ => Finsupp.ext fun _ => rfl

theorem mapEnd_id : mapEnd (RingHom.id R) = RingHom.id _ := RingHom.ext fun φ =>
  mapEnd_ext (RingHom.id R) fun j => by rw [mapEnd_mapVec, mapVec_id]; rfl

theorem mapEnd_comp (g : S →+* T) (f : R →+* S) (φ : StableEnd R) :
    mapEnd (g.comp f) φ = mapEnd g (mapEnd f φ) :=
  mapEnd_ext (g.comp f) fun j => by
    have h (v : ℕ →₀ R) : mapVec (g.comp f) v = mapVec g (mapVec f v) := Finsupp.ext fun _ => rfl
    rw [mapEnd_mapVec, h, h, mapEnd_mapVec, mapEnd_mapVec]

theorem mapStableGL_id : mapStableGL (RingHom.id R) = MonoidHom.id (stableGL R) :=
  MonoidHom.ext fun g => Subtype.ext <| Units.ext <| congrArg (· (g.1 : StableEnd R)) mapEnd_id

theorem mapStableGL_comp (g : S →+* T) (f : R →+* S) :
    mapStableGL (g.comp f) = (mapStableGL g).comp (mapStableGL f) :=
  MonoidHom.ext fun x => Subtype.ext <| Units.ext <| mapEnd_comp g f x.1

end KTheory
