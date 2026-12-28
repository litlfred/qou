import QOU.VariationalBicomplex.HelmholtzDegreeTwo
import QOU.VariationalBicomplex.UniversalCalculusContraction

/-!
# Observability and duality as degree-one variational exactness

One theorem for the claims of the remark: the contraction of the universal calculus, the degree-one obstruction in a monoidal category
and for a Lie algebra, and the example that shows that degree two does not follow.
-/

namespace QOU.VariationalBicomplex

open CategoryTheory MonoidalCategory HelmholtzCounterexample

universe v u

/-- **Every item of the page.**

1. In every preadditive monoidal category, when the unit of `A` splits off with complement `Ā`, the universal differential calculus
   `Ωⁿ = A ⊗ Āⁿ` has `d d = 0` and a map `k` of degree `-1`, with `k d + d k = 1` in positive degrees and `1 - η ε` in degree `0`.
   `X` stands for `Āⁿ`. No braiding is used.
2. In every monoidal category, an isomorphism of `Ad` with its dual makes `Hom(Ad, 𝟙)` and `Hom(𝟙, Ad)` bijective, and when the second
   is zero so is the first.
3. For a Lie algebra over a commutative ring with a perfect invariant pairing, the first cohomology with trivial coefficients vanishes
   if and only if the centre is trivial.
4. The Lie algebra `𝔰𝔩₂(A)`, where `A` has the basis `1, x, y, xy` with `x² = y² = 0`, has finite dimension, an invariant non-degenerate
   form and trivial centre, and a bilinear alternating 2-cocycle that is not a coboundary. So degree two does not follow. -/
theorem observability_duality_every_item :
    (∀ {C : Type u} [Category.{v} C] [Preadditive C] [MonoidalCategory C] [MonoidalPreadditive C] {A Abar : C}
        (S : SplitUnit A Abar) (X : C), barD S X ≫ barD S (Abar ⊗ X) = 0 ∧
      barK S X ≫ barD S X + barD S (Abar ⊗ X) ≫ barK S (Abar ⊗ X) = 𝟙 (A ⊗ (Abar ⊗ X)) ∧
      barD S X ≫ barK S X + (S.ε ≫ S.η) ▷ X = 𝟙 (A ⊗ X)) ∧
    (∀ {C : Type u} [Category.{v} C] [MonoidalCategory C] (Ad Adv : C) [ExactPairing Ad Adv], (Ad ≅ Adv) →
      Nonempty ((Ad ⟶ 𝟙_ C) ≃ (𝟙_ C ⟶ Ad)) ∧
      ∀ [Limits.HasZeroMorphisms C], (∀ f : 𝟙_ C ⟶ Ad, f = 0) → ∀ g : Ad ⟶ 𝟙_ C, g = 0) ∧
    (∀ {R L : Type u} [CommRing R] [LieRing L] [LieAlgebra R L] (B : L → L → R), IsBilinear B → ∀ Binv : (L → R) → L,
      (∀ x, Binv (B x) = x) → (∀ f, IsLinearFunctional f → B (Binv f) = f) → IsAdInvariant B →
        ((∀ f : L → R, IsLinearFunctional f → IsCE1Cocycle f → f = 0) ↔ AdObservable L)) ∧
    ((ex * ex = 0 ∧ ey * ey = 0 ∧ ex * ey = exy ∧ (∀ a : A, a = c0 a • e1 + cx a • ex + cy a • ey + cxy a • exy) ∧
        ∀ X Y : L, hc ⁅X, Y⁆ = ec X * fc Y - ec Y * fc X ∧ ec ⁅X, Y⁆ = 2 * (hc X * ec Y - hc Y * ec X) ∧
          fc ⁅X, Y⁆ = 2 * (fc X * hc Y - fc Y * hc X)) ∧
      FiniteDimensional ℚ L ∧ (IsBilinear bForm ∧ Function.Injective bForm ∧ IsAdInvariant bForm) ∧ AdObservable L ∧
      IsBilinear omega ∧ IsCE2Cocycle omega ∧ ¬ IsCE2Coboundary omega) := by
  refine ⟨fun S X => ⟨bar_d_comp_d S X, bar_homotopy S X, bar_d_comp_k_add S X⟩,
    fun Ad Adv _ e => ⟨⟨homUnitEquivOfSelfDual Ad Adv e⟩, fun h => hom_unit_eq_zero_of_observable Ad Adv e h⟩,
    fun B hB Binv h1 h2 h3 => lie_h1_eq_zero_iff_center_trivial B hB Binv h1 h2 h3,
    ⟨?_, ?_, ?_, fun a => ?_, fun X Y => ⟨rfl, rfl, rfl⟩⟩, inferInstance, ⟨bForm_bilinear, bForm_injective, bForm_invariant⟩,
    sl2A_observable, omega_bilinear, ⟨omega_self, omega_cocycle⟩, fun ⟨μ, _, h⟩ => omega_not_coboundary ⟨μ, h⟩⟩
  · exact ext_coord (by simp) (by simp) (by simp) (by simp)
  · exact ext_coord (by simp) (by simp) (by simp) (by simp)
  · rw [← sub_eq_zero]; exact ext_coord (by simp) (by simp) (by simp) (by simp)
  · rw [← sub_eq_zero]; exact ext_coord (by simp) (by simp) (by simp) (by simp)

end QOU.VariationalBicomplex
