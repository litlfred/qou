import MathlibExt.PlusConstruction
import MathlibExt.HomotopyGroupFunctor
import MathlibExt.AlgebraicKOneLocal

/-!
# Quillen's K-groups of a ring

For any ring `R` and any `n`, `KTheory.KGroupSucc R n` is the homotopy group `π_(n + 1) (BGL(R)⁺)`,
that is `K_(n + 1)(R)`. It is a group, commutative for `n ≥ 1`, and functorial in `R`.

* `KTheory.mapStableGL_id`, `KTheory.mapStableGL_comp`: `GL(R)` is functorial in `R`.
* `KTheory.kGroupSuccMap`, `KTheory.kGroupSuccMap_id`, `KTheory.kGroupSuccMap_comp`: so is
  `K_(n + 1)(R)`.

Reference: D. Quillen, *Higher algebraic K-theory I*, Section 2.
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

/-- The map `BGL(R)⁺ ⟶ BGL(S)⁺` of a ring homomorphism. -/
noncomputable def bglPlusMap (f : R →+* S) : bglPlus R ⟶ bglPlus S := plusSpace.map (mapStableGL f)

/-- Quillen's K-groups: `KGroupSucc R n` is `K_(n + 1)(R) = π_(n + 1) (BGL(R)⁺)`. -/
abbrev KGroupSucc (R : Type u) [Ring R] (n : ℕ) : Type u :=
  HomotopyGroup.Pi (n + 1) (bglPlus R) (plusSpace.pt (stableGL R))

/-- The homomorphism of K-groups of a ring homomorphism. -/
noncomputable def kGroupSuccMap (f : R →+* S) (n : ℕ) : KGroupSucc R n →* KGroupSucc S n :=
  HomotopyGroupFunctor.homotopyGroupHom (bglPlusMap f).hom (plusSpace.map_pt _)

theorem kGroupSuccMap_id (n : ℕ) : kGroupSuccMap (RingHom.id R) n = MonoidHom.id _ := by
  have h : bglPlusMap (RingHom.id R) = CategoryTheory.CategoryStruct.id _ := by
    rw [bglPlusMap, mapStableGL_id, plusSpace.map_id]
  ext a
  change HomotopyGroupFunctor.homotopyGroupMap (bglPlusMap _).hom _ a = a
  simp only [h]
  exact congrFun (HomotopyGroupFunctor.homotopyGroupMap_id _) a

theorem kGroupSuccMap_comp (g : S →+* T) (f : R →+* S) (n : ℕ) :
    kGroupSuccMap (g.comp f) n = (kGroupSuccMap g n).comp (kGroupSuccMap f n) := by
  have h : bglPlusMap (g.comp f) = CategoryTheory.CategoryStruct.comp (bglPlusMap f)
      (bglPlusMap g) := by
    rw [bglPlusMap, mapStableGL_comp, plusSpace.map_comp]; rfl
  ext a
  change HomotopyGroupFunctor.homotopyGroupMap (bglPlusMap _).hom _ a = _
  simp only [h]
  exact congrFun (HomotopyGroupFunctor.homotopyGroupMap_comp _ _ _ _) a

end KTheory
