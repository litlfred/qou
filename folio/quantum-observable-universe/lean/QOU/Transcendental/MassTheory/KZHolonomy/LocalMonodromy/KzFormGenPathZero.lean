import QOU.Transcendental.MassTheory.KZHolonomy.LocalMonodromy.D1k
import QOU.Transcendental.HeckeTemperleyLieb.KZTwoStrandHecke
import QOU.Transcendental.MassTheory.KZHolonomy.Continuity
import QOU.Transcendental.BraidsAndKnots.FuchsianConvergence
import QOU.Transcendental.BraidsAndKnots.KZHalfMonodromy.HalfMonodromy
import Mathlib.Topology.Algebra.Module.Cardinality
import Mathlib.Analysis.Normed.Ring.Units
import QOU.Core.KZLocalMonodromyAlgebra

/-!
# `LocalMonodromy`, step 17 of 29: `kzForm_genPath_zero`

Split from `QOU.Transcendental.MassTheory.KZHolonomy.LocalMonodromy` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 kzForm_genPath_zero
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

/-- **The KZ coefficient along `γ₀`**: `ω(γ₀(t))(γ₀'(t)) = iπ · M(e^{iπt})`. -/
theorem kzForm_genPath_zero :
    kzForm ρ κ c (genPath (0 : Fin (m + 1)) t) (genPath' (0 : Fin (m + 1)) t) =
      ((Real.pi : ℂ) * I) • Xf ρ κ c (eArc t) := by
  rw [kzForm_apply]
  have hop : kzOp ρ c Z Z' = ∑ a, ∑ b, dlogPair Z Z' a b • resid ρ c a b := rfl
  rw [hop]
  simp only [Fin.sum_univ_succ, Fin.succ_zero_eq_one, dlogPair_self, zero_smul, zero_add]
  have hs : ∀ k : Fin m, (k.succ.succ : Fin (m + 2)) = spec k := fun _ => rfl
  simp only [hs, dkl, zero_smul, Finset.sum_const_zero, add_zero]
  rw [dlogPair_comm Z Z' 1 0, resid_comm ρ c 1 0, d01]
  simp only [fun k => dlogPair_comm Z Z' (spec k) 0, fun k => dlogPair_comm Z Z' (spec k) 1,
    fun k => resid_comm ρ c (spec k) 0, fun k => resid_comm ρ c (spec k) 1, d0k, d1k,
    Finset.sum_add_distrib]
  set U0 := ∑ k : Fin m, (eArc t / (eArc t + aSp k)) • resid ρ c 0 (spec k)
  set U1 := ∑ k : Fin m, (eArc t / (eArc t - aSp k)) • resid ρ c 1 (spec k)
  have e0 : ∑ k : Fin m, (Real.pi * I * (eArc t / (eArc t + aSp k))) • resid ρ c 0 (spec k) =
      ((Real.pi : ℂ) * I) • U0 := by
    simp only [U0, Finset.smul_sum, smul_smul]
  have e1 : ∑ k : Fin m, (Real.pi * I * (eArc t / (eArc t - aSp k))) • resid ρ c 1 (spec k) =
      ((Real.pi : ℂ) * I) • U1 := by
    simp only [U1, Finset.smul_sum, smul_smul]
  have eX : Xf ρ κ c (eArc t) = (2 * κ) • resid ρ c 0 1 + (2 * κ) • U0 + (2 * κ) • U1 := by
    simp only [Xf, U0, U1, smul_add, Finset.smul_sum, Finset.sum_add_distrib, add_assoc]
  rw [e0, e1, eX]
  module

end Path



/-! ## The local solution `H(u) u^{M₀}` and the monodromy relation -/


section Analytic


variable [CompleteSpace A]


end Analytic

end KZHolonomy.LocalMonodromy
