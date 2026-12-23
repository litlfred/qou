import MathlibExt.QuantumSL2.BraidedFibre
import Mathlib.CategoryTheory.Linear.LinearFunctor

/-!
# The algebra of endomorphisms of `X ⊗ X` is `R × R`

Let `F` be a monoidal functor from a braided `R`-linear category to the modules over a commutative ring `R`, as in
`MathlibExt.QuantumSL2.BraidedFibre`, that is injective on the endomorphisms of `X ⊗ X`. Let `ev : X ⊗ X ⟶ 𝟙` and
`coev : 𝟙 ⟶ X ⊗ X` have the loop value `δ`, a unit. If `q⁴ - 1` is not a zero divisor, then `End (X ⊗ X)` is isomorphic
to `R × R`, and the cup-cap `ev ≫ coev` corresponds to `(δ, 0)` (`exists_algEquiv_prod`).
-/

set_option autoImplicit false

open TensorProduct CategoryTheory MonoidalCategory Functor.LaxMonoidal Functor.OplaxMonoidal

namespace MathlibExt.QuantumSL2

/-- An algebra with an element `e` that satisfies `e * e = δ • e` for a unit `δ`, and in which every element is
`s • 1 + t • e` with unique coefficients, is isomorphic to `R × R`. -/
theorem exists_algEquiv_prod_of_span {R A : Type*} [CommRing R] [Ring A] [Algebra R A] {e : A} {δ : Rˣ}
    (he : e * e = (δ : R) • e) (hs : ∀ x : A, ∃ s t : R, x = s • 1 + t • e)
    (hi : ∀ s t : R, s • (1 : A) + t • e = 0 → s = 0 ∧ t = 0) : ∃ φ : A ≃ₐ[R] R × R, φ e = ((δ : R), 0) := by
  have hδ : ((δ⁻¹ : Rˣ) : R) * δ = 1 := δ.inv_mul
  let ψ : R × R →ₗ[R] A :=
    { toFun := fun x => x.2 • 1 + ((x.1 - x.2) * ((δ⁻¹ : Rˣ) : R)) • e
      map_add' := fun x y => by simp only [Prod.fst_add, Prod.snd_add]; module
      map_smul' := fun r x => by simp only [Prod.smul_fst, Prod.smul_snd, smul_eq_mul, RingHom.id_apply]; module }
  have hψ : ∀ x : R × R, ψ x = x.2 • 1 + ((x.1 - x.2) * ((δ⁻¹ : Rˣ) : R)) • e := fun _ => rfl
  have h1 : ψ 1 = 1 := by simp [hψ]
  have hm : ∀ x y, ψ (x * y) = ψ x * ψ y := fun x y => by
    simp only [hψ, Prod.fst_mul, Prod.snd_mul, add_mul, mul_add, smul_mul_smul_comm, one_mul, mul_one, he, smul_smul]
    linear_combination (norm := module) (-((x.1 - x.2) * (y.1 - y.2) * ((δ⁻¹ : Rˣ) : R))) • (hδ • e)
  have hb : Function.Bijective ψ := by
    constructor
    · refine (injective_iff_map_eq_zero ψ).2 fun x hx => ?_
      obtain ⟨h2, h3⟩ := hi _ _ ((hψ x).symm.trans hx)
      have h4 : x.1 - x.2 = 0 := by linear_combination (δ : R) * h3 - (x.1 - x.2) * hδ
      exact Prod.ext (by simpa [h2] using h4) h2
    · intro x
      obtain ⟨s, t, rfl⟩ := hs x
      refine ⟨(s + t * δ, s), ?_⟩
      rw [hψ]
      linear_combination (norm := module) t • (hδ • e)
  let Ψ : (R × R) ≃ₐ[R] A := AlgEquiv.ofBijective (AlgHom.ofLinearMap ψ h1 hm) hb
  refine ⟨Ψ.symm, ?_⟩
  rw [AlgEquiv.symm_apply_eq]
  change e = ψ _
  rw [hψ]
  linear_combination (norm := module) -(hδ • e)

section Transcription

universe v₁ u₁ u

variable {R : Type u} [CommRing R] {C : Type u₁} [Category.{v₁} C] [MonoidalCategory C]
variable {F : C ⥤ ModuleCat.{u} R} [F.Monoidal] {X : C} {b : Module.Basis (Fin 2) R (F.obj X)}

theorem fibreMatrix_one : fibreMatrix F X b (𝟙 (X ⊗ X)) = 1 := by
  have : fibreEnd F X (𝟙 (X ⊗ X)) = 𝟙 _ := by simp [fibreEnd]
  rw [fibreMatrix, this, pairMatrix, ModuleCat.hom_id]
  exact LinearMap.toMatrix_id _

theorem fibreMatrix_comp (f g : X ⊗ X ⟶ X ⊗ X) :
    fibreMatrix F X b (f ≫ g) = fibreMatrix F X b g * fibreMatrix F X b f := by
  have : fibreEnd F X (f ≫ g) = fibreEnd F X f ≫ fibreEnd F X g := by simp [fibreEnd]
  rw [fibreMatrix, this, pairMatrix, ModuleCat.hom_comp]
  exact LinearMap.toMatrix_comp _ _ _ _ _

theorem fibreMatrix_injective (hF : ∀ f g : X ⊗ X ⟶ X ⊗ X, F.map f = F.map g → f = g) :
    Function.Injective (fibreMatrix F X b) := fun f g h => by
  refine hF f g ?_
  have h1 := pairMatrix_injective b h
  have h2 := congrArg (fun k => δ F X X ≫ k ≫ μ F X X) h1
  simpa [fibreEnd] using h2

variable [Preadditive C]

theorem fibreMatrix_add [F.Additive] (f g : X ⊗ X ⟶ X ⊗ X) :
    fibreMatrix F X b (f + g) = fibreMatrix F X b f + fibreMatrix F X b g := by
  have : fibreEnd F X (f + g) = fibreEnd F X f + fibreEnd F X g := by simp [fibreEnd]
  rw [fibreMatrix, this, pairMatrix, ModuleCat.hom_add]
  exact map_add _ _ _

variable [Linear R C] [F.Linear R]

theorem fibreMatrix_smul (r : R) (f : X ⊗ X ⟶ X ⊗ X) : fibreMatrix F X b (r • f) = r • fibreMatrix F X b f := by
  have : fibreEnd F X (r • f) = r • fibreEnd F X f := by simp [fibreEnd, F.map_smul]
  rw [fibreMatrix, this, pairMatrix, ModuleCat.hom_smul]
  exact map_smul _ _ _

/-- The matrix of the image of `ev ≫ coev` is a product of a column and a row, and the row times the column is the loop
value. -/
theorem exists_column_row {d : R} (ev : X ⊗ X ⟶ 𝟙_ C) (coev : 𝟙_ C ⟶ X ⊗ X) (h : coev ≫ ev = d • 𝟙 (𝟙_ C)) :
    ∃ v w : Fin 2 × Fin 2 → R, (∀ x y, fibreMatrix F X b (ev ≫ coev) x y = v x * w y) ∧ ∑ x, w x * v x = d := by
  obtain ⟨A, hA⟩ : ∃ A : F.obj X ⊗ F.obj X ⟶ 𝟙_ (ModuleCat.{u} R), A = μ F X X ≫ F.map ev ≫ η F := ⟨_, rfl⟩
  obtain ⟨B, hB⟩ : ∃ B : 𝟙_ (ModuleCat.{u} R) ⟶ F.obj X ⊗ F.obj X, B = ε F ≫ F.map coev ≫ δ F X X := ⟨_, rfl⟩
  have h1 : fibreEnd F X (ev ≫ coev) = A ≫ B := by simp [fibreEnd, hA, hB]
  have h2 : B ≫ A = d • 𝟙 _ := by
    have h3 : F.map coev ≫ F.map ev = d • 𝟙 _ := by rw [← F.map_comp, h, F.map_smul, F.map_id]
    calc B ≫ A = ε F ≫ (F.map coev ≫ F.map ev) ≫ η F := by simp [hA, hB]
      _ = _ := by rw [h3]; simp
  obtain ⟨A', hA'⟩ : ∃ A' : ↑(F.obj X) ⊗[R] ↑(F.obj X) →ₗ[R] R, A' = A.hom := ⟨_, rfl⟩
  obtain ⟨B', hB'⟩ : ∃ B' : R →ₗ[R] ↑(F.obj X) ⊗[R] ↑(F.obj X), B' = B.hom := ⟨_, rfl⟩
  have h4 : ∀ t, B' (A' t) = A' t • B' 1 := fun t => by rw [← map_smul, smul_eq_mul, mul_one]
  have h5 : A' (B' 1) = d := by
    have : (B ≫ A).hom (1 : R) = (d • 𝟙 (𝟙_ (ModuleCat.{u} R))).hom (1 : R) := by rw [h2]
    rw [hA', hB']
    exact this.trans (mul_one d)
  refine ⟨fun x => (b.tensorProduct b).repr (B' 1) x, fun y => A' (b.tensorProduct b y), fun x y => ?_, ?_⟩
  · have h6 : (fibreEnd F X (ev ≫ coev)).hom (b.tensorProduct b y) = B' (A' (b.tensorProduct b y)) := by
      rw [h1, hA', hB']; rfl
    rw [fibreMatrix, pairMatrix, LinearMap.toMatrix_apply]
    refine (congrArg (fun t => (b.tensorProduct b).repr t x) (h6.trans (h4 _))).trans ?_
    rw [map_smul, Finsupp.smul_apply, smul_eq_mul, mul_comm]
  · rw [← h5]
    conv_rhs => rw [← (b.tensorProduct b).sum_repr (B' 1), map_sum]
    simp only [map_smul, smul_eq_mul, mul_comm]

/-- **Fusion rule.** If the braiding of `X` has the matrix `r • braiding q`, `q⁴ - 1` is not a zero divisor, the loop value
`d` is a unit and `F` is injective on the endomorphisms of `X ⊗ X`, then these form the algebra `R × R`, in which the
cup-cap is `(d, 0)`. -/
theorem exists_algEquiv_prod [BraidedCategory C] [F.Additive] {q r : Rˣ}
    (hc : fibreMatrix F X b (β_ X X).hom = (r : R) • braiding q) (h4 : (q : R) ^ 4 - 1 ∈ nonZeroDivisors R)
    (hF : ∀ f g : X ⊗ X ⟶ X ⊗ X, F.map f = F.map g → f = g) {d : Rˣ} (ev : X ⊗ X ⟶ 𝟙_ C) (coev : 𝟙_ C ⟶ X ⊗ X)
    (h : coev ≫ ev = (d : R) • 𝟙 (𝟙_ C)) :
    ∃ φ : End (X ⊗ X) ≃ₐ[R] R × R, φ (ev ≫ coev : X ⊗ X ⟶ X ⊗ X) = ((d : R), 0) := by
  obtain ⟨v, w, hvw, htr⟩ := exists_column_row (F := F) (b := b) ev coev h
  obtain ⟨s, t, hst⟩ := exists_fibreMatrix_eq hc h4 (ev ≫ coev)
  have he : (ev ≫ coev) ≫ ev ≫ coev = (d : R) • (ev ≫ coev) := by
    rw [Category.assoc, ← Category.assoc coev, h, Linear.smul_comp, Category.id_comp, Linear.comp_smul]
  have m1 : ∀ x y, v x * w y = s * (if x = y then 1 else 0) + t * (vol q⁻¹ x * vol q⁻¹ y) := fun x y => by
    rw [← hvw, hst]; simp [Matrix.one_apply, cupCap]
  have hs2 : s * s = 0 := by
    have a1 := m1 (0, 0) (0, 0)
    have a2 := m1 (1, 1) (1, 1)
    have a3 := m1 (0, 0) (1, 1)
    simp [vol] at a1 a2 a3
    calc s * s = (v (0, 0) * w (0, 0)) * (v (1, 1) * w (1, 1)) := by rw [a1, a2]
      _ = (v (0, 0) * w (1, 1)) * (v (1, 1) * w (0, 0)) := by ring
      _ = 0 := by rw [a3, zero_mul]
  have hst0 : s * (s + t) = 0 := by
    have a1 := m1 (0, 0) (0, 0)
    have a2 := m1 (0, 1) (0, 1)
    have a3 := m1 (0, 0) (0, 1)
    simp [vol] at a1 a2 a3
    calc s * (s + t) = (v (0, 0) * w (0, 0)) * (v (0, 1) * w (0, 1)) := by rw [a1, a2]
      _ = (v (0, 0) * w (0, 1)) * (v (0, 1) * w (0, 0)) := by ring
      _ = 0 := by rw [a3, zero_mul]
  have htr' : (d : R) = 4 * s + t * (1 + ((q⁻¹ : Rˣ) : R) * ((q⁻¹ : Rˣ) : R)) := by
    rw [← htr]
    simp only [mul_comm (w _), m1, Fintype.sum_prod_type, Fin.sum_univ_two, vol]
    simp
    ring
  have hd : ((d⁻¹ : Rˣ) : R) * d = 1 := d.inv_mul
  have hs0 : s = 0 := by
    have : s * d = 0 := by rw [htr']; linear_combination (3 - ((q⁻¹ : Rˣ) : R) * ((q⁻¹ : Rˣ) : R)) * hs2 +
      (1 + ((q⁻¹ : Rˣ) : R) * ((q⁻¹ : Rˣ) : R)) * hst0
    linear_combination ((d⁻¹ : Rˣ) : R) * this - s * hd
  rw [hs0, zero_smul, zero_add] at hst
  rw [hs0, mul_zero, zero_add] at htr'
  obtain ⟨t', ht'⟩ : ∃ t' : R, t' * t = 1 :=
    ⟨((d⁻¹ : Rˣ) : R) * (1 + ((q⁻¹ : Rˣ) : R) * ((q⁻¹ : Rˣ) : R)), by linear_combination hd - ((d⁻¹ : Rˣ) : R) * htr'⟩
  have hM : ∀ x y : R, fibreMatrix F X b (x • 𝟙 (X ⊗ X) + y • (ev ≫ coev)) = x • 1 + (y * t) • cupCap q⁻¹ := fun x y => by
    rw [fibreMatrix_add, fibreMatrix_smul, fibreMatrix_smul, fibreMatrix_one, hst, smul_smul]
  refine exists_algEquiv_prod_of_span (A := End (X ⊗ X)) (e := (ev ≫ coev : X ⊗ X ⟶ X ⊗ X)) he (fun f => ?_)
    fun x y hxy => ?_
  · obtain ⟨x, y, hxy⟩ := exists_fibreMatrix_eq hc h4 f
    refine ⟨x, y * t', fibreMatrix_injective (b := b) hF ?_⟩
    refine hxy.trans (Eq.trans ?_ (hM x (y * t')).symm)
    rw [mul_assoc, ht', mul_one]
  · have h0 : x • (1 : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) R) + (y * t) • cupCap q⁻¹ = 0 := by
      refine (hM x y).symm.trans ((congrArg (fibreMatrix F X b) hxy).trans ?_)
      have := fibreMatrix_smul (F := F) (b := b) (0 : R) (𝟙 (X ⊗ X))
      rwa [zero_smul, zero_smul] at this
    have c1 := congrFun (congrFun h0 (0, 0)) (0, 0)
    have c2 := congrFun (congrFun h0 (0, 1)) (0, 1)
    simp [cupCap, vol] at c1 c2
    rw [c1, zero_add] at c2
    exact ⟨c1, by linear_combination t' * c2 - y * ht'⟩

end Transcription

end MathlibExt.QuantumSL2
