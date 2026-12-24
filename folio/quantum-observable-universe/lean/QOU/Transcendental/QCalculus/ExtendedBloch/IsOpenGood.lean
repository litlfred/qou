import QOU.Transcendental.QCalculus.ExtendedBloch.DefectEventually

/-!
# Analytic continuation of the lifted five-term sum: `isOpen_good`

The files of this folder form a chain, with one analytic statement in each file.

-- Ref: [neumann2004] library/0307092v2/0307092v2.pdf, §2
-/

namespace ExtendedBloch

open Complex QOU.MathlibExt Filter Topology

theorem isOpen_good : IsOpen {e : ℂ × ℂ | Good e.1 e.2} := by
  unfold Good
  simp only [Set.setOf_and]
  refine (isOpen_ne_fun continuous_fst continuous_snd).inter
    ((isOpen_ne_fun continuous_fst continuous_const).inter
    ((isOpen_ne_fun continuous_fst continuous_const).inter
    ((isOpen_ne_fun continuous_snd continuous_const).inter
      (isOpen_ne_fun continuous_snd continuous_const))))

end ExtendedBloch
