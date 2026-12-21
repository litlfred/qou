import QOU.Transcendental.MassTheory.KZHolonomy.LocalMonodromy.HasSumGeomPlus
import QOU.Transcendental.HeckeTemperleyLieb.KZTwoStrandHecke
import QOU.Transcendental.MassTheory.KZHolonomy.Continuity
import QOU.Transcendental.BraidsAndKnots.FuchsianConvergence
import QOU.Transcendental.BraidsAndKnots.KZHalfMonodromy.HalfMonodromy
import Mathlib.Topology.Algebra.Module.Cardinality
import Mathlib.Analysis.Normed.Ring.Units
import QOU.Core.KZLocalMonodromyAlgebra

/-!
# `LocalMonodromy`, step 3 of 29: `hasSum_geom_minus`

Split from `QOU.Transcendental.MassTheory.KZHolonomy.LocalMonodromy` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hasSum_geom_minus
-/

set_option autoImplicit false

namespace KZHolonomy.LocalMonodromy

open _root_.QOU.Mass
open Set Complex Finset _root_.KZHolonomy QOU.MathlibExt.Braid QOU.Mass.BraidHeckeFactor
  QOU.Mass.KZTwoStrandHecke QOU.KZ.FuchsianFormal QOU.KZ.FuchsianAnalytic QOU.KZ.KZComplex
variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]
variable {m : ℕ} (ρ : Equiv.Perm (Fin (m + 2)) →* A) (κ c : ℂ)

lemma hasSum_geom_minus (a u : ℂ) (ha : a ≠ 0) (hu : ‖u * a⁻¹‖ < 1) :
    HasSum (fun n : ℕ => u ^ (n + 1) * (-(a⁻¹ ^ (n + 1)))) (u / (u - a)) := by
  have h := ((hasSum_geometric_of_norm_lt_one hu).mul_left (u * a⁻¹)).neg
  have hne : u - a ≠ 0 := by
    intro h0
    have : u * a⁻¹ = 1 := by rw [sub_eq_zero.1 h0, mul_inv_cancel₀ ha]
    rw [this] at hu; simp at hu
  have hne' : 1 - u * a⁻¹ ≠ 0 := by
    intro h0; rw [sub_eq_zero.1 h0 |>.symm] at hu; simp at hu
  convert h using 1
  · funext n; ring
  · have hau : a - u ≠ 0 := fun h0 => hne (by rw [sub_eq_zero.1 h0, sub_self])
    field_simp
    ring


end KZHolonomy.LocalMonodromy
