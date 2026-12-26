import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeLift.Defs

/-!
# Homotopies of maps into the 2-sphere lift to the 3-sphere: `exists_angle`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeLift`.

Archimedean step: T2 `exists_angle`

-- Ref: [dgkmsv2009] §2 and §3; L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- A continuous map of the 3-torus to the circle is `exp (2π i a·x + i ψ)` with `ψ` continuous and periodic. -/
lemma exists_angle {α β : E3 → ℝ} (ha : Continuous α) (hb : Continuous β) (pa : IsPer α) (pb : IsPer β) (h : ∀ x, α x ^ 2 + β x ^ 2 = 1) :
    ∃ (a : Fin 3 → ℤ) (ψ : E3 → ℝ), Continuous ψ ∧ IsPer ψ ∧ ∀ x, α x = cos (linAng a x + ψ x) ∧ β x = sin (linAng a x + ψ x) := by
  let z : C(E3, Circle) := ⟨fun x => ⟨⟨α x, β x⟩, by
    refine mem_sphere_zero_iff_norm.2 ?_
    have : ‖(⟨α x, β x⟩ : ℂ)‖ ^ 2 = 1 := by rw [Complex.sq_norm, Complex.normSq_mk]; linarith [h x]
    exact (pow_eq_one_iff_of_nonneg (norm_nonneg _) two_ne_zero).1 this⟩, by
    refine Continuous.subtype_mk ?_ _
    exact Complex.equivRealProdCLM.symm.continuous.comp (ha.prodMk hb)⟩
  obtain ⟨F, hF⟩ := CechChernGoodCoverLift.exists_continuous_realLift_of_contractible z
  have hF' : ∀ x, α x = cos (F x) ∧ β x = sin (F x) := fun x => by
    have e := congrArg (fun u : Circle => (u : ℂ)) (hF x)
    simp only [Circle.coe_exp] at e
    have r := congrArg Complex.re e
    have i := congrArg Complex.im e
    rw [Complex.exp_ofReal_mul_I_re] at r
    rw [Complex.exp_ofReal_mul_I_im] at i
    exact ⟨r.symm, i.symm⟩
  have hn : ∀ i x, ∃ n : ℤ, F (x + Pi.single i 1) - F x = 2 * π * n := fun i x => by
    have c : cos (F (x + Pi.single i 1)) = cos (F x) := by rw [← (hF' _).1, ← (hF' _).1, pa]
    have s : sin (F (x + Pi.single i 1)) = sin (F x) := by rw [← (hF' _).2, ← (hF' _).2, pb]
    have : cos (F (x + Pi.single i 1) - F x) = 1 := by rw [cos_sub, c, s, ← sq, ← sq, cos_sq_add_sin_sq]
    obtain ⟨n, hn⟩ := (cos_eq_one_iff _).1 this
    exact ⟨n, by rw [← hn]; ring⟩
  choose n hn using hn
  have hc : ∀ i x, n i x = n i 0 := fun i x => by
    have : Continuous (n i) := Int.isClosedEmbedding_coe_real.isEmbedding.continuous_iff.2 (by
      have e : (Int.cast ∘ n i : E3 → ℝ) = fun x => (2 * π)⁻¹ * (F (x + Pi.single i 1) - F x) := funext fun x => by
        rw [hn, inv_mul_cancel_left₀ (by positivity)]; rfl
      rw [e]
      exact continuous_const.mul ((F.continuous.comp (continuous_id.add continuous_const)).sub F.continuous))
    exact PreconnectedSpace.constant inferInstance this
  refine ⟨fun i => n i 0, fun x => F x - linAng (fun i => n i 0) x, F.continuous.sub (contDiff_linAng _).continuous, fun x i => ?_, fun x => ?_⟩
  · have := hn i x
    rw [hc] at this
    show F (x + Pi.single i 1) - linAng (fun i => n i 0) (x + Pi.single i 1) = F x - linAng (fun i => n i 0) x
    rw [linAng_add_single]; linarith
  · rw [add_sub_cancel]; exact hF' x

end QOU.TripleLinking
