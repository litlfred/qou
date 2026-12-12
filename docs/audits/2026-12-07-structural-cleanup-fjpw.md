# Structural cleanup from the gap audit (bean qou-fjpw)

Date 2026-12-07. Milestone qou-5vkl. Branch `local/fjpw`, based on `origin/main` at `26554f94e0`.
One section per sub-item. Each ends with what is fixed, what is left, and, where this run could
not finish the item, a bean text ready to file (this run cannot create beans).

## Literature

Sub-item (b) is the only one with mathematical content. The connected three-body term is the
Ursell (cluster) cumulant of the binding table, the Möbius inversion over the subsets of a
cluster (Ursell 1927; Mayer and Mayer, *Statistical Mechanics*, 1940); that a pairwise-additive
assembly has vanishing higher cumulants is the standard cluster-expansion fact already proved in
`MathlibExt.PairwiseCumulantVanishing`. The binding energies are AME2020 (Wang, Huang, Kondev,
Audi, Naimi, *Chinese Phys. C* 45 (2021) 030003), read from `library/ame-2020/values.json`.
Nothing new is claimed; the change moves data out of a proof.

## (a) Lean refs with `validation: "not_checked"`

**Measured before.** 1,692 block `.ts` files carry a `lean:` field; 1,306 of them a
`validation` value: `not_checked` 1,102, `leanok` 109, `validated` 50, `stub` 42,
`axioms_only` 2, `external` 1.

**Cause.** No validator sets this field. It is written by hand when a block is made, almost
always as `not_checked`, and nothing writes it back:

- `folio-assistant-sci/pipeline/lean-status-overlay.ts` computes a status from the `.lean`
  file, but only in memory at PDF build time, and only by grepping for `sorry`
  (`leanFileStatus` in `folio-assistant-sci/scripts/lean-coverage.ts`). It never saves it.
- The block `.jsonld` KG nodes do not carry `validation` at all (only `leanRef`,
  `leanSource`), so `kg-update-check` cannot see it either.

So the cause is mechanical: a missing write-back step, not a check that skips blocks.

**Fix.** New tool [`scripts/lean-validation-sync.py`](../../scripts/lean-validation-sync.py).
It marks a block only after a real Lean check:

1. map `lean.ref` to its declaring module (`scripts/lean-decl-modules.py`);
2. use a built `.olean` only if its `.olean.srcsha` equals the sha256 of this checkout's
   source, for the module and its whole import closure in the paper's Lake package (Mathlib
   rev checked against `lake-manifest.json`);
3. load those modules in one `lean` process and run `Lean.collectAxioms` on each declaration
   (for a module ref, the union over its constants): only `propext` / `Classical.choice` /
   `Quot.sound` gives `leanok`; other axioms give `axioms_only`; `sorryAx`, a missing name or
   an empty module leaves `not_checked`.

**Run** (cache restored in `/home/claude/wt-chart-trace`, Lean 4.24.0, 1 min 52 s):

| state of the 1,102 `not_checked` blocks | count |
|---|---:|
| module olean fresh, checked with Lean | 151 |
| … of which now `leanok` (standard axioms only) | 148 |
| … left `not_checked` (module ref names an empty module) | 3 |
| module olean stale or missing in the cache | 402 |
| ref resolves to a content-block sibling (`QOUBlocks`, not in the cache) | 503 |
| ref not found by the lexical declaration index | 46 |

**After:** `not_checked` 954, `leanok` 257 (was 109). No block was marked without the axiom
check; none of the 151 checked had `sorryAx` or a non-standard axiom. The three empty-module
refs are `BraidKnotOctonion.r_matrix_braiding_structure`,
`BraidKnotOctonion.SixTermPerDerivationWeights.binding_assembly`,
`BraidKnotOctonion.knot_mass_unified`.

**Left, with the reason.** The restored cache is old against `main`: of 3,913 cached modules
with a recorded source sha, 1,925 match, 1,357 differ and 631 no longer exist; 3,910 current
sources have no olean. A full check of the other
951 needs a fresh `lake build` of `QOU` and `QOUBlocks` (hours on 4 cores), then the same
command. The 46 refs the index cannot find may be macro-generated names or real dangling refs;
`scripts/lean-ref-check.py` is the tool for them. List in the appendix.

Ready-to-file bean:

> **Lean validation write-back: check the remaining 951 not_checked blocks.** After a fresh
> `lake build QOU QOUBlocks` (or a reseeded lake-cache branch built from current `main`), run
> `python3 scripts/lean-validation-sync.py --write` and commit the `.ts` changes. Also wire the
> tool into the post-merge QA run so the field cannot drift again, and triage the 46 refs the
> declaration index cannot resolve (appendix of `docs/audits/2026-12-07-structural-cleanup-fjpw.md`)
> with `scripts/lean-ref-check.py --list block`. Done when `not_checked` counts only blocks whose
> Lean has `sorryAx`, and each unresolvable ref is repointed or listed for the owner.

## (b) AME2020 literals inside Lean (`QOU/MassTheory/AmeBindingNotPairwise.lean`)

**Before.** `ameMap : BindingMap ℚ` was built from AME2020 literals (`2224566/1000000`,
`(8481798 + 7718043)/2000000`, `28295673/1000000`), and `ame_b3_eq`, `ame_b3_ne_zero`,
`ame_not_isPairwise` were stated about it. That breaks
`req:content-lifecycle#no-measured-values-in-proofs`.

**Who uses it.** No Lean file imports the module. It is cited by name in:

- `ACCURACY.md` §4 (template `scripts/templates/accuracy-scorecard.md.tmpl`), row
  "`QOU.MassTheory.AmeBindingNotPairwise` | `ame_b3_ne_zero`, `ame_not_isPairwise` | Proves from
  B(²H), B(³H), B(⁴He) that … b₃ ≠ 0 …": a measured fact presented as machine-checked;
- `scripts/generate-accuracy-scorecard.py` line 2936 and `computations/mtower-colour-fidelity.witness.json`
  (module and the two theorem names, unchanged by this move);
- `observations/colour-fidelity-bond-premise.md` and a note in
  `mass-theory/mass-tower-colour-fidelity-vs-endomorphism.ts` (module name, unchanged);
- docstrings of five Lean files that cited `ame_b3_eq` for the value `b₃ = +1.4262225`.

**Change (commit `a49c8e8239`).** The module keeps its path and its two cited theorem names, so
no ACCURACY, witness or block reference breaks. Its content is now symbolic, over any
commutative ring:

- `UniformTable M e₂ t`: every pair of `M` is `e₂`, every triple `t` (property X's carrier);
- `b3_eq_of_uniform`: `M.b3 i j k = t - 3 e₂`;
- `uniform_isPairwise_iff`: `M.IsPairwise ↔ t = 3 e₂ ∧ M.quad = 6 e₂`;
- `ame_b3_ne_zero`, `ame_not_isPairwise`: under `UniformTable M e₂ t` and `t ≠ 3 e₂`.

Verified with `lean` against the restored cache (after rebuilding the stale
`MathlibExt.PairwiseCumulantVanishing` olean into a scratch directory): no errors;
`#print axioms` on `ame_not_isPairwise` and `uniform_isPairwise_iff` gives
`[propext, Classical.choice, Quot.sound]`. The AME numbers moved to
[`computations/ame_binding_not_pairwise_check.py`](../../computations/ame_binding_not_pairwise_check.py),
which reads `library/ame-2020/values.json` and checks property X on the data: `e₂ = 2224.566229`
keV, `t = 8099.918796` keV, `b₃ = 1426.220109 ± 0.0013` keV (about 10⁶ σ from zero), so the
hypothesis holds. The five Lean docstrings now cite the Python check instead of `ame_b3_eq`.
The old file's text is in the git history (`26554f94e0`).

**Recycle Bin.** The file was rewritten, not removed, but `ameMap` and `ame_b3_eq` are gone, so
the old version belongs in the bin. `scripts/retire-to-fsh-guts.sh` pushes to the bin branch, and
this run may not push. Whoever opens the PR runs, from a checkout of `origin/main` (the bin takes
the HEAD bytes):

```bash
scripts/retire-to-fsh-guts.sh --no-remove --dest retired-lean/mass-theory \
  --reason "AME2020 literals in a proof; restated symbolically, data check in computations/ame_binding_not_pairwise_check.py (qou-fjpw b)" \
  folio/quantum-observable-universe/lean/QOU/MassTheory/AmeBindingNotPairwise.lean
```

**Needs the owner.**

1. This is a statement change in Lean (the `fsh-guts-recycle-bin` table calls it `supersede`:
   bin copy plus the owner's dated words), and a math PR, which needs a card before it opens.
2. The ACCURACY §4 row's wording is now wrong in one respect: the theorems no longer prove
   anything *from* B(²H), B(³H), B(⁴He); they prove it for any table with a triple excess, and
   the data check is in Python. Changing ACCURACY wording is a content change. Proposed text for
   the template's third cell: "Proves that a uniform binding table with a triple excess
   ($t \ne 3e_2$) is not pairwise-additive; `computations/ame_binding_not_pairwise_check.py`
   checks that the AME2020 A = 2, 3 table has one ($b_3 = +1.426$ MeV, about $10^6\sigma$): no
   pairwise two-body graph Hamiltonian reproduces light-nuclear binding. …" (rest unchanged).
3. `MathlibExt/PairwiseCumulantVanishing.lean` still quotes AME values in docstrings
   (`b₃ = +1.426222`, per-nucleus values). They are comments, not proof terms, so this run left
   them; say if they should move too.

## (c) Mirror placement A10 (`StrongChargeSymmetric`) not wired on the scorecard

**Search for an owner first.** No open PR touches the mirror row (all 53 open PRs listed with
`gh api repos/litlfred/qou/pulls`). The branch `claude/mirror-row-restore-2026-12-07` (thread
"Restore the mirror charge row") has no PR; its two commits moved the conj block and the
scorecard entries into the odd-odd N = Z work, which landed on `main` as `5e017024a3`. Open PR
#12890 edits the same `_PROD` line (adds A16) and still carries the old "not wired" comment; it
will conflict with this change in one line.

**What was lost, and what is already back.**

- PR 11776 wired the rule as `b_strong_mirror = evaluate(N, Z)` for Z > N (`5739ae4766`);
  `284522f70e` (shell term) rewrote that line and dropped it.
- The computation came back in PR #12717 (`8c523c6ef2`): `strong_contact_budget_mev` in
  `computations/tetrahedral_3d_simplicial_binding.py` places `min(Z, N)` protons. Checked here:
  the strong part of (1,2)/(2,1), (5,7)/(7,5), (8,9)/(9,8), (6,10)/(10,6) agree to 15 digits.
- `5e017024a3` restored the per-row caveat, `conj:strong-charge-symmetric` and its CONJECTURES
  entries.
- **Still lost:** the inventory in `computations/scorecard_epistemic_status.py` said A10 was
  "Not wired on main, so no row rests on it yet" and left A10 out of `_PROD`, so the §2d table
  showed A10 on no row although every production row is computed with it.

**Fix (commit `26d8e9d6a1`).** A10 joins `_PROD`; its note now says it is wired in
`strong_contact_budget_mev` (PR #12717). Regenerated
`computations/scorecard-epistemic-status.witness.json` and `ACCURACY.md`
(`scripts/generate-accuracy-scorecard.py --write`; `--check` PASS). Only inventory cells
change: A10 now appears on `tetrahedral_3d_simplicial`, `nuclear_rest_mass_3d`,
`binding_pauli_ladder`, `q_beta_pauli_ladder`, `q_beta_pauli_pairing`, `binding_one_density`,
`binding_one_density_octahedral` (all read `B_pred_MeV` from the mass table). No number moves.

**For the owner's attention (not changed).**

- `binding_contact_budget` lists `conj:strong-charge-symmetric` in CONJECTURES, but its producer
  (`computations/probes/contact_dependent_budget/contact_dependent_budget_probe.py`) calls
  `evaluate(Z, N)`, which does not apply the mirror rule. Either the probe should call the wired
  function or the conjecture should come off that row. Left for a decision.
- The shell term `shell_term.delta_b(Z, N, …)` is still evaluated at (Z, N), not min(Z, N); the
  2026-12-05 ruling predates the shell term and names only "the strong part".

## (d) Dangling `uses[]` targets

**The 22 could not be reproduced.** On the full mount (`bash .github/mount-from-lock.sh`), the
repo validator `bun scripts/run-validate.ts` reports **0** "Unresolved uses" for the qou paper.
The examples in the bean all resolve: the 25 cross-paper entries in qou `uses[]` (12 targets,
`unital-groebner-bases:*` and `speculative-open-problems:*`) each name an existing block
(`cor:pbw` is `unital-groebner-bases-chapter/pbw-corollary.ts`, `rem:yang-mills-surreal-bound`
is `speculative-open-problems/yang-mills-framing/yang-mills-surreal-bound.ts`, and so on), and
their KG nodes exist. The likely source of the 22 is a run without the other folio documents
mounted (the validator then cannot index `unital-groebner-bases` or `speculative-open-problems`).

**Walking the KG instead** (every `uses` IRI in every `folio/**/*.jsonld` against every node
`@id`): 7,927 edges, 12 with no target node, 11 distinct targets.

| target | from | verdict |
|---|---|---|
| `papers/visualizer/blocks/prop-kron-reduction` | `sim:ring-mesh-stepper` (visualizer) | **real, fixed**: the bare label resolved inside the visualizer document; the only `prop:kron-reduction` is `quantum-networks-and-entanglement/kron-reduction.ts`. Repointed to `quantum-observable-universe:prop:kron-reduction` (commit `bcc8f1c680`); the node now points at `papers/quantum-observable-universe/blocks/prop-kron-reduction`. |
| `sec-introduction-key-results`, `sec-introduction-philosophical-ramblings`, `sec-introduction-for-physicists`, `sec-introduction-mathematics`, `sec-chapter-overview` | `prose:intro-opening` | resolve to sections of `introduction/introduction.ts`; no KG node because chapter manifests emit none |
| `app-standard-model` (2), `chap-observations`, `chap-eightfold-way`, `app-knot-periodic-table` | intro tables | resolve to chapter manifests (`appendix-standard-model.ts`, `observations.ts`, `eightfold-way.ts`, `appendix-knot-periodic-table.ts`) |
| `sec-atomic-braid-mass-foundations` | `rem:atomic-mass-gb-nf-interpretation` | resolves to a section of `nuclear-interactions/nuclear-interactions.ts` |

The 11 manifest edges are not content defects; the KG has no node for a chapter or section.
`ring-mesh-stepper-sim.md` still has a prose cross-reference `prop:kron-reduction` that the
visualizer validator reports as undefined (a warning, unchanged; prose needs the owner).

Ready-to-file bean:

> **KG: emit nodes for chapter and section labels.** 11 `uses` edges in the qou KG
> (`prose:intro-opening`, three intro tables, `rem:atomic-mass-gb-nf-interpretation`) point at
> `sec:`/`chap:`/`app:` labels that resolve in the chapter manifests but have no `.jsonld`
> node, so a graph walk reports them dangling. Either `gen-block-jsonld` emits a node per
> manifest section (folio-assistant-core) or the walkers resolve manifest labels the way
> `run-validate` does. Done when a walk over `folio/**/*.jsonld` finds no edge without a target.

## Gates

On the branch head before this doc edit (`d3996af9c8`):

- `bash scripts/kg-update-check.sh --check`: `KG-UPDATE: PASS … papers=quantum-observable-universe visualizer uncommitted-nodes=0`.
- `python3 scripts/strangler-ratchet-diff.py --base origin/main`: clean, 11 ratchets. The first
  run found one new `nonexact-compute` crossing (a `Decimal` precision setting in the new AME
  check); the check was rewritten in exact rationals (`d3996af9c8`) and the rerun is clean.
- `python3 scripts/generate-accuracy-scorecard.py --check`: PASS (three pre-existing
  import-cone staleness warnings, none from this branch).
- Lean: `AmeBindingNotPairwise.lean` compiles with no errors; axioms standard only.

## Appendix: the 46 refs the declaration index does not find

- `qou:ToricConicOpt.ConfinementLayerTower.reduced_cost_decomposition` (appendix-mass-binding-algorithms/confinement-tower-chamber-gs.ts)
- `qou:QOU.Nuclear.QBeta.decayLadder_zC_threeRow_ne_zero` (appendix-mass-binding-algorithms/q-beta-chirality-jet-evaluation.ts)
- `qou:ToricConicOpt.SymmetryReducedDualCertificate.unique_primal_of_strict_dual_slack` (appendix-mass-binding-algorithms/rationalized-dual-slack-certificate.ts)
- `qou:QOU.BraidsAndKnots.BraidKnot.BarInvolution` (braids-and-knots/bar-involution.ts)
- `qou:QOU.Braiding.HeckeNormalForm` (braids-and-knots/hecke-normal-form.ts)
- `qou:BraidKnotOctonion.QuantumWeylColourSwap.Tw_eps` (braids-and-knots/quantum-weyl-colour-swap.ts)
- `qou:QOU.BringsSurface.zeta5_residue_monodromy.HyperellipticQuintic` (brings-surface/hyperelliptic-quintic.ts)
- `qou:QOU.StandardModel.QuaternionicElectroweak.su2L_su2R_commute` (brings-surface/tetraplectic-su2-gauge-reading.ts)
- `qou:QOU.BraidsAndKnots.BraidKnot.KnotOperatorEnergy.exists` (climax-volume-mass/knot-operator-energy-exists.ts)
- `qou:QOU.BraidsAndKnots.BraidKnot.KnotOperatorEnergy.shadowPrice_unique` (climax-volume-mass/knot-operator-energy-unique.ts)
- `qou:QOU.Nuclear.GramSignature.dirac_coefficients_convex` (information-theory/connes-distance-not-reeb-step-count.ts)
- `qou:QOU.LiftingDescent.Torsion.CategoricalNeutron` (knots-particles-confinement/categorical-neutron.ts)
- `qou:QOU.LiftingDescent.Torsion.CategoricalProton` (knots-particles-confinement/categorical-proton.ts)
- `qou:ToricConicOpt.CollisionBarrier.Allowed` (knots-particles-confinement/collision-transition.ts)
- `qou:QOU.Torsion.BraneBoundary.brane_boundary_structure_of_splitting` (lifting-and-descent/brane-boundary-structure.ts)
- `qou:QOU.LiftingDescent.CosimplicialCrossedGroupoid.YekutieliTriple` (lifting-and-descent/yekutieli-triple.ts)
- `qou:QOU.BraidsAndKnots.BraidKnot.dimension_scaled_absorption_pattern` (mass-endomorphism/per-block-hopf-jones-absorption-pattern.ts)
- `qou:QPochhammer.algebraic_geometric_equivalence` (mass-theory/algebraic-geometric-dilog-equivalence.ts)
- `qou:QOU.MassTheory.BondFactorClassicalFloor.b3corpus_classical` (mass-theory/body-number-expansion-classical-floor.ts)
- `qou:QOU.MassTheory.TensorPictureGenerator.qtrace_rHecke_div` (mass-theory/categorical-trace-is-the-markov-trace.ts)
- `qou:HeckeTemperleyLieb.TemperleyLiebTower.z_eq_q_forces_trivial` (mass-theory/convention-d-kills-antisymmetriser-proof.ts)
- `qou:QOU.MassTheory.BindingSaturationCapA4.exchangeDet_pow_two_le_four` (mass-theory/delta-lambda-value-vs-magnitude.ts)
- `qou:QOU.StandardModel.FeynmanPathIntegrals.jones_trace_generator_at_one` (mass-theory/feynman-classical-limit-interpretation.ts)
- `qou:QOU.StandardModel.FeynmanPathIntegrals.FeynmanQOUDictionary` (mass-theory/feynman-qou-dictionary.ts)
- `qou:QOU.MassTheory.TorusInflection.inflection_iff` (mass-theory/frenet-framing-is-not-an-invariant.ts)
- `qou:QOU.BraidKnot.GBResidueSpectralSum.spectral_decomposition` (mass-theory/gs-spectral-decomposition-existence.ts)
- `qou:QOU.Nuclear.GramSignature.traceform_M2` (mass-theory/markov-gram-bilinear-vs-star.ts)
- `qou:QOU.QuantumBloch.pentagon_uv_commutation_inter_level` (mass-theory/pentagon-uv-commutation.ts)
- `qou:QOU.BraidsAndKnots.PhiQJSJ.bridge` (mass-theory/phi-q-tower-jsj-bridge.ts)
- `qou:QPochhammer.WKBGreensFunction` (mass-theory/phi-q-wkb-greens-function.ts)
- `qou:QOU.Nuclear.QBeta.DirectionSanityGate.qbeta_direction_sanity_magnitude_match` (mass-theory/q-beta-direction-sanity-gate.ts)
- `qou:QOU.Confinement.QIntegerMassFormula` (mass-theory/q-integer-mass-formula.ts)
- `qou:QPochhammer.partialProduct` (mass-theory/q-pochhammer-partial-product.ts)
- `qou:QPochhammer.shared_denominator_cusp_holonomy` (mass-theory/shared-denominator-cusp-holonomy.ts)
- `qou:BraidKnotOctonion.TorusKnotPages.pages_embed_on_bring` (mass-theory/torus-chain-pages-on-bring.ts)
- `qou:QOU.Core.Propositions.main_commutative_diagram` (models-of-qous/main-commutative-diagram-proof.ts)
- `qou:ToricConicOpt.ConfinementLayerTower.neutron_star_electron_capture_threshold` (molecular-construction/five-layer-confinement-tower-rg.ts)
- `qou:ToricConicOpt.ConfinementLayerTower.parr_pearson_hardness_eq_shadow_jump` (molecular-construction/shell-filling-electronegativity-ilp.ts)
- `qou:ToricConicOpt.ConfinementLayerTower.toric_hom_vanishes_on_binomial_of_kernel` (molecular-construction/toric-chemical-groebner-geometry.ts)
- `qou:QOU.BringsSurface.BringsSurfaceRoot.observedValue` (notation/glossary-observed-value.ts)
- `qou:QOU.MassTheory.ArchimedeanUniverse.ChernSimonsCorrectionConjecture` (predicted-spectra/em-coupling-chern-simons.ts)
- `qou:QOU.MassTheory.Archimedean.QqValue.value` (predicted-spectra/q-value-transition.ts)
- `qou:QOU.MassTheory.Archimedean.SchwingerMeasureUnit.density` (predicted-spectra/schwinger-measure-unit.ts)
- `qou:QOU.BraidsAndKnots.NsiQDeformedKernelContext.qDeformedCommutator` (quantum-observable-universes/q-deformed-commutator.ts)
- `qou:QOU.Core.AlgebraicSubstrate.IsQGeneric` (quantum-observable-universes/q-generic-ground-ring.ts)
- `qou:CompactQuantumMetrics.FiniteRieffelQuantumMetric.isDualBound_zero_iff_eq` (quantum-observable-universes/rieffel-metric-quotient-faithfulness.ts)
