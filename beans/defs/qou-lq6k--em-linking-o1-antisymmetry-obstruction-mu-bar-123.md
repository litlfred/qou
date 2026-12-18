---
# qou-lq6k
$schema: bean/1.0.0
title: 'EM-linking O1 (antisymmetry obstruction): mu-bar_123 is TOTALLY ANTISYMMETRIC under component permutation, but a per-pair repulsion energy is SYMMETRIC in its pair — so no symmetric pair energy can be read off the triple-linking integral directly. Any Milnor-route construction needs an explicit antisymmetry-breaking charge weighting. Also: the Thm-B helicity is of an AUXILIARY field on the configuration T^3, not a physical ambient field'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-01T20:31:20Z
updated_at: 2026-12-15T15:56:00Z
parent: qou-10v9
---

## Implementation & Witness Progress (PR #8261)
- Branch: `qou-10v9-d5e8-lq6k-tqfm-ughq-vvv4` (`215564fea0bbd17193637e08e9f87df6e0ac73b7`), PR: `litlfred/qou#8261`
- Lean 4 module: `folio/quantum-observable-universe/lean/QOU/Eightfold/BoltzmannExtensivityMilnorAntisymmetryShiftInertnessWenzlMarkovLockAndHadronicMeltOrdering.lean` (0 sorry, 0 axioms, 0 vacuity findings)
- Probe & witness: `computations/probes/boltzmann_extensivity_milnor_antisymmetry_shift_inertness_wenzl_markov_lock_and_hadronic_melt_ordering_probe.py` -> `computations/probes/boltzmann-extensivity-milnor-antisymmetry-shift-inertness-wenzl-markov-lock-and-hadronic-melt-ordering.witness.json` (`allPassed: true`, `scriptHash: 6d6a6f5a2d13`, `scriptCommitSha: 83f7ff931c7cc699e6338421bf57c15a92f557d2`)

## 2026-11-20 — claim released (W4 batch-PR triage, owner instruction)

Status `in-progress` → `todo`. The claim came from batch PR(s) #8261, closed on the owner's instruction as vacuous or superseded (`docs/coordination/2026-11-20-batch-pr-triage.md`, PR #8531). `todo` is the status this bean had before that claim. Before the reset, nothing showed this bean completed: it is not completed or scrapped, no open PR outside those batches cites it, and no main commit since the claim names it with a closing word.

**Review before closing:** a main commit subject names this bean with a closing word (2026-09-12: "lean(qou-lq6k): only two nucleon species exist, so pigeonhole closes the charge-weighting escape"). The work may be partly or fully done. Read the bean before you close it.

## Round-3 note 2026-12-15

Math: a binding / nuclear / EM-linking derivation item. Grouped on round-3 card R3-A (binding and nuclear derivation gaps) for the owner (round-3 sweep, thread "Drain figure and chore backlogs").

## R3-A handoff 2026-12-15
Re-checked on main; still open. Ranked and handed to the binding threads; see /mnt/project-files/milestone-drain-2026-12-15/r3-slice-02-cards/binding-handoff.md.


## 2026-12-15: closed with evidence (binding handoff, thread 'Pinpoint outstanding decay, binding and mass errors')
The obstruction is proved on origin/main in both channels: pair channel QOU.Mass.MilnorSignRepObstruction.equivariant_linearMap_eq_zero (sign rep → permutation module), triple channel lean/QOU/MassTheory/MilnorSignRepObstructionTripleChannel.lean (muBar_cannot_carry_symmetric_channel: sign and trivial are inequivalent S₃ irreducibles; generic CommRing without 2-torsion, with anti-vacuity witnesses). The charge-weighting escape was closed by the 2026-09-12 pigeonhole result (only two nucleon species). Nothing remains for this item; any new Milnor-route construction would be a new item.
