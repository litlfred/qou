import QOU.BraidsAndKnots.AssociatorLaws.Formal
import QOU.BraidsAndKnots.AssociatorLaws.Twist
import QOU.BraidsAndKnots.HAdicDrinfeld.ModuleMonoidal
import QOU.BraidsAndKnots.HAdicDrinfeld.ModuleTwist

/-!
# The h-adic Drinfeld category is a deformation of a symmetric category

Bean `qou-tnz5`. `ModuleMonoidal.lean`, `ModuleHexagon.lean` and `ModuleTwist.lean` build the h-adic
Drinfeld category of a `CasimirData` by hand: associativity `a ∘ ρ(Φ(c t₁₂, c t₂₃))`, braiding
`σ ∘ ρ(E(c t))`, twist `ρ(E(c C))`. This file shows that it is a special case of the general
deformation theorem of `AssociatorLaws/Hexagon.lean`.

* `Plain D U`: the category `Rep D` with the tensor product through `Δ` and the associativity, unit
  and flip of `k`-modules. It is a `k`-linear symmetric monoidal category.
* `infBraiding`: the action of the invariant tensor `t` is an infinitesimal braiding of `Plain D U`.
* `deformation`: for a scale `c` with `c ^ N = 0` and a formal associator modulo words of length
  `N`, the multiples of `c` are an admissible family for `c t`.
* `associator_eq`, `monoidal_eq`, `braiding_eq`: the deformed associativity, the deformed monoidal
  category and the deformed braiding are those of the h-adic Drinfeld category.
* `infTwist`, `twist_eq`: the Casimir element gives an infinitesimal twist, and the deformed twist
  is that of the h-adic Drinfeld category.

Base ring (§7c): an arbitrary commutative `ℚ`-algebra `k`. Sorry-free.

-- Ref: [drinfeld1990] Leningrad Math. J. 1 (1990) 1419–1457, §2
-- Ref: [kassel1995] Quantum Groups, Ch. XX
-/

namespace QOU.BraidsAndKnots.HAdicDrinfeld

open scoped TensorProduct
open CategoryTheory MonoidalCategory
open QOU.HeckeTemperleyLieb.QuasiYangBaxterFromHexagon
open QOU.BraidsAndKnots.RationalAssociator
open QOU.KZ.AssociatorLaws (InfBraiding AdmFamily CatAssociator)

universe u w v

variable {k : Type u} {A : Type w} [CommRing k] [Ring A] [Algebra k A]

namespace Rep

section Additive

variable {D : CasimirData k A} {X Y : Rep.{u, w, v} D}

instance : Zero (X ⟶ Y) := ⟨⟨0, fun a => by simp⟩⟩
instance : Add (X ⟶ Y) := ⟨fun f g => ⟨f.f + g.f, fun a => by
  rw [LinearMap.add_comp, LinearMap.comp_add, f.comm, g.comm]⟩⟩
instance : Neg (X ⟶ Y) := ⟨fun f => ⟨-f.f, fun a => by
  rw [LinearMap.neg_comp, LinearMap.comp_neg, f.comm]⟩⟩
instance : Sub (X ⟶ Y) := ⟨fun f g => ⟨f.f - g.f, fun a => by
  rw [LinearMap.sub_comp, LinearMap.comp_sub, f.comm, g.comm]⟩⟩
instance : SMul k (X ⟶ Y) := ⟨fun r f => ⟨r • f.f, fun a => by
  rw [LinearMap.smul_comp, LinearMap.comp_smul, f.comm]⟩⟩
instance : SMul ℕ (X ⟶ Y) := ⟨fun r f => ⟨r • f.f, fun a => by
  rw [LinearMap.smul_comp, LinearMap.comp_smul, f.comm]⟩⟩
instance : SMul ℤ (X ⟶ Y) := ⟨fun r f => ⟨r • f.f, fun a => by
  rw [LinearMap.smul_comp, LinearMap.comp_smul, f.comm]⟩⟩

theorem f_injective : Function.Injective (fun φ : X ⟶ Y => φ.f) := fun _ _ h => hom_ext h

instance : AddCommGroup (X ⟶ Y) :=
  f_injective.addCommGroup (fun φ : X ⟶ Y => φ.f) rfl (fun _ _ => rfl) (fun _ => rfl)
    (fun _ _ => rfl) (fun _ _ => rfl) (fun _ _ => rfl)

@[simp] theorem add_f (f g : X ⟶ Y) : (f + g).f = f.f + g.f := rfl
@[simp] theorem smul_f (r : k) (f : X ⟶ Y) : (r • f).f = r • f.f := rfl

/-- The underlying map, as an additive map. -/
def toLin : (X ⟶ Y) →+ (X.V →ₗ[k] Y.V) where
  toFun φ := φ.f
  map_zero' := rfl
  map_add' _ _ := rfl

instance : Module k (X ⟶ Y) := Function.Injective.module k toLin f_injective fun _ _ => rfl

end Additive

variable {D : CasimirData k A}

instance : Preadditive (Rep.{u, w, v} D) where
  homGroup X Y := inferInstanceAs (AddCommGroup (X ⟶ Y))
  add_comp _ _ _ f g h := hom_ext (LinearMap.comp_add f.f g.f h.f)
  comp_add _ _ _ f g h := hom_ext (LinearMap.add_comp f.f h.f g.f)

instance : Linear k (Rep.{u, w, v} D) where
  homModule X Y := inferInstanceAs (Module k (X ⟶ Y))
  smul_comp _ _ _ r f g := hom_ext (LinearMap.comp_smul g.f r f.f)
  comp_smul _ _ _ f r g := hom_ext (LinearMap.smul_comp r g.f f.f)

variable [Algebra ℚ k] [Algebra ℚ A] [IsScalarTower ℚ k A]

noncomputable instance : Linear ℚ (Rep.{u, w, v} D) where
  homModule X Y := Module.compHom (X ⟶ Y) (algebraMap ℚ k)
  smul_comp _ _ _ r f g := Linear.smul_comp _ _ _ (algebraMap ℚ k r) f g
  comp_smul _ _ _ f r g := Linear.comp_smul _ _ _ f (algebraMap ℚ k r) g

/-- The braid data with scale `0`: its associator and braiding are those of `k`-modules. -/
noncomputable def trivialData (U : CounitData D) : BraidData D where
  N := 1
  c := 0
  hc := by simp
  U := U
  E := 1
  hE := map_one _
  Φ := 1
  assoc :=
    { const := map_one _
      inv := fun _ _ _ _ => by simp
      hex := by simp [Hexagon]
      pent := by simp [RationalAssociator.Pentagon] }

variable (D) in
/-- The category `Rep D` with the tensor structure of `k`-modules. -/
def Plain (_U : CounitData D) : Type _ := Rep.{u, w, u} D

namespace Plain

variable (U : CounitData D)

instance : Category (Plain D U) := inferInstanceAs (Category (Rep.{u, w, u} D))
instance : Preadditive (Plain D U) := inferInstanceAs (Preadditive (Rep.{u, w, u} D))
instance : Linear k (Plain D U) := inferInstanceAs (Linear k (Rep.{u, w, u} D))
noncomputable instance : Linear ℚ (Plain D U) := inferInstanceAs (Linear ℚ (Rep.{u, w, u} D))
noncomputable instance : MonoidalCategory (Plain D U) := monoidal (trivialData U).toAssocData
noncomputable instance : BraidedCategory (Plain D U) := braided (trivialData U)

theorem assoc3_one (c : k) {N : ℕ} (hc : c ^ N = 0) : D.assoc3 c hc 1 = 1 := by
  simp [CasimirData.assoc3]

theorem associator_f (X Y Z : Plain D U) :
    (α_ X Y Z).hom.f = (TensorProduct.assoc k X.V Y.V Z.V).toLinearMap := by
  change _ ∘ₗ action3 _ _ _ (D.assoc3 _ _ 1) = _
  rw [assoc3_one, map_one]; rfl

theorem braiding_f (X Y : Plain D U) :
    (β_ X Y).hom.f = (TensorProduct.comm k X.V Y.V).toLinearMap := by
  change _ ∘ₗ pairAction _ _ (D.rMatrix 1 _) = _
  rw [CasimirData.rMatrix, map_one, map_one]; rfl

noncomputable instance : SymmetricCategory (Plain D U) where
  symmetry X Y := by
    refine hom_ext ?_
    rw [comp_f, braiding_f, braiding_f]
    exact LinearMap.ext fun x => (TensorProduct.comm k X.V Y.V).symm_apply_apply x

instance : MonoidalPreadditive (Plain D U) where
  whiskerLeft_zero := hom_ext (TensorProduct.map_zero_right _)
  zero_whiskerRight := hom_ext (TensorProduct.map_zero_left _)
  whiskerLeft_add f g := hom_ext (TensorProduct.map_add_right _ f.f g.f)
  add_whiskerRight f g := hom_ext (TensorProduct.map_add_left f.f g.f _)

instance : MonoidalLinear k (Plain D U) where
  whiskerLeft_smul _ _ _ r f := hom_ext (TensorProduct.map_smul_right r _ f.f)
  smul_whiskerRight r _ _ f _ := hom_ext (TensorProduct.map_smul_left r f.f _)

end Plain

/-! ### The infinitesimal braiding -/

section Infinitesimal

variable (U : CounitData D)

/-- The action of the invariant tensor `t` on `X ⊗ Y`. -/
def casimirHom (X Y : Rep.{u, w, v} D) : tensorObj X Y ⟶ tensorObj X Y :=
  ⟨pairAction X Y D.t, fun a => by
    rw [tensorObj_ρ, ← Module.End.mul_eq_comp, ← Module.End.mul_eq_comp, ← map_mul (pairAction X Y),
      ← map_mul (pairAction X Y), (D.invariant a).eq]⟩

omit [Algebra ℚ k] [Algebra ℚ A] [IsScalarTower ℚ k A] in
/-- The underlying map of a conjugate. -/
theorem conj_f {X Y : Plain D U} (i : X ≅ Y) (g : End Y) (φ : X.V →ₗ[k] X.V)
    (h : Hom.f g ∘ₗ i.hom.f = i.hom.f ∘ₗ φ) :
    Hom.f (QOU.KZ.AssociatorLaws.conj i g) = φ := by
  have e : i.inv.f ∘ₗ i.hom.f = LinearMap.id := congrArg Hom.f i.hom_inv_id
  change (i.inv.f ∘ₗ Hom.f g) ∘ₗ i.hom.f = φ
  rw [LinearMap.comp_assoc, h, ← LinearMap.comp_assoc, e, LinearMap.id_comp]

/-- **The infinitesimal braiding of `Rep D`**: the action of the invariant tensor `t`. -/
noncomputable def infBraiding : InfBraiding (Plain D U) where
  t X Y := casimirHom X Y
  natural f g := hom_ext (map_comm_pairAction f g D.t).symm
  symm X Y := by
    refine ((QOU.KZ.AssociatorLaws.conj_eq_iff _ _ _).2 (hom_ext ?_)).symm
    rw [comp_f, comp_f, Plain.braiding_f]
    exact (comm_pairAction X Y D.t).trans (by rw [D.symm]; rfl)
  tensor_left X Y Z := by
    refine hom_ext ?_
    have h13 := conj_f U (whiskerRightIso (β_ X Y) Z ≪≫ α_ Y X Z)
      (Y ◁ (casimirHom X Z : X ⊗ Z ⟶ X ⊗ Z)) (action3 X Y Z (leg13 D.t)) (by
        have e : (whiskerRightIso (β_ X Y) Z ≪≫ α_ Y X Z).hom.f =
            (TensorProduct.assoc k Y.V X.V Z.V).toLinearMap ∘ₗ
              TensorProduct.map (TensorProduct.comm k X.V Y.V).toLinearMap LinearMap.id := by
          rw [Iso.trans_hom, comp_f, Plain.associator_f]
          exact congrArg (fun z => _ ∘ₗ TensorProduct.map z LinearMap.id) (Plain.braiding_f U X Y)
        rw [e]
        refine LinearMap.ext fun v => ?_
        refine (assoc_action3_leg23 X Y Z D.t _).trans ?_
        refine congrArg (TensorProduct.assoc k Y.V X.V Z.V) ?_
        have := flip_action3 X Y Z (leg13 D.t) v
        rw [tau12_leg13] at this
        exact this.symm)
    have h23 := conj_f U (α_ X Y Z) (X ◁ (casimirHom Y Z : Y ⊗ Z ⟶ Y ⊗ Z))
      (action3 X Y Z (leg23 D.t)) (by
        rw [Plain.associator_f]
        exact LinearMap.ext fun v => assoc_action3_leg23 Y X Z D.t v)
    refine Eq.trans ?_ (congrArg₂ (· + ·) h13 h23).symm
    change pairAction (tensorObj X Y) Z D.t = _
    rw [pairAction_tensor_left, D.split_left, map_add]

end Infinitesimal

/-! ### The comparison -/

section Comparison

/-- The underlying map, as a ring map on endomorphisms. -/
def endRingHom (X : Rep.{u, w, v} D) : End X →+* Module.End k X.V where
  toFun φ := Hom.f φ
  map_one' := rfl
  map_mul' _ _ := rfl
  map_zero' := rfl
  map_add' _ _ := rfl

omit [Algebra ℚ A] [IsScalarTower ℚ k A] in
/-- Evaluation in `End X` and in the algebra acting on `X` agree. -/
theorem eval_f {T : Type*} [Ring T] [Algebra ℚ T] (X : Rep.{u, w, v} D)
    (act : T →+* Module.End k X.V) (a b : T) (φ ψ : End X) (ha : Hom.f φ = act a)
    (hb : Hom.f ψ = act b) (p : FreeAlgebra ℚ (Fin 2)) :
    Hom.f (eval φ ψ p) = act (eval a b p) := by
  letI : Algebra ℚ (Module.End k X.V) := Algebra.compHom _ (algebraMap ℚ k)
  have h1 := map_eval (endRingHom X).toRatAlgHom φ ψ p
  have h2 := map_eval act.toRatAlgHom a b p
  change Hom.f (eval φ ψ p) = eval (Hom.f φ) (Hom.f ψ) p at h1
  change act (eval a b p) = eval (act a) (act b) p at h2
  rw [h1, h2, ha, hb]

variable (P : BraidData D)

/-- The multiples of the scale `c` are an admissible family for `c t`. The half-twist is
`A ↦ E(−A)`, so that the deformed braiding contains `E(c t)`. -/
noncomputable def deformation :
    AdmFamily (CatAssociator.rev (CatAssociator.formal P.hE P.assoc (.ofIdeal
      (QOU.KZ.AssociatorLaws.NilIdeal.ofNilpotent (Plain D P.U) P.c ⟨P.N, P.hc⟩)
      (QOU.KZ.AssociatorLaws.NilIdeal.ofNilpotent_words P.hc))))
      ((infBraiding P.U).scale P.c) :=
  (AdmFamily.formalScale P.hE P.assoc (infBraiding P.U) P.c P.hc).rev

/-- **The associativity of the h-adic Drinfeld category is the deformed associativity.** -/
theorem associator_eq (X Y Z : Plain D P.U) :
    (deformation P).assoc X Y Z = associator P.c P.hc P.U P.assoc.inv X Y Z := by
  have ha : Hom.f (((infBraiding P.U).scale P.c).t12 X Y Z) =
      action3 X Y Z (P.c • leg12 D.t) := by
    rw [map_smul, action3_leg12, ← TensorProduct.map_smul_left]; rfl
  have hb : Hom.f (((infBraiding P.U).scale P.c).t23 X Y Z) =
      action3 X Y Z (P.c • leg23 D.t) := by
    refine conj_f P.U (α_ X Y Z) _ _ ?_
    rw [Plain.associator_f, map_smul, LinearMap.comp_smul]
    refine (congrArg (· ∘ₗ _) (TensorProduct.map_smul_right P.c LinearMap.id
      (pairAction Y Z D.t))).trans ?_
    rw [LinearMap.smul_comp]
    exact congrArg (P.c • ·) (LinearMap.ext fun v => assoc_action3_leg23 Y X Z D.t v)
  have key := eval_f (tensorObj (tensorObj X Y) Z) (action3 X Y Z).toRingHom _ _ _ _ ha hb P.Φ
  have e : (action3 X Y Z).toRingHom (eval (P.c • leg12 D.t) (P.c • leg23 D.t) P.Φ) =
      action3 X Y Z (D.assoc3 P.c P.hc P.Φ) := by rw [CasimirData.assoc3_eq]; rfl
  exact Iso.ext (hom_ext (congrArg₂ (· ∘ₗ ·) (Plain.associator_f P.U X Y Z) (key.trans e)))

/-- **The braiding of the h-adic Drinfeld category is the deformed braiding.** -/
theorem braiding_eq (X Y : Plain D P.U) :
    AdmFamily.braid (deformation P) X Y = braiding P.hc P.hE X Y := by
  have ha : Hom.f (- -((infBraiding P.U).scale P.c).t X Y) = pairAction X Y (P.c • D.t) := by
    rw [neg_neg, map_smul]; rfl
  have hb : Hom.f (0 : End (X ⊗ Y)) = pairAction X Y 0 := (map_zero (pairAction X Y)).symm
  have key := eval_f (tensorObj X Y) (pairAction X Y).toRingHom _ _ _ _ ha hb P.E
  exact Iso.ext (hom_ext (congrArg₂ (· ∘ₗ ·) (Plain.braiding_f P.U X Y) key))

/-- A monoidal structure is determined by its operations. -/
theorem monoidalCategory_eq {C : Type*} [Category C] {M M' : MonoidalCategory C}
    (h : M.toMonoidalCategoryStruct = M'.toMonoidalCategoryStruct) : M = M' := by
  cases M; cases M'; cases h; rfl

/-- **The h-adic Drinfeld category is the deformation** of the symmetric category `Plain D P.U`:
the two monoidal structures are equal. -/
theorem monoidal_eq : monoidal P.toAssocData =
    (inferInstance : MonoidalCategory (QOU.KZ.AssociatorLaws.Deformed (deformation P))) := by
  have h : (monoidal P.toAssocData).toMonoidalCategoryStruct =
      (inferInstance : MonoidalCategory
        (QOU.KZ.AssociatorLaws.Deformed (deformation P))).toMonoidalCategoryStruct := by
    change monoidalStruct P.toAssocData = _
    unfold monoidalStruct
    congr 1
    funext X Y Z
    exact (associator_eq P X Y Z).symm
  exact monoidalCategory_eq h

/-- The action of the central element `C`. -/
def centralHom {U : CounitData D} (T : TwistData D U) (X : Plain D U) : X ⟶ X :=
  ⟨X.ρ T.C, fun a => by
    rw [← Module.End.mul_eq_comp, ← Module.End.mul_eq_comp, ← map_mul X.ρ, ← map_mul X.ρ,
      (T.central a).eq]⟩

/-- **The Casimir element gives an infinitesimal twist** of `c t`, for every scale `c`. -/
noncomputable def infTwist {U : CounitData D} (T : TwistData D U) (c : k) :
    QOU.KZ.AssociatorLaws.InfTwist ((infBraiding U).scale c) where
  c X := c • centralHom T X
  natural f := by
    change (c • _) ≫ f = f ≫ (c • _)
    rw [Linear.smul_comp, Linear.comp_smul]
    exact congrArg (c • ·) (hom_ext (f.comm T.C))
  tensor X Y := by
    have h : centralHom T (X ⊗ Y) = centralHom T X ▷ Y + X ◁ centralHom T Y +
        ((show X ⊗ Y ⟶ X ⊗ Y from casimirHom X Y) +
          (show X ⊗ Y ⟶ X ⊗ Y from casimirHom X Y)) := by
      refine hom_ext ?_
      change pairAction X Y (D.Δ T.C) = _
      rw [T.coprod, two_smul, map_add, map_add, map_add, pairAction_tmul, pairAction_tmul,
        map_one, map_one]
      rfl
    change c • centralHom T (X ⊗ Y) = (c • centralHom T X) ▷ Y + X ◁ (c • centralHom T Y) +
      (c • (show X ⊗ Y ⟶ X ⊗ Y from casimirHom X Y) +
        c • (show X ⊗ Y ⟶ X ⊗ Y from casimirHom X Y))
    rw [h, smul_add, smul_add, smul_add, MonoidalLinear.smul_whiskerRight,
      MonoidalLinear.whiskerLeft_smul]

/-- **The twist of the h-adic Drinfeld category is the deformed twist.** -/
theorem twist_eq (M : ℕ) (hEM : P.E = expHalfTrunc M) (T : TwistData D P.U) (X : Plain D P.U) :
    (QOU.KZ.AssociatorLaws.twist (infTwist T P.c)
      (fun Y => (deformation P).dom ⟨centralHom T Y, rfl⟩) X).hom = twistHom P M T X := by
  refine hom_ext ?_
  have ha : Hom.f (- -(infTwist T P.c).c X) = X.ρ (P.c • T.C) := by
    rw [neg_neg, map_smul]; rfl
  have hb : Hom.f (0 : End X) = X.ρ 0 := (map_zero X.ρ).symm
  refine (eval_f X X.ρ.toRingHom _ _ _ _ ha hb P.E).trans ?_
  rw [hEM]; rfl

end Comparison

end Rep

end QOU.BraidsAndKnots.HAdicDrinfeld
