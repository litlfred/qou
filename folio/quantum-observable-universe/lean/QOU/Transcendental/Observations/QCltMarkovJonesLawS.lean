import QOU.Transcendental.Observations.QCltMarkovJonesLawS.LawSKolmogorovJonesPrime
import QOU.Transcendental.Observations.QCltMarkovJonesPositivity.JonesKolmogorovOfTwoLe
import QOU.Core.LagrangeSpectralWeight

/-!
# The law of `S_n` in `TL_{n+1}(δ)` is the spin-chain law, at the Jones parameter

`QCltMarkovSpectralMeasure.lawS T n Λ = Σ_{λ∈Λ} τ_n(P_λ) δ_λ` is the candidate law of `S_n`
built inside `TLFin`, and `QCltMarkovJonesPositivity.exists_law_jones` builds a law on the
matrix side, `specMeasure (trM q δ n) (sMat …) Λ'`, from the eigenvalues `Λ'` of `sMat`. This
file identifies the two.

Generic (real algebras `A`, `B`, linear `φ`, `ψ`, `s ∈ A`):

* `specMeasure_algHom`: if `φ = ψ ∘ ρ` for an algebra map `ρ : A → B`, then
  `specMeasure φ s Λ = specMeasure ψ (ρ s) Λ`, for **every** `Λ` (no hypothesis).
* `aeval_basis_eq_zero`, `aeval_basis_eq`: if `Λ₁` and `Λ₂` both annihilate `s`, the Lagrange
  projector `P_λ` of `λ ∈ Λ₁ \ Λ₂` is `0`, and for `λ ∈ Λ₁ ∩ Λ₂` it does not depend on `Λ_i`.
* `specMeasure_indep`: so the spectral law does not depend on the annihilating `Λ`.

At `q > 0`, `δ = q + q⁻¹`, `ε = δ⁻¹`, `T : MarkovTower δ δ⁻¹`:

* `lawS_eq_specMeasure_jones`: `lawS T n Λ = specMeasure (trM q δ n) (sMat …) Λ` for every
  `Λ` (from `tau_eq_trM`, `rep` an algebra map).
* `ann_sMat_of_ann`: `hann` in `TLFin` implies `Λ` annihilates `sMat`.
* **`lawS_eq_jones`**: under `hann`, `lawS T n Λ` equals the spin-chain law
  `specMeasure (trM q δ n) (sMat …) Λ'` for **any** `Λ'` annihilating `sMat`, in particular
  the law of `exists_law_jones`.
* `lawS_indep_jones`: under `hann` for `Λ₁` and `Λ₂`, `lawS T n Λ₁ = lawS T n Λ₂`.
* `lawS_isProb_jones`: under `hann`, `lawS T n Λ` is a probability measure (`hpos` discharged).
* `lawS_kolmogorov_jones'`: under `hann`, `lawS T n Λ` is a probability law with moments
  `τ_n(S_n^k)` satisfying the Berry–Esseen bound, assuming only the cited `FMNCorollary30`.

## What is NOT proved

* `hann` for `S_n` inside `TL_{n+1}(δ)` is not proved here; `QCltMarkovJonesFaithful` proves it
  (`exists_ann_TLFin`) and gives `lawS_kolmogorov_unconditional`.
* `FMNCorollary30` is an explicit hypothesis here; it is proved, and removed from these
  bounds, in `QCltFMN`.

No `sorry`, no axiom, no empirical input.

-- Ref: [jones1983] https://doi.org/10.1007/BF01389127

This file is split into a chain under `QCltMarkovJonesLawS/` (strangler ratchet
`transcendental-per-theorem`): each chain module carries one archimedean step. This root
holds the declarations other ratchets count and the ones on their dependency paths; the steps after it import it, so import the chain end for the whole file.
Names and namespaces are unchanged.

-/

namespace QOU.Observations.QCltMarkovJonesLawS
open Polynomial Finset MeasureTheory ProbabilityTheory
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.Observations.QCltMarkovSecondMoment QOU.Observations.QCltMarkovSpectralMeasure
open QOU.Observations.QCltMarkovJonesSymmetric QOU.Observations.QCltMarkovJonesPositivity
open QOU.Observations.QCltMarkovCumulantsGeneral QOU.Observations.QCltBerryEsseenCited
open QOU.Observations.QCltMarkovCumulantBound
open QOU.Core.LagrangeSpectralWeight (specWeight_eq_zero_of_not_mem specWeight_indep)
section Generic
variable {A : Type*} [Ring A] [Algebra ℝ A] (φ : A →ₗ[ℝ] ℝ)
variable {s : A} {Λ₁ Λ₂ : Finset ℝ}

end Generic

/-! ## 2. The Temperley–Lieb law at the Jones parameter -/

section Jones

variable {q : ℝ} (hq : 0 < q) {δ : ℝ} (hδ : δ = q + q⁻¹) (T : MarkovTower δ δ⁻¹)

/-- `τ_n(P_λ) = trM(P_λ(sMat))`, for every `Λ` and `λ`. -/
theorem wS_eq_specWeight_jones (n : ℕ) (Λ : Finset ℝ) (l : ℝ) :
    wS T n Λ l = specWeight (trM q δ n) (sMat hq hδ n) Λ l :=
  specWeight_algHom (T.τ n) (rep hq hδ n) (trM q δ n) (QOU.Core.SpinChainSymmetric.tau_eq_trS (mul_inv_cancel₀ hq.ne') hδ
      (mul_inv_cancel₀ (delta_ne_zero hq hq.ne'.isUnit (hδ.trans (by rw [Ring.inverse_eq_inv])))) T) _ Λ l

variable {n : ℕ} {Λ : Finset ℝ}

omit T in
/-- Annihilation in `TLFin` passes to the matrix `sMat`. -/
theorem ann_sMat_of_ann (hann : aeval (S (δ := δ) δ⁻¹ n) (Lagrange.nodal Λ id) = 0) :
    aeval (sMat hq hδ n) (Lagrange.nodal Λ id) = 0 := by
  rw [sMat, aeval_algHom_apply, hann, map_zero]
end Jones
end QOU.Observations.QCltMarkovJonesLawS
