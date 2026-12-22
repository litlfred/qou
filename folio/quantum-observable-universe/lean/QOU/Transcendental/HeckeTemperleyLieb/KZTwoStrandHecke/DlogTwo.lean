import QOU.Transcendental.HeckeTemperleyLieb.KZTwoStrandHecke.EArcNeZero

/-!
# `KZTwoStrandHecke`, step 5 of 9: `dlog_two`

Split from `QOU.Transcendental.HeckeTemperleyLieb.KZTwoStrandHecke` so that each module carries
one archimedean step (per-theorem strangler, bean qou-tnz3). The overview is in the root file,
which holds step 9 and imports this chain. Names and namespaces are unchanged.

Archimedean step: T2 dlog_two
-/

namespace QOU.Mass.KZTwoStrandHecke

open Set Complex _root_.KZHolonomy QOU.MathlibExt.Braid QOU.Mass.BraidHeckeFactor

variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]

lemma dlog_two (t : ℝ) :
    (-(eArc' t / 2) - eArc' t / 2) / (((0 : ℕ) : ℂ) + 1 / 2 - eArc t / 2 -
      (((0 : ℕ) : ℂ) + 1 / 2 + eArc t / 2)) = Real.pi * I := by
  have he := eArc_ne_zero t
  rw [eArc'_eq]
  have h1 : -((Real.pi * I) * eArc t / 2) - (Real.pi * I) * eArc t / 2 =
      (Real.pi * I) * (-eArc t) := by ring
  have h2 : ((0 : ℕ) : ℂ) + 1 / 2 - eArc t / 2 - (((0 : ℕ) : ℂ) + 1 / 2 + eArc t / 2) =
      -eArc t := by ring
  rw [h1, h2, mul_div_assoc, div_self (neg_ne_zero.2 he), mul_one]

end QOU.Mass.KZTwoStrandHecke
