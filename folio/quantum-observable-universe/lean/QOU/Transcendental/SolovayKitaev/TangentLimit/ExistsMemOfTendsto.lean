import QOU.Transcendental.SolovayKitaev.TangentLimit.IsCompactUnitary

/-!
# exists mem of tendsto

One half of the tangent condition: positive times.

One step of `TangentLimit.lean`.

Archimedean step: T3 `exists_mem_of_tendsto`
-/

namespace QOU.InformationTheory

open Filter Topology

variable {𝓡 : Type*} [NormedRing 𝓡] [NormedAlgebra ℝ 𝓡] [StarRing 𝓡] [CStarRing 𝓡]
  [StarModule ℝ 𝓡] [Nontrivial 𝓡]

omit [StarModule ℝ 𝓡] in
/-- One half of the tangent condition: positive times. -/
theorem exists_mem_of_tendsto [FiniteDimensional ℝ 𝓡] {K : Subgroup (unitary 𝓡)}
    (hK : IsClosed (K : Set (unitary 𝓡))) {y : ℕ → unitary 𝓡} (hy : ∀ j, y j ∈ K) {ε : ℕ → ℝ}
    (hε : ∀ j, 0 < ε j) (hε0 : Tendsto ε atTop (𝓝 0)) (hyε : ∀ j, ‖(y j : 𝓡) - 1‖ = ε j) {X : 𝓡}
    (hX : Tendsto (fun j => (ε j)⁻¹ • ((y j : 𝓡) - 1)) atTop (𝓝 X)) {t : ℝ} (ht : 0 ≤ t) :
    ∃ g ∈ K, ‖(g : 𝓡) - 1 - t • X‖ ≤ 1 * t ^ 2 := by
  have : CompactSpace (unitary 𝓡) := isCompact_iff_compactSpace.1 isCompact_unitary
  set k : ℕ → ℕ := fun j => ⌊t / ε j⌋₊ with hk
  have hkle : ∀ j, (k j : ℝ) * ε j ≤ t := fun j => by
    have := Nat.floor_le (div_nonneg ht (hε j).le)
    calc _ ≤ t / ε j * ε j := mul_le_mul_of_nonneg_right this (hε j).le
      _ = t := div_mul_cancel₀ _ (hε j).ne'
  have hkge : ∀ j, t - ε j ≤ (k j : ℝ) * ε j := fun j => by
    have := (Nat.lt_floor_add_one (t / ε j)).le
    have h := mul_le_mul_of_nonneg_right this (hε j).le
    rw [div_mul_cancel₀ _ (hε j).ne'] at h
    linarith [show ((k j : ℝ) + 1) * ε j = k j * ε j + ε j by ring]
  have hkt : Tendsto (fun j => (k j : ℝ) * ε j) atTop (𝓝 t) :=
    tendsto_of_tendsto_of_tendsto_of_le_of_le (by simpa using hε0.const_sub t) tendsto_const_nhds
      hkge hkle
  obtain ⟨g, hg, φ, hφ, hlim⟩ := hK.isCompact.tendsto_subseq (x := fun j => y j ^ k j)
    (fun j => K.pow_mem (hy j) _)
  refine ⟨g, hg, ?_⟩
  have h1 : Tendsto (fun j => ‖((y (φ j) ^ k (φ j) : unitary 𝓡) : 𝓡) - 1 -
      ((k (φ j) : ℝ) * ε (φ j)) • (ε (φ j))⁻¹ • ((y (φ j) : 𝓡) - 1)‖) atTop
      (𝓝 ‖(g : 𝓡) - 1 - t • X‖) :=
    ((((continuous_subtype_val.tendsto g).comp hlim).sub_const 1).sub
      ((hkt.comp hφ.tendsto_atTop).smul (hX.comp hφ.tendsto_atTop))).norm
  refine le_of_tendsto h1 (Eventually.of_forall fun j => ?_)
  rw [smul_smul, mul_assoc, mul_inv_cancel₀ (hε _).ne', mul_one]
  push_cast
  refine (norm_pow_sub_linear_le _ _).trans ?_
  rw [hyε, one_mul]
  exact pow_le_pow_left₀ (mul_nonneg (Nat.cast_nonneg _) (hε _).le) (hkle _) 2

end QOU.InformationTheory
