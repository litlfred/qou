# Critical-strip inputs: registry (updated for push 2)

Source: `folio/quantum-observable-universe/lean/QOU/Transcendental/Zeta/CriticalStripInputs.lean`.
Hypotheses are Prop structures, never axioms. No baseline changes.

## Still admitted (crossings)

| Statement | Lean name | Source / pay-down path | Owner |
|---|---|---|---|
| Eta limit equals `(1-2^{1-s})ζ(s)` on `0<s<1` | `EtaIdentification` | Hasse-Dirichlet (H4 of `ContinuationBoundary`); Titchmarsh §2.1 | Hasse thread, bean qou-rhs1 |
| Convexity growth bound for `ζ`, `0≤Re s≤1`, `|Im s|≥1` | `StripGrowthBound` | Phragmen-Lindelof; `ZetaGrowth` | Hasse thread |
| Vertical decay of `Γ` | `GammaVerticalDecay` | Stirling in a strip | Hasse thread |

| θ-tail Mellin continuation to the strip (cut form), with the Riemann symmetric integral | `StripThetaContinuation` | s>1 case now PROVED as a cut (`ThetaSymmetricCut.theta_symmetric_cut`: change of variables, `psi_inversion`, two elementary integrals); only the continuation 0<s<1 (identity theorem, H3) stays admitted | H3 with Hasse thread |

## Proved (no longer crossings)

| Statement | Lean name | File |
|---|---|---|
| Strip functional equation, real form | `strip_functional_equation_cut` | CriticalStripInputs (Mathlib `riemannZeta_one_sub`) |
| Gauss multiplication, every `n`, as a cut | `gauss_multiplication_convergesTo` | GaussMultiplicationCut |
| Gaussian Poisson (theta functional equation) as located cuts | `theta_functional_equation_cut` | ThetaPoissonCut (Mathlib `Real.tsum_exp_neg_mul_int_sq`) |
| Mellin transform of the Gaussian kernel (termwise θ→ξ step) as a cut | `mellin_gaussian_convergesTo` | MellinGaussianCut |
| Inversion law of the theta tail ψ(1/t)=√t ψ(t)+(√t−1)/2 | `psi_inversion` | ThetaPsiInversion |
| Eta partial sums are a located cut, `s>0` | `eta_partial_sums_cut` | EtaStripCut |
| Stirling-Wallis constant cut | `stirling_constant_convergesTo` | StirlingWallisCut |
| Gamma reflection cut, `0<s<1` | `gamma_reflection_convergesTo` | GammaReflectionCut |
| Gamma duplication cut | `gamma_duplication_convergesTo` | GammaDuplicationCut |
| Adelic gamma ratio cut | `adelic_gamma_ratio_convergesTo` | AdelicGammaFactor |
| Adelic FE, real `t>1` | `adelic_functional_equation_cut` | AdelicFunctionalEquation |

Conditional: `EtaStripContinuation` (eta cut with identified point; needs `EtaIdentification`). Never wire as Derived.

## Caveat on "proved"

Update (push 3): the theta transformation is now a pair of located cuts (`ThetaPoissonCut`), so the Poisson input is in cut form. Still open: the Mellin step from theta to `ξ(s)`, which would derive the strip FE from cuts.


`strip_functional_equation` takes Mathlib's `ζ` and `Γ` as given real numbers. It is proved, but
not derived from cuts: the cut-form derivation (Poisson/theta as a cut) is not done.

Update (push 4): termwise Mellin step is a cut (`MellinGaussianCut`: ∫ t^(a-1)e^(-rt) = r^(-a)Γ(a)). Still open: exchanging the sum over n with the integral (Mellin of θ-1 = Γ_ℝ(s)ζ(s) for s>1) and the continuation of that identity to the strip; both are admitted work, not yet stated as structures.

Update (push 5): sum/integral exchange done. `MellinThetaCut.mellin_theta_convergesTo` (a>1/2, Mellin of the theta tail as a cut, via absolute convergence and Tannery) and `MellinThetaZetaCut.mellin_theta_zeta_convergesTo` (real s>1: point π^(-s/2)Γ(s/2) Re ζ(s)). Proved, no new admitted structures. Remaining for a cut-derived strip FE: continuation of the Mellin identity to 0<s<1 via the theta tail split at t=1 (uses ThetaPoissonCut); admitted until done, owner adelic thread; EtaIdentification stays with the Hasse thread.
