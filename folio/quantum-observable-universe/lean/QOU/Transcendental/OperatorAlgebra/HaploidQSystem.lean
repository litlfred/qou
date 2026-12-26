import QOU.Transcendental.OperatorAlgebra.HaploidSpecialFrobenius
import QOU.Transcendental.OperatorAlgebra.PerronFrobenius

/-!
# A haploid algebra with a non-degenerate form is equivalent to a Q-system

Theorem 3.2 of S. Carpi, T. Gaudio, L. Giorgetti and R. Hillier, arXiv:2211.12790. In a C*-tensor
category with simple unit, let `(X, μ, η)` be a haploid algebra whose form `ε μ` is non-degenerate.
Then there is a positive invertible endomorphism `S` of `X` for which the transported algebra
`(X, S⁻¹ μ (S ⊗ S), S⁻¹ η)` is a Q-system with isometric unit.

Why it holds. The map `T ↦ (T ⋆ 1) ⋆ 1` on the endomorphisms of `X` is strictly positive, so it has
a positive invertible eigenvector `T`, unique up to a scalar. By associativity `T ⋆ T` is an
eigenvector for the same eigenvalue, so `T ⋆ T = g T`. With `S² = T` this says that the transported
multiplication satisfies `μ μ* = g`. Rescaling `T` makes the unit an isometry, and the Frobenius
relation follows from `haploid_frobenius_of_special`.

The last clause of the theorem, that the Q-system is standard (its coevaluation `η μ*` attains the
intrinsic dimension of `X`), holds for every haploid Q-system: `IsQSystem.isStandard` in
`QOU.Transcendental.OperatorAlgebra.HaploidStandard`, applied with `IsHaploid.ofIso`.

Archimedean step: T3 `haploid_exists_isQSystem`
-/

open CategoryTheory MonoidalCategory MonObj

namespace QOU.OperatorAlgebra

open DaggerMonoidal

universe v u

variable {C : Type u} [Category.{v} C] [Preadditive C] [Linear ℂ C] [MonoidalCategory C]
  [DaggerMonoidal ℂ C] [MonoidalPreadditive C] [MonoidalLinear ℂ C]

/-- A haploid algebra with a non-degenerate form in a C*-tensor category with simple unit is
isomorphic, by a positive automorphism of its object, to a Q-system. In `e : X ≅ X` the positive
morphism `S` is `e.inv`, and `MonObj.ofIso e` is the algebra `(X, S⁻¹ μ (S ⊗ S), S⁻¹ η)`. -/
theorem haploid_exists_isQSystem [CStarCategory C] {X : C} [MonObj X]
    [FiniteDimensional ℂ (X ⟶ X)] (hone : ∀ f : 𝟙_ C ⟶ 𝟙_ C, ∃ r : ℂ, f = r • 𝟙 (𝟙_ C))
    (hX : IsHaploid ℂ X) {ε : X ⟶ 𝟙_ C} (hε : IsFrobeniusForm ε) :
    ∃ (e : X ≅ X) (γ : ℝ), 0 < γ ∧ 0 ≤ (CStarCategory.endModel X).equiv e.inv ∧
      @IsQSystem ℂ C _ _ _ _ _ _ _ X (MonObj.ofIso e) (γ : ℂ) := by
  set φ := CStarCategory.endModel X
  have hz : ∀ {Y Z : C} (f : Y ⟶ Z), f ≫ dag f = 0 → f = 0 := by
    intro Y Z f h
    have h1 := CStarCategory.norm_comp_dag f
    have h2 := CStarCategory.norm_smul (0 : ℂ) (0 : Y ⟶ Y)
    rw [zero_smul, norm_zero, zero_mul] at h2
    rw [h, h2] at h1
    exact CStarCategory.eq_zero_of_norm f (mul_self_eq_zero.1 h1.symm)
  have hid0 : 𝟙 X ≠ 0 := fun h => hX.unit_ne_zero (by rw [← Category.comp_id η, h, Limits.comp_zero])
  have h10 : (1 : EndAlg X) ≠ 0 := by
    rw [← φ.map_id]; exact fun h => hid0 ((AddEquiv.map_eq_zero_iff _).1 h)
  have : Nontrivial (EndAlg X) := ⟨1, 0, h10⟩
  -- the strictly positive map `T ↦ (T ⋆ 1) ⋆ 1`
  let F : (X ⟶ X) →ₗ[ℂ] (X ⟶ X) :=
    { toFun := fun T => conv T (𝟙 X), map_add' := fun _ _ => conv_add _ _ _
      map_smul' := fun _ _ => conv_smul _ _ _ }
  let L : (X ⟶ X) →ₗ[ℂ] EndAlg X :=
    { toFun := φ.equiv, map_add' := map_add φ.equiv, map_smul' := φ.map_smul }
  let L' : EndAlg X →ₗ[ℂ] (X ⟶ X) :=
    { toFun := φ.equiv.symm, map_add' := map_add φ.equiv.symm
      map_smul' := fun r x => φ.equiv.injective (by
        rw [AddEquiv.apply_symm_apply, RingHom.id_apply, φ.map_smul, AddEquiv.apply_symm_apply]) }
  let Ψ : EndAlg X →ₗ[ℝ] EndAlg X :=
    (L ∘ₗ F ∘ₗ F ∘ₗ L').restrictScalars ℝ
  have hΨ : ∀ T, Ψ (φ.equiv T) = φ.equiv (conv (conv T (𝟙 X)) (𝟙 X)) := fun T => by simp [Ψ, F, L, L']
  have hfd : FiniteDimensional ℝ (EndAlg X) := FiniteDimensional.complexToReal (EndAlg X)
  obtain ⟨m, c, t, hm, hc, hct, hΨt, huniq⟩ := perronFrobenius (V := EndAlg X) (e := 1) zero_le_one h10
    (fun x hx => ⟨‖x‖ + 1, by positivity, by
      have h1 := IsSelfAdjoint.le_algebraMap_norm_self (a := x) hx.isSelfAdjoint
      rw [Algebra.algebraMap_eq_smul_one] at h1
      exact h1.trans (smul_le_smul_of_nonneg_right (by linarith) zero_le_one)⟩)
    (fun x y hx hxy => CStarAlgebra.norm_le_norm_of_le_of_nonneg hxy hx) Ψ
    (fun x hx hx0 => by
      obtain ⟨T, rfl⟩ := φ.equiv.surjective x
      rw [hΨ]
      exact haploid_strictly_positive hX hε hx (fun h => hx0 (by rw [h, map_zero])))
  obtain ⟨T, rfl⟩ := φ.equiv.surjective t
  have ht0 : 0 ≤ φ.equiv T := (smul_nonneg hc.le zero_le_one).trans hct
  rw [hΨ] at hΨt
  have hTT0 : 0 ≤ φ.equiv (conv T T) := φ.conv_nonneg ht0 ht0
  have h2 : conv (conv T (𝟙 X)) (𝟙 X) = (m : ℂ) • T :=
    φ.equiv.injective (by rw [hΨt, φ.map_smul]; simp)
  have hTTe : conv (conv (conv T T) (𝟙 X)) (𝟙 X) = (m : ℂ) • conv T T := by
    rw [conv_assoc T T, conv_assoc T (conv T (𝟙 X)), h2, conv_smul_right]
  obtain ⟨g, hg, hgT⟩ := huniq _ hTT0 (by rw [hΨ, hTTe, φ.map_smul]; simp)
  have hgT' : conv T T = (g : ℂ) • T := φ.equiv.injective (by rw [hgT, φ.map_smul]; simp)
  -- the square root
  have hunit : IsUnit (φ.equiv T) := by
    refine CStarAlgebra.isUnit_of_le (c • (1 : EndAlg X)) hct ?_
    refine IsUnit.isStrictlyPositive ?_ (smul_nonneg hc.le zero_le_one)
    exact (isUnit_one.smul (Units.mk0 c hc.ne'))
  have key : ∀ T : X ⟶ X, 0 ≤ φ.equiv T → IsUnit (φ.equiv T) → ∃ e : X ≅ X,
      0 ≤ φ.equiv e.inv ∧ dag e.inv = e.inv ∧ dag e.hom = e.hom ∧ e.inv ≫ e.inv = T := by
    intro T h0 hu
    have hsq := CFC.sqrt_mul_sqrt_self (φ.equiv T) h0
    have hn := CFC.sqrt_nonneg (φ.equiv T)
    obtain ⟨u, hu'⟩ := (CFC.isUnit_sqrt_iff (φ.equiv T) h0).2 hu
    have h3 : φ.equiv.symm (u : EndAlg X) ≫ φ.equiv.symm (↑u⁻¹ : EndAlg X) = 𝟙 X :=
      φ.equiv.injective (by rw [φ.map_comp, φ.map_id]; simp)
    have h4 : φ.equiv.symm (↑u⁻¹ : EndAlg X) ≫ φ.equiv.symm (u : EndAlg X) = 𝟙 X :=
      φ.equiv.injective (by rw [φ.map_comp, φ.map_id]; simp)
    have h5 : dag (φ.equiv.symm (u : EndAlg X)) = φ.equiv.symm (u : EndAlg X) :=
      φ.equiv.injective (by rw [φ.map_dag, AddEquiv.apply_symm_apply, hu', hn.star_eq])
    refine ⟨⟨φ.equiv.symm (↑u⁻¹ : EndAlg X), φ.equiv.symm (u : EndAlg X), h4, h3⟩, ?_, h5, ?_, ?_⟩
    · change 0 ≤ φ.equiv (φ.equiv.symm (u : EndAlg X)); rwa [AddEquiv.apply_symm_apply, hu']
    · change dag (φ.equiv.symm (↑u⁻¹ : EndAlg X)) = φ.equiv.symm (↑u⁻¹ : EndAlg X)
      have h6 := congrArg dag h3
      rw [dag_comp, h5, dag_id] at h6
      calc _ = dag (φ.equiv.symm (↑u⁻¹ : EndAlg X)) ≫ φ.equiv.symm (u : EndAlg X) ≫ φ.equiv.symm (↑u⁻¹ : EndAlg X) := by
            rw [h3, Category.comp_id]
        _ = _ := by rw [← Category.assoc, h6, Category.id_comp]
    · exact φ.equiv.injective (by
        change φ.equiv (φ.equiv.symm (u : EndAlg X) ≫ φ.equiv.symm (u : EndAlg X)) = _
        rw [φ.map_comp, AddEquiv.apply_symm_apply, hu', hsq])
  -- the norm of the unit
  obtain ⟨e₀, -, -, he₀, he₀T⟩ := key T ht0 hunit
  obtain ⟨a, ha, haT⟩ : ∃ a : ℝ, 0 < a ∧ η ≫ e₀.hom ≫ e₀.hom ≫ dag (η : 𝟙_ C ⟶ X) =
      (a : ℂ) • 𝟙 (𝟙_ C) := by
    obtain ⟨k, hk⟩ := CStarCategory.exists_comp_dag (η ≫ e₀.hom)
    obtain ⟨r, rfl⟩ := hone k
    have h2 : (r • 𝟙 (𝟙_ C)) ≫ dag (r • 𝟙 (𝟙_ C)) = ((Complex.normSq r : ℝ) : ℂ) • 𝟙 (𝟙_ C) := by
      rw [dag_smul, dag_id, Linear.smul_comp, Linear.comp_smul, Category.comp_id, smul_smul,
        ← Complex.mul_conj]; rfl
    refine ⟨Complex.normSq r, ?_, ?_⟩
    · rw [Complex.normSq_pos]
      rintro rfl
      have h3 := hz _ (hk.trans (by simp))
      exact hX.unit_ne_zero (by rw [← cancel_mono e₀.hom, h3, Limits.zero_comp])
    · rw [← h2, ← hk, dag_comp, he₀, Category.assoc]
  -- the rescaled `T`
  have hau : IsUnit (φ.equiv ((a : ℂ) • T)) := by
    rw [φ.map_smul]; exact hunit.smul (Units.mk0 (a : ℂ) (by exact_mod_cast ha.ne'))
  obtain ⟨e, he0, hed, hed', heT⟩ := key ((a : ℂ) • T)
    (by rw [φ.map_smul]; simpa using smul_nonneg ha.le ht0) hau
  have hconv : conv ((a : ℂ) • T) ((a : ℂ) • T) = ((a * g : ℝ) : ℂ) • ((a : ℂ) • T) := by
    rw [conv_smul, conv_smul_right, hgT']; push_cast; module
  have hspec := special_of_conv hed e.inv_hom_id e.hom_inv_id heT hconv
  have hη : (η ≫ e.hom) ≫ dag ((η : 𝟙_ C ⟶ X) ≫ e.hom) = 𝟙 (𝟙_ C) := by
    have h2 : (a : ℂ) • (e.hom ≫ e.hom) = e₀.hom ≫ e₀.hom := by
      have h3 : T ≫ (e₀.hom ≫ e₀.hom) = 𝟙 X := by rw [← he₀T]; simp
      have h4 : (e.hom ≫ e.hom) ≫ ((a : ℂ) • T) = 𝟙 X := by rw [← heT]; simp
      calc _ = ((e.hom ≫ e.hom) ≫ ((a : ℂ) • T)) ≫ (e₀.hom ≫ e₀.hom) := by
            rw [Linear.comp_smul, Linear.smul_comp, Category.assoc _ T, h3, Category.comp_id]
        _ = _ := by rw [h4, Category.id_comp]
    have ha' : (a : ℂ) ≠ 0 := by exact_mod_cast ha.ne'
    have h5 : (a : ℂ) • ((η ≫ e.hom) ≫ dag ((η : 𝟙_ C ⟶ X) ≫ e.hom)) = (a : ℂ) • 𝟙 (𝟙_ C) := by
      rw [← haT, dag_comp, hed']
      calc _ = η ≫ ((a : ℂ) • (e.hom ≫ e.hom)) ≫ dag (η : 𝟙_ C ⟶ X) := by
            simp only [Linear.smul_comp, Linear.comp_smul, Category.assoc]
        _ = _ := by rw [h2]; simp only [Category.assoc]
    exact smul_right_injective _ ha' h5
  have hg0 : g ≠ 0 := by
    rintro rfl
    have h2 := hz (dag ((e.inv ⊗ₘ e.inv) ≫ μ ≫ e.hom))
      (by rw [dag_dag, hspec]; simp)
    have h3 : (e.inv ⊗ₘ e.inv) ≫ (μ : X ⊗ X ⟶ X) ≫ e.hom = 0 := by
      rw [← dag_dag ((e.inv ⊗ₘ e.inv) ≫ (μ : X ⊗ X ⟶ X) ≫ e.hom), h2, dag_zero]
    have h4 : (μ : X ⊗ X ⟶ X) = 0 := by
      calc (μ : X ⊗ X ⟶ X) = (e.hom ⊗ₘ e.hom) ≫ ((e.inv ⊗ₘ e.inv) ≫ μ ≫ e.hom) ≫ e.inv := by
            simp [tensorHom_comp_tensorHom_assoc]
        _ = 0 := by rw [h3]; simp
    exact hid0 (by
      rw [← cancel_epi (λ_ X).hom, Category.comp_id, ← MonObj.one_mul X, h4]; simp)
  have hγ : 0 < a * g := mul_pos ha (lt_of_le_of_ne hg hg0.symm)
  refine ⟨e, a * g, hγ, he0, ?_⟩
  have hmon : @IsMonHom C _ _ X X _ (MonObj.ofIso e) e.hom := CategoryTheory.isMonHom_ofIso e
  have hX' := @IsHaploid.ofIso ℂ C _ _ _ _ _ X _ X (MonObj.ofIso e) e hmon hX
  have hε' := @IsFrobeniusForm.ofIso C _ _ X _ X (MonObj.ofIso e) e hmon ε hε
  exact @IsQSystem.mk ℂ C _ _ _ _ _ _ _ X (MonObj.ofIso e) _ hη hspec
    (@haploid_frobenius_of_special C _ _ _ _ _ _ _ _ X (MonObj.ofIso e) _ hX' _ hε' _ hγ hspec)

end QOU.OperatorAlgebra
