import QOU.Transcendental.HyperbolicVolume.Cusped.NormEqVolume
import Mathlib.MeasureTheory.Group.FundamentalDomain

/-!
# Hyperbolic 3-manifolds with an ideal triangulation: `Vol(M) = v₃ ‖M‖`

Let `M = Γ\H³` be a hyperbolic 3-manifold with cusps, and let finitely many positively oriented ideal
tetrahedra with vertices at the cusps form a fundamental domain, such that their sum `z` is a cycle
modulo `Γ`. Then the norm of `z` is `Vol(M) / v₃`, where `Vol(M)` is the volume of any fundamental
domain.

Archimedean step: T3 CuspSystem.isGLB_l1_of_tiling
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open Set MeasureTheory QOU.FluidDynamics MathlibExt.OrbitChains GromovNorm

/-- **`Vol(M) = v₃ ‖M‖` for a hyperbolic 3-manifold with cusps and an ideal triangulation.** -/
theorem CuspSystem.isGLB_l1_of_tiling {Γ S : Type} [Group Γ] [MulAction Γ S] [MulAction Γ H3]
    {φ : Γ → SL2} {pt : S → Option ℂ} {κ : S → ℝ} (h : CuspSystem φ pt κ)
    (hfree : ∀ (γ : Γ) (y : H3), γ • y = y → γ = 1)
    (hd : ∀ r : ℝ, {γ : Γ | dist basePt (γ • basePt) ≤ r}.Finite) (T : Finset (Fin 4 → S))
    (hpos : ∀ s ∈ T, 0 < det4 (liftB ∘ pt ∘ s))
    (hdis : (T : Set (Fin 4 → S)).Pairwise fun s s' =>
      AEDisjoint H3.vol (idealTet (pt ∘ s)) (idealTet (pt ∘ s')))
    (hT : IsFundamentalDomain Γ (⋃ s ∈ T, idealTet (pt ∘ s)) H3.vol)
    (hz : d ℝ S 3 (∑ s ∈ T, Finsupp.single s 1) ∈ rel ℝ Γ S 3)
    {F : Set H3} (hF : IsFundamentalDomain Γ F H3.vol) :
    IsGLB (l1 '' {c : C ℝ S 4 | c - ∑ s ∈ T, Finsupp.single s 1 ∈ bd ℝ Γ S 4})
      ((H3.vol F).toReal / ClausenFunctionMathlibFiller.Cl_2 (Real.pi / 3)) := by
  haveI : IsIsometricSMul Γ H3 := ⟨fun γ => Isometry.of_dist_eq fun y y' => by
    rw [← h.act, ← h.act, dist_smulH]⟩
  haveI : Countable Γ := by
    have hu : (univ : Set Γ) = ⋃ n : ℕ, {γ : Γ | dist basePt (γ • basePt) ≤ n} := by
      ext γ
      simpa using exists_nat_ge (dist basePt (γ • basePt))
    exact countable_univ_iff.1 (hu ▸ countable_iUnion fun n => (hd n).countable)
  haveI : SMulInvariantMeasure Γ H3 H3.vol := ⟨fun γ E _ => by
    have e : (γ • · : H3 → H3) ⁻¹' E = smulH (φ γ)⁻¹ '' E := by
      ext y
      constructor
      · intro hy
        refine ⟨_, hy, ?_⟩
        show smulH (φ γ)⁻¹ (γ • y) = y
        rw [← h.act]
        exact inv_smul_smul (φ γ) y
      · rintro ⟨x, hx, rfl⟩
        show γ • smulH (φ γ)⁻¹ x ∈ E
        rw [← h.act]
        have : smulH (φ γ) (smulH (φ γ)⁻¹ x) = x := smul_inv_smul (φ γ) x
        rwa [this]
    rw [e, vol_image_smulH]⟩
  letI : MeasurableSpace Γ := ⊤
  haveI : MeasurableSMul Γ H3 :=
    { measurable_const_smul := fun γ => (continuous_const_smul γ).measurable
      measurable_smul_const := fun _ => measurable_from_top }
  have hmeas : ∀ w : Fin 4 → Option ℂ, MeasurableSet (idealTet w) := by
    intro w
    have h1 : idealTet w = liftH ⁻¹' ⋃ n : ℕ,
        (fun μ : Fin 4 → ℝ => ∑ i, μ i • liftB (w i)) '' Icc 0 (fun _ => (n : ℝ)) := by
      ext p; simp only [idealTet, mem_setOf_eq, mem_preimage, mem_iUnion, mem_image]
      constructor
      · rintro ⟨μ, hμ, h⟩
        obtain ⟨n, hn⟩ := exists_nat_ge (∑ i, μ i)
        exact ⟨n, μ, ⟨fun i => hμ i, fun i =>
          (Finset.single_le_sum (fun j _ => hμ j) (Finset.mem_univ i)).trans hn⟩, h.symm⟩
      · rintro ⟨n, μ, hμ, h⟩; exact ⟨μ, hμ.1, h.symm⟩
    rw [h1]
    exact measurable_liftH (MeasurableSet.iUnion fun n =>
      ((isCompact_Icc).image (by fun_prop)).isClosed.measurableSet)
  have hv : ∀ s ∈ T, H3.vol (idealTet (pt ∘ s)) ≠ ⊤ := fun s _ =>
    ne_top_of_le_ne_top ENNReal.ofReal_ne_top (vol_idealTet_le _)
  have hvol : (H3.vol F).toReal = ∑ s ∈ T, iVol (pt ∘ s) := by
    rw [hF.measure_eq hT, measure_biUnion_finset₀ hdis fun s _ =>
      (hmeas _).nullMeasurableSet, ENNReal.toReal_sum hv]
    refine Finset.sum_congr rfl fun s hs => ?_
    rw [iVol, sign_pos (hpos s hs)]
    simp
  have e : Finsupp.linearCombination ℝ (fun s : Fin 4 → S => iVol (pt ∘ s))
      (∑ s ∈ T, Finsupp.single s 1) = (H3.vol F).toReal := by
    rw [map_sum, hvol]
    exact Finset.sum_congr rfl fun s _ => by rw [Finsupp.linearCombination_single, one_smul]
  have := h.isGLB_l1 hfree hd hz
  rwa [e, abs_of_nonneg ENNReal.toReal_nonneg] at this

end QOU.HyperbolicVolume
