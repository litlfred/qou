import QOU.Transcendental.HeckeTemperleyLieb.KZTwoStrandHecke.UsolIsFundSol

/-!
# `KZTwoStrandHecke`, step 3 of 9: `eArc'_eq`

Split from `QOU.Transcendental.HeckeTemperleyLieb.KZTwoStrandHecke` so that each module carries
one archimedean step (per-theorem strangler, bean qou-tnz3). The overview is in the root file,
which holds step 9 and imports this chain. Names and namespaces are unchanged.

Archimedean step: T2 eArc'_eq
-/

namespace QOU.Mass.KZTwoStrandHecke

open Set Complex _root_.KZHolonomy QOU.MathlibExt.Braid QOU.Mass.BraidHeckeFactor

variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]

lemma eArc'_eq (t : ℝ) : eArc' t = (Real.pi * I) * eArc t := by
  apply Complex.ext <;> simp [eArc, eArc'] <;> ring

end QOU.Mass.KZTwoStrandHecke
