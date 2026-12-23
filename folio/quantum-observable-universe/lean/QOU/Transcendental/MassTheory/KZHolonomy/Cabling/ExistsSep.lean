import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.MoverContinuousPath
import Mathlib.Topology.Compactness.Compact

/-!
# Small clusters stay apart

For `ε` near `0`, points of different clusters are apart during the whole motion, by compactness of the
time interval (tube lemma).

Archimedean step: T3 `Mover.exists_sep`
-/

set_option autoImplicit false

namespace KZHolonomy.Cabling

open Set Filter Topology Metric

variable {N n : ℕ} {b : Fin N → Fin n} {ζ : Fin N → ℝ}

/-- For small `ε` points of different clusters stay apart during the whole motion. -/
theorem Mover.exists_sep (μ : Mover b ζ) : ∃ r > 0, ∀ t ∈ Icc (0 : ℝ) 1, ∀ ε ∈ Metric.closedBall (0 : ℂ) r, ∀ x y, b x ≠ b y →
    μ.path ε t x - μ.path ε t y ≠ 0 := by
  -- the pairs `(t, ε)` at which points of different clusters are apart
  let S : Set (ℝ × ℂ) := {p | ∀ x y, b x ≠ b y → μ.path p.2 p.1 x ≠ μ.path p.2 p.1 y}
  have hopen : IsOpen S := by
    simp only [S, setOf_forall]
    refine isOpen_iInter_of_finite fun x => isOpen_iInter_of_finite fun y => ?_
    by_cases h : b x = b y
    · simp [h]
    · simpa [h] using isOpen_ne_fun (μ.continuous_path x).1 (μ.continuous_path y).1
  have hsub : Icc (0 : ℝ) 1 ×ˢ ({0} : Set ℂ) ⊆ S := by
    rintro ⟨t, ε⟩ ⟨ht, rfl⟩ x y h
    simpa [path] using μ.z_sep t ht x y h
  obtain ⟨u, v, -, hv, hu, h0, huv⟩ := generalized_tube_lemma isCompact_Icc
    isCompact_singleton hopen hsub
  obtain ⟨r, hr, hrv⟩ := nhds_basis_closedBall.mem_iff.1 (hv.mem_nhds (h0 rfl))
  exact ⟨r, hr, fun t ht ε hε x y h =>
    sub_ne_zero.2 (huv (mk_mem_prod (hu ht) (hrv hε)) x y h)⟩

end KZHolonomy.Cabling
