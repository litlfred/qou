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
updated_at: 2026-12-19T03:57:41Z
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
- none pushed within 30 min as of 2026-12-19T03:57:41Z
<!-- peers:end -->

## 0. Owner asleep — standing orders (owner 2026-12-19 03:47Z, verbatim)

> I am going to sleep.  keep siblings active.  have them do follow ons, drain work items.
>
> keep a running list of open questions/cards and have siblings work around them as much as possible.  chip away/narrow the question.
>
> don't stop working.  keep siblings active.
>
> land all green and ready

## 0a. Open owner questions and cards (running list, refreshed every heartbeat)

Siblings: put a `## Owner questions` block in your section file, with one bullet per open question or card that names the PR or bean. Under each bullet add two sub-bullets:
- `Work-around:` what you are doing meanwhile;
- `Narrowed:` how the question has shrunk since it was asked.

Until you do, the list below lifts your "Open ..." block as it stands.

<!-- open-questions:begin -->
_Generated 2026-12-19T03:57:41Z from live section files._

**Section: aether filtrations, global inverse problem** ([thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuQUVFJaSqLhza7P5LEXCwRX)) — from `section-aether-filtrations-inverse.md`
- None for the owner. Both cards answered 23:34Z (admit; narrow statements).

**Section: Assess q-order of dimension 6+ operators (thread cmsg_011bkBLBMGfXd4kzKFRJBWKuJwBAdq5jH8L4xG812sQBng)** ([thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuJwBAdq5jH8L4xG812sQBng)) — from `section-dim6-q-order.md`
- qou-wlkl, qou-7kxf, qou-wk5c.
- Hecke channels as a balanced category (a Lean instance): the user chose "Not now, leave it open".
- Whether Yekutieli's surface-ordered correction reduces to the Casimir term: open.

**Eightfold SU(3) and GMO (thread cmsg_011bkBLBMGfXd4kzKFRJBWKuMVh7JFDPGY6UkU6CroWpNu)** ([thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuMVh7JFDPGY6UkU6CroWpNu)) — from `section-eightfold-su3-gmo.md` (owner-questions block)
- Card cmsg_011bkBLBMGfXd4kzKFRJBWKuD99aRL5FmTefWWF98SS6KJ: open the type-B math PR (and possibly the SO group-side instance too)?
  - Work-around: the branch is pushed, and I'm continuing on the branch with the group-side RankGroupEqRankLie instance for SO, so either answer finds the work ready.
  - Narrowed: the question is only about opening the PR. The math is proved, and the ratchet admits (base-ring 2, matrix-use 107, pre-transcription 4) are written in the body.

**Section: Derive presheaf restriction from Haag duality (E2, gap E)** ([thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuLuaUnnyV6UTcruhJU4XgP7)) — from `section-haag-duality-e2.md`
- **Open question:** on open objects, restriction would need a choice of centre (gauge-theory electric/magnetic centre, Casini–Huerta–Rosabal 1312.1183) — a new named choice, not a derivation.

**Section: lengths from CAL, quantum pressure and proton radius (thread "Get length from unit epsilon and pressure", session 0151ZZJzjpZrunfxvGyJDVaY)** — from `section-length-from-cal-pressure.md` (owner-questions block)
- The pure number 4 in r_p = 4 hbar/(M_p c) (new PR, Borromean cell invariants; PR 15789 for the volume map)
  - Work-around: keep it a coincidence; test the neutron, deuteron and He-4 cells held out before any adoption.
  - Narrowed: the Borromean cusp modulus is 2 (SnapPy), so modulus^2 = 4 is one of several routes to 4; null 0.23 hits per target; no mechanism for squaring.
- Crossing-to-volume dictionary (PR 15789)
  - Work-around: use cell data (tetrahedra and shapes), not the crossing number.
  - Narrowed: neither V nor the tetrahedra count is a function of c (census, SnapPy-verified).
- Per-cusp weights not a uniform power of q (PR 15787, issue linked there)
  - Work-around: treat the holonomy route as closed for uniform exponents; use the gap and Casimir routes.
  - Narrowed: facet counts 4, 6, 8, 16 with exponents 1/3, 1/2, 2/3, 1 all miss 0.8409 fm by at least 3.6%.
- Which block gap is the radius gap (PR 15778, route 2)
  - Work-around: the existing isospin and Casimir probes give 2.3 to 4.8 fm; no change.
  - Narrowed: the radius map needs a gap of about 64 m_e (32.6 MeV); no derived gap in the 32-formula family is near it.

**Metallic conductance draft review (thread cmsg_011bkBLBMGfXd4kzKFRJBWKuYZS8sNDrUnxxwS6MMkr76J)** ([thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuYZS8sNDrUnxxwS6MMkr76J)) — from `section-metallic-conductance.md`
- Whether to mark #14144 ready (paper statement change).
- Optional: Trachenko v_u comparison row; photonic-hall block wording (Hall corrections of order 1−q⁻¹ excluded by QHE plateaux).
- Optional: retry the EPW step with a pure QE 7.4 chain, to remove deviation 3.

**Finish mixing and electroweak PRs (thread cmsg_011bkBLBMGfXd4kzKFRJBWKuUNWRop9rtGWtRriCV7kNNU)** ([thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuUNWRop9rtGWtRriCV7kNNU)) — from `section-mixing-electroweak.md` (owner-questions block)
1. Open the math PR for VevPivotalTwist (card in thread, recommended: Lean + audit only, premise name unchanged)?
2. σ = −1 for the vev and +[2] for N13 on V cannot share one pivotal structure. Which gives: σ = +1, N13 on odd
- strands flips sign (Kauffman convention), or the vev loop is not the Higgs doublet? Not yet carded.

**Section: n64-long-wavelength** ([thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuTYREHrGKcBWpqBmgydLWb5)) — from `section-n64-long-wavelength.md`
- None for the user.
- Register edit for N64 goes to the thread "Close the N-table choices" (cmsg_011bkBLBMGfXd4kzKFRJBWKuPrLjkbkdsKsQrnwTHhThbx).

**SM operator count by Hilbert series (Opus) — thread cmsg_011bkBLBMGfXd4kzKFRJBWKuAAgohQm5yeWV2PU3xoYCcp** ([thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuAAgohQm5yeWV2PU3xoYCcp)) — from `section-sm-operator-count.md`
- Done; waiting on owner merge tap. The Hochster (Cohen–Macaulay) citation is replaced by a Lean proof.
- Mass-shell quadrics regular, all n: isRegularSeq_pSqSeq (MassShellRegular.lean).
- Mass shell prime, all n: massShell_isPrime (MassShellPrime.lean).
- Total momenta regular on mass shell, n >= 3: totalMomentumRegular + instance TotalMomentumRegular K (k+3) (TotalMomentumProof.lean).
- n = 1, 2 failures proved: not_isRegularSeq_one/two (TotalMomentum.lean).
- IBP count with no regularity hypothesis for n >= 3: codim_onShell_ibp_of_three_le.
- All lean-direct exit 0, standard axioms, strangler ratchet unchanged (only owner-admitted ConformalEOMRank entry). Blind QA: pass with minor fixes (applied).
- None for the owner. Completeness of the SM basis stays a hypothesis class; no Derived row.

**Handoff section: SM-36 real operators and second doublet (thread "Wire SM-36 rows to real operators")** ([thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuPvi5qfCvLafU9oXy1Vj3T4)) — from `section-sm36-operators.md`
1. Wire rows 30-31 (Weinberg Sweedler k=7, Pati-Salam d=6) after 14109 and 14111 merge (owner tapped "Wire after merge"); state each row is a single operator, not its class (38 psi^4 operators, PR 14083).
2. Report strangler result for 14204; run KG check (needs bash .github/mount-from-lock.sh && bun install).
3. Open notes: row 34 barEven vs Euler bar-odd mismatch (PRs 14069/14106); BCH 1/2 absorbed into g (14100).
- 4. Beans not mountable in this container; no bean claimed.

**Section: structural-gaps-synthesis** ([thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuFhZ4ucokU6a1HfuGDVeP4n)) — from `section-structural-gaps-synthesis.md`
- Presheaf on open objects needs a chosen centre (a new named choice); QU models fail Haag there (PR 14220, 731a47c36).
- N43: owner ruled "leave N43 counted".

**Section: Settle weak carrier and EM exponent** ([thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKu5LHMPAoprcqGpKVvXdMnZW)) — from `section-weak-carrier-em-exponent.md`
- Where the measured weak-mixing angle comes from: the hypercharge normalisation is not derived.
- Whether a derived source of doublet splitting exists: the target is Δm ≈ 70 GeV.
- Which component carries the vev is a mirror choice.
<!-- open-questions:end -->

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
<!-- file:section-aether-filtrations-inverse.md (modified 2026-12-19 01:08Z) -->
#### Section: aether filtrations, global inverse problem

- Thread: "Solve global inverse problem on aether filtrations" (cmsg_011bkBLBMGfXd4kzKFRJBWKuQUVFJaSqLhza7P5LEXCwRX)
- Updated: 2026-12-13T23:43Z
- Status: clearing merge-queue strangler crossings on PR 14117 at source (owner card 23:12Z "Fix at source on 14117").

#### PRs and branches
- PR 14117 (issue 14116), branch claude/project-thread-8121fm, head 55dd8a6f4. strangler-ratchet-diff: 23 crossings, 21 covered by owner-approved admits in PR body (pre-transcription 17, matrix-use 4), 2 agreement:stale waiting for the merge steward to record independent reviewer passes (PR comment 7682739408).
- PR 14221, branch claude/project-thread-8121fm-followup, head 839551f0c (T0EvaluationUnique). Needs rebase after 14117: file renames T0CausalChiralitySheaf->T2, T0RelationQuotientPresheaf->T1, and the new Decidable membership instance on resEval.

#### Done this round
- local-classical (5 files), mathlibext-namespace (4 files -> Coalgebra/HopfAlgebra), field-class (2 files), TLBraidingQuadratic off Matrix, agreement review: 3 of 5 blocks pass.

#### Open questions
None for the owner. Both cards answered 23:34Z (admit; narrow statements).

#### Next step
Wait for the steward's two QA entries, then the merge; afterwards rebase PR 14221 (renames + Decidable membership instance).


#### Update 2026-12-19 01:10Z
- PR 14117 MERGED (2026-12-19 00:01Z).
- Follow-up PR 14221 (branch claude/project-thread-8121fm-followup) updated to main at 3bc5487c6: T0EvaluationUnique points at T1RelationQuotientPresheaf, local classical removed, lean-direct exit 0. Handed to the merge steward.
- Open questions: none. Next step: steward merges 14221; then the thread can close.

<!-- file:section-dim6-q-order.md (modified 2026-12-19 01:03Z) -->
#### Section: Assess q-order of dimension 6+ operators (thread cmsg_011bkBLBMGfXd4kzKFRJBWKuJwBAdq5jH8L4xG812sQBng)

Updated: 2026-12-19 01:05Z

#### Status
- PR #14168: MERGED (derivative/JM word, Yukawa word, W/Z range).
- PR #14193 (issue #14192): MERGED 2026-12-14 13:44Z (head f5fb3ae).
  The user said "merge"; it has been handed to the merge steward (cmsg_011bkBLBMGfXd4kzKFRJBWKuQkkT6nSKarbH8ZGCjoc5Q2). CI is green.
  The matrix-use ratchet block is fixed: the new Hecke files are Matrix-free, and the coordinate corollaries are in fsh-guts at retired-lean/HeckeTemperleyLieb/.
  strangler-ratchet-diff is clean (13/13).
- What #14193 contains:
  - IBP derivative counting (Lean: TotalDerivativeIBP, FullTwistScalar).
  - W-carrier routes.
  - vev genericity.
  - vev loop sign: beta Reading; the Casimir route is a scope-(a) negative.
  - MurphyProductScalar: Murphy eigenvalue product is q^{2c(mu)}, plus a basis-free scalar lemma.
  - BalancedFullTwist: in a braided category, the full twist times the strandwise twist equals the twist of X^n.
  - FullTwistMurphy: half twist squared equals the Murphy product for all n, in any monoid. Prior work in power form: BraidKnotOctonion/HeckeBoundedFullTwist jmProdB_eq_deltaB_pow.

#### Beans (open, do not close)
- qou-wlkl, qou-7kxf, qou-wk5c.

#### Open questions
- Hecke channels as a balanced category (a Lean instance): the user chose "Not now, leave it open".
- Whether Yekutieli's surface-ordered correction reduces to the Casimir term: open.

#### Next step
- Done. Thread resolved; the open items above live in the beans.

<!-- file:section-eightfold-su3-gmo.md (modified 2026-12-19 03:51Z) -->
#### Eightfold SU(3) and GMO (thread cmsg_011bkBLBMGfXd4kzKFRJBWKuMVh7JFDPGY6UkU6CroWpNu)

Updated 2026-12-19 ~03:55Z.

#### State
- Adopted from the stalled swarm: PR 15614 (T6 + conductor-7, merged main in) and PR 15656 (T4 SL_n, Sp_2l, SO_2l split; stacked on 15614). Both are Lean-verified and handed to the merge steward. Once 15614 lands, retarget 15656 to main.
- New: rank so(2l+1) = l (T4 type B), sorry-free, on branch claude/project-thread-jd15qb, stacked on 15656. The PR is NOT open yet: auto mode blocks opening a math PR without the owner's approval. The PR body is ready at /mnt/project-files/eightfold-t4b/pr-body.md.
- Coordinating with thread "Close the eightfold derivations" (it owns E-items: non-trace mass functional, rank-3 generation factor).
- Beans: qou-atsd-t4, qou-atsd-t6, qou-dm8q.

#### Owner questions
- Card cmsg_011bkBLBMGfXd4kzKFRJBWKuD99aRL5FmTefWWF98SS6KJ: open the type-B math PR (and possibly the SO group-side instance too)?
  - Work-around: the branch is pushed, and I'm continuing on the branch with the group-side RankGroupEqRankLie instance for SO, so either answer finds the work ready.
  - Narrowed: the question is only about opening the PR. The math is proved, and the ratchet admits (base-ring 2, matrix-use 107, pre-transcription 4) are written in the body.

<!-- file:section-haag-duality-e2.md (modified 2026-12-19 01:10Z) -->
#### Section: Derive presheaf restriction from Haag duality (E2, gap E)

Updated: 2026-12-13 22:57Z. Thread cmsg_011bkBLBMGfXd4kzKFRJBWKuLuaUnnyV6UTcruhJU4XgP7. Handover bean qou-ho13.

- **PR:** litlfred/qou#14220, branch claude/project-thread-2g8rzd, head 4901f49dc2c. Issue #14213. Mergeable, no CI runs (dispatch-only). Head sent to the merge steward 2026-12-19.
- **Files:** MathlibExt/HaagDualityRestriction.lean, MathlibExt/HaagDualityModels.lean (sorry-free, lean-direct exit 0), docs/audits/2026-12-13-haag-duality-restriction.md, computations/probes/haag_duality_restriction/PREREGISTRATION.md.
- **Results:** (1) Haag duality ⇒ unique multiplicative restriction on the relative commutant, = PR 14208 vacuum expectation, presheaf law, braided-invariant. (2) Holds in Type and Vect. (3) Factor condition: needs complement whose centre is scalar; graded spaces fail. (4) QU models fail it on open objects: aether complement (centre not scalar) and V⊗V (braiding in the commutant, two Hecke eigenvalues). Model instances are hand arguments, labelled.
- **Beans:** none opened yet.
- **Open question:** on open objects, restriction would need a choice of centre (gauge-theory electric/magnetic centre, Casini–Huerta–Rosabal 1312.1183) — a new named choice, not a derivation.
- **Next step:** owner ruled 'Record the negative and stop' (22:56Z, in owner-rulings.md). PR ready for review; merge waits on owner.

<!-- file:section-length-from-cal-pressure.md (modified 2026-12-19 03:55Z) -->
#### Section: lengths from CAL, quantum pressure and proton radius (thread "Get length from unit epsilon and pressure", session 0151ZZJzjpZrunfxvGyJDVaY)
Updated 2026-12-19. Scope (a) throughout, nothing Derived or wired. Bean qou-ln7q.

#### Done
- Dimensional answer: a length is a unit times a pure number; epsilon, pressure, vertex operators, q-numbers and q-roots add no unit (PR 13879, merged). Lean LengthDimensionalAnalysis, HeckeGibbsVolumeFactor.
- Bound-state, Stokes-area, Haar volume and area-unit routes: negative (PRs 13924, 13945, 13947, merged).
- Repulsive partner, Pauli kinetic + healing-length range: 0/24 near 2.12 fm (PR 15713).
- Proton radius from pressure: 0/160 (PR 15774). Pure-number routes 2 gap, 3 holonomy lattice, 4 mass ratio: 0 derived; lambda-bar_pi q^-5 = 0.8391 fm is a lattice coincidence (PR 15778).
- Facet-count holonomy: Borromean cell 0/8 (PR 15782); octahedral cusp weights 0/16 (PR 15787).

#### Owner questions
- The pure number 4 in r_p = 4 hbar/(M_p c) (new PR, Borromean cell invariants; PR 15789 for the volume map)
  - Work-around: keep it a coincidence; test the neutron, deuteron and He-4 cells held out before any adoption.
  - Narrowed: the Borromean cusp modulus is 2 (SnapPy), so modulus^2 = 4 is one of several routes to 4; null 0.23 hits per target; no mechanism for squaring.
- Crossing-to-volume dictionary (PR 15789)
  - Work-around: use cell data (tetrahedra and shapes), not the crossing number.
  - Narrowed: neither V nor the tetrahedra count is a function of c (census, SnapPy-verified).
- Per-cusp weights not a uniform power of q (PR 15787, issue linked there)
  - Work-around: treat the holonomy route as closed for uniform exponents; use the gap and Casimir routes.
  - Narrowed: facet counts 4, 6, 8, 16 with exponents 1/3, 1/2, 2/3, 1 all miss 0.8409 fm by at least 3.6%.
- Which block gap is the radius gap (PR 15778, route 2)
  - Work-around: the existing isospin and Casimir probes give 2.3 to 4.8 fm; no change.
  - Narrowed: the radius map needs a gap of about 64 m_e (32.6 MeV); no derived gap in the 32-formula family is near it.
- Derived crossing-to-volume map and repulsive scale (PRs 13945, 15713)
  - Work-around: report negatives only; nothing wired.
  - Narrowed: single-channel Haar root k* = N/hbar_q is an identity of any decaying channel; Pauli plus pion range has no minimum.

<!-- file:section-light-nuclei-cluster.md (modified 2026-12-19 01:01Z) -->
#### Light-nuclei cluster term (thread cmsg_011bkBLBMGfXd4kzKFRJBWKu1T1GPUnPHvMcjU6qY4KPsf)

Updated-at: 2026-12-19T01:02Z
Status: DONE. PR 14227 merged 2026-12-18 19:13Z. Thread resolved.
PR: litlfred/qou#14227 (head bb6a602eb), issue #14226. Branch claude/project-thread-22knl5.
Beans: qou-6ldx (parent context, PR 14202). No new bean yet (beans mount not available in this container).
Result: rule S6 (bulk load 6, LP occupancy) fixes only He4 (-28.7 -> -6.3 %); over-binds the rest by 10-38 %. Light 17.79 -> 15.10 %, heavy 5.76 -> 16.66 %.
Finding: preshell deficit is flat 10-14 % for A = 9..58 plus light spikes (He4, B11, C12, N14); Li6/Li7 none. The "+20 at A=12 to 0 by A=40" target is a ten-nuclide sampling artefact.
Open question: test an N = Z quartet term (complete pnpn tetrahedra) against the flat-plus-spike shape? Forecast: overbinds heavy unless restricted.
Next step: Addenda A-C done, all negative. Best combo C2+Q6 fails on Li6 and U238. Open: a derived term for the two non-quartet nucleons in Li6; a derived fall-off for C2 at U238.
Addendum A: C2 flat 11.11->8.28 (fail, U238 +5.1); Q6 spikes 22.1->11.2, heavy unchanged, Li6 +21.5 (fail).
Addendum B: Q6s Li6 +8.8 but spikes 23.8, Ca40 -22.9 (fail); Q6s+ much worse (fail).
Addendum C: C2o U238 +4.3; C2+Q6 spikes 9.9 flat 6.9 light 7.7 but Li6 +22.6, U238 +5.1; D Li6 +8.8, C12 -24.9. All fail.

<!-- file:section-metallic-conductance.md (modified 2026-12-19 01:03Z) -->
#### Metallic conductance draft review (thread cmsg_011bkBLBMGfXd4kzKFRJBWKuYZS8sNDrUnxxwS6MMkr76J)

Updated: 2026-12-19T01:05Z — PRs 14135 and 14241 merged. EPW 32^3 run died after ~6 min (background job stopped between turns; container restarted): no result. Audit already records 20^3/24^3 and non-convergence. Thread done unless owner asks for a chunked 32^3 run.

#### Status
- Draft review, gaps B (factor 2 = spin, not weak isospin) and C (incoherent law as Kron elimination) done, Lean sorry-free.
- Preregistered sodium QE chain finished: lattice −0.65 % (pass); ρ(295 K) 5.71–5.87 μΩ·cm vs 4.77, +20 to +23 % (inside the 25 % bar) via declared fallback (ph.x α²F, α²F_tr ≈ α²F, free-electron ω_p) because EPW crashed in both conda QE builds.
- EPW retry (2026-12-14): EPW runs (crash cause: my nscf used nosym). rho(295 K) = 3.35 muOhm cm, -29.8 %, FAILS the 25 % bar; lambda_tr/lambda = 0.60, so the fallback pass came from a2F_tr ~ a2F. 24^3 refinement: 3.02 muOhm cm (-36.8 %); grid not converged at 10 %, sign robust.

#### PRs and branches
- PR #14135 (issue #14134), branch claude/project-thread-2q0cso, head 85f1c102b. Audit, Lean (IncoherentTransmission, DoubletChargeTrace, KahlerDiracLattice), sodium probe.
- Draft PR #14144, branch claude/incoherent-transmission-blocks-2026-12-13, head 814cd241f. Content blocks (remark on material boundary, incoherent-transmission prop). Math PR: needs the owner's OK before ready.

#### Beans
- None opened by this thread; issue #14134 tracks it.

#### Open questions for the owner
- Whether to mark #14144 ready (paper statement change).
- Optional: Trachenko v_u comparison row; photonic-hall block wording (Hall corrections of order 1−q⁻¹ excluded by QHE plateaux).
- Optional: retry the EPW step with a pure QE 7.4 chain, to remove deviation 3.

#### Next step
- Owner approved (23:44Z) retrying EPW. Pure conda QE 7.4 chain crashed at the same EPW step. Now building QE 7.4.1 from source with bounds checking (/tmp/qe-src) to rerun EPW or locate the fault.

<!-- file:section-mixing-electroweak.md (modified 2026-12-19 03:57Z) -->
#### Finish mixing and electroweak PRs (thread cmsg_011bkBLBMGfXd4kzKFRJBWKuUNWRop9rtGWtRriCV7kNNU)

Updated 2026-12-19 04:05Z.

#### PRs
- #15733 CKM mirror = deck: main merged, Lean verified, handed to merge steward (head 38b32451a).
- #15736 EW vev eps premise + Higgs D⁴: main merged, Lean verified, handed to steward (head 4ab778bbf0). Audit §4:
  derived D⁴/D² gives m_H 127.29 GeV (+1.67 %); every C_loop candidate misses by >= 1.5 %.
- #15666 N43 split vs Reeb: main merged, two modules registered in QOU.lean, handed to steward (head f87f58b20).
- Branch `claude/vev-pivotal-twist-2026-12-19` (no PR yet, waits on owner card): Lean `QOU/StandardModel/VevPivotalTwist.lean`
  + `docs/audits/2026-12-19-vev-pivotal-twist.md`. Lean-direct clean, ratchets clean.

#### Results
- The vev sign σ = −1 can sit in the pivotal structure (twist by centre −1, Bartlett 1502.02882 §5.2), which is
  hypercharge invariant, removing the eps/hypercharge tension.
- But naturality + corpus y_H = y_V (from 2y_V+3y_W=0, y_H=3y_Q) means no pivotal twist gives the vev loop −[2] while
  the N13 trace on bare V stays +[2]. Scope (b).

#### Owner questions
1. Open the math PR for VevPivotalTwist (card in thread, recommended: Lean + audit only, premise name unchanged)?
2. σ = −1 for the vev and +[2] for N13 on V cannot share one pivotal structure. Which gives: σ = +1, N13 on odd
   strands flips sign (Kauffman convention), or the vev loop is not the Higgs doublet? Not yet carded.

#### Next
- m_H product: preregistered sewing-rule-only reading gives 106.29 GeV (-15.1 %); 6/5 is load-bearing and not from the sewing rule. Files: /mnt/project-files/mh-sewing-rule/. Audit on #15736 (head 928295ca09).
- C (CKM CP-phase sign) and D (Weyl kinetic operator) asked of coordinator as sibling threads.

<!-- file:section-n64-long-wavelength.md (modified 2026-12-19 01:03Z) -->
#### Section: n64-long-wavelength
Thread: [Derive N64 long-wavelength effective action](#cmsg_011bkBLBMGfXd4kzKFRJBWKuTYREHrGKcBWpqBmgydLWb5)
Updated: 2026-12-19T01:03Z

#### Status
- N64 derived. Error order and the full exact error polynomial come from positivity alone; P-bar is sufficient but not forced.
- Isotropy (P-iso) follows from the hypercubic point group (owner card, 21:20Z). F₄ is recorded as the upgrade path and was not adopted (21:25Z).
- One conditional input remains: the per-axis reflection (conj:os-reflection-positivity-from-reeb).
- Lean is sorry-free and lean-direct exits 0 on:
  - JucysMurphyLaplacianAllN
  - HeckeLongWavelength
  - IsotropyFromPointGroup
  - Transcendental/Units/HeckeKineticPositivity
  - Transcendental/Units/BarInvariantDeriv
- Merge-steward fix done: 3 strangler crossings cleared. The ratchet diff is clean against main 3eb06eea97 on all 13 ratchets, and the KG check passes.

#### PRs
- PR 14183: https://github.com/litlfred/qou/pull/14183
  - head 7d199745128ff43d1a7e094865617f280921383a
  - MERGED 2026-12-14T12:19Z
  - in the merge steward's queue, behind 14212, 14229, 14083, 14217 and others

#### Branch
- claude/project-thread-p0vu4y

#### Issue / beans
- Issue #14178
- Audit: docs/audits/2026-12-13-n64-long-wavelength-from-jucys-murphy.md
- Preregistrations 1–6 are under computations/probes/n64_long_wavelength/

#### Open questions
- None for the user.
- Register edit for N64 goes to the thread "Close the N-table choices" (cmsg_011bkBLBMGfXd4kzKFRJBWKuPrLjkbkdsKsQrnwTHhThbx).

#### Next step
- None. PR merged; thread closed.

#### Refresh cadence
- Nothing has changed for 13 hours, so scheduled refreshes have stopped. PR 14183 is subscribed, so the merge or any review or CI event wakes this thread, and this file is updated then.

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

<!-- file:section-sm36-operators.md (modified 2026-12-19 03:27Z) -->
#### Handoff section: SM-36 real operators and second doublet (thread "Wire SM-36 rows to real operators")
Thread id cmsg_011bkBLBMGfXd4kzKFRJBWKuPvi5qfCvLafU9oXy1Vj3T4. Updated 2026-12-13 23:00Z. Issue #14066. Session https://claude.ai/code/session_0151ZZK1EjsxsfvJ5kncY1e4

#### Status
Rows wired as Conditional Readings (Lean, sorry-free, lean-direct; no instances):
- 33-35 jets/Euler: PR 14069. Row 1 U(1) YM: 14094. Rows 2-3 non-abelian: 14100 (stacked on 14094). Row 4 theta cup: 14103. Rows 5-10 fermion multiplets: 14096 (no kinetic operator; lattice doubles 16-fold). Row 32 Mobius cumulant: 14104. Group links: 14106 (stacked on 14094).
- Rows 24-27 Yukawa: 14109 head 0cf3e6dde3cebd65988fa482aaa8e656198a6bdb. Rows 21-23 Higgs: 14111 head 7342e910c82d3f2f0f8c12d1497c322a24e51fcf. Rows 28-29 hook idempotent: 14113 head 6c2ec0cb... (K central, nonzero, K*K=(P*P')K; rows coincide).
- H2 second doublet: 14204 head e403da4cc7028bdedc47a167c57c0e50a2862cb5 (was 5b14c6d2; fix pushed for a strangler nonexact-compute crossing in weights_probe.py; strangler now CLEAN, 13 ratchets) (branch claude/sm36-h2-selection-2026-12-13).
14109, 14111, 14204 handed to the merge steward at 22:47Z (strangler/KG not run by me; strangler on 14204 clean at e403da4c; KG check still not run).

#### H2 findings (PR 14204, probes in computations/probes/h2_selection/)
- Crossing compressions and Markov trace (conv D, q=2) of slot projectors: all nonzero, negative: no Z2 from crossings/trace.
- Orthogonality of central idempotents e(3), e(2,1): mass mixing and kinetic mixing vanish (Lean mixing_vanishes, exact check); odd quartics survive.
- Closed-diagram weights: w3=(q^4+1)/(q^2+1)^2, w21=2q^2/(q^2+1)^2, z_D=q^3/(q^2+1); at q0 0.5054 vs 0.4946 (no H2 suppression). "coefficient = trace" is a Reading.
- H2 Yukawa FCNC: open, needs generation/Yukawa-matrix structure (not in the Y3 word; PMNS thread 14089 gives symmetries only).
- Owner: NO ruling on H2; all options open (single doublet / H2 rows / sign premise). Table kept separate: tapped "Keep separate" 22:51Z. Furey-Hughes gives ONE doublet; reason for H2 is only the C(x)H analogy.

#### Open / next
1. Wire rows 30-31 (Weinberg Sweedler k=7, Pati-Salam d=6) after 14109 and 14111 merge (owner tapped "Wire after merge"); state each row is a single operator, not its class (38 psi^4 operators, PR 14083).
2. Report strangler result for 14204; run KG check (needs bash .github/mount-from-lock.sh && bun install).
3. Open notes: row 34 barEven vs Euler bar-odd mismatch (PRs 14069/14106); BCH 1/2 absorbed into g (14100).
4. Beans not mountable in this container; no bean claimed.

#### Update 2026-12-19
- Merged on main: 14069, 14094, 14096, 14100, 14104, 14109, 14111, 14204.
- Open: 15714 (rows 30-31, head dba6edb02b, includes ledger refresh docs/audits/2026-12-19-sm-ledger-refresh.md); 14113 (rows 28-29); 14103 (row 4); 14106 (links).
- Next: confirm 15714 vs merged 15220 has no duplicate declarations; steward to merge on green.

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

<!-- file:section-weak-carrier-em-exponent.md (modified 2026-12-19 01:03Z) -->
#### Section: Settle weak carrier and EM exponent

Thread: cmsg_011bkBLBMGfXd4kzKFRJBWKu5LHMPAoprcqGpKVvXdMnZW. Updated 2026-12-19 01:04Z (final).

#### Status
- Done: PR 14160 MERGED 2026-12-14 16:49Z. No compute running; no further timed refreshes.
- The strangler ratchet check is clean on all 13 ratchets, the KG check passes, and the GitHub check suites are green on the final head.

#### PRs
- litlfred/qou#14160 (issue #14159), branch `claude/project-thread-corfiw`.
  - Final head: c48a0475a6993d21ad001f0018f0a323c92cffec (main merged in again at 23:06Z; GitHub reports mergeable and clean).
  - Handed to the merge steward (thread cmsg_011bkBLBMGfXd4kzKFRJBWKuQkkT6nSKarbH8ZGCjoc5Q2). Use rebase-merge, or a merge commit if GitHub refuses; never squash.

#### What PR 14160 contains
- **Lean**, sorry-free, under `QOU/StandardModel/`:
  - `EWCarrierLadder`: the W/Z/H trace ladder.
  - `HiggsFrobeniusNakayama`, rewritten without matrices, and `HiggsBraidedBundles`.
  - `SecondDoubletOddDirection`: A = h·1 is twist-fixed and mirror-odd.
  - `EWNeutralMixing`: B = unit, photon = the idempotent that fixes the vacuum.
- **Paper:**
  - Four propositions: `prop:higgs-singlet-adjoint-channels`, `prop:higgs-frobenius-nakayama`, `prop:higgs-chiral-difference`, `prop:ew-trace-ladder-order`.
  - One reading: `rem:higgs-field-boson-frobenius-reading`.
- **Audit** `docs/audits/2026-12-13-higgs-braided-properties.md`:
  - m_Z/m_W = (P3/P2)([2]/2)² is +170 ppm, 1.02σ against PDG 2024.
  - Reading the ([2]/2)² factor as a Δρ self-energy fails: wrong sign, blind to custodial breaking, and 17% off in size.
  - A doublet splitting would close the gap only with Δm ≈ 70 GeV, which would be a fit, so it is kept as a target, not used.
  - The tree angle 1/(1+q²) = 0.448 fails, so hypercharge needs its own normalisation.
  - It also records the correction to the Furey–Hughes reading (next item).
- **Library:** Furey–Hughes 2022 (PLB 831 137186, CC BY) is ingested in full. It gives ONE doublet as a quaternion with custodial su(2)_R, not two doublets.

#### Rulings
- **Second doublet:** owner, 22:07Z: "keep all options open. no ruling..". This supersedes the two card taps. `owner-rulings.md` records it as no ruling.
- **d → δ rename:** owner-approved. The aether thread (cmsg_011bkBLBMGfXd4kzKFRJBWKuQUVFJaSqLhza7P5LEXCwRX, PR 14117) is to include my files once 14160 merges.

#### Beans
- `qou-odi6` (EW triplet; weak carrier T(2,4) vs T(3,5)): open; a note is appended.
- `qou-ov94` (EM exponent): completed. Milestone `qou-htfv`, epic `qou-4iop`.

#### Open questions
- Where the measured weak-mixing angle comes from: the hypercharge normalisation is not derived.
- Whether a derived source of doublet splitting exists: the target is Δm ≈ 70 GeV.
- Which component carries the vev is a mirror choice.

#### Next step
- After the merge, reset the branch from main if more work comes.
- Δρ: look for a derived custodial-breaking source (Furey–Hughes: f ≠ b, the Yukawa splitting).

#### Stale section files (not updated in 48 h; kept on disk, not inlined)

| file | last modified (UTC) |
|---|---|
| `section-adelic-functional-equation.md` | 2026-12-06 20:27Z |
| `section-beta-decay-log-coordinates.md` | 2026-12-06 18:50Z |
| `section-binding-asymmetry.md` | 2026-12-06 18:50Z |
| `section-binding-term-origins.md` | 2026-12-06 22:50Z |
| `section-bring-surface-gaps.md` | 2026-12-14 11:26Z |
| `section-bring-theta-abelian-n6.md` | 2026-12-14 12:09Z |
| `section-bring-theta-reducible-n5.md` | 2026-12-14 10:01Z |
| `section-chiral-bits-torsor.md` | 2026-12-14 01:02Z |
| `section-doppler-folding.md` | 2026-12-06 19:32Z |
| `section-doublet-rank.md` | 2026-12-06 19:18Z |
| `section-e0-energy-scale.md` | 2026-12-12 13:18Z |
| `section-e4-bring-theta.md` | 2026-12-14 09:58Z |
| `section-fgl-hyperbolic-thread.md` | 2026-12-06 19:18Z |
| `section-gamma-strangler.md` | 2026-12-06 18:42Z |
| `section-gibbs-gap-survey.md` | 2026-12-06 19:18Z |
| `section-gibbs-vertex-state.md` | 2026-12-06 18:36Z |
| `section-hasse-padic-strangler.md` | 2026-12-12 01:05Z |
| `section-ingest-17.md` | 2026-12-06 19:20Z |
| `section-lean-verify-helper.md` | 2026-12-14 12:08Z |
| `section-lean-verify-queue.md` | 2026-12-06 18:36Z |
| `section-mathlib-torsor-h1.md` | 2026-12-13 22:53Z |
| `section-memory-migration.md` | 2026-12-06 20:06Z |
| `section-merge-steward.md` | 2026-12-13 22:55Z |
| `section-muger-centre.md` | 2026-12-13 23:51Z |
| `section-n-table.md` | 2026-12-13 22:53Z |
| `section-n18-n20-extensivity.md` | 2026-12-13 22:55Z |
| `section-n26-one-strand.md` | 2026-12-14 10:39Z |
| `section-n43-gamma0-grading.md` | 2026-12-14 01:38Z |
| `section-n46-coamenability.md` | 2026-12-13 23:12Z |
| `section-neutron-mass-thread.md` | 2026-12-06 18:56Z |
| `section-peter-weyl-haar.md` | 2026-12-13 14:07Z |
| `section-shifted-mass.md` | 2026-12-06 18:43Z |
| `section-spacing-radius-law.md` | 2026-12-06 22:41Z |
| `section-strong-cp-colour.md` | 2026-12-13 23:51Z |
| `section-thin-bean-pages.md` | 2026-12-13 22:56Z |
| `section-u1-bring-su2.md` | 2026-12-06 22:38Z |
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
- 2026-12-19T01:17:29Z keeper: heartbeat (0 live peer(s) under qou-swrm).
- 2026-12-19T01:33:37Z keeper: heartbeat (0 live peer(s) under qou-swrm).
- 2026-12-19T01:49:41Z keeper: heartbeat (0 live peer(s) under qou-swrm).
- 2026-12-19T02:05:45Z keeper: heartbeat (0 live peer(s) under qou-swrm).
- 2026-12-19T02:21:42Z keeper: heartbeat (0 live peer(s) under qou-swrm).
- 2026-12-19T02:37:32Z keeper: heartbeat (0 live peer(s) under qou-swrm).
- 2026-12-19T02:53:34Z keeper: heartbeat (0 live peer(s) under qou-swrm).
- 2026-12-19T03:09:27Z keeper: heartbeat (0 live peer(s) under qou-swrm).
- 2026-12-19T03:25:34Z keeper: heartbeat (0 live peer(s) under qou-swrm).
- 2026-12-19T03:41:37Z keeper: heartbeat (0 live peer(s) under qou-swrm).
- 2026-12-19T03:49:40Z keeper: heartbeat (0 live peer(s) under qou-swrm).
- 2026-12-19T03:51:46Z keeper: heartbeat (0 live peer(s) under qou-swrm).
- 2026-12-19T03:57:41Z keeper: heartbeat (0 live peer(s) under qou-swrm).
