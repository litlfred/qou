import QOU.Transcendental.Nuclear.C1ThetaZeroLocus.TwoPiINeZero
import QOU.Transcendental.Nuclear.C1ThetaZeroLocus

/-!
# `C1ThetaZeroLocus`, step 11 of 14: `qThetaC_unique_zero_fundamental_annulus`

Split from `QOU.Transcendental.Nuclear.C1ThetaZeroLocus` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 qThetaC_unique_zero_fundamental_annulus
-/

open scoped Real

open Metric Filter Topology

namespace QOU.QBeta.C1Poles

/-- **`θ_P` has exactly one zero in each fundamental annulus.**

The converse of `qTheta_neg_zpow_eq_zero`, and the statement that makes the C1
pole divisor exact rather than `⊇`.

`qTheta_winding_step` puts the winding difference across `ρ < ‖z‖ < P²ρ` at
exactly `2πi`; `qThetaC_zeros_annulus` reads that difference as
`(∑ m)·2πi`, so `∑ m = 1`; every multiplicity is at least `1`, so the index set
is a single point.

The one hypothesis — no zero on the inner circle — is `qTheta_winding_step`'s
own, and is unavoidable rather than restrictive: the integrand `θ'/θ` is not
defined on a circle through a zero, and the radius is ours to choose. -/
theorem qThetaC_unique_zero_fundamental_annulus (P : ℝ) (hP : 1 < P) (ρ : ℝ) (hρ : 0 < ρ)
    (hne : ∀ z : ℂ, ‖z‖ = ρ → qThetaC P z ≠ 0) :
    ∃ a : ℂ, ρ < ‖a‖ ∧ ‖a‖ < P ^ 2 * ρ ∧ analyticOrderAt (qThetaC P) a = 1 ∧
      ∀ z : ℂ, ρ < ‖z‖ → ‖z‖ < P ^ 2 * ρ → (qThetaC P z = 0 ↔ z = a) := by
  have hP2 : (1:ℝ) < P ^ 2 := by nlinarith
  have hrR : ρ < P ^ 2 * ρ := by nlinarith
  obtain ⟨S, m, hSb, hmpos, hmord, hSzero, hwind⟩ :=
    qThetaC_zeros_annulus P hP ρ (P ^ 2 * ρ) hρ hrR hne (qThetaC_ne_zero_outer P hP ρ hρ hne)
  rw [qTheta_winding_step P hP ρ hρ hne] at hwind
  -- the contour identity pins the count at one
  have key : (1 : ℂ) * (2 * (Real.pi : ℂ) * Complex.I)
      = (∑ a ∈ S, (m a : ℂ)) * (2 * (Real.pi : ℂ) * Complex.I) := by
    rw [← hwind]; ring
  have hsum1 : (1 : ℂ) = ∑ a ∈ S, (m a : ℂ) := mul_right_cancel₀ two_pi_I_ne_zero key
  have hsumN : (∑ a ∈ S, m a) = 1 := by
    have hcast : ((∑ a ∈ S, m a : ℕ) : ℂ) = 1 := by push_cast; exact hsum1.symm
    exact_mod_cast hcast
  -- positive multiplicities summing to one ⇒ a single point
  have hle : S.card ≤ ∑ a ∈ S, m a := by
    simpa using Finset.card_nsmul_le_sum S m 1 (fun x hx => hmpos x hx)
  have hSne : S.Nonempty := by
    rcases Finset.eq_empty_or_nonempty S with h | h
    · rw [h] at hsumN; simp at hsumN
    · exact h
  have hcard : S.card = 1 := le_antisymm (hsumN ▸ hle) (Finset.card_pos.2 hSne)
  obtain ⟨a, ha⟩ := Finset.card_eq_one.1 hcard
  have haS : a ∈ S := by rw [ha]; exact Finset.mem_singleton_self a
  refine ⟨a, (hSb a haS).1, (hSb a haS).2, ?_, ?_⟩
  · -- the single multiplicity carries the whole sum, so it is `1`
    have hma : m a = 1 := by rw [ha, Finset.sum_singleton] at hsumN; exact hsumN
    rw [hmord a haS, hma, Nat.cast_one]
  · intro z hz1 hz2
    rw [hSzero z hz1 hz2, ha, Finset.mem_singleton]

end QOU.QBeta.C1Poles
