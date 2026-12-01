# Audit: Analytic-Strangler Wave 3 Batch W3b — Complete `QOU/BraidsAndKnots/` Sweep (`26 -> 0`)

- **Date:** 2026-12-01
- **Bean:** `Refs: qou-dk7p` (Transcendental & Analytic Boundary Strangulation Epic)
- **Branch:** `claude/strangle-dk7p-batch-w3b-braidsandknots-sweep-20261201`
- **Scope:** Complete sweep of all 26 outside-boundary `QOU/BraidsAndKnots/**` modules (`24` baseline entries + `2` post-Nov-28 `NEW` entries), shrinking `docs/audits/transcendental-boundary-baseline.json` by `-24` entries (`124 -> 100`, `gone: 0`) and bringing `QOU/BraidsAndKnots/` to **`0` outside-boundary hits** with **`0` `.ts`/`.jsonld` modifications** and **`0` `QOU.Transcendental.*` imports** in the `QOU/BraidsAndKnots/BraidKnot.lean` barrel.

---

## 1. Executive Summary

Following owner rulings 2026-11-27 through 2026-11-30 (`docs/coordination/owner-rulings.md` Rows 257, 258, 263, 272, 314(2), 427, 428), every analytic (`HasDerivAt`, `deriv`, `iteratedDeriv`, `Filter.Tendsto`, `Continuous`, `tsum`, `CompleteSpace`), real-completion (`Real.sqrt`), or transcendental (`Real.exp`, `Real.log`, `Real.pi`, `Real.cos`, `Real.arccos`, `Real.cosh`, `Real.sinh`, `Real.tanh`, `Real.rpow`) construct in `QOU/BraidsAndKnots/` has been strangled via one of two zero-loss patterns:

1. **In-place algebraic conversion / root-or-ring-symbol split (10 modules + 2 cleaned importers):**
   Every bottleneck module with algebraic downstream consumers and every `.ts` `lean.ref`-targeted module stays at its canonical path in `QOU/BraidsAndKnots/` with pure `[CommRing R]` / `[Field K]` / strict-ordered-field (`ℚ`-inhabited) algebra, while its `ℝ` transcendental/analytic specialization moves into a `QOU/Transcendental/BraidsAndKnots/*Real.lean` companion wired in `QOU.lean`.
2. **Direct relocation behind `QOU/Transcendental/BraidsAndKnots/` (16 leaf/cluster modules):**
   Purely archimedean/analytic leaves with zero algebraic downstream consumers and zero path-sensitive `.ts` `lean.ref` pointers move via `git mv` to `QOU/Transcendental/BraidsAndKnots/`, preserving internal namespaces and declarations verbatim.

---

## 2. Module-by-Module Disposition (26 Modules)

### A. In-Place Algebraic Conversions & Companion Splits (10 Modules)

| # | Pure Module (`QOU/BraidsAndKnots/`) | Algebraic Formulation | Transcendental Companion (`QOU/Transcendental/BraidsAndKnots/`) |
|---|---|---|---|
| 1 | `DeltaLambdaSignRule.lean` | Partition combinatorics, Macdonald `n(λ)` sign rule, Burnside scaffold, `[Field K]` `spectralCosArg` & `mesonMassRatio` (`0` `ℝ` imports) | `DeltaLambdaSignRuleReal.lean` (`spectralCorrection` via `Real.arccos`) |
| 2 | `InterNucleonChannelColorTube.lean` | `ColorSheet`, `QuarkFlavor`, `InterNucleonChannelColorTube`, `[Field K]` golden-ratio cosine polynomial `9c₁² − 3c₁ − 1 = 0` (`reebCosT1Alg_poly_rel`); untaints `CFromColorFlavorSwap` & `ColourTubeMirrorReading` | `InterNucleonChannelColorTubeReal.lean` (`colorSheet_fiber_rotation_angle`) |
| 3 | `QBetaCategoricalPrecisionLadder.lean` | Hoefsmit root-parameterised ladder (`b² = hoefsmitBSq q`, `[CommRing R]`/`[Field K]` rungs `N2..N5`, `precision_ladder_N5_canonical_compat_root`); untaints `BraidKnot.lean` & `u-coordinate-discharges.lean` | `QBetaCategoricalPrecisionLadderReal.lean` (`hoefsmitB`, `N1_factor`, `Q_beta_categorical`) |
| 4 | `QBetaPerBlockChiClosedForms.lean` | Rational `chi_block_*`, `delta_tau_M_surrogate` (`_deriv`, `_deriv2`), `[Field K]` `markov_parameter_root`, `CanonicalMarkovWeightsH3`, `ZRecursionCoeffs`; untaints `QBetaCanonicalMarkovWeightsInstance`, `QBetaDeltaTauSurrogateOrder2`, & `qbeta-delta-tau-canonical-conditional-q2-minus-1-factor.lean` | `QBetaPerBlockChiClosedFormsReal.lean` (Taylor orders 1–7 `HasDerivAt`/`iteratedDeriv` + `markov_parameter` & `explicitInstance`) |
| 5 | `QBetaReebSinhParity.lean` | `[Field K]` Laurent parity `reebCosh k q = (q^k + q^{-k})/2` (bar-even) & `reebSinh k q = (q^k - q^{-k})/2` (bar-odd) under `q ↦ q⁻¹`; untaints `QBetaCKRecursionKernelConstraints` | `QBetaReebSinhParityReal.lean` (`q = Real.exp η` `Real.cosh`/`Real.sinh` bridge) |
| 6 | `SubstrateEWHypotheses.lean` | Parameterises `SubstrateEWDerivations (piSym logCardS3Sym : ℝ)` by non-angle ring symbols (`Row 272`) | `HiggsCategoricalMassFormulaReal.lean` (`SubstrateEWDerivationsReal`) |
| 7 | `WignerSU4FromSpinIsospin.lean` | `Fin 2 × Fin 2` Slater `A = 4` singlet + `[Field K]` `WignerSU4FromSpinIsospin` with Plancherel entropy symbol `logInvW : ℕ → K` (refutable & satisfiable over `ℚ`) | `WignerSU4FromSpinIsospinReal.lean` (`WignerSU4FromSpinIsospinReal` at `Real.log (1 / W A)`) |
| 8 | `mobius_frobenius_kernel.lean` | `[Field K] [LinearOrder K] [IsStrictOrderedRing K]` ε–δ `q → 1` convergence (`MobiusFrobeniusKernelContext K E`, inhabited by `q`-dependent model over `ℚ`) | `MobiusFrobeniusKernelReal.lean` (`Filter.Tendsto` bridge over `[NormedAddCommGroup E]`) |
| 9 | `nsi_q_deformed_kernel.lean` | `[Field K] [LinearOrder K] [IsStrictOrderedRing K]` hard-pole divergence `nsi_q_kernel_hard_singularity` (`∀ M > 0, ∃ δ > 0, ...`, inhabited over `ℚ` at `q = 2`) | `NsiQDeformedKernelReal.lean` (`Filter.Tendsto ... Filter.atTop` bridge) |
| 10 | `eigenvalue_product_expansion.lean` | Proves `2 ∣ (Z − N)(Z + N − 1)` over `ℤ` (`halfCrossingExp`), giving `[Field K]` `zpow` `lambdaSym` + `[Field K] [CharZero K]` `log_lambdaSym_expansion_alg` (`0` `Real.rpow`!) | `EigenvalueProductExpansionReal.lean` (`lambdaSym_eq_rpow` & `log_lambdaSym_expansion`) |

### B. Relocated Transcendental / Analytic Leaves (`git mv` to `QOU/Transcendental/BraidsAndKnots/`, 16 Modules)

11. `Cl3Zeta5PslqIndependence.lean` *(barrel import moved from `BraidKnot.lean` to `QOU.lean`, along with `BringTrilogImaginaryTateRational`, leaving `BraidKnot.lean` with `0` `QOU.Transcendental.*` imports)*
12. `BondCutSymmetryLogBound.lean`
13. `BondCutSymmetryFibreTowerBound.lean`
14. `BondCutSymmetryNoSignDefiniteLogBound.lean`
15. `BringFiberActionInstance.lean`
16. `BarSymmetricBarAntiSymmetricIdentities.lean`
17. `BindingScaleCandidates.lean`
18. `FuchsianAnalytic.lean` *(updated import in `QOU.lean` and `QOU/Transcendental/BraidsAndKnots/AssociatorKZ.lean`)*
19. `KeystoneN5LevelSixSuffices.lean` *(updated import in `QOU.lean`)*
20. `LadderConventionLocalisation.lean`
21. `MuonKashaevReading.lean`
22. `QBetaQStarClosedFormExclusion.lean`
23. `TwoRoutesProtonMass.lean`
24. `WeakVertexCouplingNormalisationArchimedean.lean`
25. `YoungDiagramKernelA2MomentSkeleton.lean`
26. `RationalAssociator/ZetaCoefficients.lean`

---

## 3. Verification Gates

- **Lean 4.24.0 Overlay Compilation (`LEAN_NUM_THREADS=1`, `nice -n 15`):** All modified, companion, relocated, barrel (`BraidKnot.lean`), and downstream content-block (`u-coordinate-discharges.lean`, `qbeta-delta-tau-canonical-conditional-q2-minus-1-factor.lean`) modules compiled with `0` errors, `0` `sorry`, `0` custom `axiom`/`opaque`, and `0` `[Coev E]` on theorems; `/tmp/lean-ovl-w3b` deleted immediately upon completion.
- **`transcendental-boundary-audit.py --check`:** `0` `QOU/BraidsAndKnots/*` outside-boundary hits (`24` baseline drops `124 -> 100` + `2` `NEW` drops, `gone: 0`).
- **`lean-best-practices-lint.py --diff`:** `critical=0, major=0`.
- **`lean-kg-detangler.py --summary-only`:** `unassigned_modules=0`.
- **`dead-lean-pointer-audit.py`:** `0` new actionable findings.
- **`check-citation-keys.py --strict`:** `0` unresolved keys.
- **`gen-block-jsonld.sh --check --paper quantum-observable-universe` & `bun run scripts/run-validate.ts`:** `0` stale JSON-LD nodes, `0` `.ts`/`.jsonld` files touched, `0` validation errors.
