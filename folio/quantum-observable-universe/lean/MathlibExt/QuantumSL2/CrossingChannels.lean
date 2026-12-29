import MathlibExt.FormChannels

/-!
# The two channels of a crossing on the fibre

Let `F` be a monoidal functor from a braided category to the modules over a commutative ring `R`, let `X` have a coform and a
form that satisfy one snake identity, and let `F X` be free of rank `n ≥ 1`. The kernel of the image of the form is free of rank
`n² - 1` and the span of the image of the coform is free of rank one (`exists_channel_bases`). If the image of the braiding is
`a + s (form ≫ coform)` with `a s = 1`, then these are its eigenspaces (`channels_eq_eigenspaces`).
-/

set_option autoImplicit false

open CategoryTheory MonoidalCategory Module Functor.LaxMonoidal Functor.OplaxMonoidal MathlibExt.FormChannels

universe v₁ u₁ u

namespace MathlibExt.QuantumSL2

variable {R : Type u} [CommRing R] {C : Type u₁} [Category.{v₁} C] [MonoidalCategory C]
variable (F : C ⥤ ModuleCat.{u} R) [F.Monoidal] (X : C) {n : ℕ} [NeZero n]

/-- The image of a form, as a functional on `F X ⊗ F X`. -/
noncomputable def formMap (ev : X ⊗ X ⟶ 𝟙_ C) : TensorProduct R (F.obj X) (F.obj X) →ₗ[R] R := (fibreForm F X ev).hom

/-- The image of a coform, as an element of `F X ⊗ F X`. -/
noncomputable def coformVec (coev : 𝟙_ C ⟶ X ⊗ X) : TensorProduct R (F.obj X) (F.obj X) := (fibreCoform F X coev).hom (1 : R)

/-- The image of an endomorphism of `X ⊗ X`, as a linear map. -/
noncomputable def endMap (f : X ⊗ X ⟶ X ⊗ X) : TensorProduct R (F.obj X) (F.obj X) →ₗ[R] TensorProduct R (F.obj X) (F.obj X) :=
  (fibreEnd F X f).hom

omit [NeZero n] in
theorem snake_formMap (b : Basis (Fin n) R (F.obj X)) (coev : 𝟙_ C ⟶ X ⊗ X) (ev : X ⊗ X ⟶ 𝟙_ C)
    (h : (λ_ X).inv ≫ coev ▷ X ≫ (α_ X X X).hom ≫ X ◁ ev ≫ (ρ_ X).hom = 𝟙 X) (i m : Fin n) :
    ∑ l, (b.tensorProduct b).repr (coformVec F X coev) (m, l) * formMap F X ev (TensorProduct.tmul R (b l) (b i)) =
      if m = i then 1 else 0 :=
  FibreTorsionFree.snake_coeff F b ev coev h i m

/-- **The ranks of the two channels.** The kernel of the form is free of rank `n² - 1`, and the span of the coform is free of
rank one. -/
theorem exists_channel_bases (b : Basis (Fin n) R (F.obj X)) (coev : 𝟙_ C ⟶ X ⊗ X) (ev : X ⊗ X ⟶ 𝟙_ C)
    (h : (λ_ X).inv ≫ coev ▷ X ≫ (α_ X X X).hom ≫ X ◁ ev ≫ (ρ_ X).hom = 𝟙 X) :
    Nonempty (Basis (Fin (n ^ 2 - 1)) R (LinearMap.ker (formMap F X ev))) ∧
      Nonempty (Basis (Fin 1) R (Submodule.span R {coformVec F X coev})) :=
  ⟨exists_ker_basis b _ _ (snake_formMap F X b coev ev h),
    (exists_span_basis b _ _ (snake_formMap F X b coev ev h) _ fun _ _ => rfl).2.2⟩

/-- **The channels are the eigenspaces of the crossing.** Let the image of `f` be `a + s (form ≫ coform)` with `a s = 1`, and let
`δ` be the loop value. The eigenspace of `a` is the kernel of the form. If `δ` is not a zero divisor, the eigenspace of `a + s δ`
is the span of the coform, and the two meet in zero. They span everything exactly if `δ` is a unit. -/
theorem channels_eq_eigenspaces (b : Basis (Fin n) R (F.obj X)) (coev : 𝟙_ C ⟶ X ⊗ X) (ev : X ⊗ X ⟶ 𝟙_ C)
    (h : (λ_ X).inv ≫ coev ▷ X ≫ (α_ X X X).hom ≫ X ◁ ev ≫ (ρ_ X).hom = 𝟙 X) (f : X ⊗ X ⟶ X ⊗ X) {a s δ : R} (has : a * s = 1)
    (hf : fibreEnd F X f = a • 𝟙 _ + s • fibreEnd F X (ev ≫ coev)) (hδ : formMap F X ev (coformVec F X coev) = δ) :
    LinearMap.ker (endMap F X f - a • LinearMap.id) = LinearMap.ker (formMap F X ev) ∧
      (δ ∈ nonZeroDivisors R →
        LinearMap.ker (endMap F X f - (a + s * δ) • LinearMap.id) = Submodule.span R {coformVec F X coev} ∧
          LinearMap.ker (formMap F X ev) ⊓ Submodule.span R {coformVec F X coev} = ⊥) ∧
      (LinearMap.ker (formMap F X ev) ⊔ Submodule.span R {coformVec F X coev} = ⊤ ↔ IsUnit δ) := by
  have hs := snake_formMap F X b coev ev h
  obtain ⟨h0, ⟨u, hu⟩, -⟩ := exists_span_basis b _ _ hs (coformVec F X coev) fun _ _ => rfl
  have hT : ∀ x, endMap F X f x = a • x + (s * formMap F X ev x) • coformVec F X coev := fun x => by
    have h1 : (fibreCoform F X coev).hom (formMap F X ev x) = formMap F X ev x • coformVec F X coev := by
      have h2 := (fibreCoform F X coev).hom.map_smul (formMap F X ev x) (1 : R)
      rwa [smul_eq_mul, mul_one] at h2
    rw [← fibreForm_comp_fibreCoform] at hf
    refine (congrArg (fun φ => φ.hom x) hf).trans ?_
    rw [mul_smul, ← h1]
    rfl
  subst hδ
  refine ⟨ker_sub_eq_ker _ _ has h0 _ hT, fun hd => ⟨ker_sub_eq_span _ _ has (fun x hx => ?_) u hu _ hT, inf_eq_bot _ _ fun r hr => ?_⟩,
    sup_eq_top_iff _ _ (exists_eq_one b _ _ hs)⟩
  · refine (b.tensorProduct b).repr.injective (Finsupp.ext fun i => ?_)
    have h1 := congrArg (fun y => (b.tensorProduct b).repr y i) hx
    simp only [map_smul, map_zero, Finsupp.smul_apply, smul_eq_mul, Finsupp.zero_apply] at h1 ⊢
    exact (mem_nonZeroDivisors_iff_right.1 hd) _ (by rwa [mul_comm])
  · exact (mem_nonZeroDivisors_iff_right.1 hd) r hr

end MathlibExt.QuantumSL2
