import QOU.Transcendental.MassTheory.KZHolonomy.LocalMonodromy.HasSumGeomMinus
import QOU.Transcendental.HeckeTemperleyLieb.KZTwoStrandHecke
import QOU.Transcendental.MassTheory.KZHolonomy.Continuity
import QOU.Transcendental.BraidsAndKnots.FuchsianConvergence
import QOU.Transcendental.BraidsAndKnots.KZHalfMonodromy.HalfMonodromy
import Mathlib.Topology.Algebra.Module.Cardinality
import Mathlib.Analysis.Normed.Ring.Units
import QOU.Core.KZLocalMonodromyAlgebra

/-!
# `LocalMonodromy`, step 4 of 29: `hasSum_Mc`

Split from `QOU.Transcendental.MassTheory.KZHolonomy.LocalMonodromy` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hasSum_Mc
-/

set_option autoImplicit false

namespace KZHolonomy.LocalMonodromy

open _root_.QOU.Mass
open Set Complex Finset _root_.KZHolonomy QOU.MathlibExt.Braid QOU.Mass.BraidHeckeFactor
  QOU.Mass.KZTwoStrandHecke QOU.KZ.FuchsianFormal QOU.KZ.FuchsianAnalytic QOU.KZ.KZComplex
variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]
variable {m : ℕ} (ρ : Equiv.Perm (Fin (m + 2)) →* A) (κ c : ℂ)

lemma hasSum_Mc (u : ℂ) (hu : ‖u‖ < 3) :
    HasSum (fun n => u ^ n • Mc ρ κ c n) (Xf ρ κ c u) := by
  rw [← hasSum_nat_add_iff' 1]
  simp only [Finset.range_one, Finset.sum_singleton, pow_zero, one_smul, Mc, McGen, Xf,
    add_sub_cancel_left]
  simp only [Finset.smul_sum]
  refine hasSum_sum fun k _ => ?_
  have hua : ‖u * (aSp k)⁻¹‖ < 1 := by
    rw [norm_mul]
    calc ‖u‖ * ‖(aSp k)⁻¹‖ ≤ ‖u‖ * (1 / 3) := by gcongr; exact norm_inv_aSp_le k
      _ < 1 := by linarith
  have h1 := (hasSum_geom_plus (aSp k) u (aSp_ne_zero k) hua).smul_const (resid ρ c 0 (spec k))
  have h2 := (hasSum_geom_minus (aSp k) u (aSp_ne_zero k) hua).smul_const (resid ρ c 1 (spec k))
  convert (h1.add h2).const_smul (2 * κ) using 1
  funext n
  simp only [smul_sub, smul_smul, smul_add]
  match_scalars <;> ring


end KZHolonomy.LocalMonodromy
