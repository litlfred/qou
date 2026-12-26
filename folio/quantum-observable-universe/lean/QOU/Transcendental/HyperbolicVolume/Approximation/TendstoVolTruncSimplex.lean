import QOU.Transcendental.HyperbolicVolume.Approximation.VolFacesNull
import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Volume

set_option autoImplicit false

/-!
# Exhausting ideal tetrahedra by finite simplices: `tendsto_vol_truncSimplex`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Approximation`.

Archimedean step: T3 `tendsto_vol_truncSimplex`
-/

open MeasureTheory Set Complex QOU.FluidDynamics Filter Topology

namespace QOU.HyperbolicVolume

section Exhaust
variable {v : Fin 4 → Option ℂ}

/-- **Finite simplices exhaust an ideal tetrahedron.** Truncating along the rays from the
barycentre (`ε = 1/(n+1)`) gives simplices with all four vertices in `H³`, increasing in `n`,
inside the ideal tetrahedron, with volumes tending to its volume. -/
theorem tendsto_vol_truncSimplex (hv : Function.Injective v) :
    Tendsto (fun n : ℕ => H3.vol (geodSimplex (Sum.inl ∘
      truncPt hv (Nat.one_div_pos_of_nat (n := n))))) atTop (𝓝 (H3.vol (idealTet v))) := by
  set S : ℕ → Set H3 := fun n => geodSimplex (Sum.inl ∘ truncPt hv (Nat.one_div_pos_of_nat (n := n)))
  have hmono : Monotone S := by
    intro m n hmn
    refine truncSet_mono hv _ _ ?_
    gcongr
  have hlim := tendsto_measure_iUnion_atTop (μ := H3.vol) hmono
  suffices h : H3.vol (⋃ n, S n) = H3.vol (idealTet v) by rw [← h]; exact hlim
  refine le_antisymm (measure_mono (iUnion_subset fun n => truncSet_subset hv _)) ?_
  set F : Set H3 := ⋃ j : Fin 4, {p : H3 | ∃ μ : Fin 4 → ℝ, (∀ i, 0 ≤ μ i) ∧ μ j = 0 ∧
      liftH p = ∑ i, μ i • liftB (v i)}
  have hF : H3.vol F = 0 := measure_iUnion_null fun j => vol_faces_null v j
  have hsub : idealTet v ⊆ (⋃ n, S n) ∪ F := by
    rintro p ⟨μ, hμ, hp⟩
    by_cases hpos : ∀ i, 0 < μ i
    · obtain ⟨n, hn⟩ := mem_truncSet_of_pos hv hpos hp
      exact Or.inl (mem_iUnion.2 ⟨n, hn⟩)
    · push_neg at hpos
      obtain ⟨j, hj⟩ := hpos
      exact Or.inr (mem_iUnion.2 ⟨j, μ, hμ, le_antisymm hj (hμ j), hp⟩)
  calc H3.vol (idealTet v) ≤ H3.vol ((⋃ n, S n) ∪ F) := measure_mono hsub
    _ ≤ H3.vol (⋃ n, S n) + H3.vol F := measure_union_le _ _
    _ = H3.vol (⋃ n, S n) := by rw [hF, add_zero]

end Exhaust
end QOU.HyperbolicVolume
