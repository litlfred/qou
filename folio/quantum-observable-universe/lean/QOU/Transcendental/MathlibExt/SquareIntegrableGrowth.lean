import QOU.Transcendental.MathlibExt.SquareIntegrableGrowth.IsSquareIntegrableOfGrowth

/-!
# Forms of controlled growth on the cone are square-integrable

If a power of a weight is integrable over a set of representatives of `Aˣ/Λ`, then an invariant form
whose derivatives grow at most like a smaller power is square-integrable, and so is its
differential. So a closed form of this kind is the sum of a form that is invariant under all units
and of a differential.

* `SquareIntegrableForms.isSquareIntegrable_of_growth`: the integrability.
* `SquareIntegrableForms.exists_invariant_add_d_of_growth`: the decomposition.

Archimedean step: T3 `SquareIntegrableForms.exists_invariant_add_d_of_growth`
-/

namespace MathlibExt.SquareIntegrableForms

open Set MeasureTheory Filter SmoothForms HermitianSquares InvariantDerivative
  SmoothVectors ManifoldForms
open scoped Topology ContDiff ENNReal NNReal

section Surjectivity

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [FiniteDimensional ℝ A] [CompleteSpace A]
  [StarRing A] [StarModule ℝ A] [ContinuousStar A] [MeasurableSpace A] [BorelSpace A]
  {Γ : Type} [Group Γ] {Λ : Subgroup Aˣ} [MeasurableSpace (Aˣ ⧸ Λ)]
  [BorelSpace (Aˣ ⧸ Λ)] [MeasurableSMul Aˣ (Aˣ ⧸ Λ)] {ν : Measure (Aˣ ⧸ Λ)} [IsFiniteMeasure ν]
  [SMulInvariantMeasure Aˣ (Aˣ ⧸ Λ) ν] {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  [CompleteSpace E] {n : ℕ} {ι : Type} [Fintype ι] {𝕜 : ι → Type*} [∀ i, RCLike (𝕜 i)]
  {V : ι → Type} [∀ i, NormedAddCommGroup (V i)] [∀ i, InnerProductSpace (𝕜 i) (V i)]
  [∀ i, FiniteDimensional (𝕜 i) (V i)] [∀ i, Module ℝ (V i)] [∀ i, IsScalarTower ℝ (𝕜 i) (V i)]

/-- **Each closed `Γ`-invariant form is the sum of an invariant form and the differential of a
`Γ`-invariant form**, if the cutoff function has controlled growth on a set `S` of representatives
and a power of the weight is square-integrable. -/
theorem exists_invariant_add_d_of_growth [ν.IsOpenPosMeasure] (hν : ν ≠ 0)
    (e : A ≃⋆ₐ[ℝ] ∀ i, Module.End (𝕜 i) (V i))
    (hn : ∀ i, 4 * (n + 1) < if Module.finrank ℝ (𝕜 i) = 1 then Module.finrank (𝕜 i) (V i) + 2
      else 2 * Module.finrank (𝕜 i) (V i)) (hA : Convex ℝ (cone A : Set (Herm A)))
    (f : Γ →* Aˣ) (hf : ∀ γ, f γ ∈ Λ) (c : Cutoff ((action A).comap f)) {Z : Set Aˣ}
    (hΛ : Λ ≤ Subgroup.closure (range f ∪ Z)) (hZ : ∀ z ∈ Z, ∀ γ, ∀ y ∈ cone A,
      c.χ ((action A).act (f γ⁻¹) ((action A).act z y)) = c.χ ((action A).act (f γ⁻¹) y))
    {S : Set Aˣ} (hS : ∀ g : Aˣ, ∃ b ∈ Λ, ∃ s ∈ S, g = b * s) {H : S → ℝ} (hH : ∀ g, 1 ≤ H g)
    (T : Finset Γ) (hT : ∀ g : S, ∀ᶠ y in 𝓝 ((action A).act (g : Aˣ) 1), ∀ γ ∉ T,
      c.χ ((action A).act (f γ⁻¹) y) = 0)
    (hχ : ∀ γ ∈ T, ∀ j, ∃ C, 0 ≤ C ∧ ∀ g : S,
      ‖iteratedFDeriv ℝ j (fun y => c.χ ((action A).act (f γ⁻¹) ((action A).act (g : Aˣ) y))) 1‖ ≤
        C * H g ^ j)
    {B : Aˣ ⧸ Λ → ℝ} (hB : MemLp B 2 ν)
    (hBH : ∀ s : S, H s ^ (n + 2) ≤ B (((s : Aˣ)⁻¹ : Aˣ) : Aˣ ⧸ Λ))
    {η : smoothForms E (cone A) (n + 1)} (hη : d η = 0)
    (hηΓ : η ∈ (((action A).comap f).formsρ (1 : Γ →* (E →L[ℝ] E)) (n + 1)).invariants) :
    ∃ τ ∈ ((action A).formsρ (1 : Aˣ →* (E →L[ℝ] E)) (n + 1)).invariants,
      ∃ ζ ∈ (((action A).comap f).formsρ (1 : Γ →* (E →L[ℝ] E)) n).invariants, η = τ + d ζ := by
  obtain ⟨ζ, hζ, hgr, hpull, ξ, hξ, h⟩ := c.exists_eq_growth_add (1 : Γ →* (E →L[ℝ] E))
    (a := fun g : S => (sandwich ((g : Aˣ) : A) (star ((g : Aˣ) : A)) : Herm A →L[ℝ] Herm A))
    (ha := fun g => (action A).mapsTo g) (o := 1) hA hH T hT hχ one_mem_squares
    (fun γ => sandwich (f γ : A) (star (f γ : A))) (fun _ => rfl)
    (fun γ => ⟨(action A).act (f γ) 1, (action A).mapsTo _ one_mem_squares⟩)
    (fun g γ => (congrArg (fun h => (action A).act h 1) (map_mul f g γ)).trans
      ((action A).mul_act _ _ 1 one_mem_squares)) (n + 1) η hη hηΓ
  have hζd : d ζ = 0 := by
    have h₁ := hη
    rw [h, map_add, show d (totalD ξ (n + 1)) = 0 from d_d (ξ n), add_zero] at h₁
    exact h₁
  have hpi (b : Aˣ) (hb : pullUnit b ζ = ζ) (g : Aˣ) (v) :
      translate ζ.1 v (b * g) = translate ζ.1 v g := by
    rw [← translate_pullUnit, hb]
  have hinv : ∀ b ∈ Λ, ∀ (g : Aˣ) v, translate ζ.1 v (b * g) = translate ζ.1 v g := by
    intro b hb
    replace hb := hΛ hb
    induction hb using Subgroup.closure_induction with
    | mem b hbZ =>
      rcases hbZ with ⟨γ, rfl⟩ | hbZ
      · refine hpi _ (ext fun a ha => ?_)
        have h₁ := ((action A).comap f).formsρ_apply (1 : Γ →* (E →L[ℝ] E)) γ⁻¹ ζ ha
        rw [hζ γ⁻¹] at h₁
        refine (pull_apply _ _ _ ha).trans (Eq.trans ?_ h₁.symm)
        simp only [inv_inv]
        rfl
      · exact hpi _ (hpull _ _ _ (hZ b hbZ))
    | one => exact fun g v => by rw [Units.val_one, one_mul]
    | mul b b' hb₁ hb₂ h₁ h₂ =>
      intro g v
      rw [Units.val_mul, mul_assoc, ← Units.val_mul b' g, h₁, Units.val_mul, h₂]
    | inv b hb₁ h₁ =>
      intro g v
      have h₂ := h₁ (b⁻¹ * g) v
      rw [← Units.val_mul, mul_inv_cancel_left, Units.val_mul] at h₂
      exact h₂.symm
  obtain ⟨τ, hτ, ζ', hζ', h'⟩ := exists_invariant_add_d hν e hn hA f hf c hζd
    (isSquareIntegrable_of_growth hS hH hB hBH hinv hgr)
  refine ⟨τ, hτ, ζ' + ξ n, add_mem hζ' fun g => congrFun (hξ g) n, ?_⟩
  rw [h, h', map_add, add_assoc]
  rfl

end Surjectivity

end MathlibExt.SquareIntegrableForms
