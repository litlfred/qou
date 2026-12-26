import QOU.Transcendental.MathlibExt.SiegelIntegral.LintegralColumnsMapLtTop

/-!
# The integral of the weight over a Siegel set, step 4 of 6: `exists_weight_le_bound`

The overview is in `QOU.Transcendental.MathlibExt.SiegelIntegral`.

Archimedean step: T3 `GeneralLinear.exists_weight_le_bound`
-/

namespace MathlibExt.GeneralLinear

open Set MeasureTheory Measure HermitianSquares UnitModulus SquareIntegrableForms GramCoordinates
  FrameIntegral TorusIntegral Module EquivariantDecomposition
open scoped ENNReal

variable {ι : Type} [Fintype ι] {𝕜 : ι → Type} [∀ i, RCLike (𝕜 i)] {n : ℕ}

/-- The function on the frames that bounds the weight. -/
noncomputable def bound (𝕜 : ι → Type) [∀ i, RCLike (𝕜 i)] (n m : ℕ) (c ρ C : ℝ) (i₀ : ι)
    (v : ∀ i, Fin (n + 1) → EuclideanSpace (𝕜 i) (Fin (n + 1))) : ℝ≥0∞ :=
  (Set.pi univ fun i => boundedFrames (𝕜 i) (n + 1) (n + 1) c).indicator
    (fun v => (region (fun i => finrank ℝ (𝕜 i)) n ρ).indicator
      (fun r => ENNReal.ofReal (C * (r i₀ (Fin.last n) * (r i₀ 0)⁻¹) ^ m))
        fun i j => radius (v i) j) v

variable (𝕜 n) in
theorem exists_weight_le_bound (m : ℕ) (c b : ℝ) (i₀ : ι) : ∃ c' ρ C : ℝ, 0 ≤ c' ∧ 1 ≤ ρ ∧ 0 ≤ C ∧
    ∀ g : (RealPoints 𝕜 (Fin (n + 1)))ˣ,
      IsSiegel (place 𝕜 (n + 1)) c (pt g : RealPoints 𝕜 (Fin (n + 1))) → modulus ℝ g ∈ Icc b⁻¹ b →
        ENNReal.ofReal (weight g ^ m) ≤
          bound 𝕜 n m c' ρ C i₀ (columnsMap 𝕜 n (↑g⁻¹ : RealPoints 𝕜 (Fin (n + 1)))) := by
  have : Nonempty ι := ⟨i₀⟩
  let ρ := max (max (max c 0) b) 1
  have hρ : 1 ≤ ρ := le_max_right _ _
  have hcρ : max c 0 ≤ ρ := (le_max_left _ _).trans (le_max_left _ _)
  have hbρ : b ≤ ρ := (le_max_right _ _).trans (le_max_left _ _)
  obtain ⟨C, hC, hw⟩ := exists_weight_le 𝕜 n (le_max_right c 0) hcρ hρ i₀
  refine ⟨2 * max c 0, ρ, C ^ m, mul_nonneg zero_le_two (le_max_right _ _), hρ, pow_nonneg hC m,
    fun g h hg => ?_⟩
  have hS : IsSiegel (place 𝕜 (n + 1)) (max c 0) (pt g : RealPoints 𝕜 (Fin (n + 1))) := fun j =>
    (h j).trans (le_max_left _ _)
  have h₂ : columnsMap 𝕜 n (↑g⁻¹ : RealPoints 𝕜 (Fin (n + 1))) ∈
      Set.pi univ fun i => boundedFrames (𝕜 i) (n + 1) (n + 1) (2 * max c 0) :=
    fun i _ => columns_mem hS i
  have h₃ := radii_mem_region hS hg hcρ hbρ hρ
  rw [bound, indicator_of_mem h₂]
  refine le_of_le_of_eq (ENNReal.ofReal_le_ofReal ?_) (indicator_of_mem h₃ fun r =>
    ENNReal.ofReal (C ^ m * (r i₀ (Fin.last n) * (r i₀ 0)⁻¹) ^ m)).symm
  rw [← mul_pow]
  exact pow_le_pow_left₀ (zero_le_one.trans (one_le_weight _)) (hw _ hS) m

end MathlibExt.GeneralLinear
