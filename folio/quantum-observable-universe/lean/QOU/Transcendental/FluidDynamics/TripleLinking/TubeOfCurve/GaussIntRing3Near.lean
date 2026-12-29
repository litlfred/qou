import QOU.Transcendental.FluidDynamics.TripleLinking.TubeOfCurve.ClosedCurveRing3
import QOU.Transcendental.FluidDynamics.TripleLinking.TubeOfCurve.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.TubeOfCurve.DotCrossEq
import QOU.Transcendental.FluidDynamics.TripleLinking.TubeOfCurve.NormRing3Sub

/-!
# The circle around a regular curve has the linking number one: `gaussInt_ring3_near`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.TubeOfCurve`.

Archimedean step: T2 `gaussInt_ring3_near`

-- Ref: C. F. Gauss, linking integral; [dgkmsv2009] §2.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3

namespace QOU.TripleLinking

/-- **The circle around a regular curve links it once.** -/
lemma gaussInt_ring3_near {ξ : ℝ → E3} (hξ : ClosedCurve 1 ξ) {s₀ : ℝ} (h0 : s₀ ∈ Ioo (0 : ℝ) 1) {T N M : E3} (hd : HasDerivAt ξ T s₀) (hN : N ⬝ᵥ N = 1)
    (hT : 0 < det3 T N M) {S : Set ℝ} (hS : ∀ s ∈ S, det3 (ξ s - ξ s₀) N M = 0 → s = s₀) {δ ρ : ℝ} (hρ : 0 < ρ) (h : ρ * (‖N‖ + ‖M‖) < δ)
    (hf : ∀ s ∈ Icc (0 : ℝ) 1, s ∉ S → ∀ c ≥ (0 : ℝ), δ ≤ ‖ξ s + c • N - ξ s₀‖) (hdis : ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1, ξ s ≠ ring3 (ξ s₀) N M ρ t) :
    gaussInt 1 1 ξ (ring3 (ξ s₀) N M ρ) = 1 := by
  have hm : HasDerivAt (ring3 (ξ s₀) N M ρ) ((2 * π * ρ) • M) (1 / 2) := by
    have h1 : HasDerivAt (fun s : ℝ => π + 2 * π * s) (2 * π) (1 / 2) := by
      simpa using ((hasDerivAt_id (1 / 2 : ℝ)).const_mul (2 * π)).const_add π
    have h2 := (((h1.cos.const_mul ρ).smul_const N).const_add (ξ s₀)).add ((h1.sin.const_mul ρ).smul_const M)
    have e : π + 2 * π * (1 / 2) = 2 * π := by ring
    rw [e, sin_two_pi, cos_two_pi] at h2
    convert h2 using 1
    all_goals try (funext w; rfl)
    all_goals (try simp) <;> ring_nf
  have key := gaussInt_eq_sum_crossings hξ (closedCurve_ring3 (ξ s₀) N M ρ) hdis hN (X := {(s₀, 1 / 2)}) (fun s hs t ht => ?_) (fun p hp => ?_)
    (fun p hp => ?_) fun p hp => ?_
  · rw [key, Finset.sum_singleton, hd.deriv, hm.deriv, dot_cross_eq]
    have : det3 N ((2 * π * ρ) • M) T = 2 * π * ρ * det3 T N M := by simp only [det3, Pi.smul_apply, smul_eq_mul]; ring
    rw [this, sign_pos (by positivity)]; simp
  · rw [Finset.mem_singleton, Prod.mk.injEq]
    constructor
    · rintro ⟨c, hc, e⟩
      have sS : s ∈ S := by
        by_contra hs'
        have h1 := hf s hs hs' c hc
        rw [← e] at h1
        exact absurd (h1.trans (norm_ring3_sub _ _ _ hρ.le _)) (not_le.2 h)
      have e' : ξ s - ξ s₀ = (ρ * cos (π + 2 * π * t) - c) • N + (ρ * sin (π + 2 * π * t)) • M := by
        rw [ring3] at e
        rw [sub_smul, ← add_right_cancel_iff (a := c • N), ← add_right_cancel_iff (a := ξ s₀)]
        rw [show ξ s - ξ s₀ + c • N + ξ s₀ = ξ s + c • N by abel, ← e]; abel
      obtain rfl := hS s sS (by rw [e', det3_add, det3_smul, det3_smul, det3_left, det3_right, mul_zero, mul_zero, add_zero])
      refine ⟨rfl, ?_⟩
      rw [sub_self] at e'
      have hT' : det3 T N M ≠ 0 := hT.ne'
      have a1 : (ρ * cos (π + 2 * π * t) - c) * det3 T N M = 0 := by
        have := congrArg (fun v => det3 v M T) e'
        simp only [det3_add, det3_smul, det3_left] at this
        have z : det3 (0 : E3) M T = 0 := by simp [det3]
        rw [z, det3_cycle] at this; linarith
      have a2 : ρ * sin (π + 2 * π * t) * det3 T N M = 0 := by
        have := congrArg (fun v => det3 v T N) e'
        simp only [det3_add, det3_smul, det3_right] at this
        have z : det3 (0 : E3) T N = 0 := by simp [det3]
        rw [z, ← det3_cycle] at this; linarith
      have b1 : ρ * cos (π + 2 * π * t) = c := by linarith [(mul_eq_zero.1 a1).resolve_right hT']
      have b2 : sin (π + 2 * π * t) = 0 := (mul_eq_zero.1 ((mul_eq_zero.1 a2).resolve_right hT')).resolve_left hρ.ne'
      have b3 : 0 ≤ cos (π + 2 * π * t) := by by_contra hc'; have := mul_neg_of_pos_of_neg hρ (not_le.1 hc'); linarith
      have b4 : cos (π + 2 * π * t) = 1 := by
        have := cos_sq_add_sin_sq (π + 2 * π * t)
        rw [b2] at this
        nlinarith
      obtain ⟨k, hk⟩ := (cos_eq_one_iff _).1 b4
      have k1 : (k : ℝ) = 1 / 2 + t := mul_right_cancel₀ (by positivity : 2 * π ≠ 0) (by rw [hk]; ring)
      have k2 : (0 : ℝ) < k := by linarith [ht.1]
      have k3 : (k : ℝ) < 2 := by linarith [ht.2]
      have : k = 1 := by have : 0 < k := by exact_mod_cast k2
                         have : k < 2 := by exact_mod_cast k3
                         omega
      rw [this] at k1; push_cast at k1; linarith
    · rintro ⟨rfl, rfl⟩
      refine ⟨ρ, hρ.le, ?_⟩
      have e : π + 2 * π * (1 / 2) = 2 * π := by ring
      rw [ring3, e, sin_two_pi, cos_two_pi]; simp
  · rw [Finset.mem_singleton.1 hp]; exact ⟨h0, by norm_num, by norm_num⟩
  · rw [Finset.mem_singleton.1 hp]; exact ⟨hd.differentiableAt, hm.differentiableAt⟩
  · rw [Finset.mem_singleton.1 hp, hd.deriv, hm.deriv, dot_cross_eq]
    have : det3 N ((2 * π * ρ) • M) T = 2 * π * ρ * det3 T N M := by simp only [det3, Pi.smul_apply, smul_eq_mul]; ring
    rw [this]; positivity

end QOU.TripleLinking
