import MathlibExt.ConfigurationMap
import MathlibExt.LineConfiguration

/-!
# Change of the base ring for lines in general position

Let `φ : S → R` be a homomorphism of commutative rings.

* `LineBaseChange.mapGL`: the homomorphism `GL(Sᴺ) → GL(Rᴺ)`.
* `LineBaseChange.linesMap`: the map from the lines in general position in `Sᴺ` to those in `Rᴺ`.
-/

open AlternatingChains Config Submodule Module LineConfiguration
open scoped Pointwise

universe u

namespace LineBaseChange

local notation "GL" => LinearMap.GeneralLinearGroup

variable {S R : Type u} [CommRing S] [CommRing R] (φ : S →+* R) {N : ℕ}

noncomputable section

/-- The homomorphism on the entries of a vector. -/
def vecMap (v : Fin N → S) : Fin N → R := fun i => φ (v i)

theorem vecMap_add (v w : Fin N → S) : vecMap φ (v + w) = vecMap φ v + vecMap φ w := funext fun _ => map_add φ _ _

theorem vecMap_smul (c : S) (v : Fin N → S) : vecMap φ (c • v) = φ c • vecMap φ v := funext fun _ => map_mul φ _ _

theorem vecMap_sum {ι : Type*} (s : Finset ι) (v : ι → Fin N → S) :
    vecMap φ (∑ i ∈ s, v i) = ∑ i ∈ s, vecMap φ (v i) :=
  map_sum (AddMonoidHom.mk' (vecMap φ) (vecMap_add φ)) v s

theorem vecMap_single (i : Fin N) : vecMap φ (Pi.single i 1) = Pi.single i 1 := funext fun j => by
  rw [vecMap, Pi.single_apply, Pi.single_apply, apply_ite φ, map_one, map_zero]

/-- The change of the base ring of an endomorphism. -/
def ext (A : Module.End S (Fin N → S)) : Module.End R (Fin N → R) :=
  (Pi.basisFun R (Fin N)).constr R fun i => vecMap φ (A (Pi.single i 1))

theorem ext_single (A : Module.End S (Fin N → S)) (i : Fin N) :
    ext φ A (Pi.single i 1) = vecMap φ (A (Pi.single i 1)) := by
  have h := (Pi.basisFun R (Fin N)).constr_basis R (fun i => vecMap φ (A (Pi.single i 1))) i
  rwa [Pi.basisFun_apply] at h

theorem ext_vecMap (A : Module.End S (Fin N → S)) (v : Fin N → S) : ext φ A (vecMap φ v) = vecMap φ (A v) := by
  have hv : v = ∑ i, v i • (Pi.single i 1 : Fin N → S) := by
    have h := (Pi.basisFun S (Fin N)).sum_repr v
    simp only [Pi.basisFun_repr, Pi.basisFun_apply] at h
    exact h.symm
  conv_lhs => rw [hv, vecMap_sum, map_sum]
  conv_rhs => rw [hv, map_sum, vecMap_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [vecMap_smul, map_smul, vecMap_single, ext_single, map_smul, vecMap_smul]

variable (N) in
/-- The change of the base ring, as a homomorphism of monoids. -/
def extHom : Module.End S (Fin N → S) →* Module.End R (Fin N → R) where
  toFun := ext φ
  map_one' := (Pi.basisFun R (Fin N)).ext fun i => by
    rw [Pi.basisFun_apply, ext_single]; exact vecMap_single φ i
  map_mul' A B := (Pi.basisFun R (Fin N)).ext fun i => by
    rw [Pi.basisFun_apply, ext_single]
    change _ = ext φ A (ext φ B (Pi.single i 1))
    rw [ext_single, ext_vecMap]
    rfl

variable (N) in
/-- **The homomorphism `GL(Sᴺ) → GL(Rᴺ)`.** -/
def mapGL : GL S (Fin N → S) →* GL R (Fin N → R) := Units.map (extHom φ N)

theorem mapGL_smul (g : GL S (Fin N → S)) (v : Fin N → S) : mapGL φ N g • vecMap φ v = vecMap φ (g • v) :=
  ext_vecMap φ g.val v

/-- The submodule of `Rᴺ` spanned by the image of a submodule of `Sᴺ`. -/
def push (L : Submodule S (Fin N → S)) : Submodule R (Fin N → R) := span R (vecMap φ '' (L : Set (Fin N → S)))

theorem push_span (v : Fin N → S) : push φ (S ∙ v) = R ∙ vecMap φ v := by
  refine le_antisymm (span_le.2 ?_) ((span_singleton_le_iff_mem _ _).2 (subset_span ⟨v, mem_span_singleton_self v, rfl⟩))
  rintro _ ⟨w, hw, rfl⟩
  obtain ⟨c, rfl⟩ := mem_span_singleton.1 hw
  rw [vecMap_smul]
  exact smul_mem _ _ (mem_span_singleton_self _)

theorem push_smul (g : GL S (Fin N → S)) (L : Submodule S (Fin N → S)) : push φ (g • L) = mapGL φ N g • push φ L := by
  have h (h : GL R (Fin N → R)) (s : Set (Fin N → R)) : h • span R s = span R ((h • ·) '' s) :=
    map_span (DistribMulAction.toLinearMap R _ h) s
  rw [push, push, h, Set.image_image]
  refine congrArg _ (Set.ext fun w => ⟨?_, ?_⟩)
  · rintro ⟨_, ⟨v, hv, rfl⟩, rfl⟩
    exact ⟨v, hv, mapGL_smul φ g v⟩
  · rintro ⟨v, hv, rfl⟩
    exact ⟨g • v, smul_mem_pointwise_smul _ _ _ hv, (mapGL_smul φ g v).symm⟩

/-- The image of a basis. -/
theorem exists_basis_vecMap (b : Basis (Fin N) S (Fin N → S)) :
    ∃ b' : Basis (Fin N) R (Fin N → R), ∀ i, b' i = vecMap φ (b i) := by
  obtain ⟨b', hb'⟩ := exists_basis_eq (Pi.basisFun R (Fin N)) (fun i => vecMap φ (b i)) (by
    rw [← (Pi.basisFun R (Fin N)).span_eq, span_le]
    rintro _ ⟨j, rfl⟩
    rw [Pi.basisFun_apply, ← vecMap_single φ, ← b.sum_repr (Pi.single j 1), vecMap_sum]
    refine sum_mem fun i _ => ?_
    rw [vecMap_smul]
    exact smul_mem _ _ (subset_span ⟨i, rfl⟩))
  exact ⟨b', fun i => by rw [hb']⟩

variable (N) in
/-- **The map from the lines in general position in `Sᴺ` to those in `Rᴺ`.** -/
def linesMap : (lines S (Fin N → S) N).Map (lines R (Fin N → R) N) where
  hom := mapGL φ N
  pt := push φ
  pt_smul := push_smul φ
  mem {n} x hx s hs := by
    obtain ⟨b, e, he, h⟩ := hx s hs
    obtain ⟨b', hb'⟩ := exists_basis_vecMap φ b
    refine ⟨b', e, he, fun i hi => ?_⟩
    rw [Function.comp_apply, h i hi, push_span, hb']

end

end LineBaseChange
