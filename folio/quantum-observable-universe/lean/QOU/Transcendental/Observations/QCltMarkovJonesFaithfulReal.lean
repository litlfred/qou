import QOU.Observations.QCltMarkovJonesFaithful
import QOU.Transcendental.Observations.QCltMarkovJonesLawS
import QOU.Transcendental.Observations.QCltMarkovJonesLawS.LawSEqJones

/-!
# Transcendental Measure-Theoretic Layer of `QCltMarkovJonesFaithful`

Isolates the real spectral polynomial `exists_ann_TLFin` and unconditional Berry–Esseen law
`lawS_kolmogorov_unconditional` behind `QOU/Transcendental/` (`qou-dk7p`), building on the
ordered-field faithfulness theorems in `QOU.Observations.QCltMarkovJonesFaithful`.

-- Ref: [jones1983] https://doi.org/10.1007/BF01389127; [wenzl1988]
-/

namespace QOU.Observations.QCltMarkovJonesFaithful

open Polynomial Finset MeasureTheory ProbabilityTheory
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.HeckeTemperleyLieb.TLSpinChainMarkov
open QOU.Observations.QCltMarkovSecondMoment QOU.Observations.QCltMarkovSpectralMeasure
open QOU.Observations.QCltMarkovJonesSymmetric QOU.Observations.QCltMarkovJonesLawS
open QOU.Observations.QCltMarkovCumulantsGeneral QOU.Observations.QCltBerryEsseenCited
open QOU.Observations.QCltMarkovCumulantBound

section JonesReal

variable {q : ℝ} (hq : 0 < q) {δ : ℝ} (hδ : δ = q + q⁻¹)

/-- **The matrix spin-chain representation `rep` of `TL_{n+1}(δ)` over `ℝ` is faithful.** -/
theorem rep_injective (n : ℕ) : Function.Injective (rep hq hδ n) := by
  rw [injective_iff_map_eq_zero]
  intro x hx
  have hqi : q * q⁻¹ = 1 := mul_inv_cancel₀ hq.ne'
  have hδ0 : δ ≠ 0 := QCltMarkovJonesFaithful.delta_ne_zero hq hqi hδ
  have hε : δ * δ⁻¹ = 1 := mul_inv_cancel₀ hδ0
  have hu : ∀ k ≤ n, IsUnit (qint δ (k + 1)) := fun k _ =>
    (qint_ne_zero (QCltMarkovJonesFaithful.two_le_delta hq hqi hδ) (by omega)).isUnit
  set T := spinMarkovTower hqi hδ hε
  refine nondegenerate_jones hq hqi hδ hε T n hu x fun y => ?_
  rw [QOU.Core.SpinChainSymmetric.tau_eq_trS hqi hδ hε T, map_mul,
    show spinRepQ hqi hδ n x = 0 from hx, zero_mul, map_zero]

include hq hδ in
/-- **`hann` inside `TL_{n+1}(δ)`.** Some finite `Λ ⊂ ℝ` annihilates `S_n`. -/
theorem exists_ann_TLFin (n : ℕ) :
    ∃ Λ : Finset ℝ, aeval (S (δ := δ) δ⁻¹ n) (Lagrange.nodal Λ id) = 0 := by
  obtain ⟨Λ, hΛ⟩ := exists_ann hq hδ (n := n)
  refine ⟨Λ, rep_injective hq hδ n ?_⟩
  rw [← aeval_algHom_apply, map_zero]
  exact hΛ

include hq hδ in
/-- **Berry–Esseen for `lawS`, conditional only on the cited `FMNCorollary30`.** -/
theorem lawS_kolmogorov_unconditional (hFMN : FMNCorollary30) (T : MarkovTower δ δ⁻¹)
    {n : ℕ} (hn : 1 ≤ n) :
    ∃ Λ : Finset ℝ, aeval (S (δ := δ) δ⁻¹ n) (Lagrange.nodal Λ id) = 0 ∧
      IsProbabilityMeasure (lawS T n Λ) ∧ (∀ k : ℕ, ∫ x, x ^ k ∂(lawS T n Λ) = mom T n k) ∧
      ∀ a : ℝ, |(lawS T n Λ).real (Set.Iic (a * √(n * (δ * δ⁻¹ - δ⁻¹ ^ 2))))
          - (gaussianReal 0 1).real (Set.Iic a)|
        ≤ (7636 / 100 : ℝ) * AB δ δ⁻¹ ^ 3 / (√((δ * δ⁻¹ - δ⁻¹ ^ 2) / 12)) ^ 3 * √(12 / n) := by
  obtain ⟨Λ, hΛ⟩ := exists_ann_TLFin hq hδ n
  exact ⟨Λ, hΛ, lawS_kolmogorov_jones' hq hδ T hFMN hΛ hn⟩

end JonesReal

end QOU.Observations.QCltMarkovJonesFaithful
