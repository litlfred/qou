import QOU.Transcendental.QCalculus.ExtendedBloch.ExpTwoDefect

/-!
# Analytic continuation of the lifted five-term sum: `continuous_defect`

The files of this folder form a chain, with one analytic statement in each file.

-- Ref: [neumann2004] library/0307092v2/0307092v2.pdf, §2
-/

namespace ExtendedBloch

open Complex QOU.MathlibExt Filter Topology

theorem continuous_defect (j : Fin 5) : Continuous fun W => defect W j := by
  fin_cases j <;> simp only [defect] <;> simp <;> fun_prop

end ExtendedBloch
