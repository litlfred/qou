import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJ.SqSumSubTriSum

/-!
# The interval of the sum

Archimedean step: T3 exists_racahInterval_eq

-- Ref: [costantino2007] F. Costantino, 6j-symbols, hyperbolic structures and the volume
--   conjecture, the proof of Theorem 3.9.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Filter Topology Real BlochWignerLobachevsky

variable {θ : Fin 6 → ℝ} {c : ℕ → Fin 6 → ℕ}

/-- The interval is `[a, b]` with `a ≤ b`. -/
theorem exists_racahInterval_eq {θ : Fin 6 → ℝ} (h : IsHyperbolicType θ) :
    ∃ i j, racahInterval θ = Set.Icc (triSum θ i) (min (sqSum θ j) 2) ∧
      triSum θ i < min (sqSum θ j) 2 := by
  obtain ⟨i, hi⟩ := Finite.exists_max (triSum θ)
  obtain ⟨j, hj⟩ := Finite.exists_min (sqSum θ)
  refine ⟨i, j, ?_, lt_min (by linarith [(sqSum_sub_triSum h i j).1]) (h.2 i).2.1⟩
  ext x
  simp only [racahInterval, Set.mem_setOf_eq, Set.mem_Icc, le_min_iff]
  exact ⟨fun ⟨a, b, c⟩ => ⟨a i, b j, c⟩, fun ⟨a, b, c⟩ =>
    ⟨fun k => (hi k).trans a, fun k => b.trans (hj k), c⟩⟩

end QOU.HyperbolicVolume.TruncatedTetrahedron
