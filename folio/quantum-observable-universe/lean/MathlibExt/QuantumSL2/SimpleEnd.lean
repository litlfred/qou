import MathlibExt.QuantumSL2.BraidedFibre
import MathlibExt.QuantumSL2.Coaction

/-!
# An endomorphism that slides through the braiding is a scalar

Let `F` be a monoidal functor from a braided category to the modules over a commutative ring `R`, let `F X` have a basis with
two elements in which the braiding of `X` is `r • braidingEnd b q`, and let `q² - 1` not be a zero divisor. Then the image of
every endomorphism of `X` is a scalar (`exists_map_eq_smul`).
-/

set_option autoImplicit false

open TensorProduct CategoryTheory MonoidalCategory Functor.LaxMonoidal Functor.OplaxMonoidal

namespace MathlibExt.QuantumSL2

universe v₁ v₂ u₁ u₂ u

/-- The image of the braiding commutes with the image of an endomorphism of one strand. -/
theorem map_fibreEnd_braiding {C : Type u₁} [Category.{v₁} C] [MonoidalCategory C] [BraidedCategory C]
    {D : Type u₂} [Category.{v₂} D] [MonoidalCategory D] (F : C ⥤ D) [F.Monoidal] (X : C) (f : X ⟶ X) :
    F.map f ▷ F.obj X ≫ fibreEnd F X (β_ X X).hom = fibreEnd F X (β_ X X).hom ≫ F.obj X ◁ F.map f := by
  have h := congrArg (fun g => μ F X X ≫ F.map g ≫ δ F X X) (BraidedCategory.braiding_naturality_left f X)
  simp only [Functor.map_comp, Category.assoc] at h
  simp only [fibreEnd, Category.assoc]
  rw [← Functor.LaxMonoidal.μ_natural_left_assoc] at h
  rw [h, Functor.OplaxMonoidal.δ_natural_right]

variable {R : Type u} [CommRing R]

/-- A linear map `φ` with `c (φ ⊗ 1) = (1 ⊗ φ) c` for `c = braidingEnd b q` is a scalar, if `q² - 1` is not a zero divisor. -/
theorem eq_smul_one_of_braidingEnd {V : Type*} [AddCommGroup V] [Module R V] (b : Module.Basis (Fin 2) R V) {q : Rˣ}
    (h2 : (q : R) ^ 2 - 1 ∈ nonZeroDivisors R) (φ : Module.End R V)
    (h : braidingEnd b q ∘ₗ φ.rTensor V = φ.lTensor V ∘ₗ braidingEnd b q) : φ = b.repr (φ (b 0)) 0 • 1 := by
  have c2 : ∀ x : R, x * ((q : R) ^ 2 - 1) = 0 → x = 0 := fun x hx => (mul_right_mem_nonZeroDivisors_eq_zero_iff h2).1 hx
  have hq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  have hc : ∀ i j, braidingEnd b q (b i ⊗ₜ[R] b j) = ![![(q : R) • b 0 ⊗ₜ[R] b 0, b 1 ⊗ₜ[R] b 0],
      ![b 0 ⊗ₜ[R] b 1 + ((q : R) - ((q⁻¹ : Rˣ) : R)) • b 1 ⊗ₜ[R] b 0, (q : R) • b 1 ⊗ₜ[R] b 1]] i j := fun i j => by
    have := (b.tensorProduct b).constr_basis R (fun y => ![![(q : R) • b 0 ⊗ₜ[R] b 0, b 1 ⊗ₜ[R] b 0],
      ![b 0 ⊗ₜ[R] b 1 + ((q : R) - ((q⁻¹ : Rˣ) : R)) • b 1 ⊗ₜ[R] b 0, (q : R) • b 1 ⊗ₜ[R] b 1]] y.1 y.2) (i, j)
    rwa [Module.Basis.tensorProduct_apply] at this
  have hφ : ∀ j, φ (b j) = b.repr (φ (b j)) 0 • b 0 + b.repr (φ (b j)) 1 • b 1 := fun j => by
    conv_lhs => rw [← b.sum_repr (φ (b j)), Fin.sum_univ_two]
  have key : ∀ i j x y, (b.tensorProduct b).repr (braidingEnd b q (φ (b i) ⊗ₜ[R] b j)) (x, y) =
      (b.tensorProduct b).repr (φ.lTensor V (braidingEnd b q (b i ⊗ₜ[R] b j))) (x, y) := fun i j x y =>
    congrArg (fun t => (b.tensorProduct b).repr t (x, y)) (LinearMap.congr_fun h (b i ⊗ₜ[R] b j))
  have k1 := key 0 0 1 0
  have k2 := key 1 0 1 0
  have k3 := key 1 0 0 0
  rw [hφ] at k1 k2 k3
  simp [TensorProduct.add_tmul, ← TensorProduct.smul_tmul', hc, Module.Basis.tensorProduct_repr_tmul_apply] at k1 k2 k3
  have e1 : b.repr (φ (b 0)) 1 = 0 := c2 _ (by grind)
  have e2 : b.repr (φ (b 1)) 1 - b.repr (φ (b 0)) 0 = 0 := c2 _ (by grind)
  have e3 : b.repr (φ (b 1)) 0 = 0 := c2 _ (by grind)
  refine b.ext fun j => ?_
  rw [hφ]
  fin_cases j
  · simp [e1]
  · simp [e3, sub_eq_zero.1 e2]

section Transcription

variable {C : Type u₁} [Category.{v₁} C] [MonoidalCategory C] [BraidedCategory C]

/-- The image of every endomorphism of `X` is a scalar. -/
theorem exists_map_eq_smul (F : C ⥤ ModuleCat.{u} R) [F.Monoidal] (X : C) (b : Module.Basis (Fin 2) R (F.obj X)) {q r : Rˣ}
    (hc : (fibreEnd F X (β_ X X).hom).hom = (r : R) • braidingEnd b q) (h2 : (q : R) ^ 2 - 1 ∈ nonZeroDivisors R)
    (f : X ⟶ X) : ∃! s : R, (F.map f).hom = s • (1 : Module.End R (F.obj X)) := by
  have h := congrArg ModuleCat.Hom.hom (map_fibreEnd_braiding F X f)
  obtain ⟨c, hc'⟩ : ∃ c : Module.End R (F.obj X ⊗[R] F.obj X), c = (fibreEnd F X (β_ X X).hom).hom := ⟨_, rfl⟩
  have h' : c ∘ₗ (F.map f).hom.rTensor (F.obj X) = (F.map f).hom.lTensor (F.obj X) ∘ₗ c := by rw [hc']; exact h
  have hr : c = (r : R) • braidingEnd b q := hc'.trans hc
  rw [hr, LinearMap.smul_comp, LinearMap.comp_smul] at h'
  have h3 : braidingEnd b q ∘ₗ (F.map f).hom.rTensor (F.obj X) = (F.map f).hom.lTensor (F.obj X) ∘ₗ braidingEnd b q := by
    have := congrArg (fun g => ((r⁻¹ : Rˣ) : R) • g) h'
    simpa only [smul_smul, Units.inv_mul, one_smul] using this
  refine ⟨_, eq_smul_one_of_braidingEnd b h2 _ h3, fun s hs => ?_⟩
  simp [hs]

omit [MonoidalCategory C] [BraidedCategory C] in
/-- If `F` is linear and injective on the endomorphisms of `X`, and the image of an endomorphism `f` is a scalar for exactly
one scalar, then `f` is a scalar for exactly one scalar. -/
theorem existsUnique_eq_smul_id_of_map [Preadditive C] [Linear R C] (F : C ⥤ ModuleCat.{u} R) [F.Additive] [F.Linear R]
    (X : C) (hF : ∀ f g : X ⟶ X, F.map f = F.map g → f = g) {f : X ⟶ X}
    (h : ∃! s : R, (F.map f).hom = s • (1 : Module.End R (F.obj X))) : ∃! s : R, f = s • 𝟙 X := by
  obtain ⟨s, hs, hu⟩ := h
  have e : ∀ t : R, (F.map (t • 𝟙 X)).hom = t • (1 : Module.End R (F.obj X)) := fun t => by
    rw [F.map_smul, F.map_id]; rfl
  exact ⟨s, hF _ _ (ModuleCat.hom_ext (hs.trans (e s).symm)), fun t ht => hu t (by rw [ht]; exact e t)⟩

/-- If `F` is linear and injective on the endomorphisms of `X`, then every endomorphism of `X` is a scalar, for exactly one
scalar. -/
theorem existsUnique_eq_smul_id [Preadditive C] [Linear R C] (F : C ⥤ ModuleCat.{u} R) [F.Monoidal] [F.Additive]
    [F.Linear R] (X : C) (b : Module.Basis (Fin 2) R (F.obj X)) {q r : Rˣ}
    (hc : (fibreEnd F X (β_ X X).hom).hom = (r : R) • braidingEnd b q) (h2 : (q : R) ^ 2 - 1 ∈ nonZeroDivisors R)
    (hF : ∀ f g : X ⟶ X, F.map f = F.map g → f = g) (f : X ⟶ X) : ∃! s : R, f = s • 𝟙 X :=
  existsUnique_eq_smul_id_of_map F X hF (exists_map_eq_smul F X b hc h2 f)

end Transcription

end MathlibExt.QuantumSL2
