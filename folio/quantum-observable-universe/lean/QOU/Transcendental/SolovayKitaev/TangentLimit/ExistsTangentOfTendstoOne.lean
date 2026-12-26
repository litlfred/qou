import QOU.Transcendental.SolovayKitaev.TangentLimit.MemTangentSpaceOfTendsto

/-!
# exists tangent of tendsto one

Elements `≠ 1` converging to `1` give a tangent direction of norm one, as a limit of the scaled
differences along a subsequence.

One step of `TangentLimit.lean`.

Archimedean step: T3 `exists_tangent_of_tendsto_one`
-/

namespace QOU.InformationTheory

open Filter Topology

variable {𝓡 : Type*} [NormedRing 𝓡] [NormedAlgebra ℝ 𝓡] [StarRing 𝓡] [CStarRing 𝓡]
  [StarModule ℝ 𝓡] [Nontrivial 𝓡]

omit [StarModule ℝ 𝓡] in
/-- Elements `≠ 1` converging to `1` give a tangent direction of norm one, as a limit of the scaled
differences along a subsequence. -/
theorem exists_tangent_of_tendsto_one [FiniteDimensional ℝ 𝓡] {K : Subgroup (unitary 𝓡)}
    (hK : IsClosed (K : Set (unitary 𝓡))) {y : ℕ → unitary 𝓡} (hy : ∀ j, y j ∈ K)
    (hne : ∀ j, y j ≠ 1) (hlim : Tendsto (fun j => ‖(y j : 𝓡) - 1‖) atTop (𝓝 0)) :
    ∃ (X : 𝓡) (φ : ℕ → ℕ), X ∈ tangentSpace K ∧ ‖X‖ = 1 ∧ StrictMono φ ∧
      Tendsto (fun j => (‖(y (φ j) : 𝓡) - 1‖)⁻¹ • ((y (φ j) : 𝓡) - 1)) atTop (𝓝 X) := by
  have : ProperSpace 𝓡 := FiniteDimensional.proper ℝ 𝓡
  have hpos : ∀ j, 0 < ‖(y j : 𝓡) - 1‖ := fun j =>
    norm_pos_iff.2 fun h => hne j (Subtype.ext (sub_eq_zero.1 h))
  obtain ⟨X, hX, φ, hφ, hl⟩ := (isCompact_sphere (0 : 𝓡) 1).tendsto_subseq
    (x := fun j => (‖(y j : 𝓡) - 1‖)⁻¹ • ((y j : 𝓡) - 1)) (fun j => by
      rw [mem_sphere_zero_iff_norm, norm_smul, norm_inv, norm_norm, inv_mul_cancel₀ (hpos j).ne'])
  exact ⟨X, φ, mem_tangentSpace_of_tendsto hK (fun j => hy (φ j)) (fun j => hpos _)
    (hlim.comp hφ.tendsto_atTop) (fun _ => rfl) hl, mem_sphere_zero_iff_norm.1 hX, hφ, hl⟩

end QOU.InformationTheory
