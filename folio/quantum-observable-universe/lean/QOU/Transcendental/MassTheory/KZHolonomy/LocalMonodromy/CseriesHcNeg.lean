import QOU.Transcendental.MassTheory.KZHolonomy.LocalMonodromy.KzFormGenPathZero
import QOU.Transcendental.HeckeTemperleyLieb.KZTwoStrandHecke
import QOU.Transcendental.MassTheory.KZHolonomy.Continuity
import QOU.Transcendental.BraidsAndKnots.FuchsianConvergence
import QOU.Transcendental.BraidsAndKnots.KZHalfMonodromy.HalfMonodromy
import Mathlib.Topology.Algebra.Module.Cardinality
import Mathlib.Analysis.Normed.Ring.Units
import QOU.Core.KZLocalMonodromyAlgebra

/-!
# `LocalMonodromy`, step 18 of 29: `cseries_Hc_neg`

Split from `QOU.Transcendental.MassTheory.KZHolonomy.LocalMonodromy` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 cseries_Hc_neg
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

lemma cseries_Hc_neg (hNR : NonResonant (Mc ρ κ c 0)) (u : ℂ) (hu : ‖u‖ < 2) :
    cseries (Hc ρ κ c hNR) (-u) = Pm ρ * cseries (Hc ρ κ c hNR) u * Pm ρ := by
  have hs := (summable_norm_cseries (boundedOn_Hc ρ κ c hNR) hu).of_norm
  unfold cseries
  rw [← hs.tsum_mul_left, ← (hs.mul_left _).tsum_mul_right]
  refine tsum_congr fun k => ?_
  have hsym : ((-1 : ℂ) ^ k) • (Pm ρ * Hc ρ κ c hNR k * Pm ρ) = Hc ρ κ c hNR k :=
    formalSol_sym (Pm ρ) (Pm_sq ρ) (Mc ρ κ c) (fun n => McGen_sym ρ c κ _ n) hNR k
  conv_lhs => rw [← hsym]
  have e : (-u) ^ k * (-1) ^ k = u ^ k := by
    rw [neg_pow, mul_comm ((-1 : ℂ) ^ k), mul_assoc, neg_one_pow_mul_self, mul_one]
  rw [smul_smul, e, mul_smul_comm, smul_mul_assoc]

/-- `θ = 2πiκ`. -/
noncomputable abbrev θk : ℂ := 2 * κ * (Real.pi * I)

/-- The candidate transport `F(t) = H(e^{iπt}) · e^{iπ t M₀}` along `γ₀`. -/
noncomputable def Fsol (hNR : NonResonant (Mc ρ κ c 0)) (t : ℝ) : A :=
  cseries (Hc ρ κ c hNR) (eArc t) * Usol (Pm ρ) (θk κ) c t

end Analytic

end KZHolonomy.LocalMonodromy
