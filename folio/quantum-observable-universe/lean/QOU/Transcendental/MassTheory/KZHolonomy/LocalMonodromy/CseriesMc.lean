import QOU.Transcendental.MassTheory.KZHolonomy.LocalMonodromy.HasSumMc
import QOU.Transcendental.HeckeTemperleyLieb.KZTwoStrandHecke
import QOU.Transcendental.MassTheory.KZHolonomy.Continuity
import QOU.Transcendental.BraidsAndKnots.FuchsianConvergence
import QOU.Transcendental.BraidsAndKnots.KZHalfMonodromy.HalfMonodromy
import Mathlib.Topology.Algebra.Module.Cardinality
import Mathlib.Analysis.Normed.Ring.Units
import QOU.Core.KZLocalMonodromyAlgebra

/-!
# `LocalMonodromy`, step 5 of 29: `cseries_Mc`

Split from `QOU.Transcendental.MassTheory.KZHolonomy.LocalMonodromy` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 cseries_Mc
-/

set_option autoImplicit false

namespace KZHolonomy.LocalMonodromy

open _root_.QOU.Mass
open Set Complex Finset _root_.KZHolonomy QOU.MathlibExt.Braid QOU.Mass.BraidHeckeFactor
  QOU.Mass.KZTwoStrandHecke QOU.KZ.FuchsianFormal QOU.KZ.FuchsianAnalytic QOU.KZ.KZComplex
variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]
variable {m : ℕ} (ρ : Equiv.Perm (Fin (m + 2)) →* A) (κ c : ℂ)

lemma cseries_Mc [CompleteSpace A] (u : ℂ) (hu : ‖u‖ < 3) :
    cseries (Mc ρ κ c) u = Xf ρ κ c u :=
  (hasSum_Mc ρ κ c u hu).tsum_eq


/-! ## The exchange symmetry `u ↦ −u` -/


-- `Pm`, `Pm_sq`, `spec_ne_zero`, `spec_ne_one`, `conj_swap`, `conj_resid`, `conj_resid01`,
-- `conj_resid0`, `conj_resid1`, `neg_one_pow_mul_self`, `conj_mul` and the exchange symmetry
-- `McGen_sym` live in `QOU.Core.KZLocalMonodromyAlgebra`.

/-! ## The KZ coefficient along the half-turn `γ₀` -/


section Path


variable (t : ℝ)


end Path

end KZHolonomy.LocalMonodromy
