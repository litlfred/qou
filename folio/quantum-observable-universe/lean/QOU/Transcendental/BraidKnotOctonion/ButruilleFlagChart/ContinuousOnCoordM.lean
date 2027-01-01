import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagChart.ContinuousOfC

/-!
# The chart of the flag manifold `SU(3)/U(1)²`, step 8 of 16: `continuousOn_coordM`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagChart`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.continuousOn_coordM`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology

open MathlibExt.FlagFrame

theorem continuousOn_coordM : ContinuousOn coordM cellM := by
  refine (QuotientGroup.isOpenQuotientMap_mk.isQuotientMap.continuousOn_isOpen_iff
    isOpen_cellM).mpr ?_
  exact (continuous_ofC.comp_continuousOn continuousOn_coordC).mono fun g h =>
    (mk_mem_cellM g).mp h

end QOU.Eightfold.ButruilleNK.Flag
