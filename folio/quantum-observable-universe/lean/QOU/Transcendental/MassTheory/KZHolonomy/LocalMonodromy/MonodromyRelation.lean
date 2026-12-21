import QOU.Transcendental.MassTheory.KZHolonomy.LocalMonodromy.GenFundMulEq
import QOU.Transcendental.HeckeTemperleyLieb.KZTwoStrandHecke
import QOU.Transcendental.MassTheory.KZHolonomy.Continuity
import QOU.Transcendental.BraidsAndKnots.FuchsianConvergence
import QOU.Transcendental.BraidsAndKnots.KZHalfMonodromy.HalfMonodromy
import Mathlib.Topology.Algebra.Module.Cardinality
import Mathlib.Analysis.Normed.Ring.Units
import QOU.Core.KZLocalMonodromyAlgebra

/-!
# `LocalMonodromy`, step 21 of 29: `monodromy_relation`

Split from `QOU.Transcendental.MassTheory.KZHolonomy.LocalMonodromy` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 monodromy_relation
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

/-- **The monodromy relation** `θ(σ₀) H(1) = H(1) · P e^{iπ M₀}`. -/
theorem monodromy_relation (hNR : NonResonant (Mc ρ κ c 0)) :
    ((kzBraidRep ρ κ c (σ (0 : Fin (m + 1))) : Aˣ) : A) * cseries (Hc ρ κ c hNR) 1 =
      cseries (Hc ρ κ c hNR) 1 * (Pm ρ * Usol (Pm ρ) (θk κ) c 1) := by
  have h1 := genFund_mul_eq ρ κ c hNR ⟨zero_le_one, le_rfl⟩
  simp only at h1
  rw [kz_sigma_zero_eq, mul_assoc, h1, Fsol, eArc_one,
    cseries_Hc_neg ρ κ c hNR 1 (by norm_num)]
  have hP := Pm_sq ρ
  calc Pm ρ * (Pm ρ * cseries (Hc ρ κ c hNR) 1 * Pm ρ * Usol (Pm ρ) (θk κ) c 1)
      = (Pm ρ * Pm ρ) * cseries (Hc ρ κ c hNR) 1 * (Pm ρ * Usol (Pm ρ) (θk κ) c 1) := by
        simp only [mul_assoc]
    _ = _ := by rw [hP, one_mul]


/-! ### `H(1)` is invertible -/


end Analytic

end KZHolonomy.LocalMonodromy
