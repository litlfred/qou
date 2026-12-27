import MathlibExt.FibreTorsionFree
import MathlibExt.HeckeBraidingSelfDual
import MathlibExt.QuantumSL2.HalfTwist
import MathlibExt.RankTwoCrossing

/-!
# The crossing of an object of fibre rank two is forced by its loop value

Let `F` be a monoidal functor from a braided category to the modules over a commutative ring `R`, let `F X` have a basis with
two elements, and let `X` have a coform and a form that satisfy one snake identity. Suppose that the image of the form is an
eigenvector of the image of the braiding of `X`, and that `δ² - 4` is not a zero divisor for the loop value `δ`. Then the image
of the braiding is `a + s (form ≫ coform)` with `a s = 1` (`exists_fibreEnd_braiding_eq`).

Naturality of the braiding and of its inverse against the form gives the relations of `MathlibExt.RankTwoCrossing.Slides`, and
the theorem there gives the result.
-/

set_option autoImplicit false

open CategoryTheory MonoidalCategory Functor.LaxMonoidal Functor.OplaxMonoidal
open MathlibExt.RankTwoCrossing

universe v₁ u₁ u

namespace MathlibExt.QuantumSL2

variable {R : Type u} [CommRing R] {C : Type u₁} [Category.{v₁} C] [MonoidalCategory C] [BraidedCategory C]
variable (F : C ⥤ ModuleCat.{u} R) [F.Monoidal] (X : C)

/-- The braiding of `X`, its inverse and a form on `X` satisfy the relations `Slides`, in coordinates. -/
theorem slides_of_braiding (b : Module.Basis (Fin 2) R (F.obj X)) (coev : 𝟙_ C ⟶ X ⊗ X) (ev : X ⊗ X ⟶ 𝟙_ C)
    (h : (λ_ X).inv ≫ coev ▷ X ≫ (α_ X X X).hom ≫ X ◁ ev ≫ (ρ_ X).hom = 𝟙 X) {l : R}
    (he : fibreForm F X ((β_ X X).hom ≫ ev) = l • fibreForm F X ev) :
    ∃ m, RankTwoCrossing.Slides (FibreTorsionFree.endCoeff F b (β_ X X).hom) (FibreTorsionFree.endCoeff F b (β_ X X).inv)
      (FibreTorsionFree.formCoeff F b ev) l m := by
  have s1 : (β_ X X).hom ▷ X ≫ (α_ X X X).hom ≫ X ◁ ev ≫ (ρ_ X).hom =
      (α_ X X X).hom ≫ X ◁ (β_ X X).inv ≫ (α_ X X X).inv ≫ ev ▷ X ≫ (λ_ X).hom := by
    rw [HeckeBraidingSelfDual.whiskerLeft_comp_rightUnitor_eq_braid_inv ev]
    simp only [Category.assoc, Iso.hom_inv_id_assoc]
    rw [← comp_whiskerRight_assoc, Iso.hom_inv_id, id_whiskerRight, Category.id_comp]
  have s2 : (β_ X X).inv ▷ X ≫ (α_ X X X).hom ≫ X ◁ ev ≫ (ρ_ X).hom =
      (α_ X X X).hom ≫ X ◁ (β_ X X).hom ≫ (α_ X X X).inv ≫ ev ▷ X ≫ (λ_ X).hom := by
    rw [FibreLoopScalar.whiskerLeft_comp_rightUnitor_eq_braid ev]
    simp only [Category.assoc, Iso.hom_inv_id_assoc]
    rw [← comp_whiskerRight_assoc, Iso.inv_hom_id, id_whiskerRight, Category.id_comp]
  refine RankTwoCrossing.Slides.exists_of_coeff (c := FibreTorsionFree.coformCoeff F b coev) (fun k l i j => ?_)
    (fun i j k m => FibreTorsionFree.slide_coeff F b ev _ _ s1 i j k m)
    (fun i j k m => FibreTorsionFree.slide_coeff F b ev _ _ s2 i j k m) (fun i j => ?_)
    (FibreTorsionFree.snake_coeff F b ev coev h 0 0)
  · rw [← FibreTorsionFree.endCoeff_comp, Iso.inv_hom_id, FibreTorsionFree.endCoeff_id]
  · rw [← FibreTorsionFree.endCoeff_comp_form]
    exact congrArg (fun φ => φ.hom (TensorProduct.tmul R (b i) (b j))) he

omit [BraidedCategory C] in
/-- A form with a snake identity has the annihilator zero: scalars can be compared on it. -/
theorem eq_of_smul_fibreForm_eq (b : Module.Basis (Fin 2) R (F.obj X)) (coev : 𝟙_ C ⟶ X ⊗ X) (ev : X ⊗ X ⟶ 𝟙_ C)
    (h : (λ_ X).inv ≫ coev ▷ X ≫ (α_ X X X).hom ≫ X ◁ ev ≫ (ρ_ X).hom = 𝟙 X) {r s : R}
    (hrs : r • fibreForm F X ev = s • fibreForm F X ev) : r = s := by
  have h1 : ∀ i j, r * FibreTorsionFree.formCoeff F b ev i j = s * FibreTorsionFree.formCoeff F b ev i j := fun i j =>
    congrArg (fun φ => φ.hom (TensorProduct.tmul R (b i) (b j))) hrs
  have h2 := FibreTorsionFree.snake_coeff F b ev coev h 0 0
  simp only [Fin.sum_univ_two, if_true] at h2
  linear_combination (s - r) * h2 + FibreTorsionFree.coformCoeff F b coev 0 0 * h1 0 0 +
    FibreTorsionFree.coformCoeff F b coev 0 1 * h1 1 0

/-- **The loop value forces the crossing.** Let `F X` be free of rank two, and let a coform and a form on `X` satisfy a snake
identity. If the image of the form is an eigenvector of the image of the braiding, and `δ² - 4` is not a zero divisor for the
loop value `δ`, then the image of the braiding is `a + s (form ≫ coform)` with `a s = 1`. -/
theorem exists_fibreEnd_braiding_eq (b : Module.Basis (Fin 2) R (F.obj X)) (coev : 𝟙_ C ⟶ X ⊗ X) (ev : X ⊗ X ⟶ 𝟙_ C)
    (h : (λ_ X).inv ≫ coev ▷ X ≫ (α_ X X X).hom ≫ X ◁ ev ≫ (ρ_ X).hom = 𝟙 X) {l : R}
    (he : fibreForm F X ((β_ X X).hom ≫ ev) = l • fibreForm F X ev)
    (hδ : (ε F ≫ F.map (coev ≫ ev) ≫ η F).hom (1 : R) ^ 2 - 4 ∈ nonZeroDivisors R) :
    ∃ a s : R, a * s = 1 ∧
      fibreEnd F X (β_ X X).hom = a • 𝟙 _ + s • (fibreForm F X ev ≫ fibreCoform F X coev) := by
  obtain ⟨m, sl⟩ := slides_of_braiding F X b coev ev h he
  have sn := fun m i => FibreTorsionFree.snake_coeff F b ev coev h i m
  have hsn : Snake (FibreTorsionFree.formCoeff F b ev) (FibreTorsionFree.coformCoeff F b coev) := by
    refine ⟨?_, sn⟩
    have s00 := sn 0 0; have s01 := sn 0 1; have s10 := sn 1 0; have s11 := sn 1 1
    simp only [Fin.sum_univ_two] at s00 s01 s10 s11
    simp at s00 s01 s10 s11
    exact snake_symm s00 s01 s10 s11
  rw [← FibreTorsionFree.coform_comp_form F b ev coev] at hδ
  obtain ⟨x, y, hxy, hk⟩ := exists_eq_kauffman sl hsn hδ
  refine ⟨x, y, hxy, ?_⟩
  have hk' : ∀ k l i j, FibreTorsionFree.endCoeff F b (β_ X X).hom k l i j = x * (if k = i ∧ l = j then 1 else 0) +
      y * (FibreTorsionFree.formCoeff F b ev i j * FibreTorsionFree.coformCoeff F b coev k l) := by
    intro k l i j
    have := congrFun (congrFun (hk (Std.e2 i j)) k) l
    have hop : op (FibreTorsionFree.endCoeff F b (β_ X X).hom) (Std.e2 i j) k l =
        FibreTorsionFree.endCoeff F b (β_ X X).hom k l i j := by
      simp only [op, Std.e2, Fin.sum_univ_two]
      fin_cases i <;> fin_cases j <;> simp
    have hcap : cap (FibreTorsionFree.formCoeff F b ev) (Std.e2 i j) = FibreTorsionFree.formCoeff F b ev i j := by
      simp only [cap, Std.e2, Fin.sum_univ_two]
      fin_cases i <;> fin_cases j <;> simp
    rw [hop, Pi.add_apply, Pi.add_apply, Pi.smul_apply, Pi.smul_apply, Pi.smul_apply, Pi.smul_apply,
      hcap, smul_eq_mul, smul_eq_mul] at this
    rw [this, mul_assoc]
    rfl
  apply ModuleCat.hom_ext
  refine (b.tensorProduct b).ext fun ⟨i, j⟩ => ?_
  rw [Module.Basis.tensorProduct_apply]
  have e1 : (fibreForm F X ev).hom (TensorProduct.tmul R (b i) (b j)) =
      FibreTorsionFree.formCoeff F b ev i j • (1 : R) := (mul_one _).symm
  have e2 : (fibreEnd F X (β_ X X).hom).hom (TensorProduct.tmul R (b i) (b j)) = _ :=
    FibreTorsionFree.fibreEnd_tmul F b (β_ X X).hom i j
  obtain ⟨c, hc⟩ : ∃ c : R →ₗ[R] TensorProduct R (F.obj X) (F.obj X), c = (fibreCoform F X coev).hom := ⟨_, rfl⟩
  have e3 : c (1 : R) = _ := hc ▸ FibreTorsionFree.fibreCoform_one F b coev
  have e4 : (x • 𝟙 (F.obj X ⊗ F.obj X) + y • (fibreForm F X ev ≫ fibreCoform F X coev)).hom (TensorProduct.tmul R (b i) (b j)) =
      x • TensorProduct.tmul R (b i) (b j) +
        y • c ((fibreForm F X ev).hom (TensorProduct.tmul R (b i) (b j))) := by rw [hc]; rfl
  refine e2.trans (Eq.trans ?_ e4.symm)
  rw [e1, map_smul, e3]
  simp only [hk', Fin.sum_univ_two]
  fin_cases i <;> fin_cases j <;> simp <;> module

end MathlibExt.QuantumSL2
