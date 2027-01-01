import MathlibExt.DualQuasiBialgebra.IndependentSectors
import MathlibExt.DualQuasiBialgebra.ExteriorPowers
import MathlibExt.ElementaryStrand
import MathlibExt.ForceDegree
import Mathlib.RingTheory.Bialgebra.GroupLike

/-!
# The line of a group-like element

`g` is a group-like element of a bialgebra `H` over a commutative ring `R`. The line of `g` is the comodule `R` with
coaction `v ↦ v ⊗ g`.

* `lineOf_isLine`: if `g` has an inverse that is group-like, the line of `g` is a line, and `linePairing` is the pairing
  with the line of the inverse.
* `lineOf_onlyScalars`: its endomorphisms are scalars.
* `lineOf_braid`: two lines cross by a scalar, the crossing form at the two elements.
* `lineOf_elementary`: a line is elementary if no positive power of the square of its crossing with itself is `1`.
* `lineOf_sector`: if a quotient sends `g` to `1`, the line is trivial along it.
-/

set_option autoImplicit false

open TensorProduct CategoryTheory MonoidalCategory MathlibExt.StrandsSplit MathlibExt.ForceOfAStrand

namespace DualQuasiBialgebra.Comod

universe u w x

variable {R : Type u} {H : Type w} [CommRing R] [Ring H] [Bialgebra R H]

/-- **The line of a group-like element**: `v ↦ v ⊗ g`. -/
noncomputable def lineOf {g : H} (hg : IsGroupLikeElem R g) : Comod (ofBialgebra R H) where
  carrier := R
  coaction :=
    { ρ := (TensorProduct.mk R R H).flip g
      coassoc := fun v => (congrArg (v ⊗ₜ[R] ·) hg.comul_eq_tmul_self).symm
      rid_counit := fun v => (congrArg (· • v) hg.counit_eq_one).trans (one_smul R v) }

variable {g g' : H} (hg : IsGroupLikeElem R g) (hg' : IsGroupLikeElem R g')

theorem lineOf_tensor (v w : R) : (lineOf hg ⊗ lineOf hg').coaction.ρ (v ⊗ₜ[R] w) = (v ⊗ₜ[R] w) ⊗ₜ[R] (g * g') := rfl

/-- The multiplication of scalars, from the line of `g` and the line of an inverse to the unit object. -/
noncomputable def linePairingIso (h : g * g' = 1) : lineOf hg ⊗ lineOf hg' ≅ 𝟙_ (Comod (ofBialgebra R H)) :=
  isoMk (TensorProduct.lid R R) <| LinearMap.congr_fun
    (f := (𝟙_ (Comod (ofBialgebra R H))).coaction.ρ ∘ₗ (TensorProduct.lid R R).toLinearMap)
    (g := TensorProduct.map (TensorProduct.lid R R).toLinearMap .id ∘ₗ (lineOf hg ⊗ lineOf hg').coaction.ρ)
    (TensorProduct.ext' fun (v w : R) => congrArg ((v • w) ⊗ₜ[R] ·) h.symm)

/-- **The line of an inverse is a dual.** -/
@[reducible] noncomputable def linePairing (h : g * g' = 1) (h' : g' * g = 1) :
    ExactPairing (lineOf hg) (lineOf hg') where
  coevaluation' := (linePairingIso hg hg' h).inv
  evaluation' := (linePairingIso hg' hg h').hom
  coevaluation_evaluation' := Hom.ext (TensorProduct.ext' fun (v : R) (r : R) => by
    change TensorProduct.map (TensorProduct.lid R R).toLinearMap .id
      ((α_ (lineOf hg') (lineOf hg) (lineOf hg')).inv.lin (v ⊗ₜ[R] ((1 : R) ⊗ₜ[R] r))) =
        (1 : R) ⊗ₜ[R] (r • v)
    rw [assoc_inv_lin_apply]
    change (v • (1 : R)) ⊗ₜ[R] r = (1 : R) ⊗ₜ[R] (r • v)
    rw [TensorProduct.smul_tmul, smul_eq_mul, smul_eq_mul, mul_comm])
  evaluation_coevaluation' := Hom.ext (TensorProduct.ext' fun (r : R) (v : R) => by
    change TensorProduct.map .id (TensorProduct.lid R R).toLinearMap
      ((α_ (lineOf hg) (lineOf hg') (lineOf hg)).hom.lin (((1 : R) ⊗ₜ[R] r) ⊗ₜ[R] v)) = (r • v) ⊗ₜ[R] (1 : R)
    rw [assoc_hom_lin_apply]
    change (1 : R) ⊗ₜ[R] (r • v) = (r • v) ⊗ₜ[R] (1 : R)
    exact (congrArg ((1 : R) ⊗ₜ[R] ·) (_root_.mul_one (r • v)).symm).trans
      ((TensorProduct.smul_tmul (r • v) (1 : R) (1 : R)).symm.trans (congrArg (· ⊗ₜ[R] (1 : R)) (_root_.mul_one (r • v)))))

include hg' in
/-- **The line of an invertible group-like element is a line.** -/
theorem lineOf_isLine (h : g * g' = 1) (h' : g' * g = 1) : IsLine (lineOf hg) :=
  ⟨lineOf hg', linePairing hg hg' h h', inferInstanceAs (IsIso (linePairingIso hg' hg h').hom)⟩

/-- **Every endomorphism of a line is a scalar.** -/
theorem lineOf_onlyScalars : OnlyScalars R (lineOf hg) := fun f =>
  ⟨f.lin (1 : R), Hom.ext (LinearMap.ext_ring (_root_.mul_one (M := R) (f.lin (1 : R))).symm)⟩

theorem lineOf_trivialAlong {A : Type x} [Ring A] [Bialgebra R A] (p : H →ₐc[R] A) (h : p g = 1) :
    TrivialAlong p (lineOf hg) := fun v => congrArg (v ⊗ₜ[R] ·) h

/-- The line lies in the sector of `I` if every quotient outside `I` sends `g` to `1`. -/
theorem lineOf_sector {ι : Type*} {p : ι → Quotient.{u, w, x} R H} {I : Set ι} (h : ∀ i, i ∉ I → (p i).map g = 1) :
    Sector p I (lineOf hg) :=
  ⟨inferInstanceAs (Module.Finite R R), inferInstanceAs (Module.Free R R), fun i hi =>
    lineOf_trivialAlong hg (p i).map (h i hi)⟩

section Crossing

variable (T : Quasitriangular (ofBialgebra R H))

/-- **Two lines cross by a scalar.** -/
theorem lineOf_braid (v w : R) : braidEquiv (lineOf hg).coaction (lineOf hg').coaction T (v ⊗ₜ[R] w) =
    T.r.1 (g ⊗ₜ[R] g') • (w ⊗ₜ[R] v) := by
  rw [braidEquiv_apply, Coaction.act_apply]
  exact map_smul (TensorProduct.comm R R R) _ (v ⊗ₜ[R] w)

/-- The full turn of a line around itself is a scalar. -/
theorem lineOf_turn : letI := braided T
    MathlibExt.MugerCentre.doubleBraiding (lineOf hg) (lineOf hg) = (T.r.1 (g ⊗ₜ[R] g) ^ 2) • 𝟙 _ := by
  let := braided T
  refine Hom.ext (TensorProduct.ext' fun (v : R) (w : R) => ?_)
  change braidEquiv (lineOf hg).coaction (lineOf hg).coaction T
    (braidEquiv (lineOf hg).coaction (lineOf hg).coaction T (v ⊗ₜ[R] w)) = (T.r.1 (g ⊗ₜ[R] g) ^ 2) • (v ⊗ₜ[R] w)
  refine (congrArg (braidEquiv (lineOf hg).coaction (lineOf hg).coaction T) (lineOf_braid hg hg T v w)).trans ?_
  refine (map_smul (braidEquiv (lineOf hg).coaction (lineOf hg).coaction T) _ (w ⊗ₜ[R] v)).trans ?_
  refine (congrArg (T.r.1 (g ⊗ₜ[R] g) • ·) (lineOf_braid hg hg T w v)).trans ?_
  rw [pow_two]
  exact smul_smul _ _ (v ⊗ₜ[R] w)

/-- **A line is elementary** if no positive power of its turn is `1`. -/
theorem lineOf_elementary (h : ∀ m : ℕ, 0 < m → (T.r.1 (g ⊗ₜ[R] g) ^ 2) ^ m ≠ 1) : letI := braided T
    Elementary R (lineOf hg) := by
  let := braided T
  refine ⟨lineOf_onlyScalars hg, fun m hm e => h m hm ?_⟩
  rw [turns_scalar (lineOf_turn hg T)] at e
  have h1 := congrArg (TensorProduct.lid R R) (LinearMap.congr_fun (congrArg Hom.lin e) ((1 : R) ⊗ₜ[R] (1 : R)))
  change TensorProduct.lid R R (((T.r.1 (g ⊗ₜ[R] g) ^ 2) ^ m) • ((1 : R) ⊗ₜ[R] (1 : R))) = TensorProduct.lid R R ((1 : R) ⊗ₜ[R] (1 : R)) at h1
  rw [map_smul, TensorProduct.lid_tmul, one_smul, smul_eq_mul, _root_.mul_one] at h1
  exact h1

end Crossing

end DualQuasiBialgebra.Comod
