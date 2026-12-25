/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TetrahedronVolume.CoshDistUnital

set_option autoImplicit false

/-!
# The volume of a hyperbolic tetrahedron as a Gaussian integral: `vol_tet`
-/

namespace QOU.TaylorWoodward

open Set MathlibExt.LightCone MathlibExt.OrthantGaussian QOU.FluidDynamics MeasureTheory

open scoped ENNReal

noncomputable section

variable {p : Fin 4 → H3}

/-- **the volume of a tetrahedron as a Gaussian integral** -/
theorem vol_tet (p : Fin 4 → H3) {g : ℝ} (hg : 0 < g) (hd : LinearMap.det (comb (coshDist p)) = -g) :
    H3.vol (tet p) = ENNReal.ofReal (2 * √g * mass (coshDist p)) := by
  have U := coshDist_unital p
  have measurable_closed : MeasurableSet closedOrthant := isClosed_nonneg.measurableSet.inter (measurableSet_singleton 0).compl
  have hb : ∀ i j, bil (1 / 2) (coneVec (p i)) (coneVec (p j)) = coshDist p i j := fun i j => bil_vec _ _
  have c0 : ∀ v : Fin 4 → ℝ, ∀ u : ℝ, 0 < u → (u • v ∈ openOrthant ↔ v ∈ openOrthant) := fun v u hu =>
    forall_congr' fun i => mul_pos_iff_of_pos_left hu
  have c1 : ∀ v : Fin 4 → ℝ, ∀ u : ℝ, 0 < u → (u • v ∈ closedOrthant ↔ v ∈ closedOrthant) := fun v u hu =>
    and_congr (forall_congr' fun i => mul_nonneg_iff_of_pos_left hu) (not_congr (smul_eq_zero_iff_right hu.ne'))
  have e0 := lintegral_simplex U hb (fun i => vec_zero_pos _) hg hd isOpen_openOrthant.measurableSet c0
    fun s hs => ⟨fun i => (hs i).le, fun h => (hs 0).ne' (congrFun h 0)⟩
  have e1 := lintegral_simplex U hb (fun i => vec_zero_pos _) hg hd measurable_closed c1 fun s hs => hs
  have fin : ∫⁻ s in openOrthant, ENNReal.ofReal (Real.exp (-quad (coshDist p) s)) = ENNReal.ofReal (mass (coshDist p)) := by
    have o : orthant 4 = volume.restrict openOrthant := by
      rw [orthant, ← Measure.restrict_pi_pi]
      congr 1; ext; simp [openOrthant]
    rw [mass, ofReal_integral_eq_lintegral_ofReal (integrable_mass U) (Filter.Eventually.of_forall fun s => (Real.exp_pos _).le), o]
  have le : ∫⁻ s in closedOrthant, ENNReal.ofReal (Real.exp (-quad (coshDist p) s)) ≤
      ∫⁻ s in openOrthant, ENNReal.ofReal (Real.exp (-quad (coshDist p) s)) := by
    have a : (univ.pi fun _ : Fin 4 => Ioi (0 : ℝ)) =ᵐ[volume] univ.pi fun _ : Fin 4 => Ici (0 : ℝ) := by
      rw [pi_univ_Ici fun _ : Fin 4 => (0 : ℝ)]
      exact Measure.univ_pi_Ioi_ae_eq_Ici
    have b : openOrthant = univ.pi fun _ : Fin 4 => Ioi (0 : ℝ) := by ext; simp [openOrthant]
    rw [b, setLIntegral_congr a]
    exact lintegral_mono_set fun s hs i _ => hs.1 i
  have me : ∀ {A : Set (Fin 4 → ℝ)}, MeasurableSet A → MeasurableSet {x : ℂ × ℝ | 0 < x.2 ∧ halfRay x ∈ comb (fun i => coneVec (p i)) '' A} := fun hA =>
    (measurableSet_lt measurable_const measurable_snd).inter (measurable_ray (hA.image_of_continuousOn_injOn
      (LinearMap.continuous_of_finiteDimensional (comb fun i => coneVec (p i))).continuousOn (comb_injective hb (by rw [hd]; exact (neg_neg_of_pos hg).ne.isUnit)).injOn))
  have v0 := vol_coneSet p _ (me isOpen_openOrthant.measurableSet)
  have v1 := vol_coneSet p _ (me measurable_closed)
  rw [e0, fin, ← ENNReal.ofReal_mul (by positivity)] at v0
  refine le_antisymm ?_ (v0.symm.le.trans (measure_mono (subset_tet p)))
  refine (measure_mono (tet_subset p)).trans ?_
  rw [v1, e1, ENNReal.ofReal_mul (show 0 ≤ 2 * √g by positivity), ← fin]
  exact mul_le_mul_right le _

end

end QOU.TaylorWoodward
