# §3b disclosure backlog re-measured, and the disclosure sentence added (2026-12-07)

Bean `qou-5p7n` (milestone `b9cj`). Owner card tap 2026-12-07 13:37Z, *"Do all of these"* (row in `docs/coordination/owner-rulings.md`).

## Re-measurement

The bean says 125 of 147 `proof-no-self-assuming-projection` hits carry no disclosure. That count is from 2026-08-10. On main `e38f29984`:

`bun run folio/pipeline/lean-vacuity-axiom-audit.ts --json /tmp/vac.json --quiet`

| | count |
|---|---:|
| `proof-no-self-assuming-projection` hits | **70** |
| exempt (tracked, triage pending) | 57 |
| exempt as legitimate iff-from-directions | 3 |
| counted (not exempt) | 10 |
| docstring already discloses (regex on the docstring, read by hand where it was borderline) | 38 |
| exempt, no disclosure | **25** |

The drop from 147 to 70 is earlier drain work (devacuification, retirements), not a change to the scanner.

## What this change does

For 24 of the 25 exempt, undisclosed hits, the docstring now says that the declaration returns a class or structure field as it is, names the field, and says a derivation is pending. Where there was no docstring, one is added. Nothing else changes: no statement, kind, proof, `uses[]` or prose.

The 25th, `dH_verticalReflection` (`lean/QOU/Transcendental/MassTheory/HyperbolicIsometryReflection.lean`), is left alone. It applies a proved isometry lemma (`verticalReflectionIsom.dH_eq`), so it is a derivation and the hit is a false positive.

The 10 counted hits are not touched here. They are a different question (whether each is a defect), and several are false positives of the detector: `zetaR_two` is Mathlib's Basel sum, and `d0`, `d4` are definitions.

| file | declaration | carrier | field(s) | docstring |
|---|---|---|---|---|
| `appendix-formalisation-notes/mass-side-kernel-formalize-first-gates.lean` | `mass_side_kernel_implies_q_one_shadow` | class | `MassSideKernel.shadow_holds` | appended |
| `fluid-dynamics/acoustic-horizon-conditions.lean` | `acoustic_horizon_regularity` | class | `AcousticHorizonContext.nondegenerate`, `AcousticHorizonContext.energy_condition` | appended |
| `fluid-dynamics/discrete-vortex-spectrum.lean` | `discrete_vortex_spectrum` | class | `DiscreteVortexSpectrumContext.spectrum`, `DiscreteVortexSpectrumContext.energy_level`, `DiscreteVortexSpectrumContext.ladder_transition`, `DiscreteVortexSpectrumContext.classical_limit` | appended |
| `lean/HeckeTemperleyLieb/KnotFactorFrobeniusPairing.lean` | `markov_trace_factors` | class | `KnotFactorFrobeniusPairing.factorisation_holds` | appended |
| `lean/HeckeTemperleyLieb/SkewSYT.lean` | `convergence_bound` | class | `ConvergenceBound.bound` | appended |
| `lean/QOU/BraidsAndKnots/geom_universality.lean` | `geom_universality` | class | `GeomUniversalityContext.claim_universality` | appended |
| `lean/QOU/BraidsAndKnots/non_self_intersection.lean` | `non_self_intersection` | class | `NonSelfIntersectionContext.claim_energy_diverges` | appended |
| `lean/QOU/Core/Instanton.lean` | `categorical_jet_prolongation` | struct | `CategoricalJetProlongation.commutes` | new docstring |
| `lean/QOU/Core/Instanton.lean` | `kernelIncl_exact` | struct | `CategoricalJet.exact` | new docstring |
| `lean/QOU/Core/emergence_to_quantum_flat.lean` | `emergence_to_quantum_flat` | class | `EmergenceToQuantumFlatContext.claim_emergence_to_quantum_flat` | appended |
| `lean/QOU/LiftingDescent/TopologicalMass.lean` | `topological_mass_decomposition` | struct | `TopologicalMassDecomposition.decomposition` | new docstring |
| `lean/QOU/LiftingDescent/descent_cocycle_deviation.lean` | `twisted_cech_cocycle_equation` | class | `DescentCocycleContext.claim_cech_cocycle` | appended |
| `lean/QOU/LiftingDescent/descent_cocycle_deviation.lean` | `descent_cocycle_deviation` | class | `DescentCocycleContext.claim_cocycle_deviation` | appended |
| `lean/QOU/MassTheory/Archimedean.lean` | `descartes` | class | `DescartesTerminalContext.claim_descartes_terminal` | appended |
| `lean/QOU/MassTheory/OrderingIndependence.lean` | `skein_multiset_invariance_axiom` | class | `SkeinMultisetInvariant.invariance` | appended |
| `lean/QOU/MassTheory/cat_descended_is_base_mass.lean` | `base_mass_is_norm_of_base_trace` | class | `CatDescendedInputs.base_norm` | appended |
| `lean/QOU/MassTheory/metallic_character_knot.lean` | `metallic_character_knot` | class | `MetallicCharacterContext.claim_metallic_iff` | appended |
| `lean/QOU/MassTheory/noble_gas_characterization.lean` | `noble_gas_characterization` | class | `AtomLike.claim_noble_iff_curls` | appended |
| `lean/QOU/Observations/AngleStructureFeasibility.lean` | `exists_angleStructure_of_expansion` | class | `AngleStructureFeasibilityContext.exists_angleStructure` | new docstring |
| `lean/QOU/Transcendental/LiftingDescent/tm_dilogarithm_evaluation.lean` | `tm_divisor_chart_evaluation` | class | `TmDivisorChartInputs.chart_eval` | appended |
| `lifting-and-descent/ccg-cosimplicial-identities.lean` | `ccg_cosimplicial_identities` | struct | `CosimplicialCrossedGroupoid.coface_coface`, `CosimplicialCrossedGroupoid.codegen_codegen` | appended |
| `lifting-and-descent/ccg-crossed-module-structure.lean` | `ccg_crossed_module_structure` | struct | `CosimplicialCrossedGroupoid.crossedMod` | appended |
| `mass-theory/crystal-basis-resolves-mass-tower-open-problems.lean` | `crystal_basis_reduction` | class | `CrystalBasisCorrespondence.chirality_reduces`, `CrystalBasisCorrespondence.term7_reduces`, `CrystalBasisCorrespondence.zHabiro_reduces` | appended |
| `mass-theory/he4-channel-active-set.lean` | `he4_strong_duality_value` | class | `HasHe4ChannelActiveSet.strong_duality` | appended |

## Checks

- `/-` and `-/` counts balanced in every changed file.
- The vacuity audit is unchanged (16 defects, 65 exempt before and after): the edit is disclosure, not repair, as the bean's scope note says.
- `scripts/kg-update-check.sh --check`: PASS.
