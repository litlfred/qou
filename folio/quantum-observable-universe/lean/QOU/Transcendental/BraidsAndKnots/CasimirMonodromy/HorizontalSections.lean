import QOU.BraidsAndKnots.CasimirKZWeight
import Mathlib.Analysis.SpecialFunctions.Complex.LogDeriv
import Mathlib.Analysis.Calculus.FDeriv.Mul

/-!
# Toledano Laredo, Theorem 3.5: the two connections have the same sections

`M^μ_λ` is the space of polynomials in a `k × n` matrix that have degree `μ_i` in the column `i` and
highest weight `λ` for the action of `𝔤𝔩_k` on the rows; it is the weight space `V_λ[μ]` of the
simple `𝔤𝔩_n`-module `V_λ`. A function `f` with values in it is a horizontal section of the
Knizhnik–Zamolodchikov connection of `𝔰𝔩_k`,

  `d - 2h ∑_{i<j} Ω_ij d(z_i - z_j) / (z_i - z_j)`,

exactly when `g = f · ∏_{i<j} (z_i - z_j)^{h (μ_i + μ_j + 2 μ_i μ_j / k)}` is a horizontal section
of the Casimir connection of `𝔤𝔩_n`,

  `d - h ∑_{i<j} κ_ij d(z_i - z_j) / (z_i - z_j)`.

The powers need a branch of `log (z_i - z_j)`, so the statement is on an open set with continuous
branches `ℓ_ij`. As `M^μ_λ` has finite dimension, `f` is differentiable when `φ ∘ f` is for every
linear functional `φ`; the equation is stated for all of them.

*Why.* On `M^μ_λ` the operators `κ_ij` and `2 Ω_ij` differ by the scalar `μ_i + μ_j + 2 μ_i μ_j / k`
(`casimirK_apply_weight`), and the product has this logarithmic derivative.

Archimedean step: T3 isHorizontal_kz_iff_casimir

-- Ref: [toledano-laredo2000] Toledano Laredo, arXiv math/0009181, Theorem 3.5.
-/

set_option autoImplicit false

open Finset Complex

namespace QOU.BraidsAndKnots.CasimirFlatness

/-- The linear form `z_i - z_j`, and its differential. -/
noncomputable def diffForm {n : ℕ} (i j : Fin n) : (Fin n → ℂ) →L[ℂ] ℂ :=
  ContinuousLinearMap.proj (R := ℂ) (φ := fun _ : Fin n => ℂ) i -
    ContinuousLinearMap.proj (R := ℂ) (φ := fun _ : Fin n => ℂ) j

/-- `f` is a horizontal section at `z` of `d - h ∑_{i<j} K_ij d(z_i - z_j) / (z_i - z_j)`: for every
linear functional `φ`, the derivative of `φ ∘ f` is `h ∑_{i<j} φ(K_ij f) d(z_i - z_j) / (z_i -
z_j)`. -/
def IsHorizontalAt {n : ℕ} {V : Type*} [AddCommGroup V] [Module ℂ V] (h : ℂ)
    (K : Fin n → Fin n → V → V) (f : (Fin n → ℂ) → V) (z : Fin n → ℂ) : Prop :=
  ∀ φ : V →ₗ[ℂ] ℂ, HasFDerivAt (fun y => φ (f y))
    (∑ p : Fin n × Fin n with p.1 < p.2, (h * φ (K p.1 p.2 (f z)) * (z p.1 - z p.2)⁻¹) •
      diffForm p.1 p.2) z

/-- **Toledano Laredo, Theorem 3.5.** Let `f` take values in the vectors of highest weight `λ` in
`S^{μ_1} ℂ^k ⊗ ⋯ ⊗ S^{μ_n} ℂ^k`. Then `f` is a horizontal section of the Knizhnik–Zamolodchikov
connection of `𝔰𝔩_k` with parameter `2h` if and only if
`g = f · ∏_{i<j} (z_i - z_j)^{h (μ_i + μ_j + 2 μ_i μ_j / k)}` is a horizontal section of the Casimir
connection of `𝔤𝔩_n` with parameter `h`.

Cited result: arxiv-math-0009181v3#theorem:3.5 -/
theorem isHorizontal_kz_iff_casimir {k n : ℕ} (h : ℂ) (lam : Fin k → ℕ) (μ : Fin n → ℕ)
    {U : Set (Fin n → ℂ)} (hU : IsOpen U) (ℓ : Fin n → Fin n → (Fin n → ℂ) → ℂ)
    (hc : ∀ i j, i < j → ContinuousOn (ℓ i j) U)
    (hℓ : ∀ i j, i < j → ∀ z ∈ U, exp (ℓ i j z) = z i - z j)
    (f : (Fin n → ℂ) → MvPolynomial (Fin k × Fin n) ℂ)
    (hf : ∀ z, IsColumnWeight μ (f z) ∧ IsRowHighest lam (f z)) :
    (∀ z ∈ U, IsHorizontalAt (2 * h) (slCasimir (Fin k) (Fin n) (k : ℂ)⁻¹) f z) ↔
    ∀ z ∈ U, IsHorizontalAt h
      (fun i j g =>
        casimirK (columnOp (coordOp (Fin k) (Fin n) ℂ) (derivOp (Fin k) (Fin n) ℂ)) i j g)
      (fun y => (∏ p : Fin n × Fin n with p.1 < p.2,
        exp (h * (μ p.1 + μ p.2 + 2 * μ p.1 * μ p.2 / k) * ℓ p.1 p.2 y)) • f y) z := by
  -- the scalar factor and its logarithmic derivative
  set c : Fin n × Fin n → ℂ := fun p => h * (μ p.1 + μ p.2 + 2 * μ p.1 * μ p.2 / k) with hcdef
  set S : Finset (Fin n × Fin n) := univ.filter fun p => p.1 < p.2 with hS
  let e : Fin n × Fin n → (Fin n → ℂ) →L[ℂ] ℂ := fun p => diffForm p.1 p.2
  have hlog : ∀ z ∈ U, ∀ p ∈ S, HasFDerivAt (ℓ p.1 p.2) ((z p.1 - z p.2)⁻¹ • e p) z := by
    intro z hz p hp
    have hp := (mem_filter.1 hp).2
    have h0 : z p.1 - z p.2 ≠ 0 := hℓ _ _ hp z hz ▸ exp_ne_zero _
    have h1 : HasFDerivAt (fun y : Fin n → ℂ => (y p.1 - y p.2) / (z p.1 - z p.2))
        ((z p.1 - z p.2)⁻¹ • e p) z := by
      have h := ((e p).hasFDerivAt (x := z)).const_mul (z p.1 - z p.2)⁻¹
      simp only [e, diffForm, ContinuousLinearMap.sub_apply, ContinuousLinearMap.proj_apply] at h
      simp only [div_eq_inv_mul]; exact h
    have h2 := h1.clog (by rw [div_self h0]; exact one_mem_slitPlane)
    rw [div_self h0, inv_one, one_smul] at h2
    refine (h2.const_add (ℓ p.1 p.2 z)).congr_of_eventuallyEq ?_
    have h3 : ContinuousAt (fun y => (ℓ p.1 p.2 y - ℓ p.1 p.2 z).im) z :=
      continuous_im.continuousAt.comp
        (((hc _ _ hp).continuousAt (hU.mem_nhds hz)).sub continuousAt_const)
    have h4 : ∀ᶠ y in nhds z, (ℓ p.1 p.2 y - ℓ p.1 p.2 z).im ∈ Set.Ioo (-Real.pi) Real.pi :=
      h3 (Ioo_mem_nhds (by simp [Real.pi_pos]) (by simp [Real.pi_pos]))
    filter_upwards [h4, hU.mem_nhds hz] with y hy hyU
    rw [← hℓ _ _ hp y hyU, ← hℓ _ _ hp z hz, ← exp_sub, log_exp hy.1 hy.2.le]
    ring
  let m : (Fin n → ℂ) → ℂ := fun y => ∏ p ∈ S, exp (c p * ℓ p.1 p.2 y)
  have hm0 : ∀ y, m y ≠ 0 := fun y => prod_ne_zero_iff.2 fun p _ => exp_ne_zero _
  have hmexp : ∀ y, m y = exp (∑ p ∈ S, c p * ℓ p.1 p.2 y) := fun y => (exp_sum _ _).symm
  have hm : ∀ z ∈ U, HasFDerivAt m (m z • ∑ p ∈ S, (c p * (z p.1 - z p.2)⁻¹) • e p) z := by
    intro z hz
    have h1 := (HasFDerivAt.fun_sum fun p hp => (hlog z hz p hp).const_mul (c p)).cexp
    rw [← hmexp] at h1
    simpa only [← hmexp, smul_smul] using h1
  -- the two operators on the weight space
  have hK : ∀ z, ∀ p ∈ S, ∀ φ : MvPolynomial (Fin k × Fin n) ℂ →ₗ[ℂ] ℂ,
      h * φ (casimirK (columnOp (coordOp (Fin k) (Fin n) ℂ) (derivOp (Fin k) (Fin n) ℂ)) p.1 p.2
        (f z)) = 2 * h * φ (slCasimir (Fin k) (Fin n) (k : ℂ)⁻¹ p.1 p.2 (f z)) + c p * φ (f z) := by
    intro z p hp φ
    rw [casimirK_apply_weight (k : ℂ)⁻¹ (hf z).1 (ne_of_lt (mem_filter.1 hp).2), map_add, map_smul,
      map_smul, smul_eq_mul, smul_eq_mul, hcdef]
    ring
  -- the two forms
  set ω : (Fin n → ℂ) → (MvPolynomial (Fin k × Fin n) ℂ →ₗ[ℂ] ℂ) → (Fin n → ℂ) →L[ℂ] ℂ :=
    fun z φ => ∑ p ∈ S, (2 * h * φ (slCasimir (Fin k) (Fin n) (k : ℂ)⁻¹ p.1 p.2 (f z)) *
      (z p.1 - z p.2)⁻¹) • e p with hω
  have hform : ∀ z φ, ∑ p ∈ S, (h * φ (casimirK
      (columnOp (coordOp (Fin k) (Fin n) ℂ) (derivOp (Fin k) (Fin n) ℂ)) p.1 p.2 (m z • f z)) *
      (z p.1 - z p.2)⁻¹) • e p =
      m z • ω z φ + φ (f z) • (m z • ∑ p ∈ S, (c p * (z p.1 - z p.2)⁻¹) • e p) := by
    intro z φ
    rw [hω, smul_sum, smul_sum, smul_sum, ← sum_add_distrib]
    refine sum_congr rfl fun p hp => ?_
    rw [casimirK_smul, map_smul, smul_eq_mul, mul_left_comm, hK z p hp φ, smul_smul, smul_smul,
      smul_smul]
    exact (congrArg (· • e p) (by ring)).trans (add_smul _ _ (e p))
  refine forall₂_congr fun z hz => forall_congr' fun φ => ?_
  show HasFDerivAt (fun y => φ (f y)) (ω z φ) z ↔
    HasFDerivAt (fun y => φ (m y • f y)) (∑ p ∈ S, (h * φ (casimirK
      (columnOp (coordOp (Fin k) (Fin n) ℂ) (derivOp (Fin k) (Fin n) ℂ)) p.1 p.2 (m z • f z)) *
      (z p.1 - z p.2)⁻¹) • e p) z
  rw [hform]
  simp only [map_smul, smul_eq_mul]
  constructor
  · intro h1
    exact (hm z hz).mul h1
  · intro h1
    have h2 := ((hasDerivAt_inv (hm0 z)).comp_hasFDerivAt z (hm z hz)).mul h1
    refine (h2.congr_fderiv ?_).congr_of_eventuallyEq (.of_forall fun y => ?_)
    · ext v
      simp only [ContinuousLinearMap.add_apply, ContinuousLinearMap.smul_apply, smul_eq_mul,
        Function.comp_apply]
      have := hm0 z
      field_simp
      ring
    · exact (inv_mul_cancel_left₀ (hm0 y) _).symm

end QOU.BraidsAndKnots.CasimirFlatness
