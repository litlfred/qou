import QOU.Transcendental.QCalculus.ExtendedBloch.DevAct

/-!
# The extended pre-Bloch group and Neumann's Proposition 2.5: `continuous_dev`

The files of this folder form a chain, with one analytic statement in each file.

-- Ref: [neumann2004] library/0307092v2/0307092v2.pdf, §2
-/

namespace ExtendedBloch

open Complex QOU.MathlibExt Filter Topology

namespace Cover

theorem continuous_dev : Continuous dev := by
  refine continuous_quot_lift _ ?_
  have cz : Continuous SplitPlane.z := continuous_fst.comp continuous_subtype_val
  have cl : Continuous SplitPlane.logz :=
    (continuous_fst.comp continuous_snd).comp continuous_subtype_val
  have cl1 : Continuous SplitPlane.log1z :=
    (continuous_snd.comp continuous_snd).comp continuous_subtype_val
  have ci : Continuous fun n : ℤ => (n : ℂ) := continuous_of_discreteTopology
  unfold coords
  exact (cz.comp continuous_fst).prodMk
    (((cl.comp continuous_fst).add
      ((ci.comp (continuous_fst.comp continuous_snd)).mul continuous_const)).prodMk
    ((cl1.comp continuous_fst).neg.add
      ((ci.comp (continuous_snd.comp continuous_snd)).mul continuous_const)))

end Cover

end ExtendedBloch
