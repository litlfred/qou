import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.Defs
import QOU.Core.CutLimit
import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.CoeffAtInfinityBound
import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.KroneckerCoeffSummable
import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.CoeffAtZeroBound

/-!
# `GaroufalidisWheelerHypergeometricConnection`, step 60 of 61: `series_located`

One archimedean step per module; the overview is in
`GaroufalidisWheelerHypergeometricConnection.lean`.

Archimedean step: T2 series_located
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection

open Finset Filter Topology
open MathlibExt.QEulerSeries QOU.QCalculus.QPartialFractions
open MathlibExt.QPochhammerTheta (jacobiTheta jacobiThetaTerm jacobiTheta_div_q jacobiTheta_one qPochInf)
open QOU.Core.QGammaTower (cPoch)
open QOU.Core.QPochhammerThetaTerm (tri tri_sub_one)
open QOU.QCalculus.GaroufalidisWheelerSlash (e e_add e_ne_zero)
open QOU.QCalculus.GaroufalidisWheelerConnection (differentiable_e pochInf_eq_zero theta_diff
  theta_product theta_shift)
open QOU.QCalculus.GaroufalidisWheelerHypergeometric
open QOU.Core.CutLimit (ConvergesTo convergesTo_of_tendstoEps)

variable {ι : Type*} [Fintype ι]

/-- The four series defined here are located: the partial sums, read through any continuous real
functional `φ` (for instance the real or the imaginary part), converge to `φ` of the sum as a cut.
The two sums over `ℤ` take the terms `k` and `−k−1` together. -/
theorem series_located (φ : ℂ →L[ℝ] ℝ) {q : ℂ} {a b : ι → ℂ} (G : Generic q a b) :
    (∀ A : ℂ, A ≠ 0 → (∀ s : ℤ, 1 - A * q ^ s ≠ 0) → ∀ m : ℤ,
      ConvergesTo (fun N => φ (∑ k ∈ range N, (thetaCoeff q k * (1 - A * q ^ (m - k))⁻¹ +
        thetaCoeff q (-((k : ℤ) + 1)) * (1 - A * q ^ (m - -((k : ℤ) + 1)))⁻¹))) (φ (kroneckerCoeff q A m))) ∧
    (∀ A : ℂ, A ≠ 0 → (∀ s : ℤ, 1 - A * q ^ s ≠ 0) →
      ConvergesTo (fun N => φ (∑ k ∈ range N,
        ((if (k : ℤ) = 0 then 0 else thetaCoeff q k * (1 - A * q ^ (0 - (k : ℤ)))⁻¹) +
        if -((k : ℤ) + 1) = 0 then 0 else
          thetaCoeff q (-((k : ℤ) + 1)) * (1 - A * q ^ (0 - -((k : ℤ) + 1)))⁻¹))) (φ (kroneckerTail q A))) ∧
    ((∀ i (n : ℕ), 1 - b i * q ^ n ≠ 0) → ∀ t : ℂ, ‖t‖ < 1 →
      ConvergesTo (fun N => φ (∑ k ∈ range N, (∏ i, cPoch q (a i) k) / (∏ i, cPoch q (b i) k) * t ^ k))
        (φ (seriesAtZero q a b t))) ∧
    ∀ j (s : ℂ), ‖s‖ < 1 →
      ConvergesTo (fun N => φ (∑ m ∈ range N, coeffAtInfinity q a b j m * s ^ m)) (φ (seriesAtInfinity q a b j s)) := by
  have key : ∀ {f : ℕ → ℂ} {L : ℂ}, HasSum f L →
      ConvergesTo (fun n => φ (∑ k ∈ range n, f k)) (φ L) := by
    intro f L hf
    refine convergesTo_of_tendstoEps fun ε hε => ?_
    have h := (φ.continuous.tendsto _).comp hf.tendsto_sum_nat
    obtain ⟨N, hN⟩ := Metric.tendsto_atTop.1 h ε hε
    exact ⟨N, fun n hn => hN n hn⟩
  have pw : ∀ {c : ℕ → ℂ} {C : ℝ}, (∀ k, ‖c k‖ ≤ C) → ∀ {t : ℂ}, ‖t‖ < 1 →
      Summable fun k => c k * t ^ k := by
    intro c C hc t ht
    refine Summable.of_norm_bounded ((summable_geometric_of_lt_one (norm_nonneg t) ht).mul_left C)
      fun k => ?_
    rw [norm_mul, norm_pow]
    exact mul_le_mul_of_nonneg_right (hc k) (by positivity)
  refine ⟨fun A h0 hA m => key ?_, fun A h0 hA => key ?_, fun hb t ht => ?_, fun j s hs => ?_⟩
  · exact (kroneckerCoeff_summable G.q0 G.q1 h0 hA m).hasSum.nat_add_neg_add_one
  · have h : Summable fun i : ℤ => if i = 0 then 0 else thetaCoeff q i * (1 - A * q ^ (0 - i))⁻¹ := by
      refine ((kroneckerCoeff_summable G.q0 G.q1 h0 hA 0).indicator {i | i ≠ 0}).congr fun i => ?_
      by_cases hi : i = 0 <;> simp [Set.indicator, hi]
    exact h.hasSum.nat_add_neg_add_one
  · obtain ⟨C, hC⟩ := coeffAtZero_bound (a := a) G.q1 hb
    exact key (pw hC ht).hasSum
  · obtain ⟨C, _, hC⟩ := coeffAtInfinity_bound G j
    exact key (pw hC hs).hasSum

end QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection
