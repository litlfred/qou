import QOU.Transcendental.QCalculus.ExtendedBloch.AltRogersEq

/-!
# The extended pre-Bloch group and Neumann's Proposition 2.5: `altRogers_of_mem`

The files of this folder form a chain, with one analytic statement in each file.

-- Ref: [neumann2004] library/0307092v2/0307092v2.pdf, §2
-/

namespace ExtendedBloch

open Complex QOU.MathlibExt Filter Topology

/-- The lifted five-term relation is a functional equation for `R`. -/
theorem altRogers_of_mem {X : Fin 5 → Cover} (hX : X ∈ FThat) : altRogers X = 0 := by
  obtain ⟨X₀, ⟨x, y, hxy, B, hB, hX₀⟩, p, q, hv, rfl⟩ := hX
  have hBdev := dev_of_isPoint hxy hB
  have hz : shift 0 0 (zeroLift x y) = zeroLift x y := by
    funext i
    simp [shift, shiftPt]
  rw [hz] at hBdev
  have hBm : B ∈ overFT := ⟨x, y, hxy.1, fun i => by
    change ((fun i => (B i).dev) i).1 = _
    rw [hBdev]
    rfl⟩
  let D : (Fin 5 → Cover) → Fin 5 → ℂ × ℂ × ℂ := fun X i => (X i).dev
  have hD : Continuous D :=
    continuous_pi fun i => Cover.continuous_dev.comp (continuous_apply i)
  have hT : IsPreconnected (D '' connectedComponentIn overFT B) :=
    isPreconnected_connectedComponentIn.image D hD.continuousOn
  have hO : ∀ W ∈ D '' connectedComponentIn overFT B, OverFT W := by
    rintro _ ⟨Y, hY, rfl⟩
    obtain ⟨x', y', hg, hi⟩ := connectedComponentIn_subset _ _ hY
    exact ⟨fun i => (Y i).isLift_dev, x', y', hg, hi⟩
  have h₀ : zeroLift x y ∈ D '' connectedComponentIn overFT B :=
    ⟨B, mem_connectedComponentIn hBm, hBdev⟩
  have := lifted_five_term hxy hT hO h₀ hv ⟨X₀, hX₀, rfl⟩
  rw [altRogers_eq, ← this]
  congr 1
  funext i
  exact Cover.dev_act _ _ _

end ExtendedBloch
