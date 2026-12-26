import QOU.Transcendental.HyperbolicVolume.Isometry.ExistsToAxis

/-!
# The isometries of H³: `exists_pair`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.HyperbolicVolume.Isometry`.

Archimedean step: T3 `exists_pair`
-/

set_option autoImplicit false

open MeasureTheory Set
open scoped ComplexConjugate
open QOU.FluidDynamics

namespace QOU.HyperbolicVolume

/-- `SL₂(ℂ)` is transitive on pairs of points at the distance of `(0, 1)` and `(0, 2)`. -/
theorem exists_pair {x y : H3} (h : dist x y = dist pO pQ) : ∃ g : SL2, smulH g pO = x ∧ smulH g pQ = y := by
  have hinv : ∀ (g : SL2) (p : H3), smulH g (smulH g⁻¹ p) = p := fun g p => by
    rw [← smulH_mul, mul_inv_cancel, smulH_one]
  have hs : 0 < √x.t := Real.sqrt_pos.2 x.pos
  have hs0 : ((√x.t : ℝ) : ℂ) ≠ 0 := by exact_mod_cast hs.ne'
  set g1 := Tm x.z * Dm (√x.t : ℝ) hs0 with hg1
  have h1 : smulH g1 pO = x := by
    rw [hg1, smulH_mul, smulH_Dm', smulH_Tm']
    refine H3.ext (by simp [pO]) ?_
    change ‖((√x.t : ℝ) : ℂ)‖ ^ 2 * 1 = x.t
    rw [Complex.norm_real, Real.norm_eq_abs, sq_abs, Real.sq_sqrt x.pos.le, mul_one]
  obtain ⟨k, hk1, hk2⟩ := exists_to_axis (smulH g1⁻¹ y)
  set y2 := smulH k (smulH g1⁻¹ y) with hy2
  have hd : dist y2 pO = dist pQ pO := by
    calc dist y2 pO = dist (smulH k (smulH g1⁻¹ y)) (smulH k pO) := by rw [hk1]
      _ = dist (smulH g1⁻¹ y) pO := dist_smulH _ _ _
      _ = dist (smulH g1 (smulH g1⁻¹ y)) (smulH g1 pO) := (dist_smulH _ _ _).symm
      _ = dist pQ pO := by rw [hinv, h1, dist_comm, h, dist_comm]
  have h2 := eq_of_dist hd
  simp only [pO, pQ, hk2, sub_zero, norm_zero] at h2
  have h3 : (y2.t - 2) * (2 * y2.t - 1) = 0 := by linarith
  have hy : ∃ j : SL2, smulH j pO = pO ∧ smulH j y2 = pQ := by
    rcases mul_eq_zero.1 h3 with h4 | h4
    · exact ⟨1, smulH_one _, by rw [smulH_one]; exact H3.ext hk2 (by change y2.t = 2; linarith)⟩
    · have h5 : y2 = ⟨0, 1 / 2, by norm_num⟩ := H3.ext hk2 (by change y2.t = 1 / 2; linarith)
      refine ⟨Jm, ?_, ?_⟩
      · rw [smulH_Jm]; refine H3.ext ?_ ?_ <;> simp [pO, invH, linH]
      · rw [h5, smulH_Jm]; refine H3.ext ?_ ?_ <;> simp [pQ, invH, linH]; norm_num
  obtain ⟨j, hj1, hj2⟩ := hy
  have hinv' : ∀ (g : SL2) (p : H3), smulH g⁻¹ (smulH g p) = p := fun g p => by
    rw [← smulH_mul, inv_mul_cancel, smulH_one]
  have aj : smulH j⁻¹ pO = pO := by have := hinv' j pO; rwa [hj1] at this
  have ak : smulH k⁻¹ pO = pO := by have := hinv' k pO; rwa [hk1] at this
  have bj : smulH j⁻¹ pQ = y2 := by have := hinv' j y2; rwa [hj2] at this
  have bk : smulH k⁻¹ y2 = smulH g1⁻¹ y := hinv' k _
  refine ⟨g1 * (k⁻¹ * j⁻¹), ?_, ?_⟩
  · rw [smulH_mul g1, smulH_mul k⁻¹, aj, ak, h1]
  · rw [smulH_mul g1, smulH_mul k⁻¹, bj, bk, hinv]

end QOU.HyperbolicVolume
