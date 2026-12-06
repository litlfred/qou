# Critical-strip inputs: admitted crossings registry

Source file: `folio/quantum-observable-universe/lean/QOU/Transcendental/Zeta/CriticalStripInputs.lean`.
Each row is a Prop-valued structure (a hypothesis in a theorem's type, never an axiom). None is
proved in qou; each is a true statement with a named literature or Mathlib source. No baseline
changes: structures are not counted by the strangler ratchets.

| Statement | Lean name | Status | Source / pay-down path | Owner |
|---|---|---|---|---|
| Eta partial sums are a located cut on `0<s<1` with point `(1−2^{1−s})ζ(s)` | `EtaStripContinuation` | admitted | `HasseConvergence` (Hasse-Sondow); Titchmarsh §2.1 | Hasse thread, bean qou-rhs1 |
| Explicit rate `(n+2)^{-s}` for the eta cut | `EtaRate` | admitted | alternating series; Mathlib `Antitone.alternating_series_le_tendsto` | adelic thread |
| `ζ(1−s)=2(2π)^{-s}cos(πs/2)Γ(s)ζ(s)` on the strip | `StripFunctionalEquation` | admitted | Mathlib `riemannZeta_one_sub` (H5 of `ContinuationBoundary`) | adelic thread |
| Gauss multiplication, general `n`, as a cut | `GaussMultiplicationCut` | admitted (n=1,2 proved: `GammaDuplicationCut`) | Gauss 1812; Mathlib `Real.Gamma_mul_Gamma_add_half` generalised; constant is the Stirling-Wallis cut | adelic thread |
| Convexity growth bound for `ζ` on `0≤Re s≤1`, `|Im s|≥1` | `StripGrowthBound` | admitted | Phragmen-Lindelof; `ZetaGrowth` Carlson-type bound | Hasse thread |
| Vertical decay of `Γ` | `GammaVerticalDecay` | admitted | Stirling in a strip; Mellin/Gamma bound | Hasse thread |

Proved (not crossings): `stirling_constant_convergesTo` (`StirlingWallisCut`),
`gamma_reflection_convergesTo` (`GammaReflectionCut`), `gamma_duplication_convergesTo`
(`GammaDuplicationCut`), `adelic_gamma_ratio_convergesTo` (`AdelicGammaFactor`),
`adelic_functional_equation_cut` (`AdelicFunctionalEquation`, real `t>1`).

Conditional: `strip_functional_equation_cut` takes `StripFunctionalEquation` as its hypothesis.
Never wire it as Derived.
