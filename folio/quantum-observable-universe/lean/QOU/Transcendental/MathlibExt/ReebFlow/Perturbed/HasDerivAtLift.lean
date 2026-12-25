import QOU.Transcendental.MathlibExt.ReebFlow.Perturbed.LiftMem

/-!
# Perturbed, step 9 of 9: `hasDerivAt_lift`

The overview is in the first step, `QOU.Transcendental.MathlibExt.ReebFlow.Perturbed.FderivM`.

Archimedean step: T3 hasDerivAt_lift
-/

set_option autoImplicit false

open Set Topology Complex ComplexConjugate Filter

open scoped ContDiff

noncomputable section

namespace MathlibExt.ReebSphere

namespace Perturbation

variable (K : Perturbation)

/-- **A solution of the Hamiltonian system in the plane gives an orbit of `V` on the sphere.** -/
theorem hasDerivAt_lift {z : ℝ → ℂ} {θ : ℝ} (h : ‖z θ‖ ≤ 1 / 2)
    (hz : HasDerivAt z (K.Y (cexp (θ * I), z θ)) θ) :
    HasDerivAt (fun θ => lift θ (z θ)) (K.V (lift θ (z θ))) θ := by
  have hp := pos_of_le h
  have hs : 0 < √(1 - normSq (z θ)) := Real.sqrt_pos.2 hp
  have dE : HasDerivAt (fun θ : ℝ => cexp (θ * I)) (I * cexp (θ * I)) θ := by
    have h1 : HasDerivAt (fun t : ℝ => (t : ℂ) * I) I θ := by
      simpa using (hasDerivAt_id θ).ofReal_comp.mul_const I
    simpa [mul_comm] using h1.cexp
  have dr : HasDerivAt (fun θ => (z θ).re) (K.Y (cexp (θ * I), z θ)).re θ :=
    reCLM.hasFDerivAt.comp_hasDerivAt θ hz
  have di : HasDerivAt (fun θ => (z θ).im) (K.Y (cexp (θ * I), z θ)).im θ :=
    imCLM.hasFDerivAt.comp_hasDerivAt θ hz
  have dn : HasDerivAt (fun θ => 1 - normSq (z θ))
      (-(2 * (conj (z θ) * K.Y (cexp (θ * I), z θ)).re)) θ := by
    simp only [normSq_apply]
    have e : ∀ {f : ℝ → ℝ} {u v : ℝ}, HasDerivAt f u θ → u = v → HasDerivAt f v θ := fun h e => e ▸ h
    refine e (((dr.mul dr).add (di.mul di)).const_sub 1) ?_
    simp only [mul_re, conj_re, conj_im]; ring
  have ds := (dn.sqrt hp.ne').ofReal_comp
  have := HasDerivAt.prodMk (hz.mul dE) (ds.mul dE)
  have hV := K.V_apply (normSq_exp θ) hs (sq_add h)
  unfold lift
  rw [hV]
  convert this using 1
  refine Prod.ext ?_ ?_
  · simp only; push_cast; ring
  · have hs' : ((√(1 - normSq (z θ)) : ℝ) : ℂ) ≠ 0 := by exact_mod_cast hs.ne'
    simp only
    push_cast
    field_simp

end Perturbation

end MathlibExt.ReebSphere

end
