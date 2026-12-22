import QOU.Transcendental.BraidKnotOctonion.CechSubdivCover
import QOU.Transcendental.BraidKnotOctonion.CechEdgeSubdiv
import QOU.Transcendental.BraidKnotOctonion.CechSameNerve

/-!
# `CechSubdivCover`, step 2 of 6: `ostar_nonempty`

Split from `QOU.Transcendental.BraidKnotOctonion.CechSubdivCover` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 ostar_nonempty
-/

set_option linter.unusedSectionVars false

open CategoryTheory Opposite TopologicalSpace
open CentralExtension.CechGerbe

namespace CentralExtension.Cech.PL

variable {X : Type} [TopologicalSpace X]

section Step

variable {V : Type} [Fintype V] [DecidableEq V] (F : Finset (Finset V)) (a b : V)


/-- A point of the shrunk cover over any vertex set lying in a face. -/
theorem ostar_nonempty (hab : a ≠ b) {S : Finset V} (hS : S.Nonempty) {f : Finset V}
    (hf : f ∈ F) (hSf : S ⊆ f) : ∃ x : PSpace F, ∀ w ∈ S, x ∈ ostar F a b w := by
  by_cases hb : b ∈ S
  · let c : V → ℝ := fun w => 1 / 2 * unif S w + if w = b then 1 / 2 else 0
    have hc0 : ∀ w, 0 ≤ c w := fun w => by
      have := QOU.Core.PL.unifW_nonneg (K := ℝ) S w; simp only [c]; split_ifs <;> linarith
    have hc1 : ∑ w, c w = 1 := by
      simp only [c, Finset.sum_add_distrib, ← Finset.mul_sum, QOU.Core.PL.unifW_sum (K := ℝ) hS, Finset.sum_ite_eq',
        Finset.mem_univ, if_true]
      norm_num
    have hcS : ∀ w, 0 < c w → w ∈ S := by
      intro w hw
      by_cases hwb : w = b
      · exact hwb ▸ hb
      · simp only [c, if_neg hwb, add_zero] at hw
        exact QOU.Core.PL.unifW_pos_mem (K := ℝ) (by linarith)
    have hua : unif S a ≤ 1 := QOU.Core.PL.unifW_le_one (K := ℝ) hS a
    refine ⟨⟨c, hc0, hc1, f, hf, fun w hw => hSf (hcS w hw)⟩, fun w hw => ⟨?_, fun e => ?_⟩⟩
    · have := QOU.Core.PL.unifW_pos (K := ℝ) hw; simp only [c]; split_ifs <;> linarith
    · subst e
      simp only [c, if_neg hab, if_pos, add_zero]
      have := QOU.Core.PL.unifW_pos (K := ℝ) hw
      linarith
  · refine ⟨⟨unif S, unif_mem F hS hf hSf⟩, fun w hw => ⟨QOU.Core.PL.unifW_pos (K := ℝ) hw, fun e => ?_⟩⟩
    exact (hb (e ▸ hw)).elim

end Step

section StepCover

variable {G : Type} [TopologicalSpace G] [CommGroup G] [IsTopologicalGroup G] [DiscreteTopology G]
  {ι₀ : Type} {U₀ : ι₀ → Opens X}

namespace Tri

variable (T : Tri X) {a b : T.V} (hab : a ≠ b)

/-- New star, in old coordinates. -/
def nstar (x : Option T.V) : Opens (PSpace T.F) :=
  ⟨{p | 0 < bwd a b p.1 x}, isOpen_lt continuous_const
    ((continuous_apply x).comp (continuous_bwd.comp continuous_subtype_val))⟩


end Tri
end StepCover
end CentralExtension.Cech.PL
