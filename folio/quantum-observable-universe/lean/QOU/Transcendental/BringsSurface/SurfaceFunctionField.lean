/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.BringsSurface.SurfaceFunctionField.CurveFunctions
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.BiholoEquiv
import QOU.MathlibExt.RiemannHurwitz.BringTheta

set_option autoImplicit false

/-!
# Bring's curve as a Riemann surface and as a function field

`bring_model` joins the two: the Riemann surface `X` of Bring's curve in `ℙ⁴`, in the sense of `IsCurve X bringEqs`, and the
function field with the relation `IsBring`, about which the results of Braden and Disney-Hogg are proved in `QOU/MathlibExt`.

The surface `X` is given: the theorems hold for every compact connected Riemann surface that is embedded in `ℙ⁴` with image the curve
`Σ xᵢ = Σ xᵢ² = Σ xᵢ³ = 0`. Such a surface exists by
`BringSurface.exists_bring_surface`.

-- Ref: [braden-disney-hogg-2022] Braden, Disney-Hogg, Bring's curve: old and new, §2.

Archimedean step: T3 `bring_model`
-/

open Filter Topology RiemannRoch MvPolynomial MulAction

open scoped Manifold ContDiff

namespace RiemannSurfaceField

open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected

variable (X : CompactRiemannSurface)

/-- **Bring's curve as a Riemann surface and as a function field.** Let `X` be the Riemann surface of Bring's curve in `ℙ⁴`. There are
homogeneous coordinates `F` on `X` and `z` in the field of meromorphic functions, such that the field with `z` is the function field of
Bring's curve, `z` has the values `F p` at the point `p`, the points of `X` are the points of the field, and the biholomorphic maps of
`X` are the automorphisms of the field, with the same action on the points. -/
theorem bring_model (hX : IsCurve X bringEqs) :
    ∃ (F : X.X → X.X → Fin 5 → ℂ) (z : Fin 5 → MeroFun X.X) (pt : X.X ≃ curvePoints ℂ (MeroFun X.X))
      (Ψ : biholo X.X ≃* (MeroFun X.X ≃ₐ[ℂ] MeroFun X.X)), IsEmbedding F ∧
      (∀ v : Fin 5 → ℂ, v ≠ 0 → ((∀ P ∈ bringEqs, eval v P = 0) ↔ ∃ x, ∃ c : ℂ, c ≠ 0 ∧ v = c • F x x)) ∧
      IsBring ℂ z ∧ (∀ p, HasPoint (MeroFun.ordAt p) z (F p p)) ∧ (∀ p, (pt p).1 = MeroFun.ordAt p) ∧
      ∀ φ p, pt (φ • p) = Ψ φ • pt p := by
  obtain ⟨F, hF, hI⟩ := isEmbedding_of_isCurve X hX
  obtain ⟨p⟩ := (inferInstance : Nonempty X.X)
  obtain ⟨i, l, hl, -, h1⟩ := hF.exists_order_one p
  obtain ⟨h2, h3, h4⟩ := hF.field_and_points
  obtain ⟨Ψ, -, hΨ⟩ := biholo_equiv hF
  have hz : ∀ P ∈ bringEqs, aeval (fun i => hF.quot i l) P = 0 := aeval_eq_zero hF hI hl
  refine ⟨F, fun i => hF.quot i l, (Equiv.ofInjective _ h3).trans (Equiv.setCongr h4), Ψ, hF, hI, ⟨?_, ?_, i, l, ?_⟩,
    fun p => ?_, fun p => rfl, fun φ p => Subtype.ext (funext fun f => ?_)⟩
  · haveI : CharZero (MeroFun X.X) := charZero_of_injective_algebraMap (algebraMap ℂ (MeroFun X.X)).injective
    refine (bringEq_iff_powerSum (by norm_num) (by norm_num) _).2 ⟨?_, ?_, ?_⟩
    · simpa using hz (∑ i, MvPolynomial.X i) (by simp [bringEqs])
    · refine Eq.trans (Finset.sum_congr rfl fun i _ => ?_) ((map_sum _ _ _).symm.trans (hz (∑ i, MvPolynomial.X i ^ 2) (by simp [bringEqs])))
      exact ((map_pow (aeval fun i => hF.quot i l) _ _).trans (congrArg (· ^ 2) (aeval_X _ i))).symm
    · refine Eq.trans (Finset.sum_congr rfl fun i _ => ?_) ((map_sum _ _ _).symm.trans (hz (∑ i, MvPolynomial.X i ^ 3) (by simp [bringEqs])))
      exact ((map_pow (aeval fun i => hF.quot i l) _ _).trans (congrArg (· ^ 3) (aeval_X _ i))).symm
  · simp only [hF.quot_div hl]
    exact h2
  · rw [hF.quot_div hl]
    exact transcendental_quot hF h1
  · obtain ⟨-, j, hj, -⟩ := hF.immersion p
    have hc : algebraMap ℂ (MeroFun X.X) (F p p j) ≠ 0 := (_root_.map_ne_zero _).2 hj
    refine ⟨hF.quot j l / algebraMap ℂ (MeroFun X.X) (F p p j), div_ne_zero (hF.quot_ne_zero hj hl) hc, fun i => ?_⟩
    have h5 := (hF.value_iff hj i _).2 rfl
    have e : hF.quot i l / (hF.quot j l / algebraMap ℂ (MeroFun X.X) (F p p j)) - algebraMap ℂ (MeroFun X.X) (F p p i) =
        algebraMap ℂ (MeroFun X.X) (F p p j) * (hF.quot i j - algebraMap ℂ (MeroFun X.X) (F p p i / F p p j)) := by
      rw [← hF.quot_div hl i j, map_div₀]
      field_simp
    have hp : MeroFun.ordAt p ∈ curvePoints ℂ (MeroFun X.X) := h4 ▸ ⟨p, rfl⟩
    rw [e]
    rcases h5 with h5 | h5
    · exact .inl (by rw [h5, mul_zero])
    · by_cases h6 : hF.quot i j - algebraMap ℂ (MeroFun X.X) (F p p i / F p p j) = 0
      · exact .inl (by rw [h6, mul_zero])
      · refine .inr ?_
        rw [hp.1.mul _ _ hc h6, hp.2.2 _ hj, zero_add]
        exact h5
  · have := hΨ φ p ((Ψ φ).symm f)
    rw [AlgEquiv.apply_symm_apply] at this
    exact this

end RiemannSurfaceField
