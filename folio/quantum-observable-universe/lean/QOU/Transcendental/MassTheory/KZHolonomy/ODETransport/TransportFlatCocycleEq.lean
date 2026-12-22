import QOU.Transcendental.MassTheory.KZHolonomy.ODETransport
import QOU.Transcendental.MassTheory.KZHolonomy.FlatGauge
import QOU.Transcendental.MassTheory.KZHolonomy.FlatGauge.HasFDerivAtFlatGauge

/-!
# `ODETransport`, step 2 of 2: `transport_flatCocycle_eq`

Split from `QOU.Transcendental.MassTheory.KZHolonomy.ODETransport` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 transport_flatCocycle_eq
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false


namespace KZHolonomy

open Set Metric _root_.MathlibExt
variable {E A : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A]


variable {ω : E → E →L[ℝ] A} {ω' : E → E →L[ℝ] E →L[ℝ] A} {D : Set E}

/-- **Cocycle transport along a `C¹` path is ODE transport.**  If `p` is a path in `D` whose
underlying map is the `C¹` path `γ`, its transport by the flat cocycle of `ω` is `U 1`, where `U`
is the fundamental solution of `U' = ω(γ)(γ') U`. -/
theorem transport_flatCocycle_eq (hD : IsOpen D) (hfl : IsFlatOn ω ω' D) {γ γ' : ℝ → E}
    (hγd : ∀ t ∈ Icc (0:ℝ) 1, HasDerivWithinAt γ (γ' t) (Icc 0 1) t)
    (hγ'c : ContinuousOn γ' (Icc 0 1)) {U : ℝ → A} (hU : IsTransport ω γ γ' U)
    {a b : D} (p : Path a b) (hp : ∀ t : unitInterval, (p t : E) = γ t) :
    (((flatCocycle hD hfl).transport p).unop : A) = U 1 := by
  have hγD : ∀ t ∈ Icc (0:ℝ) 1, γ t ∈ D := fun t ht => by
    rw [← hp ⟨t, ht⟩]; exact (p ⟨t, ht⟩).2
  have hXc : ContinuousOn (fun t => ω (γ t) (γ' t)) (Icc 0 1) :=
    continuousOn_transportCoeff (fun t ht => (hfl.hasFDerivAt _ (hγD t ht)).continuousAt)
      (fun t ht => (hγd t ht).continuousWithinAt) hγ'c
  have hunit : ∀ t ∈ Icc (0:ℝ) 1, IsUnit (U t) := hU.isUnit hXc
  set v : unitInterval → Aˣᵐᵒᵖ := fun t => opUnit (U t) with hv
  have hvval : ∀ t : unitInterval, ((v t).unop : A) = U t := fun t => opUnit_val (hunit t t.2)
  have hv0 : v 0 = 1 := by
    apply MulOpposite.unop_injective; apply Units.ext
    rw [hvval]; exact hU.1
  have hloc : ∀ t₀, ∀ᶠ t in nhds t₀,
      v t = v t₀ * (flatCocycle hD hfl).P (p t₀) (p t) := by
    intro t₀
    set y₀ := p t₀
    set r := ballRadius hD y₀
    have hopen : IsOpen (p ⁻¹' (flatCocycle hD hfl).U y₀) :=
      ((flatCocycle hD hfl).isOpen_U y₀).preimage p.continuous
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hopen t₀ ((flatCocycle hD hfl).mem_U y₀)
    filter_upwards [Metric.ball_mem_nhds t₀ hε] with t ht
    have hin : ∀ s ∈ Icc (0:ℝ) 1, |s - t₀| < ε → γ s ∈ ball y₀.1 r := by
      intro s hs hst
      have := hball (show (⟨s, hs⟩ : unitInterval) ∈ ball t₀ ε by
        rw [mem_ball, Subtype.dist_eq, Real.dist_eq]; exact hst)
      rw [← hp ⟨s, hs⟩]; exact this
    have hdist : |(t : ℝ) - t₀| < ε := by
      rw [mem_ball, Subtype.dist_eq, Real.dist_eq] at ht; exact ht
    have hB := hfl.mono' (ball_subset hD y₀)
    have hy₀ : y₀.1 ∈ ball y₀.1 r := mem_ball_self (ballRadius_pos hD y₀)
    have hZ : Ring.inverse (radialTransport ω y₀.1 (γ t)) * U t =
        Ring.inverse (radialTransport ω y₀.1 (γ t₀)) * U t₀ := by
      rcases le_total (t₀ : ℝ) t with h | h
      · exact inverse_radial_mul_transport_eq isOpen_ball (convex_ball _ _) hB hy₀ hγd hU
          t₀.2.1 h t.2.2 fun s hs => hin s ⟨t₀.2.1.trans hs.1, hs.2.trans t.2.2⟩
            (by rw [abs_of_nonneg (by linarith [hs.1])]
                rw [abs_of_nonneg (by linarith)] at hdist; linarith [hs.2])
      · exact (inverse_radial_mul_transport_eq isOpen_ball (convex_ball _ _) hB hy₀ hγd hU
          t.2.1 h t₀.2.2 fun s hs => hin s ⟨t.2.1.trans hs.1, hs.2.trans t₀.2.2⟩
            (by rw [abs_of_nonpos (by linarith [hs.2])]
                rw [abs_of_nonpos (by linarith)] at hdist; linarith [hs.1])).symm
    have hself : radialTransport ω y₀.1 (γ t₀) = 1 := by
      rw [← hp t₀]; exact radialTransport_self_of_mem hD hfl y₀
    rw [hself, Ring.inverse_one, one_mul] at hZ
    have htB : γ t ∈ ball y₀.1 r := hin t t.2 hdist
    have hu := isUnit_radialTransport_of_convex (convex_ball y₀.1 r) hB hy₀ htB
    apply MulOpposite.unop_injective; apply Units.ext
    rw [MulOpposite.unop_mul, Units.val_mul, flatCocycle_P, hvval, hvval, hp t,
      radialUnit_val hu, ← hZ, ← mul_assoc,
      Ring.mul_inverse_cancel _ hu, one_mul]
  rw [(flatCocycle hD hfl).transport_eq_of_local p v hv0 hloc, hvval]
  rfl


end KZHolonomy
