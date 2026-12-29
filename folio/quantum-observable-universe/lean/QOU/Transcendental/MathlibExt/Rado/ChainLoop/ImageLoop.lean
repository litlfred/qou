/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.ChainLoop.IsLoopLoop

/-!
# The boundary loop of a cycle of arcs: `image_loop`

One step of `QOU.Transcendental.MathlibExt.Rado.ChainLoop`.

Archimedean step: T3 `image_loop`
-/

namespace MathlibExt.Rado

open Set Metric Schoenflies unitInterval

namespace Chain

variable {E : Type*} {p : E → ℝ → Plane}

variable (hs : Sys p)

include hs

theorem image_loop {ds : List (E × Bool)} (hc : IsCycle p ds) : loop p ds '' I = pset p ds := by
  have hk := hc.length_pos
  have hk' : (0 : ℝ) < ds.length := by exact_mod_cast hk
  ext z
  constructor
  · rintro ⟨t, ht, rfl⟩
    rcases ht.2.lt_or_eq with ht1 | rfl
    · obtain ⟨i, hi, s, h0, h1, -, hv⟩ := loop_Ico hk ⟨ht.1, ht1⟩
      rw [hv]
      exact mem_pset.2 ⟨ds[i], List.getElem_mem hi, orient_mem (p := p) _ ⟨h0, h1.le⟩⟩
    · rw [loop_one hs hc]
      exact mem_pset.2 ⟨ds[0], List.getElem_mem hk, src_mem hs _⟩
  · intro hz
    obtain ⟨x, hx, hzx⟩ := mem_pset.1 hz
    obtain ⟨i, hi, rfl⟩ := List.getElem_of_mem hx
    obtain ⟨s, hsI, rfl⟩ := exists_orient _ hzx
    refine ⟨(i + s) / ds.length, ⟨div_nonneg (by have := hsI.1; positivity) hk'.le, ?_⟩, loop_sector hs hc hi hsI.1 hsI.2⟩
    rw [div_le_one hk']
    have : ((i + 1 : ℕ) : ℝ) ≤ ds.length := by exact_mod_cast hi
    push_cast at this; linarith [hsI.2]

end Chain

end MathlibExt.Rado
