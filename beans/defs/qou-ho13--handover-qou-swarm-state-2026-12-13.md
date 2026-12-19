---
# qou-ho13
$schema: bean/1.0.0
title: 'Handover: QOU swarm state (2026-12-13; each thread keeps its own section)'
status: in-progress
type: task
priority: high
tags:
    - handoff
    - stability
created_at: 2026-12-13T23:00:00Z
updated_at: 2026-12-19T01:01:48Z
parent: qou-swrm
related:
    - qou-s028
    - qou-cohd
---

User, 2026-12-13 22:51Z, verbatim: "update/start a handover bean. ask siblongs to contribute.  have them upate every 15 minutes".

**Purpose.** When the QOU coordinator (or any thread) is recycled, read THIS bean first. It supersedes **qou-cohd** (2026-12-04, last section refresh 2026-12-06, 1476 lines), which stays as history and holds the standing user rules (its section 0); those rules still apply. Repo-level rulings: `docs/coordination/owner-rulings.md`. Parent: milestone **qou-swrm** (swarm management, owner 2026-12-14); related: qou-s028 (previous parent epic). Keeper thread: "Update the swarm handover bean" (cmsg_011bkBLBMGfXd4kzKFRJBWKu9jWNCgV8jBLEnU2mfficiy).

**How siblings contribute (every 15 minutes while active).** Write `/mnt/project-files/handoff/section-<name>.md` with: thread title + id, updated-at (UTC), status, PRs with head SHAs, branches, beans, open questions, next step. Do not edit this bean directly; the keeper pulls the files into section 3 every 15 minutes with `python3 /mnt/project-files/handoff/pull_sections.py <bean> <updated_at> --stale-hours 48` and pushes with `bun folio-assistant/cat-harness-tools/scripts/branch-store.ts push --id beans`. Section files older than 48 h are listed, not inlined; nothing is deleted. An idle thread may update only when its state changes.

**Swarm work item rules (owner 2026-12-14, in force).** This bean is the swarm-manager work item for the current QOU swarm, under milestone qou-swrm.
- The keeper pushes it at least every 30 minutes, even with no change, and adds a heartbeat line to the keeper log.
- If `updated_at` on the state branch is more than 30 minutes old, the manager is stale.
- At each heartbeat, the keeper lists the other in-progress swarm items under qou-swrm that were pushed in the last 30 minutes, under "Peers" below.
- Shared decisions go in one coordination bean under qou-swrm.

## Peers (generated at each heartbeat)
<!-- peers:begin -->
- none pushed within 30 min as of 2026-12-19T01:01:48Z
<!-- peers:end -->

## 1. Merge queue (2026-12-13 ~22:50Z)

Merge steward: thread cmsg_011bkBLBMGfXd4kzKFRJBWKuQkkT6nSKarbH8ZGCjoc5Q2. Queue, in order: 14187, 14214, 14160, 14190, 14193, 14183, 14212, 14217, 14204, 14109, 14111, 14219, 14220, 14207, 14208, 14202, 14200, 14083, cat-harness-tools 2662, then the repin.
- **Held:** 14117 (aether thread, d → δ rename) on a WeylAveraging strangler ratchet.
- Synthesis paper: **PR 14200**.

## 2. Owner rulings 2026-12-13

- Leave N43 counted.
- Second doublet: options open, **no ruling** (owner 22:07Z: "keep all options open. no ruling..").
- H₂ rows kept separate from the 36-row table.
- HOMFLY full tower for colour.
- Cite Cromwell, and also try options 2 and 3.
- Haag vacuum route goes into the paper.
- The Hurwitz-cover test (approved).

## 2b. Current state 2026-12-14 ~09:35Z (from the coordinator; the owner asked "Make sure handover document updated")

- **SM-conditional tractability survey**: thread cmsg_011bkBLBMGfXd4kzKFRJBWKuMVES2kZ7FqUpBxwgH22j5j, working rows 2, 1 and 4, in that order.
- **Conductance (EPW)**: negative result, −30 % to −37 % (scope a). The 32³ run is in progress. PR 14135 has gone to the merge steward; PR 14144 is held until the owner says OK.
- **Bring theta**: the reducible case is underway (see section e4-bring-theta below).
- **Weak-mixing tower**: rewrite in progress (see section weak-mixing-port-cap below).
- **N26 Ocneanu scope**: the decision card is still open and waits on the owner.
- **PR 14223** (the section-pull script): still with the merge steward.
- **Bring swarm** (owner 09:43Z: "Have siblings take on brings next"). New sibling threads, each to write its own section file:
  - abelian equivariant images for n ≥ 6: thread cmsg_011bkBLBMGfXd4kzKFRJBWKuCdMrewCxR2CkyMf5wePGS7 (bean qou-60sp);
  - reducible or periodic centralisers for n ≥ 5: thread cmsg_011bkBLBMGfXd4kzKFRJBWKuSdEsVMhgxHqMWcWZpDTibB (bean qou-60sp);
  - the surface gaps G2, G3 and qou-gu23: a new thread (its id is not relayed yet);
  - the original E4 theta thread (cmsg_011bkBLBMGfXd4kzKFRJBWKuKyFmcjWGAbTQsF1bv65mkj) keeps n = 4, δ². PR 14219 is with the merge steward.

## 2c. Update 2026-12-14 ~11:14Z (owner: "Update handover document. Push to repo Branch")

- **Merged since 09:44Z:**
  - 14135: sodium conductance, plus the 14144 blocks.
  - 14232: matrix-free charge-symmetry tower.
  - 14241: sodium probe exclusion on main.
- **Open:**
  - 14234: abelian Bring for n ≥ 6, plus the finding that S5 needs 15 strands.
  - 14235: Bring n ≥ 5 with its conjecture block. Waiting on the owner's tap.
  - 14236: genus-4 S5 signature and the H¹ bridge. Being restated ring-first, as the owner asked.
  - 14240: Schur–Weyl commutants at q = 1 and Jimbo. Neither strand reading has been adopted.
  - 14238: averaged and ground-state strong readout. The exact max run is still going.
  - 14230: MFW Ocneanu. Six N26 rework commits wait on it.
  - 14223: the section-pull script.
- **N26:** the character rework covers 59 net blocks. The silver-ratio proposition was retired to fsh-guts and leaves no trace in the paper.
- **Weak-mixing thread:** using the Jones-closure binding route with placement averaging, plus a one-sided weak-vertex arm. The backups are kept.
- **Owner standing:** merge everything that is green and ready. The owner also asked about a merge train.

## 3. Thread sections (generated from section files; do not hand-edit between the markers)

<!-- section-files:begin -->
<!-- file:section-sm-operator-count.md (modified 2026-12-19 01:01Z) -->
#### SM operator count by Hilbert series (Opus) — thread cmsg_011bkBLBMGfXd4kzKFRJBWKuAAgohQm5yeWV2PU3xoYCcp

Updated: 2026-12-13T22:52Z

#### Status — PR 14083 MERGED 2026-12-14 16:08Z; nothing open.
Done; waiting on owner merge tap. The Hochster (Cohen–Macaulay) citation is replaced by a Lean proof.
- Mass-shell quadrics regular, all n: isRegularSeq_pSqSeq (MassShellRegular.lean).
- Mass shell prime, all n: massShell_isPrime (MassShellPrime.lean).
- Total momenta regular on mass shell, n >= 3: totalMomentumRegular + instance TotalMomentumRegular K (k+3) (TotalMomentumProof.lean).
- n = 1, 2 failures proved: not_isRegularSeq_one/two (TotalMomentum.lean).
- IBP count with no regularity hypothesis for n >= 3: codim_onShell_ibp_of_three_le.
- All lean-direct exit 0, standard axioms, strangler ratchet unchanged (only owner-admitted ConformalEOMRank entry). Blind QA: pass with minor fixes (applied).

#### PRs / branches
- PR 14083, branch claude/project-thread-4a8xbn, head a6679137d6 (continues claude/project-thread-8rsufw, PR 14063).

#### Beans
- None new this session (Lean results are recorded in the audit doc docs/audits/2026-12-13-sm-operator-count-one-generation.md).

#### Open questions
- None for the owner. Completeness of the SM basis stays a hypothesis class; no Derived row.

#### Next step
- Owner merge tap on PR 14083 (rebase-merge). Optional follow-up: extend the count beyond massless scalars (fermions, field strengths) on the same pattern.

<!-- file:section-structural-gaps-synthesis.md (modified 2026-12-19 01:01Z) -->
#### Section: structural-gaps-synthesis

Thread: cmsg_011bkBLBMGfXd4kzKFRJBWKuFhZ4ucokU6a1HfuGDVeP4n ("Structural gaps synthesis")
Updated 2026-12-19 01:02Z

#### Status
The synthesis audit is written and kept current:
docs/audits/2026-12-13-structural-gaps-attack-synthesis.md, covering six gaps
(N46, colour, N43, vev sign, causal presheaf + Bring, strong deficit). It has a
braided-monoidal axis (owner 21:27Z), and §11 records the result of every
attack in both waves plus a status table.

#### PRs and branch
- PR 14200 (issue 14199), branch claude/project-thread-xcnsaw, MERGED 2026-12-14 13:44Z (head 782f15adc).
- Results folded in: 14207 (E3 torsors, negative, plus addenda), 14208 (Müger centre: E1 no-go, F2/F1), 14212 (N43: C3, C1, F3, gl(1), every U(1)), 14217 (N46 co-amenability), 14219 (Bring theta, negative), 14220 (Haag duality), 14210 (knot-trace literature), 14197 (uploads literature).

#### Beans
None owned by this thread. Related: qou-z4wf (colour sl3, B1 route sent to colour thread), qou-wk5c (vev sign), qou-h1e0 and qou-brng (strong deficit), qou-7lyl (N26).

#### Open questions / owner decisions
- Presheaf on open objects needs a chosen centre (a new named choice); QU models fail Haag there (PR 14220, 731a47c36).
- N43: owner ruled "leave N43 counted".

#### Next step
Fold in the vev-sign result when the q-order thread (cmsg_011bkBLBMGfXd4kzKFRJBWKuJwBAdq5jH8L4xG812sQBng) lands D2, then D1 (matter content). That goes in a small follow-up PR, since 14200 has merged.

#### Stale section files (not updated in 48 h; kept on disk, not inlined)

| file | last modified (UTC) |
|---|---|
| `section-adelic-functional-equation.md` | 2026-12-06 20:27Z |
| `section-aether-filtrations-inverse.md` | 2026-12-13 23:43Z |
| `section-beta-decay-log-coordinates.md` | 2026-12-06 18:50Z |
| `section-binding-asymmetry.md` | 2026-12-06 18:50Z |
| `section-binding-term-origins.md` | 2026-12-06 22:50Z |
| `section-bring-surface-gaps.md` | 2026-12-14 11:26Z |
| `section-bring-theta-abelian-n6.md` | 2026-12-14 12:09Z |
| `section-bring-theta-reducible-n5.md` | 2026-12-14 10:01Z |
| `section-chiral-bits-torsor.md` | 2026-12-14 01:02Z |
| `section-dim6-q-order.md` | 2026-12-13 22:53Z |
| `section-doppler-folding.md` | 2026-12-06 19:32Z |
| `section-doublet-rank.md` | 2026-12-06 19:18Z |
| `section-e0-energy-scale.md` | 2026-12-12 13:18Z |
| `section-e4-bring-theta.md` | 2026-12-14 09:58Z |
| `section-fgl-hyperbolic-thread.md` | 2026-12-06 19:18Z |
| `section-gamma-strangler.md` | 2026-12-06 18:42Z |
| `section-gibbs-gap-survey.md` | 2026-12-06 19:18Z |
| `section-gibbs-vertex-state.md` | 2026-12-06 18:36Z |
| `section-haag-duality-e2.md` | 2026-12-13 23:05Z |
| `section-hasse-padic-strangler.md` | 2026-12-12 01:05Z |
| `section-ingest-17.md` | 2026-12-06 19:20Z |
| `section-lean-verify-helper.md` | 2026-12-14 12:08Z |
| `section-lean-verify-queue.md` | 2026-12-06 18:36Z |
| `section-light-nuclei-cluster.md` | 2026-12-13 23:56Z |
| `section-mathlib-torsor-h1.md` | 2026-12-13 22:53Z |
| `section-memory-migration.md` | 2026-12-06 20:06Z |
| `section-merge-steward.md` | 2026-12-13 22:55Z |
| `section-metallic-conductance.md` | 2026-12-14 10:16Z |
| `section-muger-centre.md` | 2026-12-13 23:51Z |
| `section-n-table.md` | 2026-12-13 22:53Z |
| `section-n18-n20-extensivity.md` | 2026-12-13 22:55Z |
| `section-n26-one-strand.md` | 2026-12-14 10:39Z |
| `section-n43-gamma0-grading.md` | 2026-12-14 01:38Z |
| `section-n46-coamenability.md` | 2026-12-13 23:12Z |
| `section-n64-long-wavelength.md` | 2026-12-14 12:06Z |
| `section-neutron-mass-thread.md` | 2026-12-06 18:56Z |
| `section-peter-weyl-haar.md` | 2026-12-13 14:07Z |
| `section-shifted-mass.md` | 2026-12-06 18:43Z |
| `section-sm36-operators.md` | 2026-12-13 22:56Z |
| `section-spacing-radius-law.md` | 2026-12-06 22:41Z |
| `section-strong-cp-colour.md` | 2026-12-13 23:51Z |
| `section-thin-bean-pages.md` | 2026-12-13 22:56Z |
| `section-u1-bring-su2.md` | 2026-12-06 22:38Z |
| `section-weak-carrier-em-exponent.md` | 2026-12-14 00:28Z |
| `section-weak-mixing-port-cap.md` | 2026-12-14 11:13Z |
<!-- section-files:end -->

## 4. Keeper log

- 2026-12-13 23:00Z: bean created from qou-cohd; pull_sections.py gained `--stale-hours` (backward compatible).
- 2026-12-13T23:11:59Z: pulled section files.
- 2026-12-13T23:28:37Z: pulled section files.
- 2026-12-13T23:44:25Z: pulled section files.
- 2026-12-14T00:00:26Z: pulled section files (also appended F1/F2 negatives from PR 14208 to qou-h1e0 and qou-brng at 23:52Z).
- 2026-12-14T00:16:38Z: pulled section files.
- 2026-12-14T00:32:47Z: pulled section files.
- 2026-12-14T00:48:51Z: pulled section files.
- 2026-12-14T01:05:29Z: pulled section files.
- 2026-12-14T01:21:26Z: pulled section files.
- 2026-12-14T01:37:49Z: pulled section files.
- 2026-12-14T01:54:40Z: pulled section files.
- 2026-12-14T02:10:52Z: pulled section files.
- 2026-12-14T02:27:40Z: pulled section files.
- 2026-12-14T02:43:31Z: pulled section files.
- 2026-12-14T02:59:30Z: pulled section files.
- 2026-12-14T03:15:24Z: pulled section files.
- 2026-12-14T03:31:35Z: pulled section files.
- 2026-12-14T03:47:34Z: pulled section files.
- 2026-12-14T04:03:26Z: pulled section files.
- 2026-12-14T04:19:44Z: pulled section files.
- 2026-12-14T04:35:40Z: pulled section files.
- 2026-12-14T04:51:45Z: pulled section files.
- 2026-12-14T05:07:51Z: pulled section files.
- 2026-12-14T05:24:32Z: pulled section files.
- 2026-12-14T05:40:35Z: pulled section files.
- 2026-12-14T05:56:42Z: pulled section files.
- 2026-12-14T06:12:51Z: pulled section files.
- 2026-12-14T06:29:34Z: pulled section files.
- 2026-12-14T06:45:40Z: pulled section files.
- 2026-12-14T07:01:43Z: pulled section files.
- 2026-12-14T07:17:38Z: pulled section files.
- 2026-12-14T07:33:34Z: pulled section files.
- 2026-12-14T07:49:54Z: pulled section files.
- 2026-12-14T08:06:47Z: pulled section files.
- 2026-12-14T08:23:50Z keeper: pulled section files (15-min cycle).
- 2026-12-14T08:40:40Z keeper: pulled section files (15-min cycle).
- 2026-12-14T08:56:46Z keeper: pulled section files (15-min cycle).
- 2026-12-14T09:13:46Z keeper: pulled section files (15-min cycle).
- 2026-12-14T09:35:27Z keeper: added §2b (state 2026-12-14 per owner request) and pulled section files.
- 2026-12-14T09:44:04Z keeper: added Bring swarm threads to §2b.
- 2026-12-14T09:46:39Z keeper: pulled section files (15-min cycle).
- 2026-12-14T10:02:35Z keeper: pulled section files (15-min cycle).
- 2026-12-14T10:18:42Z keeper: pulled section files (15-min cycle).
- 2026-12-14T10:51:48Z keeper: pulled section files (15-min cycle).
- 2026-12-14T11:14:27Z keeper: added §2c (owner request 11:14Z) and pulled section files.
- 2026-12-14T11:23:18Z keeper: heartbeat (0 live peer(s) under qou-swrm).
- 2026-12-14T11:39:36Z keeper: heartbeat (0 live peer(s) under qou-swrm).
- 2026-12-14T11:55:33Z keeper: heartbeat (0 live peer(s) under qou-swrm).
- 2026-12-14T12:11:29Z keeper: heartbeat (0 live peer(s) under qou-swrm).
- 2026-12-19T01:01:48Z keeper: heartbeat (0 live peer(s) under qou-swrm).
