import QOU.MassTheory.BridgeAFusionSemisimple

/-!
# Bridge A's P1: the two-strand algebra is free on the identity and the cup-cap

Audit: `docs/audits/2026-12-08-bridge-a-p1-from-aether.md` (bean `qou-xp08`).

`BridgeAFusionSemisimple.fusionSplit` derives `End(X ⊗ X) ≃ₐ K × K` from one hypothesis about
the category: the algebra map `cupCapAlg : TL₂(δ) → End(X ⊗ X)`, `e ↦ ev ≫ coev`, is bijective
(`End(X ⊗ X)` is free on `{1, ev ≫ coev}`). This file derives that bijectivity from a
**faithful comparison with a model of `TL₂(δ)`**: an injective algebra map `F` of `End(X ⊗ X)` into
an algebra `B` whose image lies in the image of an injective algebra map `R : TL₂(δ) → B`.

The intended instance (`HeckeTemperleyLieb.TLRectFibreFusion`) is the transcription fibre functor
on two strands, `B = End_K(K² ⊗ K²)`, with `R` the Temperley–Lieb representation. There the image
condition is quantum Schur–Weyl duality: every `O(SU_p(2))`-comodule map of `K² ⊗ K²` is a
Temperley–Lieb element (`TLRectFibreFull.rhoM_full`).

## Main statement

* `cupCapAlg_bijective_of_model`: over a commutative ring, with `δ` a unit, if `F` and `R` are
  injective, `F(End(X ⊗ X)) ⊆ R(TL₂(δ))`, and no nonzero idempotent multiple of the cup-cap is a
  scalar (over a domain: the cup-cap is not a scalar), then `cupCapAlg` is bijective.

The cup-cap need not go to the model's generator `e`. `F(ev ≫ coev) = R(s)` with `s² = δ s`
forces the coefficient `β` of `e` in `s` to satisfy `β² = 1` (over a domain: `s = e`, or
`s = δ − e`, the other idempotent direction). So `s` and `e` span the same plane with `1`, which is all the argument uses (`sq_coord_cases`).

Ring-first: `K` any commutative ring, `δ⁻¹` carried as `c` with `c * δ = 1`. No field, no
division. No measured value enters. No `sorry`, no axiom.
-/

set_option autoImplicit false

namespace QOU.MassTheory.BridgeAFusionFreeness

open CategoryTheory MonoidalCategory
open QOU.MathlibExt.TemperleyLieb
open QOU.MathlibExt.TemperleyLiebSpanning
open QOU.MassTheory.BridgeAFusionSemisimple

/-! ## Coordinates in `TL₂(δ)` -/

section Coord

variable {K : Type*} [CommRing K] {δ : K}

/-- `e² = δ e` in the smul form. -/
theorem tl2e_sq : tl2e (R := K) δ * tl2e δ = δ • tl2e δ := by
  rw [e_sq, ← Algebra.smul_def]

/-- **Coordinates are unique** when `δ` is a non-zero-divisor. -/
theorem tl2_coord_inj (hδ : ∀ x : K, x * δ = 0 → x = 0) {a b a' b' : K}
    (h : a • (1 : TL2 (R := K) δ) + b • tl2e δ = a' • 1 + b' • tl2e δ) : a = a' ∧ b = b' := by
  have h0 : algebraMap K (TL2 (R := K) δ) (a - a') + algebraMap K _ (b - b') * tl2e δ = 0 := by
    rw [← Algebra.smul_def, Algebra.algebraMap_eq_smul_one, sub_smul, sub_smul]
    have h' := sub_eq_zero.mpr h
    rw [← h']
    abel
  obtain ⟨h1, h2⟩ := tl2_linearIndependent hδ _ _ h0
  exact ⟨sub_eq_zero.mp h1, sub_eq_zero.mp h2⟩

/-- The square of `α + β e`. -/
theorem tl2_coord_sq (α β : K) :
    (α • (1 : TL2 (R := K) δ) + β • tl2e δ) * (α • 1 + β • tl2e δ) =
      (α * α) • 1 + (2 * α * β + β * β * δ) • tl2e δ := by
  simp only [add_mul, mul_add, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, tl2e_sq,
    smul_smul]
  module

/-- **The directions with `s² = δ s`.** Let `c δ = 1` and let `s = α + β e` satisfy `s² = δ s`.
Then `1 − β²` is idempotent and annihilates `β`. So if no nonzero idempotent annihilates `β`,
then `β² = 1` (over a domain: `s = e` or `s = δ − e`). -/
theorem sq_coord_cases {c α β : K} (hc : c * δ = 1)
    (h1 : α * α = δ * α) (h2 : 2 * α * β + β * β * δ = δ * β) :
    (1 - β * β) * (1 - β * β) = 1 - β * β ∧ (1 - β * β) * β = 0 := by
  have hc1 : (c * α) * (c * α) = c * α := by linear_combination c * c * h1 + c * α * hc
  have hc2 : β * β = (1 - 2 * (c * α)) * β := by
    linear_combination c * h2 + (β - β * β) * hc
  have hu : (1 - 2 * (c * α)) * (1 - 2 * (c * α)) = 1 := by linear_combination 4 * hc1
  have h0 : (1 - β * β) * β = 0 := by
    linear_combination (-(β + (1 - 2 * (c * α)))) * hc2 - β * hu
  exact ⟨by linear_combination (-β) * h0, h0⟩

end Coord

/-! ## Freeness from a faithful comparison with a model of `TL₂(δ)` -/

section Model

variable {K : Type*} [CommRing K]
variable {C : Type*} [Category C] [Preadditive C] [Linear K C] [MonoidalCategory C]
variable {X : C} (ev : X ⊗ X ⟶ 𝟙_ C) (coev : 𝟙_ C ⟶ X ⊗ X) {δ : K}
variable {B : Type*} [Ring B] [Algebra K B]

/-- **`End(X ⊗ X)` is free on `{1, ev ≫ coev}`.** Let `F : End(X ⊗ X) → B` and
`R : TL₂(δ) → B` be injective `K`-algebra maps with `F(End(X ⊗ X)) ⊆ R(TL₂(δ))`, let `δ` be a unit.
Suppose that `r • (ev ≫ coev)` is a scalar for no idempotent `r ≠ 0` of `K` (over a domain: the
cup-cap is not a scalar). Then `cupCapAlg` is bijective. -/
theorem cupCapAlg_bijective_of_model (hloop : coev ≫ ev = δ • 𝟙 (𝟙_ C)) (c : K)
    (hc : c * δ = 1) (F : End (X ⊗ X) →ₐ[K] B) (hF : Function.Injective F)
    (R : TL2 (R := K) δ →ₐ[K] B) (hR : Function.Injective R)
    (hrange : ∀ f : End (X ⊗ X), ∃ u, R u = F f)
    (hns : ∀ r a : K, r * r = r → r • cupCap ev coev = algebraMap K _ a → r = 0) :
    Function.Bijective (cupCapAlg ev coev hloop) := by
  have hnzd := nzd_of_mul_eq_one hc
  -- the image of the cup-cap in the model
  obtain ⟨s, hs⟩ := hrange (cupCap ev coev)
  obtain ⟨α, β, rfl⟩ := tl2_exists_coord δ s
  have hss : (α • (1 : TL2 (R := K) δ) + β • tl2e δ) * (α • 1 + β • tl2e δ) =
      δ • (α • (1 : TL2 (R := K) δ) + β • tl2e δ) := by
    apply hR
    rw [map_mul, hs, ← map_mul, cupCap_sq ev coev hloop, map_mul, AlgHom.commutes, map_smul,
      hs, Algebra.smul_def]
  rw [tl2_coord_sq, smul_add, smul_smul, smul_smul] at hss
  obtain ⟨h1, h2⟩ := tl2_coord_inj hnzd hss
  obtain ⟨hi, h0⟩ := sq_coord_cases (α := α) (β := β) hc h1 (by linear_combination h2)
  have hββ : β * β = 1 := by
    refine (sub_eq_zero.mp (hns (1 - β * β) ((1 - β * β) * α) hi (hF ?_))).symm
    rw [map_smul, ← hs, ← map_smul, smul_add, smul_smul, smul_smul, h0, zero_smul, add_zero,
      map_smul, map_one, AlgHom.commutes, Algebra.algebraMap_eq_smul_one]
  -- `F ∘ cupCapAlg` in coordinates
  have key : ∀ a b : K, F (cupCapAlg ev coev hloop (a • 1 + b • tl2e δ)) =
      R ((a + b * α) • 1 + (b * β) • tl2e δ) := by
    intro a b
    have hR1 : R (α • 1 + β • tl2e δ) = α • 1 + β • R (tl2e δ) := by
      rw [map_add, map_smul, map_smul, map_one]
    rw [map_add, map_smul, map_smul, map_one, cupCapAlg_e, map_add, map_smul, map_smul, map_one,
      ← hs, hR1, map_add, map_smul, map_smul, map_one]
    module
  refine ⟨fun t t' htt => ?_, fun f => ?_⟩
  · obtain ⟨a, b, rfl⟩ := tl2_exists_coord δ t
    obtain ⟨a', b', rfl⟩ := tl2_exists_coord δ t'
    have h := congrArg F htt
    rw [key, key] at h
    obtain ⟨ha, hb⟩ := tl2_coord_inj hnzd (hR h)
    have hbb : b = b' := by linear_combination β * hb + (b' - b) * hββ
    subst hbb
    have haa : a = a' := by linear_combination ha
    subst haa
    rfl
  · obtain ⟨u, hu⟩ := hrange f
    obtain ⟨c', d, rfl⟩ := tl2_exists_coord δ u
    refine ⟨(c' - d * β * α) • 1 + (d * β) • tl2e δ, hF ?_⟩
    rw [key, ← hu]
    congr 2
    · congr 1; ring
    · congr 1; linear_combination d * hββ

/-- **The fusion rule with semisimplicity from a faithful model.** Under the hypotheses of
`cupCapAlg_bijective_of_model`, `End(X ⊗ X) ≃ₐ[K] K × K`. -/
theorem nonempty_fusion_of_model (hloop : coev ≫ ev = δ • 𝟙 (𝟙_ C)) (c : K)
    (hc : c * δ = 1) (F : End (X ⊗ X) →ₐ[K] B) (hF : Function.Injective F)
    (R : TL2 (R := K) δ →ₐ[K] B) (hR : Function.Injective R)
    (hrange : ∀ f : End (X ⊗ X), ∃ u, R u = F f)
    (hns : ∀ r a : K, r * r = r → r • cupCap ev coev = algebraMap K _ a → r = 0) :
    Nonempty (End (X ⊗ X) ≃ₐ[K] K × K) :=
  ⟨fusionSplit ev coev hloop
    (cupCapAlg_bijective_of_model ev coev hloop c hc F hF R hR hrange hns) c hc⟩

end Model

end QOU.MassTheory.BridgeAFusionFreeness
