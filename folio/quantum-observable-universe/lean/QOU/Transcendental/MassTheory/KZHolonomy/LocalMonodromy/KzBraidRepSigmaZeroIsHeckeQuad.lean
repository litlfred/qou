import QOU.Transcendental.MassTheory.KZHolonomy.LocalMonodromy.ContinuousHeckeDefect
import QOU.Transcendental.HeckeTemperleyLieb.KZTwoStrandHecke
import QOU.Transcendental.MassTheory.KZHolonomy.Continuity
import QOU.Transcendental.BraidsAndKnots.FuchsianConvergence
import QOU.Transcendental.BraidsAndKnots.KZHalfMonodromy.HalfMonodromy
import Mathlib.Topology.Algebra.Module.Cardinality
import Mathlib.Analysis.Normed.Ring.Units
import QOU.Core.KZLocalMonodromyAlgebra

/-!
# `LocalMonodromy`, step 27 of 29: `kzBraidRep_sigma_zero_isHeckeQuad`

Split from `QOU.Transcendental.MassTheory.KZHolonomy.LocalMonodromy` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 kzBraidRep_sigma_zero_isHeckeQuad
-/

set_option autoImplicit false

namespace KZHolonomy.LocalMonodromy

open _root_.QOU.Mass
open Set Complex Finset _root_.KZHolonomy QOU.MathlibExt.Braid QOU.Mass.BraidHeckeFactor
  QOU.Mass.KZTwoStrandHecke QOU.KZ.FuchsianFormal QOU.KZ.FuchsianAnalytic QOU.KZ.KZComplex
variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]
variable {m : ℕ} (ρ : Equiv.Perm (Fin (m + 2)) →* A) (κ c : ℂ)
section Main
variable [CompleteSpace A]

/-- **The Hecke quadratic for the first generator, `n ≥ 2` strands, every coupling.** -/
theorem kzBraidRep_sigma_zero_isHeckeQuad :
    IsHeckeQuad (Complex.exp (θk κ * c)) (Complex.exp (θk κ)) (Complex.exp (θk κ))⁻¹
      ((kzBraidRep ρ κ c (σ (0 : Fin (m + 1))) : Aˣ) : A) := by
  have hzero : ∀ κ' ∈ resonantSetᶜ, heckeDefect ρ c κ' = 0 := by
    intro κ' hκ'
    have hNR : NonResonant (Mc ρ κ' c 0) :=
      nonResonant_Mc0 ρ κ' c fun k hk h => hκ' ⟨k, hk, h⟩
    have := kzBraidRep_sigma_zero_isHeckeQuad_of_nonResonant ρ κ' c hNR
    unfold IsHeckeQuad at this
    unfold heckeDefect
    rw [this, sub_self]
  have hclosed : IsClosed {κ' : ℂ | heckeDefect ρ c κ' = 0} :=
    isClosed_eq (continuous_heckeDefect ρ c) continuous_const
  have hdense : Dense resonantSetᶜ := countable_resonantSet.dense_compl ℂ
  have hall : heckeDefect ρ c κ = 0 := by
    have hsub : closure resonantSetᶜ ⊆ {κ' : ℂ | heckeDefect ρ c κ' = 0} :=
      closure_minimal (fun κ' h => hzero κ' h) hclosed
    exact hsub (hdense.closure_eq ▸ Set.mem_univ κ)
  unfold heckeDefect at hall
  unfold IsHeckeQuad
  exact sub_eq_zero.1 hall

end Main

end KZHolonomy.LocalMonodromy
