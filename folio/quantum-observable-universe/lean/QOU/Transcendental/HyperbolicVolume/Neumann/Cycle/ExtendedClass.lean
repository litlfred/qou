import QOU.Transcendental.HyperbolicVolume.Neumann.Cycle.CuspDependence
import QOU.Transcendental.HyperbolicVolume.Neumann.Cycle.ExistsLabelData
import QOU.Transcendental.HyperbolicVolume.Neumann.Cycle.ImValue
import QOU.Transcendental.HyperbolicVolume.Neumann.Cycle.IntegralOfDegree
import QOU.Transcendental.HyperbolicVolume.Neumann.Cycle.SignedIdealVolume
import QOU.Transcendental.HyperbolicVolume.Neumann.ExtendedClass.ClassOfLabels
import QOU.Transcendental.HyperbolicVolume.Neumann.ExtendedClass.SumEdgeLogFormOfDep

/-!
# The complex volume and the extended Bloch group, for ideal simplices of any shape

Let `Γ` be the group of a hyperbolic manifold of finite volume. Finitely many ideal simplices are glued by elements of `Γ`, and their translates cover
almost every point of `ℍ³` `d` times, counted with signs. The simplices can be flat, or can have the opposite orientation. Then `d` times the complex
volume is the value of the Rogers dilogarithm on a class in the extended Bloch group, exactly, and `d` times the volume is the sum of the values of the
Bloch–Wigner function at the shape parameters.

The files of the folder `Cycle` prove this in these steps.

1. `sum_wint_of_degree`: the integrals of an invariant density over the simplices add up to `d` times the integral over a fundamental domain.
2. `exists_vertexSystem_of_stabilizers`: the vertices, edges and faces of the gluing, developed with `Γ`.
3. `DevelopedGluing.exists_labelData`: `d` times the complex volume is a sum of Rogers dilogarithms of labels.
4. `exists_generator_or_sq_eq_one`, `LabelData.exists_dep_of_cyclic`: the logarithms of any two curves around a vertex are integral multiples of one
   number, so the extended Dehn invariant vanishes (`sum_alternating_eq_zero_of_dep`).
5. `im_rog`, `LabelData.im_value`, `wint_eq_blochD`: the imaginary part of the sum is the volume.

`IdealOrbits.exists_developed` gives such a gluing for every cycle of ideal tetrahedra, `exists_idealCycle` gives a cycle of degree one, and
`exists_rogers_eq_complexVolume` is the result for every manifold of finite volume.

Archimedean step: T3 DevelopedGluing.exists_extendedClass
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Complex MeasureTheory Set QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Core.NeumannGluing Equiv ExtendedBloch
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.DevelopedTets
open QOU.Archimedean.FiveTermProof MathlibExt.OrderedConeCocycle MathlibExt.StraightDegree
open QOU.FluidDynamics QOU.HyperbolicVolume Mat2 SLtwo

attribute [local instance] mobiusAction

variable {n : ℕ} {G : Gluing n} {Γ : Subgroup SL2C}

/-- **The simplices cover `ℍ³/Γ` `d` times**, counted with signs: for almost every point `y` of `ℍ³`, the signs of the simplices that contain a translate
`γ y` add up to `d`. -/
def DevelopedGluing.HasDegree (T : DevelopedGluing G Γ) (d : ℤ) : Prop :=
  ∃ ψ : Γ →* SL2, (∀ γ, toSL2C (ψ γ) = γ) ∧ ∀ᵐ y ∂H3.vol,
    HasSum (fun γ : Γ => ∑ i, (deg Hyperbolic.volForm (liftB ∘ fun a => idealOf (T.U i a)) (liftH (smulH (ψ γ) y)) : ℂ)) d

set_option synthInstance.maxHeartbeats 100000 in
/-- **The complex volume is a value of the Rogers dilogarithm on the extended Bloch group**, exactly, modulo `π²`, for every gluing of ideal simplices that
covers the manifold `d` times. -/
theorem DevelopedGluing.exists_extendedClass (T : DevelopedGluing G Γ) (h : G.WellFormed) [Countable Γ] {D : Set (Fin 3 → ℝ)} (hDU : D ⊆ upperHalfSpace)
    (hf : IsFundamentalDomain Γ D hypVolume) (hvol : hypVolume D ≠ ⊤) (hfree : ∀ γ : Γ, ∀ p ∈ upperHalfSpace, γ • p = p → γ = 1) {d : ℤ}
    (hd : T.HasDegree d) {x : ℝ} (hx : IsChernSimons Γ x) :
    (∃ β ∈ extendedBloch, PreBloch.rogers β = cls (I * (d * ((hypVolume D).toReal + x * I)))) ∧ d * (hypVolume D).toReal = ∑ i, blochD (T.shape i) := by
  obtain ⟨ψ, hψ, hdeg⟩ := hd
  obtain ⟨V, hV, rfl⟩ := hx
  have hsum : ∀ κ : (Fin 3 → ℝ) → ℂ, Continuous (relDensity κ) → (∃ C : ℝ, ∀ y, ‖relDensity κ y‖ ≤ C) →
      (∀ (γ : Γ) y, relDensity κ (smulH (ψ γ) y) = relDensity κ y) →
      ∑ i, wint κ (lift ∘ fun a => .inr (idealOf (T.U i a))) = d * ∫ p in D, κ p := fun κ hc ⟨C, hC⟩ hi =>
    sum_wint_of_degree hDU hf hψ hc.aestronglyMeasurable hC hi (fun i a => .inr (idealOf (T.U i a))) hdeg
  obtain ⟨E, X, k, hVX, hX, hcyc⟩ := T.exists_labelData h hDU hf hvol hfree hψ (fun κ _ => hsum κ) hV
  have hdep := E.exists_dep_of_cyclic hcyc
  -- the volume
  have h1 : (d : ℝ) * (hypVolume D).toReal = ∑ i, blochD (T.shape i) := by
    let κ : (Fin 3 → ℝ) → ℂ := fun p => ((1 / p 2 ^ 3 : ℝ) : ℂ)
    have hκ : ∀ y, relDensity κ y = 1 := fun y => by
      have h2 : (0 : ℝ) < coordPt y 2 := coordPt_mem y
      show ((1 / coordPt y 2 ^ 3 : ℝ) : ℂ) * (coordPt y 2 : ℂ) ^ 3 = 1
      rw [← ofReal_pow, ← ofReal_mul, one_div, inv_mul_cancel₀ (pow_ne_zero 3 h2.ne'), ofReal_one]
    have h3 := hsum κ (by rw [show relDensity κ = fun _ => 1 from funext hκ]; exact continuous_const) ⟨1, fun y => by rw [hκ, norm_one]⟩ fun γ y => by rw [hκ, hκ]
    rw [Finset.sum_congr rfl fun i _ => wint_eq_blochD hκ (T.ne i)] at h3
    have h4 : ∫ p in D, κ p = ((hypVolume D).toReal : ℂ) := by
      have h5 : 0 ≤ᵐ[volume.restrict D] fun p : Fin 3 → ℝ => 1 / p 2 ^ 3 := by
        filter_upwards [ae_restrict_of_ae_restrict_of_subset hDU (ae_restrict_mem measurableSet_upperHalfSpace)] with p h6
        have h7 : (0 : ℝ) < p 2 := h6
        show (0 : ℝ) ≤ 1 / p 2 ^ 3
        positivity
      have h8 : AEStronglyMeasurable (fun p : Fin 3 → ℝ => 1 / p 2 ^ 3) (volume.restrict D) :=
        (Measurable.const_div ((measurable_pi_apply 2).pow_const 3) 1).aestronglyMeasurable
      show ∫ p in D, ((1 / p 2 ^ 3 : ℝ) : ℂ) = _
      refine (integral_ofReal (𝕜 := ℂ) (f := fun p : Fin 3 → ℝ => 1 / p 2 ^ 3)).trans ?_
      rw [integral_eq_lintegral_of_nonneg_ae h5 h8, hypVolume, withDensity_apply' _ D]
      rfl
    rw [h4] at h3
    exact_mod_cast h3.symm
  refine ⟨?_, h1⟩
  have him := E.im_value (fun i => (T.shape_eq i).1.1) (E.sum_edgeLog_form_of_dep hdep reIm fun v => by
    show v.re * v.im - v.im * v.re = 0
    ring) hX
  have hre : (d : ℂ) * ((hypVolume D).toReal + V.im * I) = d * V := by
    have h2 := congrArg re hVX
    have h5 : ((k : ℂ) * (Real.pi ^ 2 * I)).re = 0 := by
      rw [show (k : ℂ) * (Real.pi ^ 2 * I) = ((k * Real.pi ^ 2 : ℝ) : ℂ) * I by push_cast; ring, re_ofReal_mul, I_re, mul_zero]
    rw [add_re, I_mul_re, h5, him, neg_neg, add_zero, ← h1] at h2
    have h6 : ((d : ℂ) * V).re = d * V.re := by simp
    rw [h6] at h2
    have h7 : (d : ℂ) * V.re = d * (hypVolume D).toReal := by exact_mod_cast h2
    rw [mul_add, ← h7, ← mul_add, re_add_im]
  obtain ⟨β, hβ, hr⟩ := E.exists_extendedClass (E.sum_edgeLog_form_of_dep hdep exteriorPower.wedge exteriorPower.wedge_self)
  refine ⟨β, hβ, ?_⟩
  rw [hr, ← hX, ← map_neg, hre, hVX]
  refine cls_eq k ?_
  linear_combination (-X - k * (Real.pi : ℂ) ^ 2) * I_sq

end QOU.HyperbolicVolume.Neumann
