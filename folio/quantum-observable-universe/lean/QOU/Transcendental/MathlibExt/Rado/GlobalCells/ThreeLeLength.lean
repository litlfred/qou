/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.FaceCells
import QOU.Transcendental.MathlibExt.Rado.Chains.PsetNil
import QOU.Transcendental.MathlibExt.Rado.Chains.PsetNil
import QOU.Transcendental.MathlibExt.Rado.ChartSystem.PmMemSource

/-!
# The cell structure of a good cover: `three_le_length`

One step of `QOU.Transcendental.MathlibExt.Rado.GlobalCells`.

Archimedean step: T3 `three_le_length`
-/

namespace MathlibExt.Rado

open Set Metric Complex Arcs Schoenflies

namespace Segs

variable {X : Type} [TopologicalSpace X] [ChartedSpace ℂ X] {ι : Type} (d : ι → ChartDisc X)
  (hfin : ∀ i j, i ≠ j → ((d i).γ ∩ (d j).γ).Finite) [Finite ι]

include hfin in
/-- A cycle of the chart system has at least three edges. -/
theorem three_le_length (m : ι) {C : List (Em d hfin m × Bool)}
    (hC : Chain.IsCycle (pm d hfin m) C) : 3 ≤ C.length := by
  have hpair : ∀ dd : Em d hfin m × Bool,
      ({Chain.src (pm d hfin m) dd, Chain.tgt (pm d hfin m) dd} : Set Plane) =
        {pm d hfin m dd.1 0, pm d hfin m dd.1 1} := by
    rintro ⟨e, b⟩
    cases b <;> simp [Chain.src, Chain.tgt, pair_comm]
  have hzero : (0 : ℝ) ∈ Icc (0 : ℝ) 1 := ⟨le_rfl, zero_le_one⟩
  have hone : (1 : ℝ) ∈ Icc (0 : ℝ) 1 := ⟨zero_le_one, le_rfl⟩
  match C, hC with
  | [], h => exact absurd h id
  | [_], h => exact absurd h.1 id
  | [d1, d2], h =>
    exfalso
    obtain ⟨⟨h1, h2⟩, hne⟩ := h
    have hset : ({pm d hfin m d1.1 0, pm d hfin m d1.1 1} : Set Plane) =
        {pm d hfin m d2.1 0, pm d hfin m d2.1 1} := by
      rw [← hpair, ← hpair, h1, h2, pair_comm]
    have hX := congrArg (g d m '' ·) hset
    simp only [image_insert_eq, image_singleton, g_pm d hfin m _ hzero,
      g_pm d hfin m _ hone] at hX
    exact hne (List.mem_singleton.2 (Subtype.ext (nomulti d hfin _ _ hX)))
  | _ :: _ :: _ :: _, _ => simp

end Segs

end MathlibExt.Rado
