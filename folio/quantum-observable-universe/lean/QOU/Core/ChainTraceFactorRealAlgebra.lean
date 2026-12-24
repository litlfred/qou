import QOU.MassTheory.ChainTraceFactor

/-!
# Chain-trace factor names, re-exported (algebraic half of `ChainTraceFactorReal`)

Per-theorem strangler (shard S2): the ordered-field chain-trace algebra of
`QOU.MassTheory.ChainTraceFactor`, re-exported into the namespace
`QOU.Mass.ChainTraceFactor` that the `ℝ` consumers open. Moving the export out of
`QOU.Transcendental.MassTheory.ChainTraceFactorReal` lets the algebraic statements of
`FreeEnergyReadingIsSigned` and `IntraOrderingInvariance` live in `QOU/Core/`.
-/

namespace QOU.Mass.ChainTraceFactor

export QOU.MassTheory.ChainTraceFactor (
  qint3 wPlus wMinus markovZ heckeH deltaPN dPN twoStrandTrace
  qint3_eq qint3_add_one wPlus_eq wMinus_eq wPlus_add_wMinus
  twoStrandTrace_eq twoStrandTrace_zero markovZ_sub_heckeH markovZ_mul_mirror
  markovZ_pos mirror_pos heckeH_nonneg deltaPN_nonneg pn_factor_pos
  dPN_eq_convex convex_weights_sum dPN_strict_between factors_strict_mono heckeH_pos
)

end QOU.Mass.ChainTraceFactor
