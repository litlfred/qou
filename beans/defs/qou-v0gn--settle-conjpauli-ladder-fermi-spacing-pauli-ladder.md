---
# qou-v0gn
$schema: bean/1.0.0
title: 'Settle conj:pauli-ladder-fermi-spacing: Pauli-ladder spacing at the radius-law Fermi energy'
status: in-progress
type: task
tags:
    - result-completeness
    - observations
created_at: 2026-12-07T23:43:09Z
updated_at: 2027-01-02T14:49:52Z
parent: qou-dtg3
targets:
    - 'conj:pauli-ladder-fermi-spacing'
    - 'prop:rydberg-scale-balance'
---

Tracking bean for the conjecture block `folio/quantum-observable-universe/observations/pauli-ladder-fermi-spacing.ts` (conj:pauli-ladder-fermi-spacing, "Pauli-ladder spacing at the radius-law Fermi energy"). Lean carrier: `QOU.Nuclear.PauliLadderFermiSpacing.FermiSpacing`.

## Done when
Either (a) the carrier is proved from the QOU axioms with no measured input and the block is promoted to a proved result (narrative statement, explanatory narrative proof, agreeing Lean), or (b) it is refuted or superseded and, with the owner's consent, retired to fsh-guts. Owner decides any change of statement.

Created by the observations result-completeness drain (epic qou-dtrs).

## 2026-12-23 not derived; the premises leave ε free (thread "Derive the Pauli ladder spacing")

Branch `claude/project-thread-avgz2j`, note `docs/audits/2026-12-23-pauli-ladder-spacing-not-fixed.md`. No PR yet (owner card).
- Lean carrier defect: `spacing_eq` covered `A = 0` and so forced `8ε = 0`. On the branch it asks for `0 < A`.
- Every ε satisfies the restated class and the level-count premises; one spacing fixes ε. One number is missing.
- One nucleon per site gives ε = 0 (with PR #18356), and the continuum value is above the lattice Fermi level at the same density.
- Missing: a premise that nucleons move on sites finer than one per nucleon, and the density. Bean stays open.

## 2026-12-25 note from thread "Derive the missing strong binding" (qou-h1e0), for whoever holds this bean
FCC Pauli ladder findings (on main, or on branch claude/h1e0-layer-spacing-cojh; nothing wired):
- The exact ladder on the FCC taxicab layers (four spin-isospin cosets, per-label counts C(N+2,2), closures 4,16,40,80,140,224; Lean FccLayerOscillatorCount) is piecewise LINEAR in |N-Z| at real nuclei (Lean LadderTransferLinear): one level per nucleon moved across a closed layer, zero within an open layer. Its smooth average is quadratic, about 5.7 D^2/A MeV at the corpus hbar*omega(A).
- With step = corpus hbar*omega(A) (shell-term value) it fixes the light neutron-rich band (median +20.9% -> -0.3%) but overbinds A>150 (mean 0.94% -> 2.92%) (computations/probes/quartet_count_shape/RESULTS-layer-quantum-ladder.md). Along isobars the base (with the quartet term) still overbinds at a ladder-sized slope (heavy 2.43 vs 2.38 MeV per |D|, post hoc), so the heavy miss is a D-independent shortfall, not a double count with the quartet Wigner term (1.588 MeV per |D|).
- Layer-signature test (preregistered 8901a48283): at matched |N-Z| there is no oscillator-layer fine structure in the residual (p = 0.25 without the shell term); the production shell term carries spin-orbit steps (28, 50, 82, 126) with the opposite sign. So only the smooth a_kin part is left for a ladder; its scale (epsilon of docs/audits/2026-12-23-pauli-ladder-spacing-not-fixed.md) stays free.
Audit: docs/audits/2026-12-25-layer-spacing-exact-ladder.md (branch claude/h1e0-layer-spacing-cojh).

## 2026-12-26 note from thread "Derive the Pauli ladder spacing"

- PR #18423 is merged. PR #20166 (issue #20163): the twisted Dirac operator links no two lattice sites, so it gives no hopping of nucleons (`docs/audits/2026-12-26-dirac-operator-links-no-sites.md`).
- Owner, 21:40:38Z: the hopping rule (touching sites, equal weight, constant wave free) is **not** adopted; keep looking for a derivation.
- The bond e = q - sigma, summed over touching nucleons, moves a proton between sites; at q = 1 it is the contact Laplacian (Lean, not in the repo: `/mnt/project-files/first-principles-2026-12-24/nucleon-motion/bond-moves-proton.md`). It is part of the bond, so it is not an extra energy, and it moves no nucleon to an empty site. Bean stays open.

## 2026-12-27 note from thread "Derive the Pauli ladder spacing"

- PR #20166 is merged. PR #20323 (issue #20321, owner approved the merge 00:53:07Z): `QOU/Nuclear/BondMovesProton.lean` and `docs/audits/2026-12-27-bond-moves-proton.md`. The bond e = q - sigma moves a proton between nucleons (graph Laplacian at q = 1); the fall with distance is conditional on N47 and `CrossingStrandBondRangeHypothesis`.
- Still open: a whole nucleon stepping to an empty site. A hop, a cost and a sign are not fixed; the paper has no definition of an empty site.

## 2026-12-27 second note from thread "Derive the Pauli ladder spacing"

- PR #20323 is merged. PR #20352 (issue #20350, owner approved the merge 02:25:49Z): an empty site read as the unit object 1 has one hop up to a number, with no energy, and gives no position in space.
- Owner, 02:25:26Z: the hydrogen motion hypothesis (energy of motion = network power, `prop:rydberg-scale-balance`) is **not** used for nucleons; keep looking for a derivation.
- Not in the repo: every requirement checked holds for every strength K of a network motion energy, K = 0 included (`/mnt/project-files/empty-site-2026-12-27/WHAT-CAN-FIX-MOTION.md`). Bean stays open.

## 2026-12-27 nucleon motion merged (PR #20453, thread "Derive the Pauli ladder spacing")
- Merged: `MathlibExt/HistoryLattice.lean`, `MathlibExt/CompositeBoost.lean`, `docs/audits/2026-12-27-nucleon-motion-from-n64.md`. Also PR #20352 (empty site) and #20404 (boost-covariant datum).
- Result, conditional on N64 and on "one of the five coordinates is time" (owner tap 03:02:13Z): a slow nucleon has energy E0 + p^2/(2M), at distances long against the N64 spacing.
- Open: the motion at distances near the N64 spacing (needs the binding force), the ratio of the nucleon spacing to the N64 spacing (d = 2a fails the boost relation, as a comparison), and that the nucleon exists as a pole. This bean stays open.


## 2027-01-01 claimed (thread "Derive the missing strong binding", epic qou-dtg3 drain)

Claimed by the h1e0 thread (session https://claude.ai/code/session_01VQDpPe44wk91h2BTDLJ3dd) on the coordinator's hand-off. Plan: prove, refute or sort under the owner ruling of 2027-01-01 (relabelling rule, PR #22398). Real open questions stay conjectures; a math PR waits on the owner's tap.


## 2027-01-01 relabelled (owner card tap 17:48:30Z, "Yes, sort all three")

PR https://github.com/litlfred/qou/pull/22527 relabels the block under the 2027-01-01 rule (5zjp: remark marked as a reading; v0gn: definition, spacing named as a choice; w9n2: definition of the q0 calibration). No number changes. Close this bean when the PR lands: with the block no longer a conjecture, its goal (settle it) is met.

## 2027-01-02 the Fermi-gas spacing does not follow from motion on packed sites (litlfred/qou#22892 merged 14:49Z)

Lean `QOU/Nuclear/PackedNoFermiLadder.lean` (`packed_not_fermi_ladder`), note `docs/audits/2027-01-02-packed-sites-no-fermi-ladder.md`. With as many nucleons as sites and a cost of sharing a site of at least 72 hops, a ladder from motion has Fermi energy at most 12 t, and the Fermi gas on the same sites has more.
Still open: a spacing from more sites than nucleons, from a cheaper shared site, or from the isospin part of the bonds (its sign needs the clock momentum of a nucleus).
