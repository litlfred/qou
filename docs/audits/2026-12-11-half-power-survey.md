# Half-power survey (bean qou-ewqp, 2026-12-11; re-measured 2026-12-14)

Owner ruling 2026-12-11, verbatim: "add to comm ring R/divided poweere strangulation milestone - where can restate w/o q^½ do so." Ratchet: `scripts/half-power-audit.py` (baseline `docs/audits/half-power-baseline.json`, strict row `half-power` in `scripts/lean-qa.py`). Skill: `skills/local/strangler-guard.md` (half-power).

## Classes

- **(a) parameter change.** The elements are Laurent in q after the change q^½ ↦ q (Hecke normalisation: eigenvalues q and −q⁻¹, skein h = q − q⁻¹, loop value [2]_q), or the statement already lives in the smaller ring ℤ[q^{±1}] and only needs to name it.
- **(b) clear a factor.** Multiply through by a power of q^½, or expand an even power, e.g. (q^½ − q^{−½})² = q − 2 + q⁻¹.
- **(c) keep.** Jones/Kauffman comparison, framing, the modular double, ramification. Do not touch these from this work item.

Every restatement in (a) or (b) changes content: offer it to the owner on a decision card first. The parameter change relabels the anchor (q₀ reads q₀^½ in the new variable): check `skills/local/precision-goals.md` before touching a numeric table.

## How the counts were taken

The 2026-12-11 survey's lists (class, file, count) are kept in bean qou-ewqp; its scanner and its one-line reasons did not reach main, so this file restates the lists and re-measures every file with `scripts/half-power-audit.py` on main bef0c2941. The new scanner also counts Lean names that carry a half-power (`qHalf`, `q_half`, `sqrtQ`, …) and square roots adjoined as data (`t ^ 2 = q`), so its Lean counts are larger. "—" means the file no longer has a half-power.

| class | file | 2026-12-11 | 2026-12-14 |
|---|---|---:|---:|
| a | `appendix-knot-periodic-table/knot-periodic-table.md` | 3 | 2 |
| a | `appendix-mass-binding-algorithms/tm-general-form.md` | 1 | 1 |
| a | `appendix-mass-binding-algorithms/tm-heavy-atom-examples.md` | 2 | 2 |
| a | `appendix-mass-binding-algorithms/tm-knot-pairs-intro.md` | 1 | 1 |
| a | `appendix-mass-binding-algorithms/tm-knot-pairs.md` | 1 | 1 |
| a | `appendix-mass-binding-algorithms/tm-notation-table1-data.md` | 3 | 3 |
| a | `appendix-mass-binding-algorithms/tm-worked-examples.md` | 1 | 1 |
| a | `appendix-mass-binding-algorithms/witness-computation-method.md` | 1 | 1 |
| a | `appendix-surreals/analytic-obstructions.md` | 1 | 1 |
| a | `appendix-surreals/surreal-appendix-intro.md` | 1 | 1 |
| a | `braids-and-knots/bar-involution-c5-algebraic-identities.md` | 7 | 7 |
| a | `braids-and-knots/feynman-eigenbasis.md` | 2 | 2 |
| a | `braids-and-knots/markov-axioms-primitive.md` | 1 | 1 |
| a | `brings-surface/approach-to-exceptional-divisor.md` | 2 | 2 |
| a | `brings-surface/descartes-elliptic-curve-proof.md` | 3 | 3 |
| a | `brings-surface/descartes-elliptic-curve.md` | 5 | 5 |
| a | `brings-surface/embeddability-closure-spectral-filter.md` | 2 | 2 |
| a | `brings-surface/fivefold-sheets-golden-ratio.md` | 4 | 4 |
| a | `brings-surface/thurston-relaxation.md` | 1 | 1 |
| a | `climax-volume-mass/q-angular-momentum-interpretation.md` | 2 | 2 |
| a | `climax-volume-mass/skein-crossing-asymmetry-prop.md` | 2 | 2 |
| a | `climax-volume-mass/skein-crossing-asymmetry.md` | 2 | 2 |
| a | `information-theory/g-q-closed-form.md` | 1 | 1 |
| a | `information-theory/golden-ratio-transport.md` | 2 | 2 |
| a | `information-theory/skein-turing-machine.md` | 2 | 2 |
| a | `information-theory/substrate-computation.md` | 1 | 1 |
| a | `information-theory/swampland-emergent-coupling.md` | 1 | 1 |
| a | `knots-particles-confinement/crossing-energy.md` | 2 | 2 |
| a | `knots-particles-confinement/knot-particle-generation-consequences.md` | 2 | 2 |
| a | `knots-particles-confinement/knot-particle-generation-interpretation.md` | 2 | 2 |
| a | `lean/BraidKnotOctonion/PhiQTowerAlgebraicStratification.lean` | 1 | 1 |
| a | `lean/BraidKnotOctonion/ThreeCalibrationInputs.lean` | 1 | 7 |
| a | `lean/CompactQuantumMetrics/OqSU2BudgetAllDirections.lean` | 2 | 2 |
| a | `lean/CompactQuantumMetrics/OqSU2BudgetHaar.lean` | 2 | 2 |
| a | `lean/CompactQuantumMetrics/OqSU2BudgetSign.lean` | 2 | 2 |
| a | `lean/QOU/BraidsAndKnots/volume_perturbation.lean` | 1 | 1 |
| a | `lean/QOU/FluidDynamics/q_ns_block_viscous_dissipation.lean` | 2 | 2 |
| a | `lean/QOU/FluidDynamics/q_ns_haar_budget_full.lean` | 1 | 1 |
| a | `lean/QOU/MassTheory/EmSpectralCompleteness.lean` | 20 | 22 |
| a | `lean/QOU/Nuclear/TetrahedronEdgeQWeylBridge.lean` | 145 | 149 |
| a | `lean/QOU/Transcendental/MassTheory/BalancedMomentConfluenceReal/ContinuousQint.lean` | 1 | 1 |
| a | `lean/QOU/Transcendental/MassTheory/NuclearNormalForms.lean` | 5 | 5 |
| a | `mass-endomorphism/markov-trace-frobenius-selection-proof.md` | 1 | 1 |
| a | `mass-endomorphism/qbeta-per-block-chi-closed-forms-extensions.md` | 2 | 2 |
| a | `mass-endomorphism/qou-motivic-galois-instance.md` | 1 | 1 |
| a | `mass-theory/algebraic-geometric-dilog-equivalence.md` | 2 | 2 |
| a | `mass-theory/alpha-basis-knot-delta-q-proof.md` | 1 | 1 |
| a | `mass-theory/alpha-basis-knot-delta-q.md` | 1 | 1 |
| a | `mass-theory/alpha-k-derivation-procedure-proof.md` | 2 | 2 |
| a | `mass-theory/archimedean-functor-uniqueness-context.md` | 4 | 4 |
| a | `mass-theory/atom-knot-mass-derivation-proof.md` | 2 | 2 |
| a | `mass-theory/binding-scale-catalan.md` | 2 | 2 |
| a | `mass-theory/brane-tower-z-habiro.md` | 1 | 1 |
| a | `mass-theory/categorical-transfer-matrix-properties.md` | 1 | 1 |
| a | `mass-theory/delta-max-uniform-bound.md` | 1 | 1 |
| a | `mass-theory/deuteron-fusion-frame-proof.md` | 1 | 1 |
| a | `mass-theory/deuteron-fusion-frame.md` | 1 | 1 |
| a | `mass-theory/figure-8-archimedean-illustration.md` | 3 | 3 |
| a | `mass-theory/gb-residue-spectral-sum-proof.md` | 2 | 1 |
| a | `mass-theory/gb-residue-spectral-sum.md` | 2 | 2 |
| a | `mass-theory/geom-yekutieli-alignment.md` | 4 | 5 |
| a | `mass-theory/gs-archimedean-agreement-residue.md` | 2 | 2 |
| a | `mass-theory/gs-archimedean-agreement-trace.md` | 1 | 1 |
| a | `mass-theory/habiro-pochhammer-bridge.md` | 2 | 2 |
| a | `mass-theory/habiro-precision-ladder-equivalence.md` | 1 | 1 |
| a | `mass-theory/habiro-residue-sum-equivalence-proof.md` | 2 | 2 |
| a | `mass-theory/habiro-residue-sum-equivalence.md` | 3 | 3 |
| a | `mass-theory/hoefsmit-scattering-pipeline.md` | 1 | 1 |
| a | `mass-theory/ks-multiplicativity-via-markov.md` | 1 | 1 |
| a | `mass-theory/mass-spectrum-generating-function.md` | 1 | 1 |
| a | `mass-theory/mass-table-z1-20.md` | 3 | 3 |
| a | `mass-theory/operator-selection-lp-interpretation.md` | 1 | 1 |
| a | `mass-theory/pentagon-uv-commutation.md` | 1 | 1 |
| a | `mass-theory/phi-q-tower-algebraic-stratification.md` | 3 | 3 |
| a | `mass-theory/pre-tau-vs-post-tau.md` | 1 | 1 |
| a | `mass-theory/quantum-dilogarithm-stratified-partial-argument.md` | 2 | 2 |
| a | `mass-theory/three-calibration-inputs.md` | 1 | 1 |
| a | `mass-theory/transfer-matrix-operator.md` | 4 | 4 |
| a | `mass-theory/vhat-pair-commutation-trace-proof.md` | 3 | 3 |
| a | `mass-theory/vhat-pair-commutation-trace.md` | 3 | 3 |
| a | `mass-theory/y-lambda-cyclotomic-factorization.md` | 1 | 1 |
| a | `mass-theory/y-lambda-recipe-from-partition.md` | 1 | 1 |
| a | `notation/notation-collisions.md` | 3 | 3 |
| a | `nuclear-interactions/jucys-murphy-four-row-wigner-cusp-benchmark.md` | 2 | 2 |
| a | `nuclear-interactions/q-beta-cos-resummation.md` | 2 | 2 |
| a | `observations/building-block-knots-table6-data.md` | 2 | 2 |
| a | `observations/elliptic-stability-locus.md` | 1 | 1 |
| a | `observations/eos-borromean-cfl-proof.md` | 2 | 2 |
| a | `observations/hadron-half-life-verification-table1-data.md` | 2 | 2 |
| a | `observations/shell-threading-conjecture.md` | 4 | 4 |
| a | `observations/strangelet-double-beta.md` | 2 | 2 |
| a | `observations/tritium-decay-knot-equation.md` | 2 | 2 |
| a | `predicted-spectra/alpha-em-categorical-trace-ratio.md` | 1 | 1 |
| a | `predicted-spectra/bar-t-duality-substrate-proof.md` | 3 | 3 |
| a | `predicted-spectra/beta-decay-skein-properties.md` | 15 | 15 |
| a | `predicted-spectra/chebyshev-torus-coefficients.md` | 2 | 2 |
| a | `predicted-spectra/e-hartree-categorical-derivation.md` | 2 | 2 |
| a | `predicted-spectra/em-completeness-interpretation.md` | 2 | 2 |
| a | `predicted-spectra/em-coupling-projection-discussion.md` | 1 | 1 |
| a | `predicted-spectra/em-coupling-projection-proof.md` | 5 | 4 |
| a | `predicted-spectra/em-coupling-projection.md` | 2 | 2 |
| a | `predicted-spectra/golden-ratio-degeneration.md` | 1 | 1 |
| a | `predicted-spectra/golden-skew-dual-node.md` | 1 | 1 |
| a | `predicted-spectra/gram-determinant-plancherel-ratio.md` | 1 | 1 |
| a | `predicted-spectra/groebner-nf-computation.md` | 3 | 3 |
| a | `predicted-spectra/kummer-shell-closure.md` | 1 | 1 |
| a | `predicted-spectra/parity-violation-skein-proof.md` | 4 | 4 |
| a | `predicted-spectra/q-chromaticity.md` | 2 | 2 |
| a | `predicted-spectra/reidemeister-action-table.md` | 4 | 4 |
| a | `predicted-spectra/schrodinger-color-falsifiability.md` | 2 | 2 |
| a | `predicted-spectra/schwinger-measure-computational-time.md` | 3 | 3 |
| a | `predicted-spectra/skein-finiteness-bound-table1-data.md` | 2 | — |
| a | `stochastic-mechanics/bar-involution-table3-data.md` | 2 | 2 |
| b | `braids-and-knots/braid-group-su2.md` | 4 | 4 |
| b | `braids-and-knots/q-casimir-exists-proof.md` | 1 | — |
| b | `fluid-dynamics/discrete-quantum-pressure.md` | 2 | 2 |
| b | `fluid-dynamics/tower-quantum-pressure.md` | 2 | 2 |
| b | `observations/trace-ratio-interpretation.md` | 2 | 2 |
| b | `predicted-spectra/hadron-half-life-proof.md` | 2 | 2 |
| b | `predicted-spectra/quantum-dilogarithm-volume-consequences.md` | 2 | 2 |
| b | `predicted-spectra/trace-ratio-observable-proof.md` | 2 | 2 |

## Not classified yet (134 files, 986 uses)

These carry a half-power but are in neither list of the 2026-12-11 survey: class (c) uses, files the first scanner did not see, or files written since. Classify each before restating it.

| file | 2026-12-14 |
|---|---:|
| `appendix-mass-binding-algorithms/tm-interactions.md` | 3 |
| `appendix-mass-binding-algorithms/tm-notation-table2-data.md` | 2 |
| `appendix-standard-model/bring-a4-seesaw-pmns-comparison.md` | 2 |
| `appendix-standard-model/complex-skew-cayley-full-ckm-jarlskog-comparison.md` | 1 |
| `appendix-standard-model/sm-operator-ledger-tables.md` | 1 |
| `appendix-surreals/categorical-sha-local-global.md` | 2 |
| `appendix-surreals/jones-birthday.md` | 2 |
| `braids-and-knots/chi-std-pernucleon-closed-form.lean` | 1 |
| `braids-and-knots/convention-d-is-hecke-twist.md` | 1 |
| `brings-surface/descartes-elliptic-curve.lean` | 14 |
| `climax-volume-mass/commutative-crossing-energy.md` | 2 |
| `eightfold-way/nonet-annular-singlet-and-borromean-discharge-comparison.md` | 6 |
| `fluid-dynamics/half-twist-dihedral-framing-and-pion-sphere-ladder-benchmark.md` | 2 |
| `fluid-dynamics/kelvin-dispersion-derivation-steps.md` | 1 |
| `fluid-dynamics/kelvin-dispersion-derivation.md` | 1 |
| `fluid-dynamics/quantum-peter-weyl.md` | 1 |
| `fluid-dynamics/tfcg-half-twist-k2-pion-sphere-unification.md` | 2 |
| `gravity-spacetime/lqg-entropy-qdim-partition-pole.lean` | 50 |
| `information-theory/quantum-temperature-remark.md` | 1 |
| `information-theory/toffoli-lp-stability.lean` | 4 |
| `introduction/intro-sm-26-parameters.md` | 1 |
| `lean/BraidKnotOctonion/BraidGroupNStrand.lean` | 1 |
| `lean/QOU/BraidsAndKnots/QBetaPerBlockChiClosedForms.lean` | 1 |
| `lean/QOU/BringsSurface/ComplexifiedCartanModularDoubleHitchinBridge.lean` | 111 |
| `lean/QOU/Core/ExteriorQuotientNormalisation.lean` | 1 |
| `lean/QOU/Core/NamedChoiceWave2Closures.lean` | 59 |
| `lean/QOU/EightfoldWay/FlavorSplitSubstrateMass.lean` | 2 |
| `lean/QOU/EightfoldWay/NonetAnnularSingletAndBorromeanDischarge.lean` | 49 |
| `lean/QOU/Nuclear/BorromeanDiquarkQuadrupoleSplit.lean` | 65 |
| `lean/QOU/Nuclear/C1NewtonRamification.lean` | 4 |
| `lean/QOU/Nuclear/DFrameClosedFormExponents.lean` | 1 |
| `lean/QOU/Nuclear/EdgeLinkArcFactor.lean` | 2 |
| `lean/QOU/Nuclear/HalfTwistDihedralFramingAndPionSphereLadder.lean` | 148 |
| `lean/QOU/Nuclear/InterfaceScalar.lean` | 1 |
| `lean/QOU/Nuclear/ThomaeJacksonCoulombAndAlphaTunneling.lean` | 5 |
| `lean/QOU/Observations/KinematicInertiaEquivalence.lean` | 1 |
| `lean/QOU/Observations/KinematicInertiaVacuumRing.lean` | 1 |
| `lean/QOU/Observations/RydbergContentLadder.lean` | 5 |
| `lean/QOU/Observations/VacuumRingSqrtQ.lean` | 2 |
| `lean/QOU/PreTranscription/T2Sl2Casimir.lean` | 2 |
| `lean/QOU/StandardModel/AlphaEmParabolicCosetDim.lean` | 37 |
| `lean/QOU/StandardModel/ConventionDRibbon.lean` | 1 |
| `lean/QOU/StandardModel/OqSU2HaarYukawaAndPodlesHiggs.lean` | 1 |
| `lean/QOU/StandardModel/PostLandingSmClassDischarges.lean` | 25 |
| `lean/QOU/StandardModel/WeinbergAngleRgAndStrangeMesonChannel.lean` | 21 |
| `lean/QOU/Transcendental/BraidKnotOctonion/MarkovZNLegacy.lean` | 3 |
| `lean/QOU/Transcendental/BraidsAndKnots/QBetaCanonicalMarkovWeightsExplicitSpec.lean` | 6 |
| `lean/QOU/Transcendental/BraidsAndKnots/QBetaCategoricalPrecisionLadderReal/HoefsmitBSq.lean` | 1 |
| `lean/QOU/Transcendental/BraidsAndKnots/QBetaPerBlockChiClosedFormsReal/MarkovParameterSymmetricForm.lean` | 7 |
| `lean/QOU/Transcendental/BraidsAndKnots/QBetaQStarClosedFormExclusion.lean` | 2 |
| `lean/QOU/Transcendental/HeckeTemperleyLieb/MarkovAxiomsPrimitiveReal.lean` | 2 |
| `lean/QOU/Transcendental/HeckeTemperleyLieb/MarkovConventionSeparation.lean` | 3 |
| `lean/QOU/Transcendental/HeckeTemperleyLieb/SeminormalV21TraceReal.lean` | 1 |
| `lean/QOU/Transcendental/MassTheory/GroundStateOrderingRefutationReal/ZCLtSelf.lean` | 1 |
| `lean/QOU/Transcendental/MassTheory/GroundStateOrderingRefutationReal/ZCSqEq.lean` | 1 |
| `lean/QOU/Transcendental/MassTheory/HadronicMassData/SkeinPndIdentityFalse.lean` | 10 |
| `lean/QOU/Transcendental/MassTheory/KohnoThm128.lean` | 1 |
| `lean/QOU/Transcendental/MathlibExt/QGevreyOrder.lean` | 1 |
| `lean/QOU/Transcendental/MathlibExt/RpowAlgebra.lean` | 8 |
| `lean/QOU/Transcendental/Nuclear/C1ConnectionAlgebraicIdentities.lean` | 3 |
| `lean/QOU/Transcendental/Nuclear/DLadderRadiusAlgebraicity.lean` | 2 |
| `lean/QOU/Transcendental/Nuclear/DecayLadderConventionDPositivityReal.lean` | 4 |
| `lean/QOU/Transcendental/Nuclear/EigenphaseCarrierVacuity.lean` | 2 |
| `lean/QOU/Transcendental/Nuclear/HalfTwistDihedralFramingReal.lean` | 10 |
| `lean/QOU/Transcendental/Nuclear/InterfaceScalarReal.lean` | 5 |
| `lean/QOU/Transcendental/RpowSqrtHelpers.lean` | 5 |
| `lean/QOU/Transcendental/Zeta/KowalskiWeylBeta.lean` | 2 |
| `lean/QOU/Units/ClockAlignment.lean` | 2 |
| `mass-endomorphism/conj-qbeta-c-k-closed-forms-derivation.md` | 4 |
| `mass-endomorphism/conj-qbeta-c-k-closed-forms.lean` | 1 |
| `mass-endomorphism/conj-qbeta-c-k-closed-forms.md` | 2 |
| `mass-endomorphism/markov-trace-hecke-functional.lean` | 13 |
| `mass-endomorphism/markov-z-reconciliation.md` | 9 |
| `mass-endomorphism/mass-endomorphism-conjecture.md` | 2 |
| `mass-endomorphism/qbeta-canonical-markov-weights-explicit-instance-comparison.md` | 1 |
| `mass-endomorphism/qbeta-canonical-markov-weights-explicit-instance-proof.md` | 2 |
| `mass-endomorphism/qbeta-canonical-markov-weights-explicit-instance.md` | 4 |
| `mass-endomorphism/qbeta-per-block-chi-closed-forms.lean` | 7 |
| `mass-theory/archimedean-image-table-table1-data.md` | 2 |
| `mass-theory/binding-genfun-qdifference.md` | 1 |
| `mass-theory/ck-extraction-from-algebraic-rules.lean` | 1 |
| `mass-theory/em-spectral-completeness-proof.md` | 9 |
| `mass-theory/em-spectral-completeness.md` | 15 |
| `mass-theory/flavor-split-substrate-comparison.md` | 9 |
| `mass-theory/hoefsmit-V21-cos-ansatz.md` | 2 |
| `mass-theory/hook-weight-derivation-proof.md` | 2 |
| `mass-theory/interface-knot-markov-z-numerical.md` | 1 |
| `mass-theory/markov-pair-z2.md` | 5 |
| `mass-theory/markov-trace-ratio-exact-proof.md` | 8 |
| `mass-theory/markov-trace-ratio-exact.lean` | 4 |
| `mass-theory/markov-trace-ratio-exact.md` | 4 |
| `mass-theory/q-beta-c3-hopf-three-fold-markov-context.md` | 1 |
| `mass-theory/q-beta-categorical-precision-ladder-context.md` | 2 |
| `mass-theory/q-beta-q-eq-one-shadow-gate-proof.md` | 6 |
| `mass-theory/q-beta-radius-of-convergence-gate.md` | 1 |
| `mass-theory/qbeta-z-recursion-to-ck-recursion-bridge-proof.md` | 1 |
| `mass-theory/rem-em-spectral-singlet-unit-object.md` | 1 |
| `mass-theory/rem-qstar-decay-sector-q0.md` | 8 |
| `mass-theory/square-series-multisummability-prior-art.md` | 1 |
| `mass-theory/transfer-matrix-operator.lean` | 8 |
| `models-of-qous/jones-polynomials.md` | 1 |
| `notation/definition-index.md` | 3 |
| `notation/notation-register-table3-data.md` | 4 |
| `nuclear-interactions/audit/qbeta-trace-counit-convergence-probe.md` | 2 |
| `nuclear-interactions/b3-local-minimum.md` | 2 |
| `nuclear-interactions/borromean-diquark-quadrupole-split-comparison.md` | 6 |
| `nuclear-interactions/borromean-diquark-quadrupole-split.lean` | 7 |
| `nuclear-interactions/borromean-diquark-quadrupole-split.md` | 1 |
| `nuclear-interactions/cottingham-np-split-comparison.md` | 1 |
| `nuclear-interactions/interface-band-between-isospin-weights.md` | 2 |
| `nuclear-interactions/q-beta-cos-resummation.lean` | 5 |
| `nuclear-interactions/tetrahedron-edge-q-weyl-bridge.lean` | 13 |
| `observations/alpha-decay-gamow-tunneling.lean` | 5 |
| `observations/atom-mass-full-hecke.md` | 2 |
| `observations/borromean-diquark-quadrupole-split-conjecture.md` | 4 |
| `observations/building-block-knots-table3-data.md` | 12 |
| `observations/building-block-knots.md` | 4 |
| `observations/feynman-qou-comparison.md` | 2 |
| `observations/mu-p-residual-two-readings.md` | 2 |
| `observations/qvalue-observation.md` | 4 |
| `observations/skein-mass-relation-proof.lean` | 2 |
| `observations/skein-mass-relation.lean` | 4 |
| `observations/strangelet-double-beta.lean` | 2 |
| `predicted-spectra/beta-decay-skein.lean` | 2 |
| `predicted-spectra/em-coupling-projection.lean` | 11 |
| `predicted-spectra/hadron-half-life.lean` | 2 |
| `predicted-spectra/shell-structure-eigenvalues.lean` | 2 |
| `predicted-spectra/spectrahedral-phase-collapse-melt.md` | 2 |
| `predicted-spectra/spectrahedral-phase-collapse-prior-art.md` | 1 |
| `predicted-spectra/topology-geometry-boundary-table-data.md` | 4 |
| `predicted-spectra/trace-ratio-observable.lean` | 2 |
| `quantum-observable-universes/braiding-conventions-intro.md` | 1 |
| `quantum-observable-universes/sign-as-spin-structure.md` | 1 |
| `quantum-observable-universes/sqrt-q-ribbon-structure.md` | 3 |
