import QOU.Transcendental.MathlibExt.KZHolonomy.LinearODE.ExistsIsFundSol
import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.IsClosedDiscAlgebra

/-!
# Transport depends holomorphically on a parameter

If the coefficient `B t ε` of `U' = B(t, ε) U`, `t ∈ [0,1]`, is jointly continuous for `ε` in a closed disc and
holomorphic in `ε` inside it, then the fundamental solutions `U ε` can be chosen with `U ε 1` holomorphic
in `ε`.

No estimate is needed: `t ↦ B t ·` is a continuous path in the disc algebra, the linear equation has a
solution there, and evaluation at `ε` is a continuous homomorphism.

Archimedean step: T3 `exists_isFundSol_differentiableOn`
-/

set_option autoImplicit false

namespace KZHolonomy.Cabling

open Set Filter Topology Metric KZHolonomy.General

variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]

/-- **Holomorphic dependence of transport on a parameter.** -/
theorem exists_isFundSol_differentiableOn [CompleteSpace A] {B : ℝ → ℂ → A} {r : ℝ}
    (hB : ContinuousOn (fun p : ℝ × ℂ => B p.1 p.2) (Icc 0 1 ×ˢ closedBall 0 r))
    (hd : ∀ t ∈ Icc (0 : ℝ) 1, DifferentiableOn ℂ (B t) (ball 0 r)) :
    ∃ U : ℂ → ℝ → A, (∀ ε ∈ closedBall (0 : ℂ) r, IsFundSol (fun t => B t ε) (U ε)) ∧
      DifferentiableOn ℂ (fun ε => U ε 1) (ball 0 r) := by
  haveI : CompleteSpace (discAlgebra A r) := (isClosed_discAlgebra r).completeSpace_coe
  let p : ℝ → Icc (0 : ℝ) 1 := projIcc 0 1 zero_le_one
  have hc : Continuous fun q : ℝ × closedBall (0 : ℂ) r => B (p q.1) q.2 :=
    hB.comp_continuous (f := fun q : ℝ × closedBall (0 : ℂ) r => ((p q.1 : ℝ), (q.2 : ℂ)))
      ((continuous_subtype_val.comp (continuous_projIcc.comp continuous_fst)).prodMk
        (continuous_subtype_val.comp continuous_snd)) fun q => ⟨(p q.1).2, q.2.2⟩
  let b : C(ℝ, C(closedBall (0 : ℂ) r, A)) := ContinuousMap.curry ⟨_, hc⟩
  have hb : ∀ t, b t ∈ discAlgebra A r := fun t =>
    (hd (p t) (p t).2).congr fun z hz => extendZero_apply _ (ball_subset_closedBall hz)
  obtain ⟨U, hU⟩ := exists_isFundSol (X := fun t => (⟨b t, hb t⟩ : discAlgebra A r))
    (b.continuous.subtype_mk hb).continuousOn
  refine ⟨fun ε t => extendZero (U t : C(closedBall (0 : ℂ) r, A)) ε, fun ε hε => ⟨?_, fun t ht => ?_⟩,
    (U 1).2⟩
  · show extendZero (U 0 : C(closedBall (0 : ℂ) r, A)) ε = 1
    rw [hU.1, extendZero_apply _ hε]; rfl
  · let L : discAlgebra A r →L[ℝ] A :=
      ((ContinuousMap.evalCLM ℂ (⟨ε, hε⟩ : closedBall (0 : ℂ) r)).comp
        (discAlgebra A r).toSubmodule.subtypeL).restrictScalars ℝ
    have h := L.hasFDerivAt.comp_hasDerivWithinAt t (hU.2 t ht)
    have hp : (p t : ℝ) = t := by rw [show p t = ⟨t, ht⟩ from projIcc_of_mem _ ht]
    have e : ∀ s, extendZero (U s : C(closedBall (0 : ℂ) r, A)) ε = L (U s) := fun s =>
      extendZero_apply _ hε
    simp only [e]
    refine h.congr_deriv ?_
    show B (p t) ε * L (U t) = _
    rw [hp]

end KZHolonomy.Cabling
