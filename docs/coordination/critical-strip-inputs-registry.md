# Critical-strip inputs: registry (updated for push 2)

Source: `folio/quantum-observable-universe/lean/QOU/Transcendental/Zeta/CriticalStripInputs.lean`.
Hypotheses are Prop structures, never axioms. No baseline changes.

## Still admitted (crossings)

| Statement | Lean name | Source / pay-down path | Owner |
|---|---|---|---|
| Eta limit equals `(1-2^{1-s})ζ(s)` on `0<s<1` | `EtaIdentification` | Hasse-Dirichlet (H4 of `ContinuationBoundary`); Titchmarsh §2.1 | Hasse thread, bean qou-rhs1 |
| Convexity growth bound for `ζ`, `0≤Re s≤1`, `|Im s|≥1` | `StripGrowthBound` | Phragmen-Lindelof; `ZetaGrowth` | Hasse thread |
| Vertical decay of `Γ` | `GammaVerticalDecay` | Stirling in a strip | Hasse thread |

## Proved (no longer crossings)

| Statement | Lean name | File |
|---|---|---|
| Strip functional equation, real form | `strip_functional_equation` | CriticalStripInputs (Mathlib `riemannZeta_one_sub`) |
| Gauss multiplication, every `n`, as a cut | `gauss_multiplication_convergesTo` | GaussMultiplicationCut |
| Eta partial sums are a located cut, `s>0` | `eta_partial_sums_cut` | EtaStripCut |
| Stirling-Wallis constant cut | `stirling_constant_convergesTo` | StirlingWallisCut |
| Gamma reflection cut, `0<s<1` | `gamma_reflection_convergesTo` | GammaReflectionCut |
| Gamma duplication cut | `gamma_duplication_convergesTo` | GammaDuplicationCut |
| Adelic gamma ratio cut | `adelic_gamma_ratio_convergesTo` | AdelicGammaFactor |
| Adelic FE, real `t>1` | `adelic_functional_equation_cut` | AdelicFunctionalEquation |

Conditional: `eta_strip_continuation` (on `EtaIdentification`). Never wire as Derived.

## Caveat on "proved"

`strip_functional_equation` takes Mathlib's `ζ` and `Γ` as given real numbers. It is proved, but
not derived from cuts: the cut-form derivation (Poisson/theta as a cut) is not done.
