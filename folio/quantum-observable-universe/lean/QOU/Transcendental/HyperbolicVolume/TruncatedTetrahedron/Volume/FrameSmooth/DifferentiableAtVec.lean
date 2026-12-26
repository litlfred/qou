import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameSmooth.DifferentiableAtQuot

/-!
# The frame depends smoothly on the cosines of the angles: `differentiableAt_vec`

A step of `FrameSmooth.lean`.

Archimedean step: T3 differentiableAt_vec
-/

set_option autoImplicit false

open QOU.FluidDynamics

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain

variable {x : Fin 6 → ℝ}

theorem differentiableAt_vec {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {f p q y : E → ℝ}
    {e : E} (hf : DifferentiableAt ℝ f e) (hp : DifferentiableAt ℝ p e) (hq : DifferentiableAt ℝ q e)
    (hy : DifferentiableAt ℝ y e) : DifferentiableAt ℝ (fun e => vec (f e) (p e) (q e) (y e)) e := by
  have h : (fun e => vec (f e) (p e) (q e) (y e)) = fun e => (f e + (q e - p e) / 2,
      (((p e + q e) / 2 : ℝ) : ℂ) + ((y e : ℝ) : ℂ) * Complex.I, -f e + (q e - p e) / 2) := by
    funext e
    refine Prod.ext rfl (Prod.ext ?_ rfl)
    apply Complex.ext <;> simp [vec]
  rw [h]
  have hc : ∀ {g : E → ℝ}, DifferentiableAt ℝ g e → DifferentiableAt ℝ (fun e => ((g e : ℝ) : ℂ)) e :=
    fun hg => Complex.ofRealCLM.differentiableAt.comp e hg
  have h1 := differentiableAt_quot (hq.fun_sub hp) (differentiableAt_const (2 : ℝ)) two_ne_zero
  have h2 := differentiableAt_quot (hp.fun_add hq) (differentiableAt_const (2 : ℝ)) two_ne_zero
  exact (hf.add h1).prodMk (((hc h2).add ((hc hy).mul_const Complex.I)).prodMk (hf.neg.add h1))

end QOU.HyperbolicVolume.TruncatedTetrahedron
