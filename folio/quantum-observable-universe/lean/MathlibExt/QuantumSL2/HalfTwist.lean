import MathlibExt.QuantumSL2.BraidedFibre

/-!
# The braiding of a fibre with a coform has a square root of `q`

Let `F` be a monoidal functor from a braided category to the modules over a commutative ring `R`, and let the image of the
braiding of `X` be `r • braiding q`. If `X` has a coform `𝟙 ⟶ X ⊗ X` that satisfies one snake identity with a
form `X ⊗ X ⟶ 𝟙`, and `q² - 1` is not a zero divisor, then `r² q = 1`, so `r q` is a square root of `q` in `R`.
The loop value is then `-(q + q⁻¹)`.
-/

set_option autoImplicit false

open TensorProduct CategoryTheory MonoidalCategory Functor.LaxMonoidal Functor.OplaxMonoidal

namespace MathlibExt.QuantumSL2

universe v₁ v₂ u₁ u₂ u

section Monoidal

variable {C : Type u₁} [Category.{v₁} C] [MonoidalCategory C] [BraidedCategory C]
variable {D : Type u₂} [Category.{v₂} D] [MonoidalCategory D]

/-- The image of a coform `𝟙 ⟶ X ⊗ X` under a monoidal functor. -/
def fibreCoform (F : C ⥤ D) [F.Monoidal] (X : C) (η' : 𝟙_ C ⟶ X ⊗ X) : 𝟙_ D ⟶ F.obj X ⊗ F.obj X :=
  ε F ≫ F.map η' ≫ δ F X X

/-- A coform slides past a third strand. -/
theorem fibreCoform_natural (F : C ⥤ D) [F.Monoidal] (X : C) (η' : 𝟙_ C ⟶ X ⊗ X) :
    fibreCoform F X η' ▷ F.obj X ≫ passThird (F.obj X) (fibreEnd F X (β_ X X).hom) =
      (λ_ (F.obj X)).hom ≫ (ρ_ (F.obj X)).inv ≫ F.obj X ◁ fibreCoform F X η' := by
  rw [passThird_fibreEnd]
  have h := congrArg F.map (BraidedCategory.braiding_naturality_left η' X)
  rw [F.map_comp, F.map_comp, Functor.Monoidal.map_whiskerLeft, Functor.Monoidal.map_whiskerRight,
    braiding_tensorUnit_left, F.map_comp, Functor.Monoidal.map_leftUnitor, Functor.Monoidal.map_rightUnitor_inv] at h
  have h' := congrArg (fun g => ε F ▷ F.obj X ≫ μ F (𝟙_ C) X ≫ g ≫ δ F X (X ⊗ X) ≫ F.obj X ◁ δ F X X) h
  simp only [Category.assoc, Functor.Monoidal.μ_δ_assoc] at h'
  simp only [fibreCoform, comp_whiskerRight, Category.assoc, MonoidalCategory.whiskerLeft_comp,
    Functor.Monoidal.whiskerRight_δ_μ_assoc]
  simpa using h'

/-- The image of a form `X ⊗ X ⟶ 𝟙` under a monoidal functor. -/
def fibreForm (F : C ⥤ D) [F.Monoidal] (X : C) (ε' : X ⊗ X ⟶ 𝟙_ C) : F.obj X ⊗ F.obj X ⟶ 𝟙_ D :=
  μ F X X ≫ F.map ε' ≫ η F

omit [BraidedCategory C] in
/-- The image of the cup-cap `ε' ≫ η'` is the composite of the images of the form and the coform. -/
theorem fibreForm_comp_fibreCoform (F : C ⥤ D) [F.Monoidal] (X : C) (η' : 𝟙_ C ⟶ X ⊗ X) (ε' : X ⊗ X ⟶ 𝟙_ C) :
    fibreForm F X ε' ≫ fibreCoform F X η' = fibreEnd F X (ε' ≫ η') := by
  simp [fibreForm, fibreCoform, fibreEnd]

omit [BraidedCategory C] in
/-- A monoidal functor preserves a snake identity. -/
theorem fibreCoform_snake (F : C ⥤ D) [F.Monoidal] (X : C) (η' : 𝟙_ C ⟶ X ⊗ X) (ε' : X ⊗ X ⟶ 𝟙_ C)
    (h : η' ▷ X ≫ (α_ X X X).hom ≫ X ◁ ε' = (λ_ X).hom ≫ (ρ_ X).inv) :
    fibreCoform F X η' ▷ F.obj X ≫ (α_ (F.obj X) (F.obj X) (F.obj X)).hom ≫ F.obj X ◁ fibreForm F X ε' =
      (λ_ (F.obj X)).hom ≫ (ρ_ (F.obj X)).inv := by
  have h1 := congrArg F.map h
  rw [F.map_comp, F.map_comp, F.map_comp, Functor.Monoidal.map_whiskerLeft, Functor.Monoidal.map_whiskerRight,
    Functor.Monoidal.map_associator, Functor.Monoidal.map_leftUnitor, Functor.Monoidal.map_rightUnitor_inv] at h1
  have h' := congrArg (fun g => ε F ▷ F.obj X ≫ μ F (𝟙_ C) X ≫ g ≫ δ F X (𝟙_ C) ≫ F.obj X ◁ η F) h1
  simp only [Category.assoc, Functor.Monoidal.μ_δ_assoc] at h'
  simp only [fibreCoform, fibreForm, comp_whiskerRight, Category.assoc, MonoidalCategory.whiskerLeft_comp]
  simpa using h'

end Monoidal

section Matrices

variable {R : Type u} [CommRing R]

/-- If a vector of `V ⊗ V` with coordinates `w` slides past a third strand for `r • braiding q`, and `q² - 1` is not a zero
divisor, then `w` is a multiple of `q e₀ ⊗ e₁ - e₁ ⊗ e₀`. -/
theorem coform_of_slides {q r : Rˣ} (h2 : (q : R) ^ 2 - 1 ∈ nonZeroDivisors R) {w : Fin 2 × Fin 2 → R}
    (h : ∀ x y z k, ∑ m, ∑ n, ((r : R) * r * braidingPair q x y z m n k) * w (m, n) =
      if x = k then w (y, z) else 0) :
    w (0, 0) = 0 ∧ w (1, 1) = 0 ∧ w (0, 1) + (q : R) * w (1, 0) = 0 := by
  have c2 : ∀ x : R, x * ((q : R) ^ 2 - 1) = 0 → x = 0 := fun x hx => (mul_right_mem_nonZeroDivisors_eq_zero_iff h2).1 hx
  have hq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  have hr : (r : R) * ((r⁻¹ : Rˣ) : R) = 1 := r.mul_inv
  have a1 := h 0 0 0 0
  have a2 := h 1 0 0 1
  have a3 := h 0 1 1 0
  have a4 := h 1 1 1 1
  have a6 := h 0 1 0 0
  have a7 := h 1 0 0 0
  simp [braidingPair, braiding_apply] at a1 a2 a3 a4 a6 a7
  have w0 : w (0, 0) = 0 := c2 _ (by grind)
  have w3 : w (1, 1) = 0 := c2 _ (by grind)
  exact ⟨w0, w3, c2 _ (by grind)⟩

/-- If a vector of `V ⊗ V` with coordinates `w` slides past a third strand for `r • braiding q`, a form with values `c`
satisfies a snake identity with it, and `q² - 1` is not a zero divisor, then `r² q = 1`, and the value of the form at the
vector is `-(q + q⁻¹)`. -/
theorem sq_mul_eq_one_of_slides {q r : Rˣ} (h2 : (q : R) ^ 2 - 1 ∈ nonZeroDivisors R) {w c : Fin 2 × Fin 2 → R}
    (hw : ∀ m k, ∑ n, w (m, n) * c (n, k) = if m = k then 1 else 0)
    (h : ∀ x y z k, ∑ m, ∑ n, ((r : R) * r * braidingPair q x y z m n k) * w (m, n) =
      if x = k then w (y, z) else 0) :
    (r : R) ^ 2 * q = 1 ∧ ∑ x, w x * c x = -((q : R) + ((q⁻¹ : Rˣ) : R)) := by
  have hq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  obtain ⟨w0, w3, w1⟩ := coform_of_slides h2 h
  have a5 := h 0 0 1 0
  have n0 := hw 0 0
  have n1 := hw 1 1
  simp [braidingPair, braiding_apply] at a5 n0 n1
  rw [w0, zero_mul, zero_add] at n0
  rw [w3, zero_mul, add_zero] at n1
  have e : (r : R) ^ 2 * q = 1 := by linear_combination c (1, 0) * a5 - ((r : R) ^ 2 * q - 1) * n0
  refine ⟨e, ?_⟩
  rw [Fintype.sum_prod_type]
  simp only [Fin.sum_univ_two, w0, w3]
  linear_combination (-(q : R)) * n1 - ((q⁻¹ : Rˣ) : R) * n0 + (c (0, 1) + ((q⁻¹ : Rˣ) : R) * c (1, 0)) * w1 -
    w (1, 0) * c (1, 0) * hq

variable {Y : ModuleCat.{u} R} (b : Module.Basis (Fin 2) R Y)

/-- The coordinates of a vector of `Y ⊗ Y` that slides past a third strand for an endomorphism `c` of `Y ⊗ Y`. -/
theorem sum_pairCoeff_of_coform_natural {c : Y ⊗ Y ⟶ Y ⊗ Y}
    (g : 𝟙_ (ModuleCat.{u} R) ⟶ Y ⊗ Y) (h : g ▷ Y ≫ passThird Y c = (λ_ Y).hom ≫ (ρ_ Y).inv ≫ Y ◁ g)
    (w : Fin 2 × Fin 2 → R) (hw : g.hom (1 : R) = ∑ k, ∑ l, w (k, l) • (b k ⊗ₜ[R] b l)) (x y z k : Fin 2) :
    ∑ m, ∑ n, (∑ i, pairCoeff b c (x, y) (m, i) * pairCoeff b c (i, z) (n, k)) * w (m, n) = if x = k then w (y, z) else 0 := by
  obtain ⟨P, hP⟩ : ∃ P : (Y ⊗[R] Y) ⊗[R] Y →ₗ[R] Y ⊗[R] (Y ⊗[R] Y), P = (passThird Y c).hom := ⟨_, rfl⟩
  have p1 : ∀ i j k, P ((b i ⊗ₜ[R] b j) ⊗ₜ[R] b k) = ∑ x, ∑ y, ∑ z,
      (∑ m, pairCoeff b c (x, y) (i, m) * pairCoeff b c (m, z) (j, k)) • (b x ⊗ₜ[R] (b y ⊗ₜ[R] b z)) := fun i j k => by
    rw [hP]
    exact passThird_tmul b c i j k
  have e1 : (g ▷ Y).hom ((1 : R) ⊗ₜ[R] b k) = ∑ m, ∑ n, w (m, n) • ((b m ⊗ₜ[R] b n) ⊗ₜ[R] b k : (Y ⊗[R] Y) ⊗[R] Y) :=
    (congrArg (fun t : Y ⊗[R] Y => (t ⊗ₜ[R] b k : (Y ⊗[R] Y) ⊗[R] Y)) hw).trans (by
      simp only [TensorProduct.sum_tmul, ← TensorProduct.smul_tmul'])
  have e2 : ((λ_ Y).hom ≫ (ρ_ Y).inv ≫ Y ◁ g).hom ((1 : R) ⊗ₜ[R] b k) =
      ∑ m, ∑ n, w (m, n) • (b k ⊗ₜ[R] (b m ⊗ₜ[R] b n) : Y ⊗[R] (Y ⊗[R] Y)) := by
    have e3 : ((λ_ Y).hom ≫ (ρ_ Y).inv ≫ Y ◁ g).hom ((1 : R) ⊗ₜ[R] b k) =
        (((1 : R) • b k : Y) ⊗ₜ[R] g.hom (1 : R) : Y ⊗[R] (Y ⊗[R] Y)) := rfl
    rw [one_smul] at e3
    refine e3.trans ((congrArg (fun t : Y ⊗[R] Y => (b k ⊗ₜ[R] t : Y ⊗[R] (Y ⊗[R] Y))) hw).trans ?_)
    simp only [TensorProduct.tmul_sum, TensorProduct.tmul_smul]
  have h1 : P (∑ m, ∑ n, w (m, n) • ((b m ⊗ₜ[R] b n) ⊗ₜ[R] b k)) = ∑ m, ∑ n, w (m, n) • (b k ⊗ₜ[R] (b m ⊗ₜ[R] b n)) := by
    rw [← e1, ← e2, hP]; exact congrArg (fun t => t.hom ((1 : R) ⊗ₜ[R] b k)) h
  simp only [map_sum, map_smul, p1] at h1
  have h2 := congrArg (fun t => (b.tensorProduct (b.tensorProduct b)).repr t (x, (y, z))) h1
  simp only [map_sum, map_smul, Finsupp.coe_finset_sum, Finset.sum_apply, Finsupp.smul_apply,
    Module.Basis.tensorProduct_repr_tmul_apply, Module.Basis.repr_self, Finsupp.single_apply, smul_eq_mul, mul_ite,
    mul_one, mul_zero] at h2
  simp only [Fin.sum_univ_two] at h2 ⊢
  fin_cases x <;> fin_cases y <;> fin_cases z <;> fin_cases k <;>
    simp only [Fin.zero_eta, Fin.mk_one, Fin.isValue, Fin.reduceEq, ↓reduceIte, add_zero, zero_add] at h2 ⊢ <;>
    linear_combination h2

theorem slides_of_coform_natural {q r : Rˣ} {c : Y ⊗ Y ⟶ Y ⊗ Y} (hc : pairCoeff b c = (r : R) • braiding q)
    (g : 𝟙_ (ModuleCat.{u} R) ⟶ Y ⊗ Y) (h : g ▷ Y ≫ passThird Y c = (λ_ Y).hom ≫ (ρ_ Y).inv ≫ Y ◁ g)
    (w : Fin 2 × Fin 2 → R) (hw : g.hom (1 : R) = ∑ k, ∑ l, w (k, l) • (b k ⊗ₜ[R] b l)) (x y z k : Fin 2) :
    ∑ m, ∑ n, ((r : R) * r * braidingPair q x y z m n k) * w (m, n) = if x = k then w (y, z) else 0 := by
  rw [← sum_pairCoeff_of_coform_natural b g h w hw x y z k]
  simp only [hc, Pi.smul_apply, smul_eq_mul, braidingPair, Finset.mul_sum, mul_mul_mul_comm]

/-- A snake identity in coordinates. -/
theorem sum_mul_of_snake (g : 𝟙_ (ModuleCat.{u} R) ⟶ Y ⊗ Y) (e : Y ⊗ Y ⟶ 𝟙_ (ModuleCat.{u} R))
    (h : g ▷ Y ≫ (α_ Y Y Y).hom ≫ Y ◁ e = (λ_ Y).hom ≫ (ρ_ Y).inv)
    (w : Fin 2 × Fin 2 → R) (hw : g.hom (1 : R) = ∑ k, ∑ l, w (k, l) • (b k ⊗ₜ[R] b l)) (m k : Fin 2) :
    ∑ n, w (m, n) * e.hom (b n ⊗ₜ[R] b k) = if m = k then 1 else 0 := by
  obtain ⟨e', he'⟩ : ∃ e' : Y ⊗[R] Y →ₗ[R] R, e' = e.hom := ⟨_, rfl⟩
  obtain ⟨S, hS⟩ : ∃ S : (Y ⊗[R] Y) ⊗[R] Y →ₗ[R] Y ⊗[R] R, S = ((α_ Y Y Y).hom ≫ Y ◁ e).hom := ⟨_, rfl⟩
  have s1 : ∀ m n, S ((b m ⊗ₜ[R] b n) ⊗ₜ[R] b k) = b m ⊗ₜ[R] e' (b n ⊗ₜ[R] b k) := fun m n => by rw [hS, he']; rfl
  have e1 : (g ▷ Y).hom ((1 : R) ⊗ₜ[R] b k) = ∑ m, ∑ n, w (m, n) • ((b m ⊗ₜ[R] b n) ⊗ₜ[R] b k : (Y ⊗[R] Y) ⊗[R] Y) :=
    (congrArg (fun t : Y ⊗[R] Y => (t ⊗ₜ[R] b k : (Y ⊗[R] Y) ⊗[R] Y)) hw).trans (by
      simp only [TensorProduct.sum_tmul, ← TensorProduct.smul_tmul'])
  have e2 : ((λ_ Y).hom ≫ (ρ_ Y).inv).hom ((1 : R) ⊗ₜ[R] b k) = (((1 : R) • b k : Y) ⊗ₜ[R] (1 : R) : Y ⊗[R] R) := rfl
  have h1 : S (∑ m, ∑ n, w (m, n) • ((b m ⊗ₜ[R] b n) ⊗ₜ[R] b k)) = b k ⊗ₜ[R] (1 : R) := by
    rw [one_smul] at e2
    rw [← e1, ← e2, hS]
    exact congrArg (fun t => t.hom ((1 : R) ⊗ₜ[R] b k)) h
  have h2 := congrArg (fun t => TensorProduct.equivFinsuppOfBasisLeft b t m) h1
  have h3 : ∑ n, w (m, n) * e' (b n ⊗ₜ[R] b k) = if m = k then 1 else 0 := by
    fin_cases m <;> simpa [Fin.sum_univ_two, s1, Finsupp.single_apply, eq_comm] using h2
  rw [he'] at h3
  exact h3

/-- The coordinates of a vector of `Y ⊗ Y`. -/
theorem exists_coform_coord (g : 𝟙_ (ModuleCat.{u} R) ⟶ Y ⊗ Y) :
    ∃ w : Fin 2 × Fin 2 → R, g.hom (1 : R) = ∑ k, ∑ l, w (k, l) • (b k ⊗ₜ[R] b l) := by
  refine ⟨fun x => (b.tensorProduct b).repr (g.hom (1 : R)) x, ?_⟩
  have h := (b.tensorProduct b).sum_repr (g.hom (1 : R))
  rw [Fintype.sum_prod_type] at h
  simp only [Module.Basis.tensorProduct_apply] at h
  exact h.symm

/-- The composite of a vector and a form is multiplication by the value of the form at the vector. -/
theorem coform_comp_form (g : 𝟙_ (ModuleCat.{u} R) ⟶ Y ⊗ Y) (e : Y ⊗ Y ⟶ 𝟙_ (ModuleCat.{u} R))
    (w : Fin 2 × Fin 2 → R) (hw : g.hom (1 : R) = ∑ k, ∑ l, w (k, l) • (b k ⊗ₜ[R] b l)) :
    g ≫ e = (∑ x, w x * e.hom (b x.1 ⊗ₜ[R] b x.2)) • 𝟙 _ := by
  obtain ⟨e', he'⟩ : ∃ e' : Y ⊗[R] Y →ₗ[R] R, e' = e.hom := ⟨_, rfl⟩
  refine ModuleCat.hom_ext (LinearMap.ext_ring ?_)
  have h6 : (g ≫ e).hom (1 : R) = e' (g.hom (1 : R)) := by rw [he']; rfl
  have h7 : ∀ d : R, (d • 𝟙 (𝟙_ (ModuleCat.{u} R))).hom (1 : R) = d := fun d => mul_one d
  refine h6.trans (Eq.trans ?_ (h7 _).symm)
  rw [hw, Fintype.sum_prod_type, he']
  simp only [map_sum, map_smul, smul_eq_mul]
  (try rfl)

end Matrices

section Transcription

variable {R : Type u} [CommRing R] {C : Type u₁} [Category.{v₁} C] [MonoidalCategory C] [BraidedCategory C]

/-- **Square root.** Let `F` be a monoidal functor from a braided category to the modules over `R`, and let `F X` have a
basis with two elements in which the braiding of `X` is `r • braiding q`. If `X` has a coform and a form that satisfy a snake
identity, and `q² - 1` is not a zero divisor, then `r² q = 1`, and the loop value is `-(q + q⁻¹)`. -/
theorem sq_mul_eq_one_of_snake {F : C ⥤ ModuleCat.{u} R} [F.Monoidal] {X : C} {b : Module.Basis (Fin 2) R (F.obj X)}
    {q r : Rˣ} (hc : fibreCoeff F X b (β_ X X).hom = (r : R) • braiding q) (h2 : (q : R) ^ 2 - 1 ∈ nonZeroDivisors R)
    (coev : 𝟙_ C ⟶ X ⊗ X) (ev : X ⊗ X ⟶ 𝟙_ C)
    (h : coev ▷ X ≫ (α_ X X X).hom ≫ X ◁ ev = (λ_ X).hom ≫ (ρ_ X).inv) :
    (r : R) ^ 2 * q = 1 ∧ ε F ≫ F.map (coev ≫ ev) ≫ η F = (-((q : R) + ((q⁻¹ : Rˣ) : R))) • 𝟙 _ := by
  obtain ⟨w, hw⟩ := exists_coform_coord b (fibreCoform F X coev)
  obtain ⟨h3, h4⟩ := sq_mul_eq_one_of_slides (c := fun x => (fibreForm F X ev).hom (b x.1 ⊗ₜ[R] b x.2)) h2
    (sum_mul_of_snake b _ _ (fibreCoform_snake F X coev ev h) w hw)
    (slides_of_coform_natural b hc _ (fibreCoform_natural F X coev) w hw)
  refine ⟨h3, ?_⟩
  have h5 : ε F ≫ F.map (coev ≫ ev) ≫ η F = fibreCoform F X coev ≫ fibreForm F X ev := by
    simp [fibreCoform, fibreForm]
  rw [h5, coform_comp_form b _ _ w hw, h4]

end Transcription

end MathlibExt.QuantumSL2
