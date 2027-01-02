import QOU.Transcendental.QCalculus.ExtendedBloch.AltRogersOfMem

/-!
# The extended Dehn invariant, step 1 of 2: `defect_of_mem`

The overview is in `QOU.Transcendental.QCalculus.ExtendedBloch.ExtendedDehn`.

Archimedean step: T3 ExtendedBloch.defect_of_mem
-/

set_option autoImplicit false

namespace ExtendedBloch

open Complex QOU.MathlibExt Filter Topology

/-- The logarithmic coordinates of a point of `FThat` satisfy the five linear relations. -/
theorem defect_of_mem {X : Fin 5 → Cover} (hX : X ∈ FThat) : defect (fun i => (X i).dev) = 0 := by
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
  have := defect_shift (propagate hT hO h₀ (zeroLift_base hxy).1 ⟨X₀, hX₀, rfl⟩).1 hv
  rw [← this]
  congr 1
  funext i
  exact Cover.dev_act _ _ _

end ExtendedBloch
