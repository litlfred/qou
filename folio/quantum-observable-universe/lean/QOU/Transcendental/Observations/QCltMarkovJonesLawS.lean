import QOU.Transcendental.Observations.QCltMarkovJonesPositivity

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
* `FMNCorollary30` stays a cited hypothesis.

No `sorry`, no axiom, no empirical input.

-- Ref: [jones1983] https://doi.org/10.1007/BF01389127
-/

namespace QOU.Observations.QCltMarkovJonesLawS

open Polynomial Finset MeasureTheory ProbabilityTheory
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.Observations.QCltMarkovSecondMoment QOU.Observations.QCltMarkovSpectralMeasure
open QOU.Observations.QCltMarkovJonesSymmetric QOU.Observations.QCltMarkovJonesPositivity
open QOU.Observations.QCltMarkovCumulantsGeneral QOU.Observations.QCltBerryEsseenCited
open QOU.Observations.QCltMarkovCumulantBound

/-! ## 1. Generic facts about spectral laws -/

section Generic

variable {A : Type*} [Ring A] [Algebra ℝ A] (φ : A →ₗ[ℝ] ℝ)

/-- Spectral weights transport along an algebra map intertwining the functionals. -/
theorem specWeight_algHom {B : Type*} [Ring B] [Algebra ℝ B] (ρ : A →ₐ[ℝ] B) (ψ : B →ₗ[ℝ] ℝ)
    (hφ : ∀ x, φ x = ψ (ρ x)) (s : A) (Λ : Finset ℝ) (l : ℝ) :
    specWeight φ s Λ l = specWeight ψ (ρ s) Λ l := by
  rw [specWeight, specWeight, hφ, aeval_algHom_apply]

/-- **Spectral laws transport along an algebra map intertwining the functionals.** -/
theorem specMeasure_algHom {B : Type*} [Ring B] [Algebra ℝ B] (ρ : A →ₐ[ℝ] B)
    (ψ : B →ₗ[ℝ] ℝ) (hφ : ∀ x, φ x = ψ (ρ x)) (s : A) (Λ : Finset ℝ) :
    specMeasure φ s Λ = specMeasure ψ (ρ s) Λ := by
  unfold specMeasure
  congr 1
  funext l
  exact specWeight_algHom φ ρ ψ hφ s Λ l

variable {s : A} {Λ₁ Λ₂ : Finset ℝ}

theorem basis_self {Λ : Finset ℝ} {l : ℝ} (hl : l ∈ Λ) : (Lagrange.basis Λ id l).eval l = 1 :=
  Lagrange.eval_basis_self (v := id) (Set.injOn_id _) hl

theorem basis_ne {Λ : Finset ℝ} {l m : ℝ} (hm : m ∈ Λ) (hml : m ≠ l) :
    (Lagrange.basis Λ id l).eval m = 0 :=
  Lagrange.eval_basis_of_ne (v := id) (Ne.symm hml) hm

omit φ in
/-- If `Λ₁` and `Λ₂` both annihilate `s`, the projector of `λ ∈ Λ₁ \ Λ₂` vanishes:
`0 = P_λ · nodal_{Λ₂}(s) = nodal_{Λ₂}(λ) P_λ` with `nodal_{Λ₂}(λ) ≠ 0`. -/
theorem aeval_basis_eq_zero (h₁ : aeval s (Lagrange.nodal Λ₁ id) = 0)
    (h₂ : aeval s (Lagrange.nodal Λ₂ id) = 0) {l : ℝ} (hl : l ∈ Λ₁) (hl2 : l ∉ Λ₂) :
    aeval s (Lagrange.basis Λ₁ id l) = 0 := by
  have h := aeval_eq_sum h₁ (Lagrange.basis Λ₁ id l * Lagrange.nodal Λ₂ id)
  rw [map_mul, h₂, mul_zero, sum_eq_single l] at h
  · rw [eval_mul, basis_self hl, one_mul] at h
    have hne : (Lagrange.nodal Λ₂ id).eval l ≠ 0 := by
      rw [Lagrange.eval_nodal]
      exact prod_ne_zero_iff.2 fun m hm => sub_ne_zero.2 fun h => hl2 (by simpa [h] using hm)
    exact (smul_eq_zero.1 h.symm).resolve_left hne
  · intro b hb hbl
    rw [eval_mul, basis_ne hb hbl, zero_mul, zero_smul]
  · intro h'; exact absurd hl h'

omit φ in
/-- If `Λ₁` and `Λ₂` both annihilate `s`, the projector of `λ ∈ Λ₁ ∩ Λ₂` is the same for
both. -/
theorem aeval_basis_eq (h₁ : aeval s (Lagrange.nodal Λ₁ id) = 0)
    (h₂ : aeval s (Lagrange.nodal Λ₂ id) = 0) {l : ℝ} (hl1 : l ∈ Λ₁) (hl2 : l ∈ Λ₂) :
    aeval s (Lagrange.basis Λ₁ id l) = aeval s (Lagrange.basis Λ₂ id l) := by
  rw [aeval_eq_sum h₂ (Lagrange.basis Λ₁ id l), sum_eq_single l]
  · rw [basis_self hl1, one_smul]
  · intro m hm hml
    by_cases hm1 : m ∈ Λ₁
    · rw [basis_ne hm1 hml, zero_smul]
    · rw [aeval_basis_eq_zero h₂ h₁ hm hm1, smul_zero]
  · intro h; exact absurd hl2 h

theorem specMeasure_eq_inter (h₁ : aeval s (Lagrange.nodal Λ₁ id) = 0)
    (h₂ : aeval s (Lagrange.nodal Λ₂ id) = 0) :
    specMeasure φ s Λ₁ =
      ∑ l ∈ Λ₁ ∩ Λ₂, ENNReal.ofReal (specWeight φ s Λ₁ l) • Measure.dirac l := by
  rw [specMeasure, atomic]
  refine (sum_subset inter_subset_left fun l hl hn => ?_).symm
  have h2 : l ∉ Λ₂ := fun h => hn (mem_inter.2 ⟨hl, h⟩)
  rw [specWeight, aeval_basis_eq_zero h₁ h₂ hl h2, map_zero, ENNReal.ofReal_zero, zero_smul]

/-- **The spectral law does not depend on the annihilating set.** -/
theorem specMeasure_indep (h₁ : aeval s (Lagrange.nodal Λ₁ id) = 0)
    (h₂ : aeval s (Lagrange.nodal Λ₂ id) = 0) : specMeasure φ s Λ₁ = specMeasure φ s Λ₂ := by
  rw [specMeasure_eq_inter φ h₁ h₂, specMeasure_eq_inter φ h₂ h₁, inter_comm]
  refine sum_congr rfl fun l hl => ?_
  rw [mem_inter] at hl
  rw [specWeight, specWeight, aeval_basis_eq h₂ h₁ hl.1 hl.2]

end Generic

/-! ## 2. The Temperley–Lieb law at the Jones parameter -/

section Jones

variable {q : ℝ} (hq : 0 < q) {δ : ℝ} (hδ : δ = q + q⁻¹) (T : MarkovTower δ δ⁻¹)

/-- `τ_n(P_λ) = trM(P_λ(sMat))`, for every `Λ` and `λ`. -/
theorem wS_eq_specWeight_jones (n : ℕ) (Λ : Finset ℝ) (l : ℝ) :
    wS T n Λ l = specWeight (trM q δ n) (sMat hq hδ n) Λ l :=
  specWeight_algHom (T.τ n) (rep hq hδ n) (trM q δ n) (tau_eq_trM hq hδ T) _ Λ l

/-- `lawS T n Λ` is the spin-chain spectral law with the same `Λ`, for every `Λ`. -/
theorem lawS_eq_specMeasure_jones (n : ℕ) (Λ : Finset ℝ) :
    lawS T n Λ = specMeasure (trM q δ n) (sMat hq hδ n) Λ :=
  specMeasure_algHom (T.τ n) (rep hq hδ n) (trM q δ n) (tau_eq_trM hq hδ T) _ Λ

variable {n : ℕ} {Λ : Finset ℝ}

omit T in
/-- Annihilation in `TLFin` passes to the matrix `sMat`. -/
theorem ann_sMat_of_ann (hann : aeval (S (δ := δ) δ⁻¹ n) (Lagrange.nodal Λ id) = 0) :
    aeval (sMat hq hδ n) (Lagrange.nodal Λ id) = 0 := by
  rw [sMat, aeval_algHom_apply, hann, map_zero]

/-- **`lawS` is the Jones law.** Under `hann` for `Λ` in `TL_{n+1}(δ)`, `lawS T n Λ` equals the
spin-chain law `specMeasure (trM q δ n) (sMat …) Λ'` for every `Λ'` annihilating `sMat`, in
particular the law built in `exists_law_jones`. -/
theorem lawS_eq_jones (hann : aeval (S (δ := δ) δ⁻¹ n) (Lagrange.nodal Λ id) = 0)
    {Λ' : Finset ℝ} (hann' : aeval (sMat hq hδ n) (Lagrange.nodal Λ' id) = 0) :
    lawS T n Λ = specMeasure (trM q δ n) (sMat hq hδ n) Λ' := by
  rw [lawS_eq_specMeasure_jones hq hδ T]
  exact specMeasure_indep _ (ann_sMat_of_ann hq hδ hann) hann'

omit hq hδ T in
/-- Under `hann` for both, `lawS` does not depend on the annihilating set (any `δ`, `ε`). -/
theorem lawS_indep {ε : ℝ} (T : MarkovTower δ ε) {Λ₁ Λ₂ : Finset ℝ}
    (h₁ : aeval (S (δ := δ) ε n) (Lagrange.nodal Λ₁ id) = 0)
    (h₂ : aeval (S (δ := δ) ε n) (Lagrange.nodal Λ₂ id) = 0) : lawS T n Λ₁ = lawS T n Λ₂ :=
  specMeasure_indep _ h₁ h₂

include hq hδ in
/-- Under `hann`, `lawS T n Λ` is a probability measure: `hpos` is discharged. -/
theorem lawS_isProb_jones (hann : aeval (S (δ := δ) δ⁻¹ n) (Lagrange.nodal Λ id) = 0) :
    IsProbabilityMeasure (lawS T n Λ) :=
  lawS_isProb hann (wS_nonneg_jones hq hδ T hann)

include hq hδ in
/-- **Berry–Esseen for `lawS` itself, conditional only on `FMNCorollary30`.** Under `hann`,
`lawS T n Λ` is a probability law with moments `τ_n(S_n^k)`, and for `n ≥ 1` its distribution
function at scale `√(n v)`, `v = 1 − δ⁻²`, is within `76.36·A³/(√(v/12))³·√(12/n)` of `Φ`. -/
theorem lawS_kolmogorov_jones' (hFMN : FMNCorollary30)
    (hann : aeval (S (δ := δ) δ⁻¹ n) (Lagrange.nodal Λ id) = 0) (hn : 1 ≤ n) :
    IsProbabilityMeasure (lawS T n Λ) ∧ (∀ k : ℕ, ∫ x, x ^ k ∂(lawS T n Λ) = mom T n k) ∧
      ∀ a : ℝ, |(lawS T n Λ).real (Set.Iic (a * √(n * (δ * δ⁻¹ - δ⁻¹ ^ 2))))
          - (gaussianReal 0 1).real (Set.Iic a)|
        ≤ (7636 / 100 : ℝ) * AB δ δ⁻¹ ^ 3 / (√((δ * δ⁻¹ - δ⁻¹ ^ 2) / 12)) ^ 3 * √(12 / n) :=
  ⟨lawS_isProb_jones hq hδ T hann, lawS_moment hann (wS_nonneg_jones hq hδ T hann),
    lawS_kolmogorov_jones hFMN hq hδ T hann hn⟩

end Jones

end QOU.Observations.QCltMarkovJonesLawS
