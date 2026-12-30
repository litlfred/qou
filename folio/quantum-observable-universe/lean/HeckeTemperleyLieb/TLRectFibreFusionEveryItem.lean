import HeckeTemperleyLieb.TLRectFibreFusion

/-!
# The fusion rule with semisimplicity: every item

Serves `thm:fusion-rule-semisimple`. `fusion_of_monoidal_fibre` gives the isomorphism; here the
isomorphism is named by its value on the cup-cap, and the idempotents, the retraction onto the unit
object and the quadratic equation are read off it.
-/

namespace QOU.HeckeTemperleyLieb.TLRectFibre

open CategoryTheory MonoidalCategory
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebSpanning
open QOU.AlgebraicSubstrate Coproduct
open QOU.MassTheory.BridgeAFusionSemisimple

universe u

variable {K : Type u} [CommRing K] {q δ : K} (hq : IsUnit q) (hδ : δ = -(q + Ring.inverse q))
variable {C : Type*} [Category C] [Preadditive C] [Linear K C] [MonoidalCategory C]
variable {X : C} (ev : X ⊗ X ⟶ 𝟙_ C) (coev : 𝟙_ C ⟶ X ⊗ X)

include hq hδ in
/-- **Every item.** With `e = ev ≫ coev` and `c = δ⁻¹` there is an isomorphism of `K`-algebras
`φ : End(X ⊗ X) ≅ K × K` with `φ e = (δ, 0)`. The elements `c e` and `1 − c e` are orthogonal
idempotents with sum `1`, sent to `(1, 0)` and `(0, 1)`; `c e` factors through the unit object, of which
it is a retraction. Every endomorphism, a braiding included, is `a + b e` for exactly one pair
`(a, b)`; its values on the two summands are `a + b δ` and `a`, and it satisfies the quadratic equation
with these roots. -/
theorem fusion_every_item {p : Kˣ} (hp : (p : K) = Ring.inverse q)
    (hloop : coev ≫ ev = δ • 𝟙 (𝟙_ C)) (c : K) (hc : c * δ = 1)
    (hunit : ∀ r : K, r • 𝟙 (𝟙_ C) = 0 → r = 0)
    (F : End (X ⊗ X) →ₐ[K] Module.End K ((Fin 2 → Fin 2) → K)) (hF : Function.Injective F)
    (hcomod : ∀ f, IsComod (QOU.AlgebraicSubstrate.OqSU2 K p) (oqMatrix p) (F f))
    (g : K →ₗ[K] ((Fin 2 → Fin 2) → K)) (h : ((Fin 2 → Fin 2) → K) →ₗ[K] K)
    (hfac : F (cupCap ev coev) = g ∘ₗ h) :
    let e : End (X ⊗ X) := cupCap ev coev
    ∃ φ : End (X ⊗ X) ≃ₐ[K] K × K, φ e = (δ, 0) ∧
      (φ (c • e) = (1, 0) ∧ φ (1 - c • e) = (0, 1)) ∧
      ((c • e) * (c • e) = c • e ∧ (1 - c • e) * (1 - c • e) = 1 - c • e ∧
        (c • e) * (1 - c • e) = 0 ∧ (1 - c • e) * (c • e) = 0) ∧
      ((c • coev) ≫ ev = 𝟙 (𝟙_ C) ∧ ev ≫ (c • coev) = c • (ev ≫ coev)) ∧
      ∀ f : End (X ⊗ X), (∃! ab : K × K, f = ab.1 • 1 + ab.2 • e) ∧
        ∀ a b : K, f = a • 1 + b • e → φ f = (a + b * δ, a) ∧
          (f - algebraMap K _ (a + b * δ)) * (f - algebraMap K _ a) = 0 := by
  intro e
  have hbij := cupCapAlg_bijective_of_fibre hq hδ ev coev hp hloop c hc F hF hcomod
    (cupCap_not_scalar ev coev hloop c hc hunit F g h hfac)
  let φ := fusionSplit ev coev hloop hbij c hc
  have h0 : φ e = (δ, 0) := fusionSplit_cupCap ev coev hloop hbij c hc
  have h1 : φ (c • e) = (1, 0) := by
    rw [map_smul, h0]; exact Prod.ext hc (mul_zero c)
  have h2 : φ (1 - c • e) = (0, 1) := by
    rw [map_sub, map_one, h1]; exact Prod.ext (sub_self 1) (sub_zero 1)
  have hsp : ∀ a b : K, φ (a • 1 + b • e) = (a + b * δ, a) := fun a b =>
    fusionSplit_span ev coev hloop hbij c hc a b
  refine ⟨φ, h0, ⟨h1, h2⟩, ⟨?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩, fun f => ⟨?_, ?_⟩⟩
  · apply φ.injective; rw [map_mul, h1]; exact Prod.ext (mul_one 1) (mul_zero 0)
  · apply φ.injective; rw [map_mul, h2]; exact Prod.ext (mul_zero 0) (mul_one 1)
  · apply φ.injective; rw [map_mul, h1, h2, map_zero]; exact Prod.ext (mul_zero 1) (zero_mul 1)
  · apply φ.injective; rw [map_mul, h1, h2, map_zero]; exact Prod.ext (zero_mul 1) (mul_zero 1)
  · rw [Linear.smul_comp, hloop, smul_smul, hc, one_smul]
  · rw [Linear.comp_smul]
  · refine ⟨((φ f).2, ((φ f).1 - (φ f).2) * c), ?_, ?_⟩
    · apply φ.injective
      rw [hsp]
      refine Prod.ext ?_ rfl
      show (φ f).1 = (φ f).2 + ((φ f).1 - (φ f).2) * c * δ
      linear_combination (-((φ f).1 - (φ f).2)) * hc
    · rintro ⟨a, b⟩ hab
      have hab' : f = a • 1 + b • e := hab
      rw [hab', hsp]
      refine Prod.ext rfl ?_
      show b = (a + b * δ - a) * c
      linear_combination (-b) * hc
  · rintro a b rfl
    exact ⟨hsp a b, span_quad ev coev hloop hbij c hc a b⟩

end QOU.HeckeTemperleyLieb.TLRectFibre
