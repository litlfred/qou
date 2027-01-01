---
# qou-v1a8
$schema: bean/1.0.0
title: Backfill KG nodes for Lean topic QOU.Nuclear (361 modules)
status: completed
type: task
created_at: 2026-11-28T20:58:27Z
updated_at: 2027-01-01T21:00:00Z
parent: qou-qm2d
targets:
    - 'prop:colour-factor-nucleon-blind'
    - 'def:decay-functional-weight-trace'
    - 'prop:uqsu4-casimir-from-full-twist'
    - 'conj:weak-amplitude-weight-trace'
    - 'def:sector-labelled-mass'
    - 'conj:magic-numbers-bring'
---

Library modules in topic `QOU.Nuclear` with no block in the paper: 361 need a block, 2 already covered (measured 2026-11-28). List them with `python3 -I scripts/lean-kg-coverage.py --topic QOU.Nuclear`. Definition of done and conventions: parent epic qou-qm2d.

## 2026-12-26T13:15:20Z — claimed
Thread "Write paper blocks for the physics clusters". The topic now has 669 uncovered modules. Working cluster by cluster, one PR and one owner card per cluster. First: alpha preformation and decay (QOU.Nuclear.Alpha*). Other threads may take a later cluster: name it here first.

## 2026-12-26T13:33Z — alpha cluster drafted
Branch claude/nuclear-kg-backfill-alpha-2026-12-26: 8 results, 3 helper labels, and a fix to scripts/lean-decl-modules.py (names with a universe list), which removes 5 modules already in the paper from the backlog. PR waits for the owner card. Next cluster: nucleon and neutron modules.

## 2026-12-26T14:10Z — neutron-proton split cluster drafted
Branch claude/nuclear-kg-backfill-np-2026-12-26: 8 results in a new section of nuclear-interactions, 4 helper labels. PR waits for the owner card.
- Left open: QOU.Nuclear.NucleonSplitSingleElement. Its linear-map theorem (the neutron is lighter) uses the label from before the 2026-12-05 ruling (up quark on K = q). Restate it for the down quark on K = q before it gets a block.
- prop:colour-factor-nucleon-blind, item 3, still has K = q on the proton. The ruling of 2026-12-18 puts the down quark on K = q everywhere, so p and n should be exchanged there (the conclusion does not change).
- Next: NucleonBlockBranching / NucleonBlockSpecht / NucleonSpectralVariety, then the neutron beta-cell modules (Neutron*).

## 2026-12-26T14:45Z — neutron beta-decay cluster, and the owner ruling on small files
PR 19980 (branch claude/nuclear-kg-backfill-beta-2026-12-26): 2 results, 11 exploratory Neutron* modules labelled as working notes, 3 helper labels. PRs open so far: 19958 (alpha), 19973 (neutron-proton split), 19980.
- Owner card 2026-12-26 14:27Z, "Write only the real results": a small exploratory Lean file gets no result in the paper. Label it `internal` with a reason. This applies to every nuclear cluster.
- A second text on the old quark label: def:decay-functional-weight-trace (proton on K = q). An owner card is open for it and for prop:colour-factor-nucleon-blind.

## 2026-12-26T14:50Z — spin-isospin cluster drafted
Branch claude/nuclear-kg-backfill-su4-2026-12-26: 7 results after prop:uqsu4-casimir-from-full-twist in nuclear-interactions, 9 modules labelled as helpers or working notes. PR waits for the owner card. It conflicts with PR 19973 in docs/audits/lean-kg-coverage.json only (resolve line by line).
Next candidates: the five-two / four-one Stokes and saddle modules (FiveTwo*, FourOne*, Stokes*), and the bond-network modules (Bond*, PortCap*, EdgeShare*).

## 2026-12-26T16:10Z — bond-network cluster, quark label
Merged: 19958 (alpha), 19973 (neutron-proton split), 19980 (beta decay). Open, each on an owner tap: 20000 (spin-isospin), 20027 (bond network: 6 results, 34 modules labelled), 20025 (quark label).
- PR 20025 moves prop:colour-factor-nucleon-blind, def:decay-functional-weight-trace and conj:weak-amplitude-weight-trace, with their Lean, to the down quark on K = q. The two notes above on these texts are done when it merges. Still open: QOU.Nuclear.NucleonSplitSingleElement, and the phrase "up to the label sign" in def:sector-labelled-mass.
- Next: the five-two / four-one Stokes and saddle modules (FiveTwo*, FourOne*, Stokes*).

## 2026-12-26T16:30Z — tetrahedron-index and Stokes cluster drafted
Branch claude/nuclear-kg-backfill-stokes-2026-12-26: 7 results in a new section of appendix-mass-binding-algorithms (sec:tetrahedron-index-stokes), 39 modules labelled as helpers or working notes. PR waits for the owner card. PR 20025: owner card 16:25Z approved the third text and two sign fixes.
Next candidates: Wigner contact and range modules (Wigner*, Contact*), DirectURCA and NeutronStar bridges.

## 2026-12-26T16:58Z — isospin Casimir on n strands drafted
Merged: 20000 (spin-isospin), 20004 (vortex-pair rate). Open on an owner tap: 20025 (quark label), 20027 (bond network), 20072 (tetrahedron index and Stokes).
- Branch claude/nuclear-kg-backfill-qsl2-2026-12-26: 5 results in a new section of nuclear-interactions (sec:casimir-on-n-strands), from JimboEveryN, JimboEveryNMinPoly, LoweringBijectiveEveryN and BraidKnotOctonion/FrobeniusCharacterRatio; 20 modules labelled. PR waits for the owner card.
- Left for a later cluster: WeightSpaceNucleon, WeightSpaceMarkov, BlockSectorRestriction, BlockChargeSectorTrace, PairMonodromySymmetry, LinearSpectralMeasureReduction, LevelFillingAnySpectrum.

## 2026-12-26T17:11Z — level filling, isovector pairs, isospin counting drafted
Branch claude/nuclear-kg-backfill-shells-2026-12-26: 5 results in a new section of nuclear-interactions (sec:level-filling-pairs-isospin), from LevelFillingAnySpectrum, WignerRangeFromPairStrength, IsovectorPairingIsospin, IsospinGroundBlock and IsospinCountLogShape; 11 modules labelled. PR waits for the owner card.
- Left for a later cluster: WeightSpaceMarkov, PairMonodromySymmetry, LinearSpectralMeasureReduction, ContactWeightWenzlTrace, TwelveQuarkWignerPauliBinding.

## 2026-12-26T17:22Z — FCC cells and shells drafted
Branch claude/nuclear-kg-backfill-fcc-2026-12-26: 5 results in a new section of nuclear-interactions (sec:fcc-cells-and-shells), from FccUpTetrahedraCounting, FccOctahedralCavities, ClosedLayer/, ClosedShellOscillatorIdentity and UniformSphereVersusSites; 13 modules labelled. PR waits for the owner card.

## 2026-12-26T21:26Z — three PRs opened on the owner's tap (21:10Z)
Merged: 20025 (quark label), 20027 (bond network), 20072 (tetrahedron index). Open: 20144 (level filling), 20145 (FCC cells and shells), 20146 (isospin Casimir on n strands; merge last, ledger conflict).

## 2026-12-26T22:15Z — braid traces and isospin drafted
Merged: 20144 (level filling), 20145 (FCC cells and shells). Open: 20146 (isospin Casimir on n strands).
- Branch claude/nuclear-kg-backfill-traces-2026-12-26: 3 results in a new section of nuclear-interactions (sec:traces-and-isospin-weights), from SpectralDualityTransfer, TwoRowNormalisation and PairMonodromySymmetry; 17 modules labelled. PR waits for the owner card.
- Left for a later cluster: WeightSpaceMarkov, WeightSpaceNucleon, ContactWeightWenzlTrace, LinearSpectralMeasureReduction, QuantumSpectralMeasure, IsospinWeightMultiplicity, and the q-Bessel files (QHankelGreenIdentity, QCasoratian*, QLommelOrderRecurrence).

## 2026-12-26T22:45Z — q-Hankel transform drafted
PR 20195 (braid traces and isospin) is open on the owner's tap of 22:14Z; it merges after 20146 (ledger conflict).
- Branch claude/nuclear-kg-backfill-qhankel-2026-12-26, stacked on the branch of 20195: 3 results in a new section of nuclear-interactions (sec:q-hankel-lattice-transform), from QHankelGreenIdentity and QOU.Core.QHankelInversionCut; 23 modules labelled, 14 of them in QOU.Core (topic bean qou-whlc). PR waits for the owner card.

## 2026-12-26T22:55Z — Todd cluster added to the q-Hankel branch
20146 merged (2d9e018ffc). 20195 has main merged in (head 35b126a2c0) and waits in the merge queue.
- The q-Hankel branch (head daaa236968) now also has 2 results in appendix-surreals from ToddDilogExpansion (Todd expansion of the q-Pochhammer logarithm, integer recursion for Bernoulli numbers). One owner card covers all 5 results; the PR opens on the tap.
- Trap: the completeness gate cannot resolve a lean.ref that ends in a prime; pick or name a theorem without one.

## 2026-12-26T23:45Z — 20261 open; q-difference and Bring cluster drafted
- PR 20261 (q-Hankel and Todd, 5 results) is open on the owner's tap of 23:19Z; it merges after 20195.
- Branch claude/nuclear-kg-backfill-qdiff-2026-12-26, stacked on 20261: prop:state-integral-lattice-finite-rank, prop:binding-lift-series-at-infinity-degree, prop:bring-stable-sublattice-ranks. The last one refutes conj:magic-numbers-bring (stable lattices have rank divisible by 4). 3 modules covered, 11 labelled. PR waits for the owner card.

## 2026-12-27T03:10Z — 20362 open; Coulomb and isospin cluster drafted
- PR 20362 (state-integral lattice, series at infinity, Bring lattice ranks) is open on the owner's tap of 02:27Z. Merge order: 20195, 20261, 20362. The merge manager is outside this project; the PRs are marked ready.
- Branch claude/nuclear-kg-backfill-coulomb-2026-12-27, stacked on 20362: 4 results in a new section of nuclear-interactions (sec:coulomb-isospin-tensor), from CoulombIsospinChannel, CoulombMirrorCartanLinear, CoulombShellShapeFactor and TensorCouplingCannotUnbindSinglet; 26 modules labelled. PR waits for the owner card.

## 2026-12-27T03:30Z — 20386 open; braids and chains cluster drafted
- PR 20386 (Coulomb, mirror nuclei, shells, tensor force) is open on the owner's tap of 03:10Z. Merge order: 20195, 20261, 20362, 20386.
- Branch claude/nuclear-kg-backfill-limits-2026-12-27, stacked on 20386: 4 results in a new section of nuclear-interactions (sec:limits-from-braids-and-chains), from ChargePhaseYangBaxterObstruction, TransferMatrixNoSurfaceTerm, OddEvenSignatureCurvature and QuantumTraceFamilyCoth; 17 modules labelled. PR waits for the owner card.

## 2026-12-27T04:35Z — 20195 and 20261 merged; 20432 open; next cluster pushed
- Merged: 20195, 20261. Open, in this order: 20362, 20386, 20432 (braids and chains, owner tap 04:08Z). Main (ba94827f9c) is merged into all three. The CI failures on 20362 and 20386 were HTTP 502 at the bun download.
- Branch claude/nuclear-kg-backfill-counting-2026-12-27, stacked on 20432, waits for the owner card: 3 results in sec:crossings-mirrors-and-colour from EpCanonicalB3HeckeObstruction, PairTermSectorSymmetry (with TwoBlockExchangeNotCoulomb) and ColourFactorDeligne; 12 modules labelled.
- It also corrects existing text in five blocks: the exclusion of a Coulomb pair term holds on all sixteen sector pairs, and not on the four nucleon pairs alone, where every function is reached.
- Next candidates: ChargeSectorLogEnergy (one additive scale cannot carry the electron and the n-p split), WeightSpaceMarkov, CoulombHeckePairWeight.

## 2026-12-27T10:55Z — 20537 open
- PR 20537 (mean crossings, mirror traces, colour; Coulomb exclusion corrected in five blocks) is open on the owner's tap of 10:43Z. Merge order: 20362, 20386, 20432, 20537. All four are ready and have no conflict with main b0849d111a.
- 20 more small modules are labelled internal in 20537. ChargeSectorLogEnergy is one of them: it uses the earlier quark label and a reading that was dropped.

## 2027-01-01T19:50Z — 20537 closed in the cleanup and reopened, branch ported to five volumes
- PRs 20362, 20386, 20432 (19:27Z) and 20537 (19:39Z) were closed unmerged; the last one because it used the pre-split layout.
- Branch claude/nuclear-kg-backfill-counting-2026-12-27 at b36a24278ab holds all of it on the five-volume layout, merged with main, local gates pass. 13 results, none on main yet. The Bring block is dropped (main has prop:bring-lattice-ranks).
- Reopened on the owner's tap of 19:47Z; open, ready, mergeable. A fresh backfill should copy from this branch, not redraft.

## 2027-01-01T19:57Z — 20537 merged
- All 13 results are on main. 249 of 645 QOU.Nuclear modules still have neither a block nor an internal label. The owner is asked on a card which Claude takes them.

## 2027-01-01T19:58Z — the 249 remaining modules are taken
- Owner's tap 19:58:39Z "Continue here": the project thread "Write paper blocks for the physics clusters" does the remaining 249 QOU.Nuclear modules, branch claude/nuclear-kg-backfill-2027-01-01. Other agents: please do not start a second backfill of this topic.

## 2027-01-01T20:28Z — both remaining groups done
- PR 22597 merged 20:27Z: 4 results, 107 modules labelled internal.
- Branch claude/nuclear-kg-backfill-2-2027-01-01 (4b41447e3b6): 3 results (added-strand-keeps-the-sector-ratio, isospin-loop-on-the-nucleon-sectors, twelve-quarks-fill-the-lowest-level), 134 modules labelled internal. Checks pass. A PR waits for the owner card. After it merges no QOU.Nuclear module with content is uncovered, and this bean can close.

## 2027-01-01T21:00Z — completed
- PR 22609 merged 20:59Z. On main no QOU.Nuclear module with content is uncovered.
