import QOU.Transcendental.Observations.FormResolution.GreenRe

/-!
# FormResolution: `exists_solution`

One archimedean statement of `QOU.Transcendental.Observations.FormResolution`.

Archimedean step: T3 exists_solution
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.FormResolution

open MeasureTheory Filter Topology Set InnerProductSpace
open QOU.Transcendental.Observations.SpectralMeasure

variable {V W : Type*} [NormedAddCommGroup V] [InnerProductSpace ℂ V] [CompleteSpace V]
  [NormedAddCommGroup W] [InnerProductSpace ℂ W] [CompleteSpace W]

local notation "⟪" x ", " y "⟫" => inner ℂ x y

variable (j : V →L[ℂ] W)

/-- `μ` is the distribution of `j x` over the energies of `H`, where `‖v‖² = ⟨v, (H + c) v⟩`. -/
structure IsResolution (c : ℝ) (x : V) (μ : Measure ℝ) : Prop where
  finite : IsFiniteMeasure μ
  pos : ∀ᵐ E ∂μ, 0 < E + c
  /-- Completeness: nothing is missing from `j x`. -/
  mass : μ.real univ = ‖j x‖ ^ 2
  integrable : Integrable (fun E => E + c) μ
  /-- The energy form is the sum over states. -/
  energy : ∫ E, (E + c) ∂μ = ‖x‖ ^ 2
  /-- A lower bound of `H` bounds the energies. -/
  lower : ∀ k : ℝ, (∀ v, 0 ≤ ‖v‖ ^ 2 + (k - c) * ‖j v‖ ^ 2) → ∀ᵐ E ∂μ, 0 ≤ E + k
  /-- The resolvent is the sum over states. -/
  resolvent : ∀ (k δ : ℝ), 0 < δ → (∀ v, δ * ‖v‖ ^ 2 ≤ ‖v‖ ^ 2 + (k - c) * ‖j v‖ ^ 2) → ∀ w : V,
    (∀ v, ⟪v, w⟫ + ((k - c : ℝ) : ℂ) * ⟪j v, j w⟫ = ⟪j v, j x⟫) →
    ∫ E, 1 / (E + k) ∂μ = (⟪j x, j w⟫).re
  /-- The weight of a level is the squared norm of the projection on its eigenspace. -/
  atom : ∀ (E : ℝ), 0 < E + c → ∀ e : V, green j e = (E + c)⁻¹ • e →
    (∀ e', green j e' = (E + c)⁻¹ • e' → ⟪e', x - e⟫ = 0) → μ.real {E} = ‖j e‖ ^ 2
  /-- An energy interval with no approximate eigenvector carries no weight. -/
  gap : ∀ (t ρ : ℝ), (∀ v : V, ρ * ‖v‖ ≤ ‖green j v - t • v‖) → ∀ᵐ E ∂μ, ρ ≤ |(E + c)⁻¹ - t|

variable {j}

/-- **Solvability of the weak resolvent equation**, where `H + k ≥ δ > 0`. -/
theorem exists_solution {c k δ : ℝ} (hδ : 0 < δ)
    (hk : ∀ v, δ * ‖v‖ ^ 2 ≤ ‖v‖ ^ 2 + (k - c) * ‖j v‖ ^ 2) (x : V) :
    ∃ w : V, w + (k - c) • green j w = green j x := by
  have hK := green_selfAdjoint j
  let h : ℝ → ℝ := fun s => (max δ (1 + (k - c) * s))⁻¹
  have hh : Continuous h := Continuous.inv₀ (by fun_prop) fun s => (lt_max_of_lt_left hδ).ne'
  have hl : Continuous fun s : ℝ => 1 + (k - c) * s := by fun_prop
  refine ⟨cfc h (green j) (green j x), ?_⟩
  obtain ⟨τ, hτ⟩ := exists_isSpectral hK (green j x)
  have h1 : ∀ᵐ s ∂τ, -1 + 1 * ((1 + (k - c) * s) * h s) = 0 := by
    have := ae_nonneg hK hτ (a := 1 - δ) (b := k - c) fun v => by
      rw [green_re]; have := hk v; linarith
    filter_upwards [this] with s hs
    have h2 : max δ (1 + (k - c) * s) = 1 + (k - c) * s := max_eq_right (by linarith)
    simp only [h, h2]
    rw [mul_inv_cancel₀ (by linarith)]; ring
  have h3 := cfc_eq_zero hτ (f := fun s => -1 + 1 * ((1 + (k - c) * s) * h s)) (by fun_prop) h1
  rw [cfc_const_add (-1 : ℝ) (fun s => 1 * ((1 + (k - c) * s) * h s)) (green j)
    (by fun_prop)] at h3
  simp only [one_mul, Algebra.algebraMap_eq_smul_one, ContinuousLinearMap.add_apply,
    neg_smul, one_smul] at h3
  have h4 := neg_add_eq_zero.1 h3
  rw [← cfc_mul_apply hl hh, cfc_linear hK, one_smul] at h4
  exact h4.symm

end QOU.Transcendental.Observations.FormResolution
