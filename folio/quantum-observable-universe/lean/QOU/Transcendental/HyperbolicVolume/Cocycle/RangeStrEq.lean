import QOU.Transcendental.HyperbolicVolume.Cocycle.LiftHC

set_option autoImplicit false

/-!
# The straight volume cocycle: `range_str_eq`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Cocycle`.

Archimedean step: T3 `range_str_eq`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped NNReal
open QOU.Archimedean.FiveTermProof IdealTetrahedronConcavity BlochWignerLobachevsky
  ClausenFunctionMathlibFiller

namespace QOU.HyperbolicVolume

theorem range_str_eq (σ : C(Bary (Fin 4), H3)) :
    range (str σ) = geodSimplex (Sum.inl ∘ verts σ) := by
  refine (range_str_subset σ).antisymm ?_
  rintro p ⟨μ, hμ, hp⟩
  set v := verts σ
  have hsum : ∑ i, μ i = 1 := by
    have := congrArg (fun Y : ℝ × ℂ × ℝ => Y.2.2) hp
    simpa [Prod.snd_sum, lift, liftH_c] using this.symm
  set S := ∑ i, μ i * (v i).t
  have hS : 0 < S := by
    obtain ⟨k, hk⟩ : ∃ k, 0 < μ k := by
      by_contra h; push_neg at h
      have : ∑ i, μ i ≤ 0 := Finset.sum_nonpos fun i _ => h i
      linarith
    have : μ k * (v k).t ≤ S :=
      Finset.single_le_sum (f := fun i => μ i * (v i).t)
        (fun i _ => mul_nonneg (hμ i) (v i).pos.le) (Finset.mem_univ k)
    exact lt_of_lt_of_le (mul_pos hk (v k).pos) this
  let f : Bary (Fin 4) := ⟨fun i => ⟨μ i * (v i).t / S, div_nonneg (mul_nonneg (hμ i)
    (v i).pos.le) hS.le⟩, by
      apply NNReal.coe_injective
      refine (NNReal.coe_sum _ _).trans ?_
      change ∑ i, μ i * (v i).t / S = 1
      rw [← Finset.sum_div]; exact div_self hS.ne'⟩
  have hcomb : comb v f = S⁻¹ • liftH p := by
    rw [hp, Finset.smul_sum]
    refine Finset.sum_congr rfl fun i _ => ?_
    show ((μ i * (v i).t / S : ℝ)) • hypVec (v i) = S⁻¹ • (μ i • lift (Sum.inl (v i)))
    rw [hypVec, smul_smul, smul_smul]
    simp only [lift]
    congr 1
    have := (v i).pos
    field_simp
  refine ⟨f, ?_⟩
  rw [str_apply]
  have h1 : liftH (rayPt (comb v f) (causal_comb v f) (Q_comb_pos v f))
      = ((comb v f).2.2⁻¹ * S⁻¹) • liftH p := by
    rw [liftH_rayPt, ← smul_smul, ← hcomb]
  exact eq_of_liftH_ray h1 (one_smul ℝ (liftH p)).symm

end QOU.HyperbolicVolume
