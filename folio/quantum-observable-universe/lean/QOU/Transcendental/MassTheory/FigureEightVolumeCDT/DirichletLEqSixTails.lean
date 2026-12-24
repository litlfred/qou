import QOU.Transcendental.MassTheory.FigureEightVolumeCDT.SummableLTerms

/-!
# `FigureEightVolumeCDT`, step 3 of 15: `dirichletL_eq_sixTails`

Split from `QOU.Transcendental.MassTheory.FigureEightVolumeCDT` so that each module carries one archimedean statement (strangler
lane, per-theorem audit). The overview is in the root file. Names and namespaces are
unchanged.
-/

namespace QOU.Transcendental.Volumes

open Real

theorem dirichletL_eq_sixTails :
    dirichletLChiMinus3Two = sixTail 1 - sixTail 2 + (sixTail 4 - sixTail 5) := by
  unfold dirichletLChiMinus3Two
  rw [← tsum_even_add_odd]
  · congr 1
    · unfold sixTail
      rw [← (summable_sixTail 1 le_rfl).tsum_sub (summable_sixTail 2 (by norm_num))]
      congr 1; funext m; push_cast; ring_nf
    · unfold sixTail
      rw [← (summable_sixTail 4 (by norm_num)).tsum_sub (summable_sixTail 5 (by norm_num))]
      congr 1; funext m; push_cast; ring_nf
  · exact summable_L_terms.comp_injective (fun a b h => by simpa using h)
  · exact summable_L_terms.comp_injective (fun a b h => by simpa using h)

end QOU.Transcendental.Volumes
