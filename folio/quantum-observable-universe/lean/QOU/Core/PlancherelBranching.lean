/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Core.YoungContentSecondDifference
import BraidKnotOctonion.HookProductHLF

/-!
# The Plancherel weights are coherent at every level

Bean `qou-alds` (red team 2026-12-04, gap 8): the Kerov/Plancherel weights `f^λ` were checked to
be coherent for `k ≤ 8` only (probe), with general `k` cited (Féray–Méliot, arXiv:1001.2180,
Def.-Prop. 2.1). Here is the general case. Summing Kerov's formula
(`transitionWeight_content`) over the addable cells, and using that Kerov's weights add up to `1`
(`sum_transitionWeight`), gives the branching rule of the Young graph

  `Σ_{s addable} f^{μ + s} = (|μ| + 1) · f^μ`

for every Young diagram `μ`. It is the classical (q = 1) companion of `ocneanu_coherent`.
-/

set_option autoImplicit false

namespace QOU.Observations.BianeConcentration

open Finset QOU.Mathlib QOU.BraidKnot

variable (μ : YoungDiagram)

theorem numSYT_ne_zero : (numSYT μ : ℝ) ≠ 0 := by
  have h := QOU.BraidKnot.HookProductHLF.numSYT_mul_hookProduct μ
  have : numSYT μ ≠ 0 := by
    intro h0; rw [h0, zero_mul] at h; exact (Nat.factorial_ne_zero _) h.symm
  exact_mod_cast this

/-- **Branching rule of the Young graph (Plancherel coherence), every level.** -/
theorem sum_numSYT_addCell :
    ∑ s : {s : ℕ × ℕ // IsAddableCell μ s}, (numSYT (addCell μ s.1 s.2) : ℝ)
      = ((μ.card : ℝ) + 1) * numSYT μ := by
  have hD : ((μ.card : ℝ) + 1) * numSYT μ ≠ 0 :=
    mul_ne_zero (by positivity) (numSYT_ne_zero μ)
  have hsum : ∑ s : {s : ℕ × ℕ // IsAddableCell μ s}, transitionWeight μ (content s.1) = 1 := by
    rw [← sum_transitionWeight μ]
    refine Finset.sum_bij (fun s _ => content s.1) (fun s _ => ?_) (fun s _ t _ h => ?_)
      (fun x hx => ?_) (fun _ _ => rfl)
    · exact (mem_minima_iff μ _).2 ⟨s.1, s.2, rfl⟩
    · exact Subtype.ext (content_injOn μ s.2 t.2 h)
    · obtain ⟨s, hs, rfl⟩ := (mem_minima_iff μ x).1 hx
      exact ⟨⟨s, hs⟩, Finset.mem_univ _, rfl⟩
  have hk : ∀ s : {s : ℕ × ℕ // IsAddableCell μ s},
      transitionWeight μ (content s.1)
        = (numSYT (addCell μ s.1 s.2) : ℝ) / (((μ.card : ℝ) + 1) * numSYT μ) :=
    fun s => transitionWeight_content μ s.2
  simp_rw [hk, ← Finset.sum_div] at hsum
  exact (div_eq_one_iff_eq hD).1 hsum

end QOU.Observations.BianeConcentration
