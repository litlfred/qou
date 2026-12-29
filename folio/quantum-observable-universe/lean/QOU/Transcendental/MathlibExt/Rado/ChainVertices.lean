/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.ChainVertices.IsPathOfVertices
import QOU.Transcendental.MathlibExt.Rado.Chains.PsetNil
import QOU.Transcendental.MathlibExt.Rado.Chains.PsetNil

/-!
# Paths from vertex sequences, and the inside of a round circle

Bean `qou-0nr6`, issue #16026: Radó's theorem in Lean, step S8 (tools for the chart cells).

A list of distinct directed edges whose ends run through a sequence of distinct points is a path;
if the sequence closes up, it is a cycle. The inside of a round circle in the plane is its open
disc.

No axiom, no `sorry`.

The earlier results, one per module, are in `ChainVertices/`.

Archimedean step: T3 `isCycle_of_vertices`
-/

namespace MathlibExt.Rado

open Set Metric Schoenflies unitInterval Bornology

namespace Chain

variable {E : Type*} {p : E → ℝ → Plane} (hs : Sys p)

include hs

/-- **A cycle from a closed vertex sequence.** -/
theorem isCycle_of_vertices (ds : List (E × Bool)) (v : ℕ → Plane) (h2 : 2 ≤ ds.length)
    (hv : ∀ i (h : i < ds.length), src p ds[i] = v i ∧ tgt p ds[i] = v (i + 1))
    (hclose : v ds.length = v 0)
    (hinj : ∀ i j, i < ds.length → j < ds.length → v i = v j → i = j)
    (hnd : (ds.map Prod.fst).Nodup) : IsCycle p ds := by
  obtain ⟨d, r, rfl⟩ : ∃ d r, ds = d :: r := by
    cases ds with
    | nil => simp at h2
    | cons d r => exact ⟨d, r, rfl⟩
  rw [List.map_cons, List.nodup_cons] at hnd
  have hr0 : r ≠ [] := by rintro rfl; simp at h2
  obtain ⟨h0, h1⟩ := hv 0 (by simp)
  refine ⟨?_, hnd.1⟩
  have := isPath_of_vertices hs r (fun i => v (i + 1)) hr0
    (fun i h => hv (i + 1) (by simp; omega))
    (fun i j hi hj he => by
      simp only [List.length_cons] at hclose
      rcases Nat.lt_or_ge (i + 1) (r.length + 1) with hi' | hi'
      · rcases Nat.lt_or_ge (j + 1) (r.length + 1) with hj' | hj'
        · have := hinj (i + 1) (j + 1) (by simpa using hi') (by simpa using hj') he; omega
        · have hj2 : j + 1 = r.length + 1 := by omega
          rw [hj2, hclose] at he
          have := hinj (i + 1) 0 (by simpa using hi') (by simp) he; omega
      · have hi2 : i + 1 = r.length + 1 := by omega
        rcases Nat.lt_or_ge (j + 1) (r.length + 1) with hj' | hj'
        · rw [hi2, hclose] at he
          have := hinj 0 (j + 1) (by simp) (by simpa using hj') he; omega
        · omega) hnd.2
  simp only [List.length_cons] at hclose
  have h0' : src p d = v 0 := h0
  have h1' : tgt p d = v 1 := h1
  rw [h1', h0', ← hclose]
  exact this

end Chain

end MathlibExt.Rado
