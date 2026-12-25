import QOU.Transcendental.HeckeTemperleyLieb.KZHolonomy.BraidRep
import HeckeTemperleyLieb.BraidHeckeFactor
import QOU.Core.KZTwoStrandHecke
import Mathlib.Tactic.Module


/-!
# `KZTwoStrandHecke`, step 1 of 9: `hasDerivAt_cexp_mul`

Split from `QOU.Transcendental.HeckeTemperleyLieb.KZTwoStrandHecke` so that each module carries
one archimedean step (per-theorem strangler, bean qou-tnz3). The overview is in the root file,
which holds step 9 and imports this chain. Names and namespaces are unchanged.

Archimedean step: T2 hasDerivAt_cexp_mul
-/

namespace QOU.Mass.KZTwoStrandHecke

open Set Complex _root_.KZHolonomy QOU.MathlibExt.Braid QOU.Mass.BraidHeckeFactor

variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]

lemma hasDerivAt_cexp_mul (a : ℂ) (t : ℝ) :
    HasDerivAt (fun s : ℝ => Complex.exp (s * a)) (a * Complex.exp (t * a)) t := by
  have h := ((hasDerivAt_id' t).ofReal_comp.mul_const a).cexp
  convert h using 1
  simp only [ofReal_one, one_mul]
  ring

end QOU.Mass.KZTwoStrandHecke
