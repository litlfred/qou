import QOU.Transcendental.Nuclear.C1ThetaZeroLocus.ExistsCleanRadius
import QOU.Transcendental.Nuclear.C1ThetaZeroLocus

/-!
# `C1ThetaZeroLocus`, step 9 of 14: `qThetaC_zeros_annulus`

Split from `QOU.Transcendental.Nuclear.C1ThetaZeroLocus` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 qThetaC_zeros_annulus
-/

open scoped Real

open Metric Filter Topology

namespace QOU.QBeta.C1Poles

/-- **The zeros of `θ_P` between two clean circles, and the winding number that
counts them.**

If `θ_P` vanishes nowhere on `‖z‖ = r` or on `‖z‖ = R`, its zeros in the open
annulus form a finite set `S` with strictly positive multiplicities `m`, and

    ∮_{|z|=R} θ'/θ  −  ∮_{|z|=r} θ'/θ  =  (∑ a ∈ S, m a) · 2πi.

The factorisation is taken on an annulus strictly larger than the contours — it
must be, since the argument principle needs the non-vanishing cofactor on a
*neighbourhood* of the closed contour annulus — and
`argumentPrinciple_annulus_filter` counts only the factors in between.

Nothing here mentions `−P^{2ℤ}`: which points the zeros are is arithmetic, and
is the caller's job. -/
theorem qThetaC_zeros_annulus (P : ℝ) (hP : 1 < P) (r R : ℝ) (hr : 0 < r) (hrR : r < R)
    (hnr : ∀ z : ℂ, ‖z‖ = r → qThetaC P z ≠ 0)
    (hnR : ∀ z : ℂ, ‖z‖ = R → qThetaC P z ≠ 0) :
    ∃ (S : Finset ℂ) (m : ℂ → ℕ),
      (∀ a ∈ S, r < ‖a‖ ∧ ‖a‖ < R) ∧ (∀ a ∈ S, 0 < m a) ∧
      (∀ a ∈ S, analyticOrderAt (qThetaC P) a = m a) ∧
      (∀ z : ℂ, r < ‖z‖ → ‖z‖ < R → (qThetaC P z = 0 ↔ z ∈ S)) ∧
      (∮ z in C((0:ℂ), R), deriv (qThetaC P) z / qThetaC P z)
        - (∮ z in C((0:ℂ), r), deriv (qThetaC P) z / qThetaC P z)
        = (∑ a ∈ S, (m a : ℂ)) * (2 * Real.pi * Complex.I) := by
  have hR : (0:ℝ) < R := lt_trans hr hrR
  obtain ⟨S, m, g, hg, hgV', hmpos, hSb, hEq⟩ :=
    qThetaC_factorisation_annulus P hP (r / 2) (2 * R) (by linarith) (by linarith)
  -- the working annulus, strictly larger than the contours on both sides
  set V : Set ℂ := {z : ℂ | r / 2 < ‖z‖ ∧ ‖z‖ < 2 * R} with hVdef
  have hVopen : IsOpen V := isOpen_openAnnulus
  have hgV : ∀ z ∈ V, g z ≠ 0 := by
    intro z hz; rw [hVdef] at hz; exact hgV' z hz.1 hz.2
  have hSVmem : ∀ a ∈ S, a ∈ V := by
    intro a ha; rw [hVdef]; exact hSb a ha
  -- every factor is a zero of `θ_P` …
  have hSzero : ∀ a ∈ S, qThetaC P a = 0 := by
    intro a ha
    have hval : qThetaC P a = (∏ b ∈ S, (a - b) ^ (m b)) * g a := hEq (hSb a ha)
    have hprod : (∏ b ∈ S, (a - b) ^ (m b)) = 0 :=
      Finset.prod_eq_zero ha (by rw [sub_self, zero_pow (hmpos a ha).ne'])
    rw [hval, hprod, zero_mul]
  -- … so no factor sits on either contour
  have hSne : ∀ a ∈ S, ‖a‖ ≠ r ∧ ‖a‖ ≠ R :=
    fun a ha => ⟨fun h => hnr a h (hSzero a ha), fun h => hnR a h (hSzero a ha)⟩
  refine ⟨S.filter (fun a => r < ‖a‖ ∧ ‖a‖ < R), m, fun a ha => (Finset.mem_filter.1 ha).2,
    fun a ha => hmpos a (Finset.mem_filter.1 ha).1,
    fun a ha => CircleIntegralFinsetSum.analyticOrderAt_eq_of_finset_factorisation hVopen hg hgV hSVmem hEq
      (Finset.mem_filter.1 ha).1, ?_, ?_⟩
  · -- the zeros in the annulus are exactly the filtered factors
    intro z hz1 hz2
    refine ⟨fun hzero => ?_, fun hzT => hSzero z (Finset.mem_filter.1 hzT).1⟩
    have hzV : z ∈ V := by rw [hVdef]; exact ⟨by linarith, by linarith⟩
    have hval : qThetaC P z = (∏ b ∈ S, (z - b) ^ (m b)) * g z := hEq hzV
    rw [hzero] at hval
    have hprod : (∏ b ∈ S, (z - b) ^ (m b)) = 0 :=
      (mul_eq_zero.1 hval.symm).resolve_right (hgV z hzV)
    obtain ⟨b, hbS, hb⟩ := Finset.prod_eq_zero_iff.1 hprod
    have hzb : z = b := sub_eq_zero.1 ((pow_eq_zero_iff (hmpos b hbS).ne').1 hb)
    subst hzb
    exact Finset.mem_filter.2 ⟨hbS, hz1, hz2⟩
  · -- the argument principle, transferred from the factorisation to `θ_P` itself
    have hAsub : closedBall (0:ℂ) R \ ball (0:ℂ) r ⊆ V := by
      rintro z ⟨hz1, hz2⟩
      simp only [mem_closedBall, dist_zero_right] at hz1
      simp only [mem_ball, dist_zero_right, not_lt] at hz2
      rw [hVdef]
      exact ⟨by linarith, by linarith⟩
    have hap := argumentPrinciple_annulus_filter g S m r R hr hrR hVopen hAsub hg hgV hSne
    have htrans : ∀ s : ℝ, 0 ≤ s → sphere (0:ℂ) s ⊆ V →
        (∮ z in C((0:ℂ), s), deriv (fun w => (∏ a ∈ S, (w - a) ^ (m a)) * g w) z
            / ((∏ a ∈ S, (z - a) ^ (m a)) * g z))
          = ∮ z in C((0:ℂ), s), deriv (qThetaC P) z / qThetaC P z := by
      intro s hs hsub
      refine circleIntegral.integral_congr hs fun z hz => ?_
      have hzV : z ∈ V := hsub hz
      have hev : qThetaC P =ᶠ[𝓝 z] (fun w => (∏ a ∈ S, (w - a) ^ (m a)) * g w) :=
        Filter.eventuallyEq_of_mem (hVopen.mem_nhds hzV) hEq
      have hval : qThetaC P z = (∏ a ∈ S, (z - a) ^ (m a)) * g z := hEq hzV
      rw [hev.deriv_eq, hval]
    have hsphR : sphere (0:ℂ) R ⊆ V := by
      intro z hz
      simp only [mem_sphere, dist_zero_right] at hz
      rw [hVdef]
      exact ⟨by rw [hz]; linarith, by rw [hz]; linarith⟩
    have hsphr : sphere (0:ℂ) r ⊆ V := by
      intro z hz
      simp only [mem_sphere, dist_zero_right] at hz
      rw [hVdef]
      exact ⟨by rw [hz]; linarith, by rw [hz]; linarith⟩
    rw [htrans R hR.le hsphR, htrans r hr.le hsphr] at hap
    exact hap

end QOU.QBeta.C1Poles
