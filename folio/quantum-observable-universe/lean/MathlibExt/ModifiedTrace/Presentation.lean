import MathlibExt.ModifiedTrace.Circle
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.GroupWithZero.Action
import Mathlib.Data.Fintype.BigOperators

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The modified trace of an ambidextrous object

Let `J` be a simple ambidextrous object of a ribbon category that is linear over a commutative ring
`R`. An object `X` is presented by `J` with denominator `s` if `s • 𝟙 X` is a finite sum of maps
`X ⟶ J ⊗ Zᵢ ⟶ X`. For `f : X ⟶ X`, `Presentation.tr` adds up the scalars by which the partial
traces of `J ⊗ Zᵢ ⟶ X ⟶ X ⟶ J ⊗ Zᵢ` act on `J`. This is `s` times the modified trace.

* `Presentation.tr_comp_comm`: up to the denominators it does not depend on the presentation and is
  cyclic;
* `Presentation.tr_tensorRight`: it is compatible with partial traces;
* `Presentation.tr_ptrR_ptrL`: the two partial traces of `f : X ⊗ Y ⟶ X ⊗ Y` have the same modified
  trace;
* `Presentation.circle`: a circle coloured `J` around `V` presents `V`.

Reference: N. Geer, B. Patureau-Mirand, V. Turaev, *Modified quantum dimensions and re-normalized link
invariants*, Compos. Math. 145 (2009) (arXiv:0711.4229).
-/

set_option autoImplicit false

namespace MathlibExt

open CategoryTheory MonoidalCategory BraidedCategory BalancedCategory

namespace RibbonTrace

section Simple

variable {C : Type*} [Category C] [Preadditive C] {R : Type*} [CommRing R] [Linear R C]

/-- A **simple object** over the ground ring `R`: every endomorphism is a unique scalar. -/
def IsSimpleObj (R : Type*) [CommRing R] {C : Type*} [Category C] [Preadditive C] [Linear R C]
    (V : C) : Prop := Function.Bijective fun r : R => r • 𝟙 V

namespace IsSimpleObj

variable {V : C}

/-- The bracket `⟨f⟩`: the scalar by which `f` acts on a simple object. -/
noncomputable def bracket (hV : IsSimpleObj R V) (f : V ⟶ V) : R := (hV.2 f).choose

theorem bracket_smul (hV : IsSimpleObj R V) (f : V ⟶ V) : hV.bracket f • 𝟙 V = f :=
  (hV.2 f).choose_spec

theorem bracket_eq (hV : IsSimpleObj R V) {f : V ⟶ V} {r : R} (h : r • 𝟙 V = f) :
    hV.bracket f = r := hV.1 ((hV.bracket_smul f).trans h.symm)

theorem bracket_id (hV : IsSimpleObj R V) : hV.bracket (𝟙 V) = 1 := hV.bracket_eq (one_smul _ _)

theorem bracket_add (hV : IsSimpleObj R V) (f g : V ⟶ V) :
    hV.bracket (f + g) = hV.bracket f + hV.bracket g :=
  hV.bracket_eq (by rw [add_smul, bracket_smul, bracket_smul])

theorem bracket_smul' (hV : IsSimpleObj R V) (r : R) (f : V ⟶ V) :
    hV.bracket (r • f) = r * hV.bracket f :=
  hV.bracket_eq (by rw [mul_smul, bracket_smul])

end IsSimpleObj

end Simple

variable {C : Type*} [Category C] [MonoidalCategory C] [BraidedCategory C] [RightRigidCategory C]
  [RibbonCategory C] [Preadditive C] [MonoidalPreadditive C] {R : Type*} [CommRing R] [Linear R C]
  [MonoidalLinear R C]

/-- `f ↦ ⟨tr_Z f⟩` on endomorphisms of `J ⊗ Z`, as a linear map. -/
noncomputable def openTrace {J : C} (hs : IsSimpleObj R J) (Z : C) : (J ⊗ Z ⟶ J ⊗ Z) →ₗ[R] R where
  toFun f := hs.bracket (ptrR f)
  map_add' f g := by rw [ptrR_add, hs.bracket_add]
  map_smul' r f := by rw [ptrR_smul, hs.bracket_smul', RingHom.id_apply, smul_eq_mul]

/-- A **presentation of `X` by `J`** with denominator `s`: finitely many maps `X ⟶ J ⊗ Zᵢ ⟶ X`
whose composites add up to `s • 𝟙 X`. -/
structure Presentation (R : Type*) [CommRing R] [Linear R C] (J X : C) (s : R) where
  /-- The index set of the sum. -/
  ι : Type
  [fin : Fintype ι]
  /-- The complementary objects. -/
  Z : ι → C
  /-- The maps into `J ⊗ Zᵢ`. -/
  p : ∀ i, X ⟶ J ⊗ Z i
  /-- The maps back. -/
  q : ∀ i, J ⊗ Z i ⟶ X
  sum_eq : ∑ i, p i ≫ q i = s • 𝟙 X

namespace Presentation

attribute [instance] Presentation.fin

variable {J : C} (hs : IsSimpleObj R J) {X Y : C} {s t : R}

/-- `s` times the modified trace, computed from a presentation. -/
noncomputable def tr (P : Presentation R J X s) (f : X ⟶ X) : R :=
  ∑ i, openTrace hs (P.Z i) (P.q i ≫ f ≫ P.p i)

theorem tr_add (P : Presentation R J X s) (f g : X ⟶ X) :
    P.tr hs (f + g) = P.tr hs f + P.tr hs g := by
  simp [tr, Preadditive.add_comp, Preadditive.comp_add, Finset.sum_add_distrib]

theorem tr_smul (P : Presentation R J X s) (r : R) (f : X ⟶ X) :
    P.tr hs (r • f) = r * P.tr hs f := by
  simp [tr, Linear.smul_comp, Linear.comp_smul, Finset.mul_sum]

/-- **Two presentations give proportional traces, and the trace is cyclic.** -/
theorem tr_comp_comm (hJ : IsAmbidextrous J) (P : Presentation R J X s) (Q : Presentation R J Y t)
    (u : X ⟶ Y) (v : Y ⟶ X) : t * P.tr hs (u ≫ v) = s * Q.tr hs (v ≫ u) := by
  have h1 : ∀ i, t * openTrace hs (P.Z i) (P.q i ≫ (u ≫ v) ≫ P.p i) =
      ∑ j, openTrace hs (P.Z i) ((P.q i ≫ u ≫ Q.p j) ≫ Q.q j ≫ v ≫ P.p i) := by
    intro i
    rw [← map_sum, ← smul_eq_mul, ← map_smul]
    congr 1
    calc _ = (P.q i ≫ u) ≫ (t • 𝟙 Y) ≫ v ≫ P.p i := by
          simp [Linear.smul_comp, Linear.comp_smul]
      _ = _ := by
          rw [← Q.sum_eq]; simp [Preadditive.sum_comp, Preadditive.comp_sum]
  have h2 : ∀ j, s * openTrace hs (Q.Z j) (Q.q j ≫ (v ≫ u) ≫ Q.p j) =
      ∑ i, openTrace hs (Q.Z j) ((Q.q j ≫ v ≫ P.p i) ≫ P.q i ≫ u ≫ Q.p j) := by
    intro j
    rw [← map_sum, ← smul_eq_mul, ← map_smul]
    congr 1
    calc _ = (Q.q j ≫ v) ≫ (s • 𝟙 X) ≫ u ≫ Q.p j := by
          simp [Linear.smul_comp, Linear.comp_smul]
      _ = _ := by
          rw [← P.sum_eq]; simp [Preadditive.sum_comp, Preadditive.comp_sum]
  rw [tr, tr, Finset.mul_sum, Finset.mul_sum, Finset.sum_congr rfl fun i _ => h1 i,
    Finset.sum_congr rfl fun i _ => h2 i, Finset.sum_comm]
  refine Finset.sum_congr rfl fun j _ => Finset.sum_congr rfl fun i _ => ?_
  exact congrArg hs.bracket (hJ.cyclic _ _)

/-- `J` presents itself. -/
def self (J : C) : Presentation R J J 1 where
  ι := Unit
  Z _ := 𝟙_ C
  p _ := (ρ_ J).inv
  q _ := (ρ_ J).hom
  sum_eq := by simp

/-- `X ⊗ W` is presented by `J` if `X` is. -/
def tensorRight (P : Presentation R J X s) (W : C) : Presentation R J (X ⊗ W) s where
  ι := P.ι
  Z i := P.Z i ⊗ W
  p i := P.p i ▷ W ≫ (α_ _ _ _).hom
  q i := (α_ _ _ _).inv ≫ P.q i ▷ W
  sum_eq := by
    simp only [Category.assoc, Iso.hom_inv_id_assoc, ← comp_whiskerRight]
    rw [← sum_whiskerRight, P.sum_eq, MonoidalLinear.smul_whiskerRight, id_whiskerRight]

/-- **The partial trace property.** -/
theorem tr_tensorRight (P : Presentation R J X s) {W : C} (f : X ⊗ W ⟶ X ⊗ W) :
    (P.tensorRight W).tr hs f = P.tr hs (ptrR f) := by
  refine Finset.sum_congr rfl fun i _ => congrArg hs.bracket ?_
  rw [ptrR_tensor, ← ptrR_whiskerRight]
  simp [tensorRight]

/-- If the identity of `W` is a sum of maps through presented objects, `W` is presented. -/
def ofSum {κ : Type} [Fintype κ] [DecidableEq κ] {W : C} (X : κ → C) (s : κ → R)
    (P : ∀ k, Presentation R J (X k) (s k)) (a : ∀ k, W ⟶ X k) (b : ∀ k, X k ⟶ W)
    (h : ∑ k, a k ≫ b k = 𝟙 W) : Presentation R J W (∏ k, s k) where
  ι := Σ k, (P k).ι
  Z x := (P x.1).Z x.2
  p x := a x.1 ≫ (P x.1).p x.2
  q x := (∏ k ∈ Finset.univ.erase x.1, s k) • (P x.1).q x.2 ≫ b x.1
  sum_eq := by
    rw [Fintype.sum_sigma, ← h, Finset.smul_sum]
    refine Finset.sum_congr rfl fun k _ => ?_
    have : a k ≫ (∑ i, (P k).p i ≫ (P k).q i) ≫ b k = s k • a k ≫ b k := by
      rw [(P k).sum_eq]; simp [Linear.smul_comp, Linear.comp_smul]
    rw [← Finset.prod_erase_mul _ _ (Finset.mem_univ k), mul_smul, ← this]
    simp [Preadditive.sum_comp, Preadditive.comp_sum, Finset.smul_sum, Linear.comp_smul]

/-- A retract of a presented object is presented. -/
def retract (P : Presentation R J X s) {W : C} (a : W ⟶ X) (b : X ⟶ W) (h : a ≫ b = 𝟙 W) :
    Presentation R J W s where
  ι := P.ι
  Z := P.Z
  p i := a ≫ P.p i
  q i := P.q i ≫ b
  sum_eq := by
    have : a ≫ (∑ i, P.p i ≫ P.q i) ≫ b = s • 𝟙 W := by
      rw [P.sum_eq, Linear.smul_comp, Linear.comp_smul, Category.id_comp, h]
    rw [← this]; simp [Preadditive.sum_comp, Preadditive.comp_sum]

/-- **The circle presentation**: if a circle coloured `J` around `V` is the scalar `s`, then `J`
presents `V` with denominator `s`. -/
noncomputable def circle {V : C} (h : openHopf V J = s • 𝟙 V) : Presentation R J V s where
  ι := Unit
  Z _ := V ⊗ Jᘁ
  p _ := loopIn J V
  q _ := loopOut J V
  sum_eq := by simp [loopIn_loopOut, h]

theorem tr_circle {V : C} (h : openHopf V J = s • 𝟙 V) (r : R) :
    (circle h).tr hs (r • 𝟙 V) = r * hs.bracket (openHopf J V) := by
  rw [tr_smul]
  congr 1
  simp only [tr, circle, Finset.univ_unique, Finset.sum_singleton, Category.id_comp]
  exact congrArg hs.bracket (ptrR_loopOut_loopIn J V)

/-- **The two partial traces of `f : X ⊗ Y ⟶ X ⊗ Y`** have the same modified trace. -/
theorem tr_ptrR_ptrL (hJ : IsAmbidextrous J) (P : Presentation R J X s) (Q : Presentation R J Y t)
    (f : X ⊗ Y ⟶ X ⊗ Y) : t * P.tr hs (ptrR f) = s * Q.tr hs (ptrL f) := by
  have h := tr_comp_comm hs hJ (P.tensorRight Y) (Q.tensorRight X) (f ≫ (β_ Y X).inv) (β_ Y X).hom
  rw [tr_tensorRight, tr_tensorRight, Category.assoc, Iso.inv_hom_id, Category.comp_id] at h
  rw [h, ptrL_eq_ptrR]

end Presentation

end RibbonTrace
end MathlibExt
