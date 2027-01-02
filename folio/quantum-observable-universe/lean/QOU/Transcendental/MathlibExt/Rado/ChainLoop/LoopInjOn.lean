/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.ChainLoop.LoopOne
import QOU.Transcendental.MathlibExt.Rado.Chains.PsetNil

/-!
# The boundary loop of a cycle of arcs: `loop_injOn`

One step of `QOU.Transcendental.MathlibExt.Rado.ChainLoop`.

Archimedean step: T3 `loop_injOn`
-/

namespace MathlibExt.Rado

open Set Metric Schoenflies unitInterval

namespace Chain

variable {E : Type*} {p : E → ℝ → Plane}

variable (hs : Sys p)

include hs

theorem loop_injOn {ds : List (E × Bool)} (hc : IsCycle p ds) :
    InjOn (loop p ds) (Ico 0 1) := by
  have hk := hc.length_pos
  intro t ht t' ht' heq
  obtain ⟨i, hi, s, hs0, hs1, rfl, hv⟩ := loop_Ico hk ht
  obtain ⟨j, hj, s', hs0', hs1', rfl, hv'⟩ := loop_Ico hk ht'
  rw [hv, hv'] at heq
  by_cases hij : i = j
  · subst hij
    rw [orient_injOn hs _ ⟨hs0, hs1.le⟩ ⟨hs0', hs1'.le⟩ heq]
  exfalso
  have hne : ds[i].1 ≠ ds[j].1 := by
    intro h
    have := (hc.nodup_fst).getElem_inj_iff (i := i) (j := j) (hi := by simpa using hi)
      (hj := by simpa using hj)
    exact hij (this.1 (by simpa using h))
  have hz := orient_mem (p := p) ds[i] ⟨hs0, hs1.le⟩
  have hz' := orient_mem (p := p) ds[j] ⟨hs0', hs1'.le⟩
  rw [heq] at hz
  have tosrc : ∀ (a : ℕ) (ha : a < ds.length) (b : ℕ) (hb : b < ds.length) (u u' : ℝ),
      0 ≤ u → u < 1 → 0 ≤ u' → u' < 1 → ds[a].1 ≠ ds[b].1 →
      orient p ds[a] u ∈ dset p ds[b] → orient p ds[a] u = src p ds[a] := by
    intro a ha b hb u u' hu0 hu1 _ _ hab hmem
    rcases meet_d hs hab (orient_mem (p := p) _ ⟨hu0, hu1.le⟩) hmem with h | h
    · exact h
    · exfalso
      rw [← orient_one] at h
      have := orient_injOn hs _ ⟨hu0, hu1.le⟩ ⟨zero_le_one, le_rfl⟩ h
      linarith
  have e1 := tosrc i hi j hj s s' hs0 hs1 hs0' hs1' hne (heq ▸ hz')
  have e2 := tosrc j hj i hi s' s hs0' hs1' hs0 hs1 (Ne.symm hne) (heq.symm ▸ orient_mem (p := p) ds[i]
    ⟨hs0, hs1.le⟩)
  have hsrc : src p ds[i] = src p ds[j] := by rw [← e1, heq, e2]
  have := (hc.nodup_src hs).getElem_inj_iff (i := i) (j := j) (hi := by simpa using hi)
    (hj := by simpa using hj)
  exact hij (this.1 (by simpa using hsrc))

end Chain

end MathlibExt.Rado
