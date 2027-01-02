/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.BringsSurface.BringForms.ExistsResidue
import QOU.Transcendental.BringsSurface.BringForms.PullbackForm
import QOU.Transcendental.BringsSurface.SurfaceFunctionField.BringFixedPoints
import QOU.Transcendental.MathlibExt.CompactSurface.Genus
import QOU.Transcendental.MathlibExt.CompactSurface.ProjectiveModels.IsCurveBringIff

set_option autoImplicit false

/-!
# The holomorphic differentials of Bring's curve as a representation of `S₅`

Let `X` be a Riemann surface of Bring's curve `Σ zᵢ = Σ zᵢ² = Σ zᵢ³ = 0` in `ℙ⁴`. Its holomorphic differentials are the linear forms
`Σ aᵢ zᵢ` in the coordinates, modulo the multiples of `Σ zᵢ`: the form of `a` is `(Σ aᵢ zᵢ) r`, where `r` is the residue of the
coordinates. A permutation `π` of the coordinates sends the form of `a` to the form of `a ∘ π`, times the sign of `π`. So the
representation of `S₅` is the standard representation of dimension 4, tensored with the sign.

**Why.** The residue is alternating in the coordinates, and this gives the sign. The map from the linear forms is injective modulo
`Σ zᵢ`, because the points of the curve span the hyperplane `Σ zᵢ = 0`. The genus is 4, so the map is onto.

Archimedean step: T3 `bring_forms_representation`
-/

open Filter Topology MathlibExt.BringResidueForm MvPolynomial Equiv

open scoped Manifold

open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected CompactSurface

namespace RiemannSurfaceField

theorem bring_forms_representation (X : CompactRiemannSurface) (hX : IsCurve X bringEqs) :
    ∃ (F : X.X → X.X → Fin 5 → ℂ) (Φ : Perm (Fin 5) ≃* biholo X.X) (L : (Fin 5 → ℂ) →ₗ[ℂ] holomorphicForms X), IsEmbedding F ∧
      (∀ v : Fin 5 → ℂ, v ≠ 0 → ((∀ P ∈ bringEqs, eval v P = 0) ↔ ∃ x, ∃ c : ℂ, c ≠ 0 ∧ v = c • F x x)) ∧
      (∀ π p, ∃ c : ℂ, c ≠ 0 ∧ ∀ i, F (Φ π • p) (Φ π • p) (π i) = c * F p p i) ∧
      Module.finrank ℂ (holomorphicForms X) = 4 ∧ Function.Surjective L ∧ (∀ a, L a = 0 ↔ ∀ i j, a i = a j) ∧
      (∀ a x, (L a).1 x = 0 ↔ ∑ i, a i * F x x i = 0) ∧
      (∀ π a, pullback (Φ π : Perm X.X) (L a).1 = ((Perm.sign π : ℤ) : ℂ) • (L (a ∘ π)).1) ∧
      ∃ r : X.X → ℂ, (∀ x, r x ≠ 0) ∧ (∀ p, IsResidue (F p p) (tangent F p) (r p)) ∧ ∀ a, (L a).1 = form F r a := by
  obtain ⟨F, Φ, -, hF, hI, hΦ, -⟩ := bring_fixed_points X hX
  have hF0 : ∀ p, F p p ≠ 0 := fun p e => by
    obtain ⟨-, j, hj, -⟩ := hF.immersion p
    exact hj (congrFun e j)
  have hB : ∀ x, ∀ P ∈ bringEqs, eval (F x x) P = 0 := fun x =>
    (hI _ (hF0 x)).2 ⟨x, 1, one_ne_zero, (one_smul _ _).symm⟩
  have hs : ∀ v : Fin 5 → ℂ, (∀ P ∈ bringEqs, eval v P = 0) ↔ ∑ i, v i = 0 ∧ ∑ i, v i ^ 2 = 0 ∧ ∑ i, v i ^ 3 = 0 := fun v => by
    simp only [bringEqs, Set.mem_insert_iff, Set.mem_singleton_iff, forall_eq_or_imp, forall_eq, map_sum, map_pow, eval_X]
  have hvan : ∀ p, ∃ π : Perm (Fin 5), van (F p p ∘ π) ≠ 0 := fun p =>
    exists_van_ne_zero (hF0 p) ((hs _).1 (hB p)).1 ((hs _).1 (hB p)).2.1
  choose r hr0 hr using exists_residue hF hB
  let L : (Fin 5 → ℂ) →ₗ[ℂ] holomorphicForms X :=
    { toFun := fun a => ⟨form F r a, form_mem hF hr hvan a⟩
      map_add' := fun a b => Subtype.ext (funext fun x => ContinuousLinearMap.ext_ring (R₁ := ℂ) (M₁ := ℂ) (by
        show ((∑ i, (a i + b i) * F x x i) * r x) * 1 = ((∑ i, a i * F x x i) * r x) * 1 + ((∑ i, b i * F x x i) * r x) * 1
        simp only [add_mul, Finset.sum_add_distrib]))
      map_smul' := fun c a => Subtype.ext (funext fun x => ContinuousLinearMap.ext_ring (R₁ := ℂ) (M₁ := ℂ) (by
        show ((∑ i, (c * a i) * F x x i) * r x) * 1 = c * (((∑ i, a i * F x x i) * r x) * 1)
        simp only [mul_assoc, ← Finset.mul_sum])) }
  have hz : ∀ a x, (L a).1 x = 0 ↔ ∑ i, a i * F x x i = 0 := fun a x => by
    constructor
    · intro h
      have h1 : ((∑ i, a i * F x x i) * r x) * 1 = 0 := congrArg (fun T : ℂ →L[ℂ] ℂ => T 1) h
      rw [mul_one] at h1
      exact (mul_eq_zero.1 h1).resolve_right (hr0 x)
    · intro h
      refine ContinuousLinearMap.ext_ring (R₁ := ℂ) (M₁ := ℂ) ?_
      show ((∑ i, a i * F x x i) * r x) * 1 = 0
      rw [h, zero_mul, zero_mul]
  have hker : ∀ a, L a = 0 ↔ ∀ i j, a i = a j := fun a => by
    constructor
    · intro h
      obtain ⟨ζ, hζ⟩ : ∃ ζ : ℂ, IsPrimitiveRoot ζ 5 := ⟨_, Complex.isPrimitiveRoot_exp 5 (by norm_num)⟩
      refine eq_of_sum_mul_eq_zero hζ fun v hv h1 h2 h3 => ?_
      obtain ⟨x, c, -, rfl⟩ := (hI v hv).1 ((hs v).2 ⟨h1, h2, h3⟩)
      have h4 := (hz a x).1 (by rw [h]; rfl)
      simp only [Pi.smul_apply, smul_eq_mul, mul_left_comm _ c, ← Finset.mul_sum]
      rw [h4, mul_zero]
    · intro h
      refine Subtype.ext (funext fun x => (hz a x).2 ?_)
      rw [Finset.sum_congr rfl fun i _ => by rw [h i 0], ← Finset.mul_sum, ((hs _).1 (hB x)).1, mul_zero]
  have hdim : Module.finrank ℂ (holomorphicForms X) = 4 := by
    obtain ⟨_, _, _, _, _, _, _⟩ := exists_functionField X.X
    obtain ⟨z, hzB⟩ := isCurve_bring_iff.1 hX
    exact (genus_eq (X := X)).trans (hzB.genus_eq two_ne_zero (by norm_num)).1
  -- a linear map from `ℂ⁵` with the constants as its kernel has an image of dimension 4
  have gen : ∀ {V : Type} [AddCommMonoid V] [Module ℂ V] (T : (Fin 5 → ℂ) →ₗ[ℂ] V), (∀ a, T a = 0 ↔ ∀ i j, a i = a j) →
      Module.finrank ℂ V = 4 → Function.Surjective T := by
    intro V _ _ T hT hV
    letI : AddCommGroup V := Module.addCommMonoidToAddCommGroup ℂ
    haveI : FiniteDimensional ℂ V := Module.finite_of_finrank_pos (by rw [hV]; norm_num)
    have h1 := LinearMap.finrank_range_add_finrank_ker T
    have h2 : LinearMap.ker T = Submodule.span ℂ {fun _ => 1} := by
      ext a
      rw [LinearMap.mem_ker, hT, Submodule.mem_span_singleton]
      exact ⟨fun h => ⟨a 0, funext fun i => by simp [h i 0]⟩, by rintro ⟨c, rfl⟩ i j; rfl⟩
    rw [h2, finrank_span_singleton (fun e => one_ne_zero (congrFun e 0)), Module.finrank_fin_fun] at h1
    exact LinearMap.range_eq_top.1 (Submodule.eq_top_of_finrank_eq (by rw [hV]; omega))
  exact ⟨F, Φ, L, hF, hI, hΦ, hdim, gen L hker hdim, hker, hz, fun π a => pullback_form hF hr hvan (Φ π).2.1 (hΦ π) a,
    r, hr0, hr, fun _ => rfl⟩

end RiemannSurfaceField
