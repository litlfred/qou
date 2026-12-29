import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.Probability.IdentDistrib
import Mathlib.Probability.Independence.InfinitePi
import MathlibExt.InjectionMeasurable
import MathlibExt.InjectionPairs
import MathlibExt.PairPatternWords
import MathlibExt.TruncatedEdgeProduct
import QOU.Transcendental.Analysis.BlitvicTwoParameterClt
import QOU.Transcendental.Analysis.BlitvicTwoParameterClt.IntegrableEdgeFactor
import QOU.Transcendental.Analysis.BlitvicTwoParameterClt.IntegralEdgeFactor
import QOU.Transcendental.Analysis.BlitvicTwoParameterClt.MapCoefficients
import QOU.Transcendental.Analysis.BlitvicTwoParameterClt.TendstoMoment
import QOU.Transcendental.MathlibExt.InjectionStrongLaw.Defs
import QOU.Transcendental.MathlibExt.InjectionStrongLaw.InjSumTendsto

/-!
# Blitvić's two-parameter central limit theorem

Archimedean step: T3 `blitvic_theorem_2`

-- Ref: [blitvic2012-clt] §3, proof of Theorem 2 (arXiv:1205.4003v1)
-/

open MeasureTheory ProbabilityTheory Filter Topology
open InjectionPairs PairPartitionWeight PairPatternWords InjectionStrongLaw

namespace QOU.Transcendental.Analysis.BlitvicTwoParameterClt

/-- **Blitvić (2014), Theorem 2: the two-parameter non-commutative central limit theorem.** Let
`μ(i,j)`, `i < j`, be i.i.d. non-vanishing real variables with `E μ = q t⁻¹` and `E μ² = 1`, `t > 0`,
and let `b` satisfy Condition 2 and the commutation relation (10) with the coefficients filled in from
`μ` by (8)–(9). Then almost surely every mixed moment of `S_N` of odd length tends to `0`, and every
mixed moment of length `2n` tends to `∑_V q^{cross V} t^{nest V} ∏ φ(b^{ε(w)} b^{ε(z)})`, summed over
the pair partitions `V` of `[2n]`.
Cited result: arxiv-1205.4003v1#theorem:2 -/
theorem blitvic_theorem_2 {A : Type*} [Ring A] [StarRing A] [Algebra ℂ A] [StarModule ℂ A]
    {Ω : Type*} [MeasurableSpace Ω] {P : MeasureTheory.Measure Ω} [IsProbabilityMeasure P] {q t : ℝ}
    {μ : ℕ → ℕ → Ω → ℝ} {φ : A →ₗ[ℂ] ℂ} {b : Ω → ℕ → A} (ht : 0 < t)
    (hind : iIndepFun (fun p : {p : ℕ × ℕ // p.1 < p.2} => μ p.1.1 p.1.2) P)
    (hid : ∀ i j, i < j → IdentDistrib (μ i j) (μ 0 1) P P)
    (hμ : ∀ i j ω, i < j → μ i j ω ≠ 0) (hi1 : Integrable (μ 0 1) P)
    (hi2 : Integrable (fun ω => μ 0 1 ω ^ 2) P) (hE1 : ∫ ω, μ 0 1 ω ∂P = q * t⁻¹)
    (hE2 : ∫ ω, μ 0 1 ω ^ 2 ∂P = 1) (hφ : φ 1 = 1) (hb : ∀ ω, Condition2 φ (b ω))
    (hc : ∀ ω, Commutation (fill t fun i j => μ i j ω) (b ω)) :
    ∀ᵐ ω ∂P, ∀ n : ℕ,
      (∀ ε : Fin (2 * n + 1) → Bool,
        Tendsto (fun N => moment φ (b ω) N ε) atTop (𝓝 0)) ∧
      (∀ ε : Fin (2 * n) → Bool,
        Tendsto (fun N => moment φ (b ω) N ε) atTop (𝓝 (wickSum q t φ (b ω) ε))) := by
  have hm01 : AEMeasurable (μ 0 1) P := hi1.aemeasurable
  let ν := P.map (μ 0 1)
  haveI : IsProbabilityMeasure ν := Measure.isProbabilityMeasure_map_iff hm01 |>.mpr inferInstance
  have h1 : Integrable (fun x : ℝ => x) ν :=
    (integrable_map_measure aestronglyMeasurable_id hm01).2 hi1
  have h2 : Integrable (fun x : ℝ => x ^ 2) ν :=
    (integrable_map_measure (by fun_prop) hm01).2 hi2
  have e1 : ∫ x : ℝ, x ∂ν = q * t⁻¹ := (integral_map hm01 (by fun_prop)).trans hE1
  have e2 : ∫ x : ℝ, x ^ 2 ∂ν = 1 := (integral_map hm01 (by fun_prop)).trans hE2
  have hQ : ∀ᵐ y ∂(arrayLaw ν), ∀ (m : ℕ) (V : Equiv.Perm (Fin m)), Tendsto (fun N : ℕ =>
      (∑ g ∈ injections (Opener V) N, edgeProd (edgeFactor V t) g fun e => y (edgeLabel g e)) / (N : ℝ) ^ Fintype.card (Opener V))
        atTop (𝓝 (∏ e : Edge (Opener V), edgeMean V q t e.1.1.1 e.1.2.1)) :=
    ae_all_iff.2 fun m => ae_all_iff.2 fun V =>
      injSum_tendsto (measurable_edgeFactor V t) (integrable_edgeFactor h1 h2 V t) _ (integral_edgeFactor ht e1 e2 V)
  obtain ⟨hX, hlaw⟩ := map_coefficients hind hid
  replace hlaw : P.map (fun ω (s : OffDiagPair) => μ (orderedPair s).1.1 (orderedPair s).1.2 ω) = arrayLaw ν := hlaw
  rw [← hlaw] at hQ
  filter_upwards [ae_of_ae_map hX hQ] with ω hω
  have key {m : ℕ} (ε : Fin m → Bool) := tendsto_moment ht (fun i j hij => hμ i j ω hij) hφ (hb ω)
    (hc ω) ε fun V => hω m V
  intro n
  refine ⟨fun ε => ?_, fun ε => key ε⟩
  have h := key ε
  rwa [Finset.sum_eq_zero fun V hV => ?_] at h
  have := two_mul_card_opener (Finset.mem_filter.1 hV).2
  omega

end QOU.Transcendental.Analysis.BlitvicTwoParameterClt
