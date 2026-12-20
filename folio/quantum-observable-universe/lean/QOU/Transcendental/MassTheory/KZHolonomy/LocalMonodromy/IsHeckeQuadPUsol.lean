import QOU.Transcendental.MassTheory.KZHolonomy.LocalMonodromy.IsUnitHcOne
import QOU.Transcendental.HeckeTemperleyLieb.KZTwoStrandHecke
import QOU.Transcendental.MassTheory.KZHolonomy.Continuity
import QOU.Transcendental.BraidsAndKnots.FuchsianConvergence
import QOU.Transcendental.BraidsAndKnots.KZHalfMonodromy.HalfMonodromy
import Mathlib.Topology.Algebra.Module.Cardinality
import Mathlib.Analysis.Normed.Ring.Units
import QOU.Core.KZLocalMonodromyAlgebra

/-!
# `LocalMonodromy`, step 24 of 29: `isHeckeQuad_P_usol`

Split from `QOU.Transcendental.MassTheory.KZHolonomy.LocalMonodromy` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 isHeckeQuad_P_usol
-/

set_option autoImplicit false

namespace KZHolonomy.LocalMonodromy

open _root_.QOU.Mass
open Set Complex Finset _root_.KZHolonomy QOU.MathlibExt.Braid QOU.Mass.BraidHeckeFactor
  QOU.Mass.KZTwoStrandHecke QOU.KZ.FuchsianFormal QOU.KZ.FuchsianAnalytic QOU.KZ.KZComplex
variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]
variable {m : ℕ} (ρ : Equiv.Perm (Fin (m + 2)) →* A) (κ c : ℂ)
section Analytic
variable [CompleteSpace A]

omit [CompleteSpace A] in
/-- `P e^{θ(P − c)}` satisfies the Hecke quadratic for any involution `P`. -/
theorem isHeckeQuad_P_usol {P : A} (hP : P * P = 1) (θ : ℂ) :
    IsHeckeQuad (Complex.exp (θ * c)) (Complex.exp θ) (Complex.exp θ)⁻¹ (P * Usol P θ c 1) := by
  have hβ : Complex.exp (θ * c) • (P * Usol P θ c 1) =
      Complex.exp θ • eP ℂ P - (Complex.exp θ)⁻¹ • eM ℂ P := by
    rw [Usol, mul_add, mul_smul_comm, mul_smul_comm, P_mul_eP hP, P_mul_eM hP, smul_neg,
      ← sub_eq_add_neg, smul_sub, smul_smul, smul_smul, ← Complex.exp_add, ← Complex.exp_add,
      ← Complex.exp_neg]
    simp only [Complex.ofReal_one, one_mul]
    congr 3 <;> ring
  unfold IsHeckeQuad
  rw [hβ]
  exact split_hecke (two_ne_zero (α := ℂ)).isUnit hP _ _

end Analytic

end KZHolonomy.LocalMonodromy
