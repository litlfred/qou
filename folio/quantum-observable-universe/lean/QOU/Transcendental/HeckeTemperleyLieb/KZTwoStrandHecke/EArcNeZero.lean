import QOU.Transcendental.HeckeTemperleyLieb.KZTwoStrandHecke.EArcDerivEq

/-!
# `KZTwoStrandHecke`, step 4 of 9: `eArc_ne_zero`

Split from `QOU.Transcendental.HeckeTemperleyLieb.KZTwoStrandHecke` so that each module carries
one archimedean step (per-theorem strangler, bean qou-tnz3). The overview is in the root file,
which holds step 9 and imports this chain. Names and namespaces are unchanged.

Archimedean step: T2 eArc_ne_zero
-/

namespace QOU.Mass.KZTwoStrandHecke

open Set Complex _root_.KZHolonomy QOU.MathlibExt.Braid QOU.Mass.BraidHeckeFactor

variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]

lemma eArc_ne_zero (t : ℝ) : eArc t ≠ 0 := by
  intro h
  have h1 := congrArg Complex.re h
  have h2 := congrArg Complex.im h
  rw [eArc_re] at h1
  rw [eArc_im] at h2
  simp only [zero_re, zero_im] at h1 h2
  have := Real.sin_sq_add_cos_sq (Real.pi * t)
  rw [h1, h2] at this
  norm_num at this

end QOU.Mass.KZTwoStrandHecke
