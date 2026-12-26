---
# qou-ewqp
$schema: bean/1.0.0
title: 'Restate half-powers of q over Z[q^±1]: classes (a) and (b) of the 2026-12-11 survey'
status: in-progress
type: task
priority: normal
tags:
    - strangler
    - half-power
created_at: 2026-12-11T21:44:32Z
updated_at: 2026-12-26T11:50:00Z
parent: qou-dk7p
---

Owner ruling 2026-12-11, verbatim: "add to comm ring R/divided poweere strangulation milestone - where can restate w/o q^½ do so." Ledger: docs/coordination/owner-rulings.md (2026-12-11 row). Milestone qou-ifwe, epic qou-dk7p.

Goal: restate the files below over Z[q^{±1}] so the half-power ratchet drains. Class (a): the parameter change q^½ -> q (Hecke normalisation: eigenvalues q, -q^{-1}, skein h = q - q^{-1}, loop value [2]_q), or name the smaller ring Z[q^{±1}] where the elements are already Laurent in q. Class (b): clear the half-power factor (multiply through by a power of q^½, or expand an even power such as (q^½ - q^{-½})² = q - 2 + q^{-1}).

Ratchet: scripts/half-power-audit.py (--check, --shrink, --selftest); baseline docs/audits/half-power-baseline.json; strict row "half-power" in scripts/lean-qa.py, so scripts/strangler-ratchet-diff.py runs it. Skill: skills/local/strangler-guard.md (half-power). Survey with one-line reasons per file: docs/audits/2026-12-11-half-power-survey.md.

Rules for the drain:
- Each restatement changes content: offer it to the owner on a decision card first (skills/local/ask-owner-before-changing.md; math PRs need the ask).
- The parameter change relabels the anchor (q0 would read q0^½ in the new variable). Check the anchor convention (skills/local/precision-goals.md) before changing numeric tables or benchmarks.
- Keep q^½ only in class (c) uses (Jones/Kauffman comparison, framing, modular double, ramification). Do not touch the class (c) files from this work item.
- After each drop run python3 scripts/half-power-audit.py --shrink and commit the lowered baseline with the change. Regenerate the KG nodes (skills/local/kg-update.md).

## Class (a), parameter change: 113 files, 397 uses

- [ ] folio/quantum-observable-universe/appendix-knot-periodic-table/knot-periodic-table.md (3)
- [ ] folio/quantum-observable-universe/appendix-mass-binding-algorithms/tm-general-form.md (1)
- [ ] folio/quantum-observable-universe/appendix-mass-binding-algorithms/tm-heavy-atom-examples.md (2)
- [ ] folio/quantum-observable-universe/appendix-mass-binding-algorithms/tm-knot-pairs-intro.md (1)
- [ ] folio/quantum-observable-universe/appendix-mass-binding-algorithms/tm-knot-pairs.md (1)
- [ ] folio/quantum-observable-universe/appendix-mass-binding-algorithms/tm-notation-table1-data.md (3)
- [ ] folio/quantum-observable-universe/appendix-mass-binding-algorithms/tm-worked-examples.md (1)
- [ ] folio/quantum-observable-universe/appendix-mass-binding-algorithms/witness-computation-method.md (1)
- [ ] folio/quantum-observable-universe/appendix-surreals/analytic-obstructions.md (1)
- [ ] folio/quantum-observable-universe/appendix-surreals/surreal-appendix-intro.md (1)
- [ ] folio/quantum-observable-universe/braids-and-knots/bar-involution-c5-algebraic-identities.md (7)
- [ ] folio/quantum-observable-universe/braids-and-knots/feynman-eigenbasis.md (2)
- [ ] folio/quantum-observable-universe/braids-and-knots/markov-axioms-primitive.md (1)
- [ ] folio/quantum-observable-universe/brings-surface/approach-to-exceptional-divisor.md (2)
- [ ] folio/quantum-observable-universe/brings-surface/descartes-elliptic-curve-proof.md (3)
- [ ] folio/quantum-observable-universe/brings-surface/descartes-elliptic-curve.md (5)
- [ ] folio/quantum-observable-universe/brings-surface/embeddability-closure-spectral-filter.md (2)
- [ ] folio/quantum-observable-universe/brings-surface/fivefold-sheets-golden-ratio.md (4)
- [ ] folio/quantum-observable-universe/brings-surface/thurston-relaxation.md (1)
- [ ] folio/quantum-observable-universe/climax-volume-mass/q-angular-momentum-interpretation.md (2)
- [ ] folio/quantum-observable-universe/climax-volume-mass/skein-crossing-asymmetry-prop.md (2)
- [ ] folio/quantum-observable-universe/climax-volume-mass/skein-crossing-asymmetry.md (2)
- [ ] folio/quantum-observable-universe/information-theory/g-q-closed-form.md (1)
- [ ] folio/quantum-observable-universe/information-theory/golden-ratio-transport.md (2)
- [ ] folio/quantum-observable-universe/information-theory/skein-turing-machine.md (2)
- [ ] folio/quantum-observable-universe/information-theory/substrate-computation.md (1)
- [ ] folio/quantum-observable-universe/information-theory/swampland-emergent-coupling.md (1)
- [ ] folio/quantum-observable-universe/knots-particles-confinement/crossing-energy.md (2)
- [ ] folio/quantum-observable-universe/knots-particles-confinement/knot-particle-generation-consequences.md (2)
- [ ] folio/quantum-observable-universe/knots-particles-confinement/knot-particle-generation-interpretation.md (2)
- [ ] folio/quantum-observable-universe/lean/BraidKnotOctonion/PhiQTowerAlgebraicStratification.lean (1)
- [ ] folio/quantum-observable-universe/lean/BraidKnotOctonion/ThreeCalibrationInputs.lean (1)
- [ ] folio/quantum-observable-universe/lean/CompactQuantumMetrics/OqSU2BudgetAllDirections.lean (2)
- [ ] folio/quantum-observable-universe/lean/CompactQuantumMetrics/OqSU2BudgetHaar.lean (2)
- [ ] folio/quantum-observable-universe/lean/CompactQuantumMetrics/OqSU2BudgetSign.lean (2)
- [ ] folio/quantum-observable-universe/lean/QOU/BraidsAndKnots/volume_perturbation.lean (1)
- [ ] folio/quantum-observable-universe/lean/QOU/FluidDynamics/q_ns_block_viscous_dissipation.lean (2)
- [ ] folio/quantum-observable-universe/lean/QOU/FluidDynamics/q_ns_haar_budget_full.lean (1)
- [ ] folio/quantum-observable-universe/lean/QOU/MassTheory/EmSpectralCompleteness.lean (20)
- [ ] folio/quantum-observable-universe/lean/QOU/Nuclear/TetrahedronEdgeQWeylBridge.lean (145)
- [ ] folio/quantum-observable-universe/lean/QOU/Transcendental/MassTheory/BalancedMomentConfluenceReal/ContinuousQint.lean (1)
- [ ] folio/quantum-observable-universe/lean/QOU/Transcendental/MassTheory/NuclearNormalForms.lean (5)
- [ ] folio/quantum-observable-universe/mass-endomorphism/markov-trace-frobenius-selection-proof.md (1)
- [ ] folio/quantum-observable-universe/mass-endomorphism/qbeta-per-block-chi-closed-forms-extensions.md (2)
- [ ] folio/quantum-observable-universe/mass-endomorphism/qou-motivic-galois-instance.md (1)
- [ ] folio/quantum-observable-universe/mass-theory/algebraic-geometric-dilog-equivalence.md (2)
- [ ] folio/quantum-observable-universe/mass-theory/alpha-basis-knot-delta-q-proof.md (1)
- [ ] folio/quantum-observable-universe/mass-theory/alpha-basis-knot-delta-q.md (1)
- [ ] folio/quantum-observable-universe/mass-theory/alpha-k-derivation-procedure-proof.md (2)
- [ ] folio/quantum-observable-universe/mass-theory/archimedean-functor-uniqueness-context.md (4)
- [ ] folio/quantum-observable-universe/mass-theory/atom-knot-mass-derivation-proof.md (2)
- [ ] folio/quantum-observable-universe/mass-theory/binding-scale-catalan.md (2)
- [ ] folio/quantum-observable-universe/mass-theory/brane-tower-z-habiro.md (1)
- [ ] folio/quantum-observable-universe/mass-theory/categorical-transfer-matrix-properties.md (1)
- [ ] folio/quantum-observable-universe/mass-theory/delta-max-uniform-bound.md (1)
- [ ] folio/quantum-observable-universe/mass-theory/deuteron-fusion-frame-proof.md (1)
- [ ] folio/quantum-observable-universe/mass-theory/deuteron-fusion-frame.md (1)
- [ ] folio/quantum-observable-universe/mass-theory/figure-8-archimedean-illustration.md (3)
- [ ] folio/quantum-observable-universe/mass-theory/gb-residue-spectral-sum-proof.md (2)
- [ ] folio/quantum-observable-universe/mass-theory/gb-residue-spectral-sum.md (2)
- [ ] folio/quantum-observable-universe/mass-theory/geom-yekutieli-alignment.md (4)
- [ ] folio/quantum-observable-universe/mass-theory/gs-archimedean-agreement-residue.md (2)
- [ ] folio/quantum-observable-universe/mass-theory/gs-archimedean-agreement-trace.md (1)
- [ ] folio/quantum-observable-universe/mass-theory/habiro-pochhammer-bridge.md (2)
- [ ] folio/quantum-observable-universe/mass-theory/habiro-precision-ladder-equivalence.md (1)
- [ ] folio/quantum-observable-universe/mass-theory/habiro-residue-sum-equivalence-proof.md (2)
- [ ] folio/quantum-observable-universe/mass-theory/habiro-residue-sum-equivalence.md (3)
- [ ] folio/quantum-observable-universe/mass-theory/hoefsmit-scattering-pipeline.md (1)
- [ ] folio/quantum-observable-universe/mass-theory/ks-multiplicativity-via-markov.md (1)
- [ ] folio/quantum-observable-universe/mass-theory/mass-spectrum-generating-function.md (1)
- [ ] folio/quantum-observable-universe/mass-theory/mass-table-z1-20.md (3)
- [ ] folio/quantum-observable-universe/mass-theory/operator-selection-lp-interpretation.md (1)
- [ ] folio/quantum-observable-universe/mass-theory/pentagon-uv-commutation.md (1)
- [ ] folio/quantum-observable-universe/mass-theory/phi-q-tower-algebraic-stratification.md (3)
- [ ] folio/quantum-observable-universe/mass-theory/pre-tau-vs-post-tau.md (1)
- [ ] folio/quantum-observable-universe/mass-theory/quantum-dilogarithm-stratified-partial-argument.md (2)
- [ ] folio/quantum-observable-universe/mass-theory/three-calibration-inputs.md (1)
- [ ] folio/quantum-observable-universe/mass-theory/transfer-matrix-operator.md (4)
- [ ] folio/quantum-observable-universe/mass-theory/vhat-pair-commutation-trace-proof.md (3)
- [ ] folio/quantum-observable-universe/mass-theory/vhat-pair-commutation-trace.md (3)
- [ ] folio/quantum-observable-universe/mass-theory/y-lambda-cyclotomic-factorization.md (1)
- [ ] folio/quantum-observable-universe/mass-theory/y-lambda-recipe-from-partition.md (1)
- [ ] folio/quantum-observable-universe/notation/notation-collisions.md (3)
- [ ] folio/quantum-observable-universe/nuclear-interactions/jucys-murphy-four-row-wigner-cusp-benchmark.md (2)
- [ ] folio/quantum-observable-universe/nuclear-interactions/q-beta-cos-resummation.md (2)
- [ ] folio/quantum-observable-universe/observations/building-block-knots-table6-data.md (2)
- [ ] folio/quantum-observable-universe/observations/elliptic-stability-locus.md (1)
- [ ] folio/quantum-observable-universe/observations/eos-borromean-cfl-proof.md (2)
- [ ] folio/quantum-observable-universe/observations/hadron-half-life-verification-table1-data.md (2)
- [ ] folio/quantum-observable-universe/observations/shell-threading-conjecture.md (4)
- [ ] folio/quantum-observable-universe/observations/strangelet-double-beta.md (2)
- [ ] folio/quantum-observable-universe/observations/tritium-decay-knot-equation.md (2)
- [ ] folio/quantum-observable-universe/predicted-spectra/alpha-em-categorical-trace-ratio.md (1)
- [ ] folio/quantum-observable-universe/predicted-spectra/bar-t-duality-substrate-proof.md (3)
- [ ] folio/quantum-observable-universe/predicted-spectra/beta-decay-skein-properties.md (15)
- [ ] folio/quantum-observable-universe/predicted-spectra/chebyshev-torus-coefficients.md (2)
- [ ] folio/quantum-observable-universe/predicted-spectra/e-hartree-categorical-derivation.md (2)
- [ ] folio/quantum-observable-universe/predicted-spectra/em-completeness-interpretation.md (2)
- [ ] folio/quantum-observable-universe/predicted-spectra/em-coupling-projection-discussion.md (1)
- [ ] folio/quantum-observable-universe/predicted-spectra/em-coupling-projection-proof.md (5)
- [ ] folio/quantum-observable-universe/predicted-spectra/em-coupling-projection.md (2)
- [ ] folio/quantum-observable-universe/predicted-spectra/golden-ratio-degeneration.md (1)
- [ ] folio/quantum-observable-universe/predicted-spectra/golden-skew-dual-node.md (1)
- [ ] folio/quantum-observable-universe/predicted-spectra/gram-determinant-plancherel-ratio.md (1)
- [ ] folio/quantum-observable-universe/predicted-spectra/groebner-nf-computation.md (3)
- [ ] folio/quantum-observable-universe/predicted-spectra/kummer-shell-closure.md (1)
- [ ] folio/quantum-observable-universe/predicted-spectra/parity-violation-skein-proof.md (4)
- [ ] folio/quantum-observable-universe/predicted-spectra/q-chromaticity.md (2)
- [ ] folio/quantum-observable-universe/predicted-spectra/reidemeister-action-table.md (4)
- [ ] folio/quantum-observable-universe/predicted-spectra/schrodinger-color-falsifiability.md (2)
- [ ] folio/quantum-observable-universe/predicted-spectra/schwinger-measure-computational-time.md (3)
- [ ] folio/quantum-observable-universe/predicted-spectra/skein-finiteness-bound-table1-data.md (2)
- [ ] folio/quantum-observable-universe/stochastic-mechanics/bar-involution-table3-data.md (2)

## Class (b), clear a factor: 8 files, 17 uses

- [ ] folio/quantum-observable-universe/braids-and-knots/braid-group-su2.md (4)
- [ ] folio/quantum-observable-universe/braids-and-knots/q-casimir-exists-proof.md (1)
- [ ] folio/quantum-observable-universe/fluid-dynamics/discrete-quantum-pressure.md (2)
- [ ] folio/quantum-observable-universe/fluid-dynamics/tower-quantum-pressure.md (2)
- [ ] folio/quantum-observable-universe/observations/trace-ratio-interpretation.md (2)
- [ ] folio/quantum-observable-universe/predicted-spectra/hadron-half-life-proof.md (2)
- [ ] folio/quantum-observable-universe/predicted-spectra/quantum-dilogarithm-volume-consequences.md (2)
- [ ] folio/quantum-observable-universe/predicted-spectra/trace-ratio-observable-proof.md (2)

Done when: every file above is restated or moved to class (c) with a reason in the survey, and the baseline holds no class (a) or (b) file.

## 2026-12-14 — reconciled (milestone drain batch E, session https://claude.ai/code/session_01Qmmkt5DCoqzswwWafzPcYV)
Claimed. The ratchet this bean names (scripts/half-power-audit.py, docs/audits/half-power-baseline.json, the survey docs/audits/2026-12-11-half-power-survey.md, a half-power row in scripts/lean-qa.py) is NOT on main bef0c2941 and no PR carries it. Building it first, as a tooling PR (no content change). The restatements themselves still go to the owner on a card.

2026-12-15: the ratchet landed in PR #14492 (merged; issue #14490). Released the claim: the restatements themselves are content and each needs an owner card.
