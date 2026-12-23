import QOU.OperatorAlgebra.QSystemConjugate
import QOU.Transcendental.OperatorAlgebra.CStarCategory

/-!
# Every haploid Q-system is standard

In a C*-tensor category the **intrinsic dimension** of an object `X` is the least value of
`‖r‖ ‖r̄‖` over all solutions `(r, r̄)` of the conjugate equations for `X`, with any conjugate
(R. Longo and J. E. Roberts, 1997). A Q-system `(X, μ, η)` is **standard** when its own solution
`r = r̄ = η μ*` attains it, that is `‖η μ*‖² = d(X)` (S. Carpi, T. Gaudio, L. Giorgetti and
R. Hillier, arXiv:2211.12790, Definition 2.17).

The intrinsic dimension is stated as a least element (`IsLeast (conjNorms X) d`), which says both
that the minimum is attained and what it is; `IsLeast.csInf_eq` turns it into `sInf`.

`IsQSystem.isStandard`: a haploid Q-system with `μ μ* = γ` and isometric unit is standard, and
`d(X) = ‖η μ*‖² = |γ|` (*ibid.*, Remark 2.18, citing Longo–Roberts Section 6). No rigidity, direct
sums or subobjects of the category are assumed: the minimum is taken over the solutions that exist.

Why it holds. Let `(r, r̄)` be any solution, with conjugate `Y`, and write `i = η μ*`. Duals are
unique, so `r = i (J ⊗ 1)` and `r̄* = (1 ⊗ J⁻¹) i*` for an isomorphism `J : X → Y`. Put
`v = i (J⁻¹* ⊗ 1)`. Then `r v* = i i* = γ`, and `v v* = i (J⁻¹* J⁻¹ ⊗ 1) i*`, which by the equality of
the left and right traces of a haploid Q-system is `i (1 ⊗ J⁻¹* J⁻¹) i* = r̄ r̄*`. So `‖v‖ = ‖r̄‖`,
and `|γ| = ‖r v*‖ ≤ ‖r‖ ‖v‖ = ‖r‖ ‖r̄‖`.

Archimedean step: T3 `IsQSystem.isStandard`.

## Base ring (§7c)

`ℂ`: a C*-category is over the complex numbers.
-/

open CategoryTheory MonoidalCategory MonObj

namespace QOU.OperatorAlgebra

open DaggerMonoidal

universe v u

variable {C : Type u} [Category.{v} C] [Preadditive C] [Linear ℂ C] [MonoidalCategory C]
  [DaggerMonoidal ℂ C] [MonoidalPreadditive C] [MonoidalLinear ℂ C] [CStarCategory C]

/-- The values `‖r‖ ‖r̄‖` over the solutions `(r, r̄)` of the conjugate equations for `X`. -/
def conjNorms (X : C) : Set ℝ :=
  {t | ∃ (Y : C) (r : 𝟙_ C ⟶ Y ⊗ X) (rb : 𝟙_ C ⟶ X ⊗ Y), IsConjSol r rb ∧
    t = CStarCategory.norm r * CStarCategory.norm rb}

/-- A Q-system is standard when its solution `r = r̄ = η μ*` attains the intrinsic dimension. -/
def IsStandardQSystem (X : C) [MonObj X] (γ : ℂ) : Prop :=
  IsQSystem X γ ∧ IsLeast (conjNorms X)
    (CStarCategory.norm (η ≫ dag (μ : X ⊗ X ⟶ X)) * CStarCategory.norm (η ≫ dag (μ : X ⊗ X ⟶ X)))

/-- **Every haploid Q-system is standard**, and its dimension is `‖η μ*‖² = |γ|`. -/
theorem IsQSystem.isStandard {X : C} [MonObj X] {γ : ℂ} (h : IsQSystem X γ)
    (hX : IsHaploid ℂ X) :
    IsStandardQSystem X γ ∧
      CStarCategory.norm (η ≫ dag (μ : X ⊗ X ⟶ X)) *
        CStarCategory.norm (η ≫ dag (μ : X ⊗ X ⟶ X)) = ‖γ‖ := by
  have hsol := h.isConjSol
  have htr0 := h.trace_left_eq_right
  have hii : (η ≫ dag (μ : X ⊗ X ⟶ X)) ≫ dag (η ≫ dag (μ : X ⊗ X ⟶ X)) = γ • 𝟙 (𝟙_ C) := by
    rw [dag_comp, dag_dag, Category.assoc, ← Category.assoc (dag μ), h.special,
      Linear.smul_comp, Linear.comp_smul, Category.id_comp, h.unit]
  unfold IsStandardQSystem
  generalize η ≫ dag (μ : X ⊗ X ⟶ X) = i at hsol htr0 hii ⊢
  -- the norm is nonnegative and invariant under the adjoint
  have nn : ∀ {Y Z : C} (f : Y ⟶ Z), 0 ≤ CStarCategory.norm f := by
    intro Y Z f
    have h0 : CStarCategory.norm (0 : Y ⟶ Z) = 0 := by
      have := CStarCategory.norm_smul (0 : ℂ) f
      rw [zero_smul, norm_zero, zero_mul] at this; exact this
    have h1 := CStarCategory.norm_add_le f ((-1 : ℂ) • f)
    rw [CStarCategory.norm_smul, norm_neg, norm_one, _root_.one_mul, neg_one_smul,
      add_neg_cancel] at h1
    have : (0 : ℝ) ≤ CStarCategory.norm f + CStarCategory.norm f := h0 ▸ h1
    linarith
  have nsq : ∀ {Y Z Z' : C} (f : Y ⟶ Z) (g : Y ⟶ Z'), f ≫ dag f = g ≫ dag g → CStarCategory.norm f = CStarCategory.norm g := by
    intro Y Z Z' f g hfg
    have e : CStarCategory.norm f * CStarCategory.norm f = CStarCategory.norm g * CStarCategory.norm g := by
      rw [← CStarCategory.norm_comp_dag, ← CStarCategory.norm_comp_dag, hfg]
    nlinarith [nn f, nn g]
  have ndag : ∀ {Y Z : C} (f : Y ⟶ Z), CStarCategory.norm (dag f) = CStarCategory.norm f := by
    intro Y Z f
    have e1 : CStarCategory.norm f * CStarCategory.norm f ≤ CStarCategory.norm f * CStarCategory.norm (dag f) := by
      rw [← CStarCategory.norm_comp_dag]; exact CStarCategory.norm_comp_le _ _
    have e2 : CStarCategory.norm (dag f) * CStarCategory.norm (dag f) ≤ CStarCategory.norm (dag f) * CStarCategory.norm f := by
      have := CStarCategory.norm_comp_le (dag f) (dag (dag f))
      rw [CStarCategory.norm_comp_dag, dag_dag] at this; exact this
    nlinarith [nn f, nn (dag f)]
  -- the unit object is not zero, and `‖1‖ = 1`
  have h1ne : 𝟙 (𝟙_ C) ≠ 0 := fun h0 =>
    hX.unit_ne_zero (by rw [← Category.id_comp (η : 𝟙_ C ⟶ X), h0, Limits.zero_comp])
  have hn1 : CStarCategory.norm (𝟙 (𝟙_ C)) = 1 := by
    have e : CStarCategory.norm (𝟙 (𝟙_ C)) * CStarCategory.norm (𝟙 (𝟙_ C)) = CStarCategory.norm (𝟙 (𝟙_ C)) := by
      rw [← CStarCategory.norm_comp_dag, dag_id, Category.id_comp]
    have hne : CStarCategory.norm (𝟙 (𝟙_ C)) ≠ 0 := fun h0 => h1ne (CStarCategory.eq_zero_of_norm _ h0)
    exact mul_left_cancel₀ hne (e.trans (_root_.mul_one _).symm)
  have hnγ : ∀ c : ℂ, CStarCategory.norm (c • 𝟙 (𝟙_ C)) = ‖c‖ := fun c => by
    rw [CStarCategory.norm_smul, hn1, _root_.mul_one]
  have hni : CStarCategory.norm i * CStarCategory.norm i = ‖γ‖ := by rw [← CStarCategory.norm_comp_dag, hii, hnγ]
  -- `γ ≠ 0`, since otherwise `i = 0` and the conjugate equation fails
  have hγ0 : γ ≠ 0 := by
    intro hγ
    have hi0 : i = 0 := CStarCategory.eq_zero_of_norm _ (by
      have : CStarCategory.norm i * CStarCategory.norm i = 0 := by rw [hni, hγ, norm_zero]
      exact mul_self_eq_zero.1 this)
    have e := hsol.1
    rw [hi0, MonoidalPreadditive.whiskerLeft_zero, Limits.zero_comp] at e
    have e2 : 𝟙 X = 0 := by
      have := congrArg (fun f => (ρ_ X).inv ≫ f ≫ (λ_ X).hom) e
      simpa using this.symm
    exact hX.unit_ne_zero (by rw [← Category.comp_id (η : 𝟙_ C ⟶ X), e2, Limits.comp_zero])
  have htr := htr0 (Ne.isUnit hγ0) hX
  refine ⟨⟨h, ?_, ?_⟩, hni⟩
  · exact ⟨X, i, i, hsol, rfl⟩
  · rintro t ⟨Y, r, rb, hs, rfl⟩
    rw [hni]
    obtain ⟨J, hJ1, hJ2⟩ := hsol.exists_iso hs
    set w : 𝟙_ C ⟶ Y ⊗ X := i ≫ dag J.inv ▷ X
    have hdw : dag w = J.inv ▷ X ≫ dag i := by
      simp only [w, dag_comp, dag_whiskerRight, dag_dag]
    have k1 : r ≫ dag w = γ • 𝟙 (𝟙_ C) := by
      rw [← hJ1, hdw, Category.assoc, ← Category.assoc (J.hom ▷ X), ← comp_whiskerRight,
        Iso.hom_inv_id, id_whiskerRight, Category.id_comp, hii]
    have hrb : rb = i ≫ X ◁ dag J.inv := by
      rw [← dag_dag rb, ← hJ2, dag_comp, dag_dag, dag_whiskerLeft]
    have k2 : w ≫ dag w = rb ≫ dag rb := by
      rw [hdw, ← hJ2, hrb]
      simp only [w, Category.assoc]
      rw [← comp_whiskerRight_assoc, ← MonoidalCategory.whiskerLeft_comp_assoc]
      exact htr _
    have hw : CStarCategory.norm w = CStarCategory.norm rb := nsq w rb k2
    calc ‖γ‖ = CStarCategory.norm (r ≫ dag w) := by rw [k1, hnγ]
      _ ≤ CStarCategory.norm r * CStarCategory.norm (dag w) := CStarCategory.norm_comp_le _ _
      _ = CStarCategory.norm r * CStarCategory.norm rb := by rw [ndag, hw]

end QOU.OperatorAlgebra
