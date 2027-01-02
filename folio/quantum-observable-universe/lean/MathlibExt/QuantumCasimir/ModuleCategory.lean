import MathlibExt.QuantumCasimir.SymmetryObstruction
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.CategoryTheory.Monoidal.Transport
import Mathlib.CategoryTheory.Monoidal.Braided.Basic

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The monoidal category of finitely generated weight modules of a quantum group

* `TensorClosed q a d`: tensor products satisfy the Serre relations. It holds for `Good A q a d` (`Good.tensorClosed`)
  and for `q = 1` over every commutative ring (`tensorClosed_one`);
* `QRep q a d`: the finitely generated `A`-modules with an action of the quantum group and a decomposition in weights.
  Over a field these are the finite-dimensional modules of type 1, and for `q = 1` in characteristic `0` the
  finite-dimensional modules of the Lie algebra;
* the monoidal structure on `QRep q a d`, which is that of `A`-modules (`QRep.forget` is monoidal);
* the symmetry on `QRep 1 a d`, given by exchange of the factors.
-/

open TensorProduct CategoryTheory MonoidalCategory

universe u

namespace QuantumWeight

variable {I : Type} [DecidableEq I] [Fintype I] {A : Type u} [CommRing A]

/-- Tensor products satisfy the Serre relations. -/
class TensorClosed (q : Aˣ) (a : I → I → ℤ) (d : I → ℕ) : Prop where
  symm : ∀ i j, (d i : ℤ) * a i j = d j * a j i
  serre : ∀ {M N : Type u} [AddCommGroup M] [Module A M] [AddCommGroup N] [Module A N]
    (ρ : QWt q a d (Module.End A M)) (σ : QWt q a d (Module.End A N)), QWt.TensorSerre ρ σ

variable {q : Aˣ} {a : I → I → ℤ} {d : I → ℕ}

lemma QWt.Good.tensorClosed (h : QWt.Good A q a d) : TensorClosed q a d :=
  ⟨h.fin.symm, fun ρ σ => QWt.tensorSerre_quantum ρ σ h.fin h.off h.del h.int⟩

lemma tensorClosed_one (hs : ∀ i j, (d i : ℤ) * a i j = d j * a j i) : TensorClosed (1 : Aˣ) a d :=
  ⟨hs, fun ρ σ => QWt.tensorSerre_one ρ σ⟩

namespace QWt

section Linear

variable {M N M' N' Q : Type*} [AddCommGroup M] [Module A M] [AddCommGroup N] [Module A N]
  [AddCommGroup M'] [Module A M'] [AddCommGroup N'] [Module A N'] [AddCommGroup Q] [Module A Q]
  {ρ : QWt q a d (Module.End A M)} {σ : QWt q a d (Module.End A N)}
  {ρ' : QWt q a d (Module.End A M')} {σ' : QWt q a d (Module.End A N')}

/-- Linear maps on `M ⊗ N` that agree on tensors of weight vectors agree. -/
lemma tensor_ext_wt (ρ : QWt q a d (Module.End A M)) (σ : QWt q a d (Module.End A N)) {f g : M ⊗[A] N →ₗ[A] Q}
    (h : ∀ μ ν x y, ρ.P μ x = x → σ.P ν y = y → f (x ⊗ₜ y) = g (x ⊗ₜ y)) : f = g := by
  refine TensorProduct.ext' fun x y => ?_
  refine ρ.weight_induction (p := fun x => f (x ⊗ₜ y) = g (x ⊗ₜ y)) (by simp) (fun x x' h1 h2 => ?_) (fun μ x hx => ?_) x
  · change f (_ ⊗ₜ y) = g (_ ⊗ₜ y); rw [add_tmul, map_add, map_add, h1, h2]
  · refine σ.weight_induction (p := fun y => f (x ⊗ₜ y) = g (x ⊗ₜ y)) (by simp) (fun y y' h1 h2 => ?_)
      (fun ν y hy => h μ ν x y hx hy) y
    change f (x ⊗ₜ _) = g (x ⊗ₜ _); rw [tmul_add, map_add, map_add, h1, h2]

variable {hs : ∀ i j, (d i : ℤ) * a i j = d j * a j i}

lemma Intertwines.mapOf {hT : TensorSerre ρ σ} {hT' : TensorSerre ρ' σ'} {f : M →ₗ[A] M'} {g : N →ₗ[A] N'}
    (hf : Intertwines ρ ρ' f) (hg : Intertwines σ σ' g) :
    Intertwines (ρ.tensorOf σ hs hT) (ρ'.tensorOf σ' hs hT') (TensorProduct.map f g) := by
  refine ⟨fun i => LinearMap.congr_fun (f := TensorProduct.map f g ∘ₗ (ρ.tensorOf σ hs hT).E i)
      (g := (ρ'.tensorOf σ' hs hT').E i ∘ₗ TensorProduct.map f g) (TensorProduct.ext' fun x y => ?_),
    fun i => LinearMap.congr_fun (f := TensorProduct.map f g ∘ₗ (ρ.tensorOf σ hs hT).F i)
      (g := (ρ'.tensorOf σ' hs hT').F i ∘ₗ TensorProduct.map f g) (TensorProduct.ext' fun x y => ?_),
    fun μ => LinearMap.congr_fun (f := TensorProduct.map f g ∘ₗ (ρ.tensorOf σ hs hT).P μ)
      (g := (ρ'.tensorOf σ' hs hT').P μ ∘ₗ TensorProduct.map f g) (tensor_ext_wt ρ σ fun ν κ x y hx hy => ?_)⟩
  · simp only [LinearMap.comp_apply, tensorOf_E, map_add, TensorProduct.map_tmul, hf.E, hg.E, hg.Kz]
  · simp only [LinearMap.comp_apply, tensorOf_F, map_add, TensorProduct.map_tmul, hf.F, hg.F, hf.Kz]
  · rw [LinearMap.comp_apply, LinearMap.comp_apply, tensorOf_P hx hy, TensorProduct.map_tmul,
      tensorOf_P (by rw [← hf.P, hx]) (by rw [← hg.P, hy])]
    split_ifs <;> simp

/-- The trivial module has weight `0`. -/
lemma trivial_wt (x : A) : (trivialModule (q := q) (a := a) (d := d) (Module.End A A)).P 0 x = x := by
  change (if (0 : I → ℤ) = 0 then (1 : Module.End A A) else 0) x = x
  rw [if_pos rfl]; rfl

lemma Kz_trivial (i : I) (z : ℤ) (x : A) :
    (trivialModule (q := q) (a := a) (d := d) (Module.End A A)).Kz i z x = x := by
  rw [Kz_weight _ _ _ (trivial_wt x)]; simp

lemma intertwines_lid (ρ : QWt q a d (Module.End A M)) {hT} :
    Intertwines ((trivialModule (Module.End A A)).tensorOf ρ hs hT) ρ (TensorProduct.lid A M).toLinearMap := by
  refine ⟨fun i => LinearMap.congr_fun (f := (TensorProduct.lid A M).toLinearMap ∘ₗ (tensorOf _ ρ hs hT).E i)
      (g := ρ.E i ∘ₗ (TensorProduct.lid A M).toLinearMap) (TensorProduct.ext' fun x y => ?_),
    fun i => LinearMap.congr_fun (f := (TensorProduct.lid A M).toLinearMap ∘ₗ (tensorOf _ ρ hs hT).F i)
      (g := ρ.F i ∘ₗ (TensorProduct.lid A M).toLinearMap) (TensorProduct.ext' fun x y => ?_),
    fun μ => LinearMap.congr_fun (f := (TensorProduct.lid A M).toLinearMap ∘ₗ (tensorOf _ ρ hs hT).P μ)
      (g := ρ.P μ ∘ₗ (TensorProduct.lid A M).toLinearMap) (TensorProduct.ext' fun x y => ?_)⟩
  · rw [LinearMap.comp_apply, tensorOf_E]
    change TensorProduct.lid A M ((0 : A) ⊗ₜ _ + _) = ρ.E i (TensorProduct.lid A M _)
    simp
  · rw [LinearMap.comp_apply, tensorOf_F, Kz_trivial]
    change TensorProduct.lid A M ((0 : A) ⊗ₜ _ + _) = ρ.F i (TensorProduct.lid A M _)
    simp
  · refine ρ.weight_induction (p := fun y => ((TensorProduct.lid A M).toLinearMap ∘ₗ (tensorOf _ ρ hs hT).P μ) (x ⊗ₜ y) =
      (ρ.P μ ∘ₗ (TensorProduct.lid A M).toLinearMap) (x ⊗ₜ y)) (by simp)
      (fun y y' h1 h2 => by beta_reduce at h1 h2 ⊢; rw [tmul_add, map_add, map_add, h1, h2]) (fun ν y hy => ?_) y
    beta_reduce
    rw [LinearMap.comp_apply, LinearMap.comp_apply, tensorOf_P (trivial_wt x) hy, zero_add]
    simp only [LinearEquiv.coe_coe, TensorProduct.lid_tmul, map_smul, P_self hy]
    split_ifs <;> simp

lemma intertwines_rid (ρ : QWt q a d (Module.End A M)) {hT} :
    Intertwines (ρ.tensorOf (trivialModule (Module.End A A)) hs hT) ρ (TensorProduct.rid A M).toLinearMap := by
  refine ⟨fun i => LinearMap.congr_fun (f := (TensorProduct.rid A M).toLinearMap ∘ₗ (tensorOf ρ _ hs hT).E i)
      (g := ρ.E i ∘ₗ (TensorProduct.rid A M).toLinearMap) (TensorProduct.ext' fun x y => ?_),
    fun i => LinearMap.congr_fun (f := (TensorProduct.rid A M).toLinearMap ∘ₗ (tensorOf ρ _ hs hT).F i)
      (g := ρ.F i ∘ₗ (TensorProduct.rid A M).toLinearMap) (TensorProduct.ext' fun x y => ?_),
    fun μ => LinearMap.congr_fun (f := (TensorProduct.rid A M).toLinearMap ∘ₗ (tensorOf ρ _ hs hT).P μ)
      (g := ρ.P μ ∘ₗ (TensorProduct.rid A M).toLinearMap) (TensorProduct.ext' fun x y => ?_)⟩
  · rw [LinearMap.comp_apply, tensorOf_E, Kz_trivial]
    change TensorProduct.rid A M (_ + _ ⊗ₜ (0 : A)) = ρ.E i (TensorProduct.rid A M _)
    simp
  · rw [LinearMap.comp_apply, tensorOf_F]
    change TensorProduct.rid A M (_ + _ ⊗ₜ (0 : A)) = ρ.F i (TensorProduct.rid A M _)
    simp
  · refine ρ.weight_induction (p := fun x => ((TensorProduct.rid A M).toLinearMap ∘ₗ (tensorOf ρ _ hs hT).P μ) (x ⊗ₜ y) =
      (ρ.P μ ∘ₗ (TensorProduct.rid A M).toLinearMap) (x ⊗ₜ y)) (by simp)
      (fun y y' h1 h2 => by beta_reduce at h1 h2 ⊢; rw [add_tmul, map_add, map_add, h1, h2]) (fun ν x hx => ?_) x
    beta_reduce
    rw [LinearMap.comp_apply, LinearMap.comp_apply, tensorOf_P hx (trivial_wt y), add_zero]
    simp only [LinearEquiv.coe_coe, TensorProduct.rid_tmul, map_smul, P_self hx]
    split_ifs <;> simp

/-- For `q = 1` the exchange of the factors is a map of modules. -/
lemma intertwines_comm {ρ : QWt (1 : Aˣ) a d (Module.End A M)} {σ : QWt (1 : Aˣ) a d (Module.End A N)} {hT hT'} :
    Intertwines (ρ.tensorOf σ hs hT) (σ.tensorOf ρ hs hT') (TensorProduct.comm A M N).toLinearMap := by
  refine ⟨fun i => LinearMap.congr_fun (f := (TensorProduct.comm A M N).toLinearMap ∘ₗ (ρ.tensorOf σ hs hT).E i)
      (g := (σ.tensorOf ρ hs hT').E i ∘ₗ (TensorProduct.comm A M N).toLinearMap) (TensorProduct.ext' fun x y => ?_),
    fun i => LinearMap.congr_fun (f := (TensorProduct.comm A M N).toLinearMap ∘ₗ (ρ.tensorOf σ hs hT).F i)
      (g := (σ.tensorOf ρ hs hT').F i ∘ₗ (TensorProduct.comm A M N).toLinearMap) (TensorProduct.ext' fun x y => ?_),
    fun μ => LinearMap.congr_fun (f := (TensorProduct.comm A M N).toLinearMap ∘ₗ (ρ.tensorOf σ hs hT).P μ)
      (g := (σ.tensorOf ρ hs hT').P μ ∘ₗ (TensorProduct.comm A M N).toLinearMap)
      (tensor_ext_wt ρ σ fun ν κ x y hx hy => ?_)⟩
  · simp [tensorOf_E, Kz_one, add_comm]
  · simp [tensorOf_F, Kz_one, add_comm]
  · rw [LinearMap.comp_apply, LinearMap.comp_apply, tensorOf_P hx hy]
    simp only [LinearEquiv.coe_coe, TensorProduct.comm_tmul]
    rw [tensorOf_P hy hx, add_comm κ]
    split_ifs <;> simp

end Linear

end QWt

/-! ### The category -/

/-- The finitely generated weight modules. -/
structure QRep (q : Aˣ) (a : I → I → ℤ) (d : I → ℕ) where
  /-- The underlying module. -/
  X : ModuleCat.{u} A
  /-- The action. -/
  act : QWt q a d (Module.End A X)
  fin : Module.Finite A X

namespace QRep

/-- Maps of modules. -/
@[ext] structure Hom (V W : QRep q a d) where
  /-- The linear map. -/
  hom : V.X ⟶ W.X
  comm : QWt.Intertwines V.act W.act hom.hom

instance : Category (QRep q a d) where
  Hom := Hom
  id V := ⟨𝟙 V.X, QWt.Intertwines.id⟩
  comp f g := ⟨f.hom ≫ g.hom, f.comm.comp g.comm⟩

@[ext] lemma hom_ext {V W : QRep q a d} {f g : V ⟶ W} (h : f.hom = g.hom) : f = g := Hom.ext h

@[simp] lemma id_hom (V : QRep q a d) : Hom.hom (𝟙 V) = 𝟙 V.X := rfl

@[simp] lemma comp_hom {U V W : QRep q a d} (f : U ⟶ V) (g : V ⟶ W) : (f ≫ g).hom = f.hom ≫ g.hom := rfl

variable (q a d) in
/-- The underlying module. -/
@[simps] def forget : QRep q a d ⥤ ModuleCat.{u} A where
  obj V := V.X
  map f := f.hom

instance : (forget q a d).Faithful := ⟨fun h => hom_ext h⟩

/-- An isomorphism from a linear equivalence. -/
@[simps] def isoOf {V W : QRep q a d} (e : V.X ≃ₗ[A] W.X) (h : QWt.Intertwines V.act W.act e.toLinearMap) : V ≅ W where
  hom := ⟨ModuleCat.ofHom e.toLinearMap, h⟩
  inv := ⟨ModuleCat.ofHom e.symm.toLinearMap, h.symm⟩
  hom_inv_id := hom_ext (by ext x; simp)
  inv_hom_id := hom_ext (by ext x; simp)

variable [hc : TensorClosed q a d]

noncomputable instance : MonoidalCategoryStruct (QRep q a d) where
  tensorObj V W := ⟨ModuleCat.of A (V.X ⊗[A] W.X), V.act.tensorOf W.act hc.symm (hc.serre _ _),
    haveI := V.fin; haveI := W.fin; inferInstanceAs (Module.Finite A (V.X ⊗[A] W.X))⟩
  whiskerLeft V _ _ f := ⟨V.X ◁ f.hom, QWt.Intertwines.id.mapOf (hT := hc.serre _ _) (hT' := hc.serre _ _) f.comm⟩
  whiskerRight f W := ⟨f.hom ▷ W.X, f.comm.mapOf (hT := hc.serre _ _) (hT' := hc.serre _ _) QWt.Intertwines.id⟩
  tensorHom f g := ⟨f.hom ⊗ₘ g.hom, f.comm.mapOf (hT := hc.serre _ _) (hT' := hc.serre _ _) g.comm⟩
  tensorUnit := ⟨ModuleCat.of A A, QWt.trivialModule _, inferInstanceAs (Module.Finite A A)⟩
  associator U V W := isoOf (TensorProduct.assoc A U.X V.X W.X)
    (QWt.intertwines_assocOf U.act V.act W.act hc.symm (hc.serre _ _) (hc.serre _ _) (hc.serre _ _) (hc.serre _ _))
  leftUnitor V := isoOf (TensorProduct.lid A V.X) (QWt.intertwines_lid V.act (hT := hc.serre _ _))
  rightUnitor V := isoOf (TensorProduct.rid A V.X) (QWt.intertwines_rid V.act (hT := hc.serre _ _))

/-- The monoidal structure is that of the underlying modules. -/
noncomputable def forgetData : Monoidal.InducingFunctorData (forget q a d) where
  μIso _ _ := Iso.refl _
  εIso := Iso.refl _
  whiskerLeft_eq _ _ _ _ := by simp; rfl
  whiskerRight_eq _ _ := by simp; rfl
  tensorHom_eq _ _ := by simp; rfl
  associator_eq _ _ _ := by simp; erw [id_whiskerRight, Category.id_comp, Category.id_comp]; rfl
  leftUnitor_eq _ := by simp; erw [id_whiskerRight, Category.id_comp, Category.id_comp]; rfl
  rightUnitor_eq _ := by simp; erw [MonoidalCategory.whiskerLeft_id, Category.id_comp, Category.id_comp]; rfl

noncomputable instance : MonoidalCategory (QRep q a d) := Monoidal.induced (forget q a d) forgetData

noncomputable instance : (forget q a d).Monoidal := Monoidal.fromInducedMonoidal (forget q a d) forgetData

/-- For `q = 1` the exchange of the factors is a symmetry. -/
noncomputable instance [hc : TensorClosed (1 : Aˣ) a d] : SymmetricCategory (QRep (1 : Aˣ) a d) :=
  letI : BraidedCategory (QRep (1 : Aˣ) a d) := BraidedCategory.ofFaithful (forget 1 a d)
    (fun V W => isoOf (TensorProduct.comm A V.X W.X)
      (QWt.intertwines_comm (hT := hc.serre _ _) (hT' := hc.serre _ _)))
    (fun V W => by ext; rfl)
  { symmetry := fun V W => hom_ext (ModuleCat.hom_ext (LinearMap.ext fun x =>
      (TensorProduct.comm A V.X W.X).symm_apply_apply x)) }

end QRep

end QuantumWeight
