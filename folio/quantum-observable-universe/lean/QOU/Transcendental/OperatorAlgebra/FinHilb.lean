import QOU.Transcendental.OperatorAlgebra.CStarCategory
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Analysis.InnerProductSpace.Adjoint
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.InnerProductSpace.StarOrder
import Mathlib.Analysis.CStarAlgebra.ContinuousLinearMap

/-!
# Finite-dimensional Hilbert spaces form a C*-tensor category

`FinHilb` has as objects the finite types `ι`, standing for the Hilbert spaces `ℓ²(ι)`
(`EuclideanSpace ℂ ι`), and as morphisms the linear maps between them. The tensor product of `ℓ²(ι)`
and `ℓ²(κ)` is `ℓ²(ι × κ)`, the adjoint is the Hilbert-space adjoint and the norm is the operator
norm. This is the first instance of `CStarCategory`: the endomorphisms of the unit are the scalars
(`end_unit_eq_smul`).

Every structure map is given by its matrix entries `ent f j i = ⟨e_j, f e_i⟩`, and every identity
is checked on entries (`ext_ent`).

## Base ring (§7c)

`ℂ`: a C*-category is over the complex numbers.
-/

open CategoryTheory MonoidalCategory

namespace QOU.OperatorAlgebra

open DaggerMonoidal

/-- An object of `FinHilb`: a finite type `ι`, standing for `ℓ²(ι)`. -/
structure FinHilb : Type 1 where
  /-- The index set of the orthonormal basis. -/
  ι : Type
  [fin : Fintype ι]
  [dec : DecidableEq ι]

attribute [instance] FinHilb.fin FinHilb.dec

namespace FinHilb

noncomputable section

/-- The Hilbert space `ℓ²(ι)`. -/
abbrev H (X : FinHilb) : Type := EuclideanSpace ℂ X.ι

noncomputable instance : Category FinHilb where
  Hom X Y := H X →L[ℂ] H Y
  id X := ContinuousLinearMap.id ℂ (H X)
  comp f g := g.comp f

section Entries

variable {ι κ ν : Type} [Fintype ι] [DecidableEq ι] [Fintype κ] [DecidableEq κ]
  [Fintype ν] [DecidableEq ν]

/-- The matrix entry `⟨e_j, f e_i⟩`. -/
def ent (f : EuclideanSpace ℂ ι →L[ℂ] EuclideanSpace ℂ κ) (j : κ) (i : ι) : ℂ :=
  f (EuclideanSpace.single i 1) j

omit [DecidableEq κ] in
theorem apply_eq (f : EuclideanSpace ℂ ι →L[ℂ] EuclideanSpace ℂ κ) (v : EuclideanSpace ℂ ι)
    (j : κ) : f v j = ∑ i, ent f j i * v i := by
  conv_lhs => rw [← (EuclideanSpace.basisFun ι ℂ).sum_repr v]
  simp only [map_sum, map_smul, EuclideanSpace.basisFun_repr, EuclideanSpace.basisFun_apply]
  have h := map_sum (EuclideanSpace.proj (𝕜 := ℂ) j)
    (fun x => v x • f (EuclideanSpace.single x 1)) Finset.univ
  simp only [map_smul, smul_eq_mul] at h
  refine (h.trans ?_ : EuclideanSpace.proj (𝕜 := ℂ) j _ = _)
  exact Finset.sum_congr rfl fun i _ => mul_comm _ _

omit [DecidableEq κ] in
theorem ext_ent {f g : EuclideanSpace ℂ ι →L[ℂ] EuclideanSpace ℂ κ}
    (h : ∀ j i, ent f j i = ent g j i) : f = g :=
  ContinuousLinearMap.ext fun v => PiLp.ext fun j => by
    rw [apply_eq, apply_eq]; simp only [h]

omit [DecidableEq ν] in
theorem ent_comp (f : EuclideanSpace ℂ ι →L[ℂ] EuclideanSpace ℂ κ)
    (g : EuclideanSpace ℂ κ →L[ℂ] EuclideanSpace ℂ ν) (l : ν) (i : ι) :
    ent (g.comp f) l i = ∑ j, ent g l j * ent f j i := by
  rw [ent, ContinuousLinearMap.comp_apply, apply_eq]; rfl

theorem ent_id (j i : ι) :
    ent (ContinuousLinearMap.id ℂ (EuclideanSpace ℂ ι)) j i = if j = i then 1 else 0 := by
  simp [ent, EuclideanSpace.single_apply]

omit [DecidableEq κ] in
theorem ent_add (f g : EuclideanSpace ℂ ι →L[ℂ] EuclideanSpace ℂ κ) (j : κ) (i : ι) :
    ent (f + g) j i = ent f j i + ent g j i := by simp [ent]

omit [DecidableEq κ] in
theorem ent_smul (r : ℂ) (f : EuclideanSpace ℂ ι →L[ℂ] EuclideanSpace ℂ κ) (j : κ) (i : ι) :
    ent (r • f) j i = r * ent f j i := by simp [ent]

omit [DecidableEq κ] in
theorem ent_zero (j : κ) (i : ι) :
    ent (0 : EuclideanSpace ℂ ι →L[ℂ] EuclideanSpace ℂ κ) j i = 0 := by simp [ent]

/-- The linear map with the given matrix entries. -/
def ofEnt (a : κ → ι → ℂ) : EuclideanSpace ℂ ι →L[ℂ] EuclideanSpace ℂ κ :=
  LinearMap.toContinuousLinearMap
    { toFun := fun v => WithLp.toLp 2 (fun j => ∑ i, a j i * v i)
      map_add' := fun v w => PiLp.ext fun j => by
        simp [mul_add, Finset.sum_add_distrib]
      map_smul' := fun c v => PiLp.ext fun j => by
        simp [Finset.mul_sum]; exact Finset.sum_congr rfl fun i _ => by ring }

omit [DecidableEq κ] in
theorem ent_mk (a : κ → ι → ℂ) (j : κ) (i : ι) : ent (ofEnt a) j i = a j i := by
  simp [ent, ofEnt, EuclideanSpace.single_apply]

theorem ent_adjoint (f : EuclideanSpace ℂ ι →L[ℂ] EuclideanSpace ℂ κ) (i : ι) (j : κ) :
    ent (ContinuousLinearMap.adjoint f) i j = starRingEnd ℂ (ent f j i) := by
  calc ent (ContinuousLinearMap.adjoint f) i j
      = inner ℂ (EuclideanSpace.single i (1 : ℂ))
          (ContinuousLinearMap.adjoint f (EuclideanSpace.single j 1)) := by
        rw [EuclideanSpace.inner_single_left]; simp [ent]
    _ = starRingEnd ℂ (inner ℂ (ContinuousLinearMap.adjoint f (EuclideanSpace.single j 1))
          (EuclideanSpace.single i (1 : ℂ))) := (inner_conj_symm _ _).symm
    _ = starRingEnd ℂ (inner ℂ (EuclideanSpace.single j (1 : ℂ))
          (f (EuclideanSpace.single i 1))) := by rw [ContinuousLinearMap.adjoint_inner_left]
    _ = _ := by rw [EuclideanSpace.inner_single_left]; simp [ent]

/-- The unitary that relabels the basis along `e`. -/
def perm (e : ι ≃ κ) : EuclideanSpace ℂ ι →L[ℂ] EuclideanSpace ℂ κ :=
  ofEnt fun j i => if j = e i then 1 else 0

theorem ent_perm (e : ι ≃ κ) (j : κ) (i : ι) : ent (perm e) j i = if j = e i then 1 else 0 :=
  ent_mk _ _ _

omit [DecidableEq ν] in
theorem ent_comp_perm (e : ι ≃ κ) (g : EuclideanSpace ℂ κ →L[ℂ] EuclideanSpace ℂ ν) (l : ν)
    (i : ι) : ent (g.comp (perm e)) l i = ent g l (e i) := by
  rw [ent_comp]; simp [ent_perm]

theorem ent_perm_comp (e : κ ≃ ν) (f : EuclideanSpace ℂ ι →L[ℂ] EuclideanSpace ℂ κ) (l : ν)
    (i : ι) : ent ((perm e).comp f) l i = ent f (e.symm l) i := by
  rw [ent_comp]
  simp only [ent_perm, ite_mul, one_mul, zero_mul]
  rw [Finset.sum_eq_single (e.symm l)]
  · simp
  · intro j _ hj; rw [if_neg]; intro h; exact hj (by rw [h]; simp)
  · simp

theorem perm_trans (e : ι ≃ κ) (e' : κ ≃ ν) : (perm e').comp (perm e) = perm (e.trans e') :=
  ext_ent fun l i => by rw [ent_comp_perm, ent_perm, ent_perm]; rfl

theorem perm_refl : perm (Equiv.refl ι) = ContinuousLinearMap.id ℂ _ :=
  ext_ent fun j i => by rw [ent_perm, ent_id]; rfl

theorem adjoint_perm (e : ι ≃ κ) : ContinuousLinearMap.adjoint (perm e) = perm e.symm :=
  ext_ent fun i j => by
    rw [ent_adjoint, ent_perm, ent_perm]
    by_cases h : j = e i
    · rw [if_pos h, if_pos (by rw [h]; simp)]; simp
    · rw [if_neg h, if_neg (fun h' => h (by rw [h']; simp))]; simp

/-- The tensor product of two maps, on `ℓ²(ι × κ)`. -/
def tens {ι' κ' : Type} [Fintype ι'] [DecidableEq ι'] [Fintype κ'] [DecidableEq κ']
    (f : EuclideanSpace ℂ ι →L[ℂ] EuclideanSpace ℂ κ)
    (g : EuclideanSpace ℂ ι' →L[ℂ] EuclideanSpace ℂ κ') :
    EuclideanSpace ℂ (ι × ι') →L[ℂ] EuclideanSpace ℂ (κ × κ') :=
  ofEnt fun b a => ent f b.1 a.1 * ent g b.2 a.2

section Tens

variable {ι' κ' ν' : Type} [Fintype ι'] [DecidableEq ι'] [Fintype κ'] [DecidableEq κ']
  [Fintype ν'] [DecidableEq ν']

omit [DecidableEq κ] in
theorem ent_tens (f : EuclideanSpace ℂ ι →L[ℂ] EuclideanSpace ℂ κ)
    (g : EuclideanSpace ℂ ι' →L[ℂ] EuclideanSpace ℂ κ') (b : κ × κ') (a : ι × ι') :
    ent (tens f g) b a = ent f b.1 a.1 * ent g b.2 a.2 := ent_mk _ _ _

omit [DecidableEq ν] in
theorem tens_comp (f : EuclideanSpace ℂ ι →L[ℂ] EuclideanSpace ℂ κ)
    (g : EuclideanSpace ℂ κ →L[ℂ] EuclideanSpace ℂ ν)
    (f' : EuclideanSpace ℂ ι' →L[ℂ] EuclideanSpace ℂ κ')
    (g' : EuclideanSpace ℂ κ' →L[ℂ] EuclideanSpace ℂ ν') :
    tens (g.comp f) (g'.comp f') = (tens g g').comp (tens f f') :=
  ext_ent fun b a => by
    rw [ent_tens, ent_comp, ent_comp, ent_comp, Fintype.sum_prod_type, Finset.sum_mul_sum]
    simp only [ent_tens]
    exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => by ring

theorem tens_perm (e : ι ≃ κ) (e' : ι' ≃ κ') : tens (perm e) (perm e') = perm (e.prodCongr e') :=
  ext_ent fun b a => by
    rw [ent_tens, ent_perm, ent_perm, ent_perm]
    obtain ⟨b1, b2⟩ := b
    obtain ⟨a1, a2⟩ := a
    simp only [Equiv.prodCongr_apply, Prod.map_apply, Prod.mk.injEq]
    split_ifs <;> simp_all

omit [DecidableEq κ] in
theorem tens_add_right (f : EuclideanSpace ℂ ι →L[ℂ] EuclideanSpace ℂ κ)
    (g g' : EuclideanSpace ℂ ι' →L[ℂ] EuclideanSpace ℂ κ') :
    tens f (g + g') = tens f g + tens f g' :=
  ext_ent fun b a => by simp only [ent_tens, ent_add, mul_add]

omit [DecidableEq κ] in
theorem tens_add_left (f f' : EuclideanSpace ℂ ι →L[ℂ] EuclideanSpace ℂ κ)
    (g : EuclideanSpace ℂ ι' →L[ℂ] EuclideanSpace ℂ κ') :
    tens (f + f') g = tens f g + tens f' g :=
  ext_ent fun b a => by simp only [ent_tens, ent_add, add_mul]

omit [DecidableEq κ] in
theorem tens_smul_right (r : ℂ) (f : EuclideanSpace ℂ ι →L[ℂ] EuclideanSpace ℂ κ)
    (g : EuclideanSpace ℂ ι' →L[ℂ] EuclideanSpace ℂ κ') :
    tens f (r • g) = r • tens f g :=
  ext_ent fun b a => by simp only [ent_tens, ent_smul]; ring

omit [DecidableEq κ] in
theorem tens_smul_left (r : ℂ) (f : EuclideanSpace ℂ ι →L[ℂ] EuclideanSpace ℂ κ)
    (g : EuclideanSpace ℂ ι' →L[ℂ] EuclideanSpace ℂ κ') :
    tens (r • f) g = r • tens f g :=
  ext_ent fun b a => by simp only [ent_tens, ent_smul]; ring

omit [DecidableEq κ] in
theorem tens_zero_right (f : EuclideanSpace ℂ ι →L[ℂ] EuclideanSpace ℂ κ) :
    tens f (0 : EuclideanSpace ℂ ι' →L[ℂ] EuclideanSpace ℂ κ') = 0 :=
  ext_ent fun b a => by simp only [ent_tens, ent_zero, mul_zero]

omit [DecidableEq κ] in
theorem tens_zero_left (g : EuclideanSpace ℂ ι' →L[ℂ] EuclideanSpace ℂ κ') :
    tens (0 : EuclideanSpace ℂ ι →L[ℂ] EuclideanSpace ℂ κ) g = 0 :=
  ext_ent fun b a => by simp only [ent_tens, ent_zero, zero_mul]

theorem adjoint_tens (f : EuclideanSpace ℂ ι →L[ℂ] EuclideanSpace ℂ κ)
    (g : EuclideanSpace ℂ ι' →L[ℂ] EuclideanSpace ℂ κ') :
    ContinuousLinearMap.adjoint (tens f g) =
      tens (ContinuousLinearMap.adjoint f) (ContinuousLinearMap.adjoint g) :=
  ext_ent fun a b => by simp only [ent_adjoint, ent_tens, map_mul]

end Tens

end Entries

/-! ### The category -/

theorem comp_def {X Y Z : FinHilb} (f : X ⟶ Y) (g : Y ⟶ Z) :
    f ≫ g = ContinuousLinearMap.comp (show H Y →L[ℂ] H Z from g) f := rfl

theorem id_def (X : FinHilb) : 𝟙 X = ContinuousLinearMap.id ℂ (H X) := rfl

instance : Preadditive FinHilb where
  homGroup X Y := inferInstanceAs (AddCommGroup (H X →L[ℂ] H Y))
  add_comp _ _ _ f f' g := ContinuousLinearMap.comp_add (show _ →L[ℂ] _ from g) f f'
  comp_add _ _ _ f g g' := ContinuousLinearMap.add_comp (show _ →L[ℂ] _ from g)
    (show _ →L[ℂ] _ from g') (show _ →L[ℂ] _ from f)

instance : Linear ℂ FinHilb where
  homModule _ _ := ContinuousLinearMap.module
  smul_comp _ _ _ r f g := ContinuousLinearMap.comp_smul (show _ →L[ℂ] _ from g) r f
  comp_smul _ _ _ f r g := ContinuousLinearMap.smul_comp r g f

/-! ### The tensor product -/

/-- The tensor product of objects: `ℓ²(ι) ⊗ ℓ²(κ) = ℓ²(ι × κ)`. -/
def tensorObj (X Y : FinHilb) : FinHilb := ⟨X.ι × Y.ι⟩

/-- The unit: `ℓ²(pt) = ℂ`. -/
def unit : FinHilb := ⟨PUnit⟩

/-- The isomorphism of objects given by a relabelling of their bases. -/
def permIso {X Y : FinHilb} (e : X.ι ≃ Y.ι) : X ≅ Y where
  hom := perm e
  inv := perm e.symm
  hom_inv_id := by rw [comp_def]; exact (perm_trans _ _).trans (by simp [perm_refl]; rfl)
  inv_hom_id := by rw [comp_def]; exact (perm_trans _ _).trans (by simp [perm_refl]; rfl)

noncomputable instance : MonoidalCategoryStruct FinHilb where
  tensorObj := tensorObj
  whiskerLeft X _ _ f := tens (ContinuousLinearMap.id ℂ (H X)) f
  whiskerRight f Y := tens f (ContinuousLinearMap.id ℂ (H Y))
  tensorHom f g := tens f g
  tensorUnit := unit
  associator X Y Z := permIso (Equiv.prodAssoc X.ι Y.ι Z.ι)
  leftUnitor X := permIso (Equiv.punitProd X.ι)
  rightUnitor X := permIso (Equiv.prodPUnit X.ι)

noncomputable instance : MonoidalCategory FinHilb :=
  MonoidalCategory.ofTensorHom
    (id_tensorHom := by intros; rfl)
    (tensorHom_id := by intros; rfl)
    (id_tensorHom_id := fun X Y => by
      show tens (ContinuousLinearMap.id ℂ (H X)) (ContinuousLinearMap.id ℂ (H Y)) = _
      rw [← perm_refl, ← perm_refl, tens_perm]
      exact perm_refl)
    (tensorHom_comp_tensorHom := fun f₁ f₂ g₁ g₂ => (tens_comp f₁ g₁ f₂ g₂).symm)
    (associator_naturality := fun f₁ f₂ f₃ => ext_ent fun b a => by
      show ent ((perm _).comp (tens (tens f₁ f₂) f₃)) b a = ent ((tens f₁ (tens f₂ f₃)).comp (perm _)) b a
      rw [ent_perm_comp, ent_comp_perm]
      simp only [ent_tens]
      rcases b with ⟨b1, b2, b3⟩
      rcases a with ⟨⟨a1, a2⟩, a3⟩
      exact mul_assoc _ _ _)
    (leftUnitor_naturality := fun f => ext_ent fun b a => by
      show ent ((perm _).comp (tens (ContinuousLinearMap.id ℂ _) f)) b a = ent (f.comp (perm _)) b a
      rw [ent_perm_comp, ent_comp_perm]
      simp only [ent_tens, ent_id]
      rcases a with ⟨⟨⟩, a⟩
      rw [if_pos (Subsingleton.elim (α := PUnit) _ _), one_mul]; rfl)
    (rightUnitor_naturality := fun f => ext_ent fun b a => by
      show ent ((perm _).comp (tens f (ContinuousLinearMap.id ℂ _))) b a = ent (f.comp (perm _)) b a
      rw [ent_perm_comp, ent_comp_perm]
      simp only [ent_tens, ent_id]
      rcases a with ⟨a, ⟨⟩⟩
      rw [if_pos (Subsingleton.elim (α := PUnit) _ _), mul_one]; rfl)
    (pentagon := fun W X Y Z => by
      show ((tens (ContinuousLinearMap.id ℂ _) (perm _)).comp (perm _)).comp (tens (perm _) (ContinuousLinearMap.id ℂ _)) = (perm _).comp (perm _)
      rw [← perm_refl, ← perm_refl, tens_perm, tens_perm, perm_trans, perm_trans, perm_trans]
      rfl)
    (triangle := fun X Y => by
      show (tens (ContinuousLinearMap.id ℂ _) (perm _)).comp (perm _) = tens (perm _) (ContinuousLinearMap.id ℂ _)
      rw [← perm_refl, ← perm_refl, tens_perm, tens_perm, perm_trans]
      rfl)

theorem tensorHom_def' {X₁ Y₁ X₂ Y₂ : FinHilb} (f : X₁ ⟶ Y₁) (g : X₂ ⟶ Y₂) :
    f ⊗ₘ g = tens f g := rfl

theorem whiskerLeft_def' (X : FinHilb) {Y Z : FinHilb} (f : Y ⟶ Z) :
    X ◁ f = tens (ContinuousLinearMap.id ℂ (H X)) f := rfl

theorem whiskerRight_def' {Y Z : FinHilb} (f : Y ⟶ Z) (X : FinHilb) :
    f ▷ X = tens f (ContinuousLinearMap.id ℂ (H X)) := rfl

instance : MonoidalPreadditive FinHilb where
  whiskerLeft_zero := tens_zero_right _
  zero_whiskerRight := tens_zero_left _
  whiskerLeft_add f g := tens_add_right _ f g
  add_whiskerRight f g := tens_add_left f g _

instance : MonoidalLinear ℂ FinHilb where
  whiskerLeft_smul _ _ _ r f := tens_smul_right r _ f
  smul_whiskerRight r _ _ f _ := tens_smul_left r f _

/-! ### The adjoint -/

noncomputable instance : DaggerMonoidal ℂ FinHilb where
  dag f := ContinuousLinearMap.adjoint (show _ →L[ℂ] _ from f)
  dag_id X := ContinuousLinearMap.adjoint_id
  dag_comp f g := ContinuousLinearMap.adjoint_comp (show _ →L[ℂ] _ from g) f
  dag_dag f := ContinuousLinearMap.adjoint_adjoint (show _ →L[ℂ] _ from f)
  dag_add f g := map_add _ (show _ →L[ℂ] _ from f) g
  dag_smul r f := ext_ent fun i j => by
    show ent (ContinuousLinearMap.adjoint (r • (show _ →L[ℂ] _ from f))) i j =
      ent (star r • ContinuousLinearMap.adjoint (show _ →L[ℂ] _ from f)) i j
    rw [ent_adjoint, ent_smul, ent_smul, ent_adjoint, map_mul]; rfl
  dag_tensor f g := adjoint_tens (show _ →L[ℂ] _ from f) (show _ →L[ℂ] _ from g)
  dag_associator X Y Z := adjoint_perm _
  dag_leftUnitor X := adjoint_perm _
  dag_rightUnitor X := adjoint_perm _

/-! ### The C*-norm -/

/-- `f* f` is a square `g* g` of an endomorphism: `g = (f* f)^{1/2}`. -/
theorem exists_sq {ι κ : Type} [Fintype ι] [DecidableEq ι] [Fintype κ] [DecidableEq κ]
    (f : EuclideanSpace ℂ ι →L[ℂ] EuclideanSpace ℂ κ) :
    ∃ g : EuclideanSpace ℂ ι →L[ℂ] EuclideanSpace ℂ ι,
      (ContinuousLinearMap.adjoint f).comp f = (ContinuousLinearMap.adjoint g).comp g := by
  have ha : 0 ≤ (ContinuousLinearMap.adjoint f).comp f :=
    (ContinuousLinearMap.nonneg_iff_isPositive _).2
      (ContinuousLinearMap.isPositive_adjoint_comp_self f)
  refine ⟨CFC.sqrt ((ContinuousLinearMap.adjoint f).comp f), ?_⟩
  have hs := (CFC.sqrt_nonneg ((ContinuousLinearMap.adjoint f).comp f)).isSelfAdjoint
  rw [← ContinuousLinearMap.star_eq_adjoint, hs.star_eq]
  exact (CFC.sqrt_mul_sqrt_self _ ha).symm

noncomputable instance : CStarCategory FinHilb where
  norm f := ‖(show _ →L[ℂ] _ from f)‖
  norm_add_le f g := norm_add_le (show _ →L[ℂ] _ from f) g
  norm_smul r f := norm_smul r (show _ →L[ℂ] _ from f)
  eq_zero_of_norm f h := norm_eq_zero.1 h
  norm_comp_le f g := by
    show ‖ContinuousLinearMap.comp (show _ →L[ℂ] _ from g) f‖ ≤ _
    rw [mul_comm]; exact ContinuousLinearMap.opNorm_comp_le _ _
  norm_comp_dag f := ContinuousLinearMap.norm_adjoint_comp_self (show _ →L[ℂ] _ from f)
  exists_comp_dag f := exists_sq (show _ →L[ℂ] _ from f)

/-- **The unit is simple**: every endomorphism of `ℓ²(pt) = ℂ` is a scalar. -/
theorem end_unit_eq_smul (f : 𝟙_ FinHilb ⟶ 𝟙_ FinHilb) : ∃ r : ℂ, f = r • 𝟙 (𝟙_ FinHilb) :=
  ⟨ent f PUnit.unit PUnit.unit, ext_ent fun j i => by
    rcases j; rcases i
    show _ = ent (_ • ContinuousLinearMap.id ℂ _) _ _
    rw [ent_smul, ent_id, if_pos rfl, mul_one]⟩

instance (X Y : FinHilb) : FiniteDimensional ℂ (X ⟶ Y) :=
  inferInstanceAs (FiniteDimensional ℂ (H X →L[ℂ] H Y))

end

end FinHilb

end QOU.OperatorAlgebra
