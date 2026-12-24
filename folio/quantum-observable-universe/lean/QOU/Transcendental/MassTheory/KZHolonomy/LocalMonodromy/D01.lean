import QOU.Transcendental.MassTheory.KZHolonomy.LocalMonodromy.GpPrimeOne
import QOU.Transcendental.HeckeTemperleyLieb.KZTwoStrandHecke
import QOU.Transcendental.MassTheory.KZHolonomy.Continuity
import QOU.Transcendental.BraidsAndKnots.FuchsianConvergence
import QOU.Transcendental.BraidsAndKnots.KZHalfMonodromy.HalfMonodromy
import Mathlib.Topology.Algebra.Module.Cardinality
import Mathlib.Analysis.Normed.Ring.Units
import QOU.Core.KZLocalMonodromyAlgebra

/-!
# `LocalMonodromy`, step 14 of 29: `d01`

Split from `QOU.Transcendental.MassTheory.KZHolonomy.LocalMonodromy` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 d01
-/

set_option autoImplicit false

namespace KZHolonomy.LocalMonodromy

open _root_.QOU.Mass
open Set Complex Finset _root_.KZHolonomy QOU.MathlibExt.Braid QOU.Mass.BraidHeckeFactor
  QOU.Mass.KZTwoStrandHecke QOU.KZ.FuchsianFormal QOU.KZ.FuchsianAnalytic QOU.KZ.KZComplex
variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]
variable {m : ℕ} (ρ : Equiv.Perm (Fin (m + 2)) →* A) (κ c : ℂ)
section Path
variable (t : ℝ)
local notation "Z" => genPath (0 : Fin (m + 1)) t
local notation "Z'" => genPath' (0 : Fin (m + 1)) t

lemma d01 : dlogPair Z Z' 0 1 = Real.pi * I := by
  rw [dlogPair, gp_zero, gp_one, gp'_zero, gp'_one, eArc'_eq]
  have he := eArc_ne_zero t
  rw [div_eq_iff (by intro h; apply he; linear_combination -h)]
  ring

end Path

end KZHolonomy.LocalMonodromy
