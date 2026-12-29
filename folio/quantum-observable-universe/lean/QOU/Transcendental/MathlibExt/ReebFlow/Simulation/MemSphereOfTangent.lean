import QOU.Transcendental.MathlibExt.ReebFlow.Simulation.OverInjective

/-!
# Simulation, step 6 of 8: `mem_sphere_of_tangent`

The overview is in the first step, `QOU.Transcendental.MathlibExt.ReebFlow.Simulation.CodeInjective`.

Archimedean step: T3 mem_sphere_of_tangent
-/

set_option autoImplicit false

open Set Turing Complex

open scoped ContDiff

noncomputable section

namespace MathlibExt.SliceFlow

open MathlibExt.ReebSphere MathlibExt.ReversibleTape MathlibExt.TapeBlocks

/-- An orbit that starts on the sphere stays on the sphere. -/
theorem mem_sphere_of_tangent {R : E → E} (hR : ∀ p, Tangent p (R p)) {φ : ℝ → E}
    (hφ : ∀ t, HasDerivAt φ (R (φ t)) t) (h0 : φ 0 ∈ sphere) (t : ℝ) : φ t ∈ sphere := by
  have hd : ∀ s, HasDerivAt (fun s => normSq (φ s).1 + normSq (φ s).2) 0 s := fun s => by
    have h1 : HasDerivAt (fun s => (φ s).1) (R (φ s)).1 s := (hφ s).fst
    have h2 : HasDerivAt (fun s => (φ s).2) (R (φ s)).2 s := (hφ s).snd
    have k : ∀ {u : ℝ → ℂ} {u' : ℂ}, HasDerivAt u u' s →
        HasDerivAt (fun s => normSq (u s)) (2 * ((starRingEnd ℂ) (u s) * u').re) s := fun {u u'} hu => by
      have hr := reCLM.hasFDerivAt.comp_hasDerivAt s hu
      have hi := imCLM.hasFDerivAt.comp_hasDerivAt s hu
      convert (hr.mul hr).add (hi.mul hi) using 1
      all_goals (try funext x) <;> (try simp only [mul_re, conj_re, conj_im, reCLM_apply, imCLM_apply,
        Function.comp_apply, Pi.add_apply, Pi.mul_apply, normSq_apply]) <;> ring
    convert (k h1).add (k h2) using 1
    have := hR (φ s)
    unfold Tangent at this
    linarith
  have := is_const_of_deriv_eq_zero (fun s => (hd s).differentiableAt) (fun s => (hd s).deriv) t 0
  exact this.trans h0

end MathlibExt.SliceFlow

end
