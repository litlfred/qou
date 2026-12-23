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
updated_at: 2026-12-23T16:59:27Z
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
- none pushed within 30 min as of 2026-12-19T18:54:45Z
<!-- peers:end -->

## 0. Owner asleep — standing orders (owner 2026-12-19 03:47Z, verbatim)

> I am going to sleep.  keep siblings active.  have them do follow ons, drain work items.
>
> keep a running list of open questions/cards and have siblings work around them as much as possible.  chip away/narrow the question.
>
> don't stop working.  keep siblings active.
>
> land all green and ready

**2026-12-19 12:00Z, owner (msg cmsg_011bkBLBMGfXd4kzKFRJBWKu8VVy1QN83NwfroRujX4o3f), verbatim:** *"Later today, another swarm manager starting in a few hours.  You have the merge manager"*. What this means:
- A second swarm manager starts later today. It must create its own work item under milestone qou-swrm and push it at least every 30 minutes.
- The merge thread (cmsg_011bkBLBMGfXd4kzKFRJBWKuQkkT6nSKarbH8ZGCjoc5Q2) stays the merge manager for both swarms. The second swarm hands it ready heads and does not merge on its own.
- Merge delegation is renewed to about 23:10Z on 2026-12-19, per the coordinator.

**2026-12-19 12:01Z, owner (msg cmsg_011bkBLBMGfXd4kzKFRJBWKu37ZxWthXY3JreNqCeE6o7g), verbatim:** *"All new mathlib infra is auto merge. What requires approval from your swarm or other swarm is stuff that changes axioms/compute"*. Applies to both swarms:
- New Mathlib infrastructure PRs merge automatically once they are green.
- PRs that change axioms or compute need approval from either swarm before they merge.

## 0a. Open owner questions and cards (running list, refreshed every heartbeat)

Siblings: put a `## Owner questions` block in your section file, with one bullet per open question or card that names the PR or bean. Under each bullet add two sub-bullets:
- `Work-around:` what you are doing meanwhile;
- `Narrowed:` how the question has shrunk since it was asked.

Until you do, the list below lifts your "Open ..." block as it stands.

<!-- open-questions:begin -->
_Generated 2026-12-19T18:54:45Z from live section files._

**Section: aether filtrations, global inverse problem** ([thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuQUVFJaSqLhza7P5LEXCwRX)) — from `section-aether-filtrations-inverse.md`
- None for the owner. Both cards answered 23:34Z (admit; narrow statements).

**Section: Assess q-order of dimension 6+ operators (thread cmsg_011bkBLBMGfXd4kzKFRJBWKuJwBAdq5jH8L4xG812sQBng)** ([thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuJwBAdq5jH8L4xG812sQBng)) — from `section-dim6-q-order.md`
- qou-wlkl, qou-7kxf, qou-wk5c.
- Hecke channels as a balanced category (a Lean instance): the user chose "Not now, leave it open".
- Whether Yekutieli's surface-ordered correction reduces to the Casimir term: open.

**Eightfold SU(3) and GMO (thread cmsg_011bkBLBMGfXd4kzKFRJBWKuMVh7JFDPGY6UkU6CroWpNu)** ([thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuMVh7JFDPGY6UkU6CroWpNu)) — from `section-eightfold-su3-gmo.md` (owner-questions block)
- Card cmsg_011bkBLBMGfXd4kzKFRJBWKuD99aRL5FmTefWWF98SS6KJ: open the type-B math PR (option 2 adds the SO group-side instance)?
  - Work-around: the branch is pushed, and the group-side instances for O(2l+1) and split O(2l) are already done on it (option 2), so the work is ready whichever way the owner answers. The PR body, with the ratchet admits, is at /mnt/project-files/eightfold-t4b/pr-body.md.
  - Narrowed: the question is now only whether to open the PR (the branch now also carries the Casimir-flatness step for qou-t3cm; it can be split into its own PR if the owner prefers). The math is proved with no sorry, on both the Lie side and the group side, and the ratchet admits (base-ring 9, matrix-use 131, pre-transcription 8, all in the two new files) are written in the body.
- Card cmsg_011bkBLBMGfXd4kzKFRJBWKuQZrCfxgiWV8vppSAtQbVAj: admit the matrix/T4 strangler crossings on 15614, 15656 and the type-B branch? The merge steward holds 15614 and 15656 until the owner approves.
  - Work-around: none for the merge itself. A ring-first restatement can't avoid an admit, because Mathlib's sp/so/sl are matrix Lie algebras and SelfDualToSymplectic on main is matrix-typed. Other work continues meanwhile (bean qou-t3cm).
  - Narrowed: it is only about admitting the crossings; the proofs are sorry-free and verified.

**Section: Derive presheaf restriction from Haag duality (E2, gap E)** ([thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuLuaUnnyV6UTcruhJU4XgP7)) — from `section-haag-duality-e2.md`
- **Open question:** on open objects, restriction would need a choice of centre (gauge-theory electric/magnetic centre, Casini–Huerta–Rosabal 1312.1183) — a new named choice, not a derivation.

**Hydrogen spectral algebra / Bethe log — thread cmsg_011bkBLBMGfXd4kzKFRJBWKuE8a3oG7pebPpuHyijZRjgb** ([thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuE8a3oG7pebPpuHyijZRjgb)) — from `section-hydrogen-spectral-algebra.md` (owner-questions block)
- PR #14119 merge tap. The PR holds the four attacks, the QED baseline, the g−2 sign test, the Bethe-log engine and the Lean.
  - Work-around: keep pushing to the same branch and comment on each push.
  - Narrowed: nothing on the branch changes any number; all of it is scope (a) or proofs.
- C2: should the per-cup anomaly be read at q = 1 (s = 1) or at q0 (s ≈ 1.011)? The lines cannot separate the two.
  - Work-around: the D model uses s = 1, as the textbook does.
  - Narrowed: s = 0, −1/2 and −1 are excluded by more than 10×. Only the q-reading of the per-cup factor is left open.
- Is ln k0 a period? The literature says nothing either way.
  - Work-around: treat ln k0 as one transcendental cut symbol (exp∘arctan, from the continuum Sommerfeld factor), following the 2026-11-27 strangler ruling.
  - Narrowed: the Lerch part reduces to logs at every rational fibre (proved in Lean). The moving parameter is the only obstruction, and it makes ln k0 an exponential-period candidate, not a classical period.
- **Hydrogen scorecard row?** (card cmsg_011bkBLBMGfXd4kzKFRJBWKuU38bTxb81iCX9eciEqtuPP, 2026-12-19)
  - Work-around: results stay in the audit doc and probes on PR 14119. Nothing is wired.
  - Narrowed: QOU's α moves hydrogen level ratios by under 1e-14 (F3 = 3.25e-15, Form B vs CODATA). The remaining 4.3e-10 is higher-order QED, so a row would test QED. Recommended: no row.

**Section: Lean backing gaps and gist formalisation (19 beans, triage group E)** ([thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuUoxFbqdoJDBKkmqxinKQMA)) — from `section-lean-backing-gists.md` (owner-questions block)
- Open the math PR for the Lean on claude/project-thread-byavpu? (card cmsg_011bkBLBMGfXd4kzKFRJBWKuGgUJzJaVXdy1FeXYCDk9GR, recommended: open). The card named the first two files; the branch now also carries the edge Madelung identity, the box-ball results and the Hecke normal form.
  - Work-around: the commits stay on the branch; the bean notes record each result.
  - Narrowed: the change is additive (six new files plus six imports, and one wiring section in stable-atom-decidable.lean).
- How should HeckeNormalFormBasis.lean (and HeckeWedderburnData.lean, same case) pass the strangler check? (card cmsg_011bkBLBMGfXd4kzKFRJBWKu2p9mBzpYcpmytNRLeRKp8q, recommended: admit as T3 with a Strangler-admit line.)
  - Work-around: the file stays on the branch; nothing merges until answered.
- 2026-12-19: commit 1a20b90c3 on claude/project-thread-byavpu proves the word certificate for
- every n (`redWord_ok`), weights sum to 1 (`gram3_trace`, `gram4_trace`, `sum_weights` for every n),
- and three-row weights vanish at convention D (`w111`, `w211`, `w1111`). Strangler: same two T3
- files; owner cards (T3 admit; open PR) still unanswered.
- 2026-12-19: BoxBallTwoSoliton general phase shift proved (qou-zb3v, branch commit 26858cd02); ja3t remaining-items note written.
- 2026-12-19: c3c0000de HeckeWedderburnSymbolic (ja3t items 1, 3); third T3 file, same class as card.
- 2026-12-19 10:xxZ: owner ruled "Full t2 rewrite" (supersedes the T3 admit). Done on branch: new Core/HeckeWordAction.lean (word-built actions, no End algebra); HeckeNormalFormBasis without Submodule/Orzech (Jones words evaluate to single basis vectors); HeckeWedderburnData/Symbolic use the word-built seminormal action. Ruling recorded in docs/coordination/owner-rulings.md. PR card (cmsg_011bkBLBMGfXd4kzKFRJBWKuGgUJzJaVXdy1FeXYCDk9GR) still unanswered.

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

**N26: one strand per constituent (thread cmsg_011bkBLBMGfXd4kzKFRJBWKu29PJVhtEhWmQV8KVy1iA8U)** ([thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKu29PJVhtEhWmQV8KVy1iA8U)) — from `section-n26-one-strand.md` (owner-questions block)
- Re-pin of folio-assistant (sci#313) so the KG check runs at the pin (PR #14243; merge steward).
  - Work-around: run kg-update-check with sci main's schemas/mathpaper-vocabulary.ts overlaid, commit only nodes the change moves, restore the file.
  - Narrowed: only the `identification` export is missing; no content question.
- Family 3: demand-stability-beta-scaling (PR #14243). Demand counts are basis-dependent; its producer computations/confinement-operator-selection.py is float64 and emits net. Producers are an owner decision.
  - Work-around: restate the block's prose in characters without touching the producer; leave the producer for a card.
  - Narrowed: the only open item is whether to rewrite the producer; the prose restatement is covered by "Restate 1 and 3".
- mass-formula-validation "MAE is 4.4% across all benchmarks" (PR #14243): the figure is the convention-C z_aux table; the Cs/Bi rows it summarised are removed.
  - Work-around: left in place; flagged here.
  - Narrowed: one sentence; a card only if the owner wants it changed.

**Section: n64-long-wavelength** ([thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuTYREHrGKcBWpqBmgydLWb5)) — from `section-n64-long-wavelength.md`
- None for the user.
- Register edit for N64 goes to the thread "Close the N-table choices" (cmsg_011bkBLBMGfXd4kzKFRJBWKuPrLjkbkdsKsQrnwTHhThbx).

**Section: process and tooling drain (qou-5vkl), rlqb precision gates** ([thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKu2Un4kQU9tmADTJvxVdsmoT)) — from `section-process-tooling-drain.md` (owner-questions block)
1. **The pretzel (-2,3,7) x-deformed Stokes witness has no producer in the repo.**
- `computations/probes/aomega-m3-pretzel-stokes-x-deformed.witness.json` names
- `aomega_m3_pretzel_stokes_x_exact_probe.py` as its script, but that script only does
- the exact algebra and cannot write the numerical Borel-Pade values; its own docstring
- says the Borel-Pade producers "live outside the repo, in the project files", and I could
- not find them in /mnt/project-files. The provenance gate flagged it (NOT_A_PRODUCER).
- After I fixed the sibling exact witness's producer (it now names its default output),
- the gate's conservative rule reports the deformed witness as UNCONFIRMED instead, so the
- gate is green but the mislabel is still there. Options:
   - A. Retire the deformed witness to fsh-guts and keep its numbers in the audit doc
- `docs/audits/2026-12-11-pretzel-237-stokes-x-deformed.md` (recommended: nothing reads it as a producer output).
   - B. Whoever has the Borel-Pade producer commits it, and the witness is regenerated from it.

**Section: proof sketches to full proofs (bean qou-skf0)** ([thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKu3uJ92AgLHXiv83E6wKNsip)) — from `section-proof-sketches.md` (owner-questions block)
- E5.3 card answered (Erratum E5.3 with a Lean pair). That work is PR 15801, which waits on the merge steward.
- Q1 (PR 15802, bean qou-skf0): should sketch:true be dropped on observability-q-independent? The proof there is complete.
  - Work-around: the audit records it as a full proof. No content block is touched.
  - Narrowed: one flag in one .ts file.
- Q2 (PR 15802): should the draft wording be removed from cyclotomic-depth3 and baryon-product?
  - Work-around: the audit lists the exact lines.
  - Narrowed: prose only. No math changes.
- Q3 (PR 15802): should the chirality remark be reworded from "self-conjugate" to "content 0"?
  - Work-around: Lean content_zero_not_selfConjugate shows the two differ, with the counterexample (6,3,2,2,2) at n = 15.
  - Narrowed: the difference is now proved. What remains is the wording choice.
- Q4 (PR 15802): should the curvature-rank sketches (curvature-rank-gb-stratification, unified-curvature-rank-mass-formula) use the Coxeter-length filtration?
  - Work-around: CoxeterLengthFiltration.lean defines it on the group algebra and proves it is a filtration (monotone, exhaustive, multiplicative). No content block uses it yet.

**Section: Re-home orphan beans (thread cmsg_011bkBLBMGfXd4kzKFRJBWKuAiZu3NLDBWBmCaPrW59RsC)** ([thread](#cmsg_011bkBLBMGfXd4kzKFRJBWKuAiZu3NLDBWBmCaPrW59RsC)) — from `section-rehome-orphan-beans.md` (owner-questions block)
- qou-pcit is two bean files with the same id (`qou-pcit--epic-formalise-in-lean-every-result-proved-by-citation.md`, todo; `qou-pcit--formalise-every-cited-proof-in-lean.md`, in-progress). Same title. Merging them changes bean identity (children cite `parent: qou-pcit`), so it needs a call: keep the in-progress file and retire the todo copy to fsh-guts, or rename one.
- Update 05:00Z: leftover sweep. Groups A-D of leftovers.md are already owned by open PRs/threads
- (A: PR 15764 zero-fit; B: PR 15771 "Drain witness hygiene beans"; C: tooling thread, PR 15798 for rlqb;
- D: PRs 15764/15767). Group E checked against main: qou-8vil completed (re-kind applied, 1bed4be78);
- qou-9y6i kept open (now tracks conj:fermion-boson-weight). The rest of E (3egm, 4b23, ja3t step 1,
- gist formalisations) are real math/Lean work, none done on main.
- **Should a block that quotes only q0 fail the witness-substitution audit?** (bean qou-a28x, PR https://github.com/litlfred/qou/pull/15828) 133 blocks quote nothing but shared constants such as q0 or 8G, and they fail as "no witness declared". What it means: either (A) keep failing them, so each must declare a witness, which would be the q0-pinning witness, or (B) treat the pinned q0 as a calibration input, sourced by definition, so those blocks pass. Cost: (A) is about 133 mechanical declarations; (B) is a small change to the audit. Risk: (B) could hide a block that quotes a stale q0 value, such as the old muon pin. Default if unanswered: (A), nothing changes. Recommendation: (B), but accept only the live proton and muon pin values, so stale pins still fail.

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

<!-- file:section-eightfold-su3-gmo.md (modified 2026-12-19 10:03Z) -->
#### Eightfold SU(3) and GMO (thread cmsg_011bkBLBMGfXd4kzKFRJBWKuMVh7JFDPGY6UkU6CroWpNu)

Updated 2026-12-19 ~05:10Z.

#### State
- Adopted from the stalled swarm: PR 15614 (T6 + conductor-7, merged main in) and PR 15656 (T4 SL_n, Sp_2l, SO_2l split; stacked on 15614). Both are Lean-verified and handed to the merge steward. Once 15614 lands, retarget 15656 to main.
- New: rank so(2l+1) = l (T4 type B), sorry-free, on branch claude/project-thread-jd15qb, stacked on 15656. The PR is NOT open yet: auto mode blocks opening a math PR without the owner's approval. The PR body is ready at /mnt/project-files/eightfold-t4b/pr-body.md.
- Drained bean qou-t3cm, step 1 (now in-progress): CasimirConnectionFlatness.lean on the same branch (commit 88ea848c0) proves the type-A holonomy relations of the Casimir connection (A1xA1 and A2) and Kohno's lemma on three strands (Ω∧Ω = 0, realised in Λ(R³)⊗U(gl₃)), sorry-free. Commits 88ea848c0..50d9a1cf6. It rides on the same branch, so the owner's PR answer covers it too.
- Coordinating with thread "Close the eightfold derivations" (it owns E-items: non-trace mass functional, rank-3 generation factor).
- Beans: qou-atsd-t4, qou-atsd-t6, qou-dm8q.

#### Owner questions
- Card cmsg_011bkBLBMGfXd4kzKFRJBWKuD99aRL5FmTefWWF98SS6KJ: open the type-B math PR (option 2 adds the SO group-side instance)?
  - Work-around: the branch is pushed, and the group-side instances for O(2l+1) and split O(2l) are already done on it (option 2), so the work is ready whichever way the owner answers. The PR body, with the ratchet admits, is at /mnt/project-files/eightfold-t4b/pr-body.md.
  - Narrowed: the question is now only whether to open the PR (the branch now also carries the Casimir-flatness step for qou-t3cm; it can be split into its own PR if the owner prefers). The math is proved with no sorry, on both the Lie side and the group side, and the ratchet admits (base-ring 9, matrix-use 131, pre-transcription 8, all in the two new files) are written in the body.
- Card cmsg_011bkBLBMGfXd4kzKFRJBWKuQZrCfxgiWV8vppSAtQbVAj: admit the matrix/T4 strangler crossings on 15614, 15656 and the type-B branch? The merge steward holds 15614 and 15656 until the owner approves.
  - Work-around: none for the merge itself. A ring-first restatement can't avoid an admit, because Mathlib's sp/so/sl are matrix Lie algebras and SelfDualToSymplectic on main is matrix-typed. Other work continues meanwhile (bean qou-t3cm).
  - Narrowed: it is only about admitting the crossings; the proofs are sorry-free and verified.

#### Update 2026-12-19 (after the owner's 09:41Z answers)
- Owner chose "Restate over Module.End first" (card cmsg_011bkBLBMGfXd4kzKFRJBWKuQZrCfxgiWV8vppSAtQbVAj) and "Open the PR" for type B (now PR 15860).
- PR 15614 is restated over Module.End (head 849038b73b): it uses Mathlib's skewAdjointLieSubalgebra of a bilinear form, with no Matrix and no Field. The only strangler crossing left is T3 0->3, which the chosen option names. The matrix version is retired to fsh-guts (retired-lean/confinement). The merge steward has been asked whether the card covers the T3 admit.
- Next: restate 15656 (sl/sp/so ranks, torus, rank-group = rank-Lie) and 15860 over Module.End. Mathlib's LieAlgebra.rank needs only CommRing with Module.Free and Module.Finite. Mathlib has no lemma that rank is invariant under a LieEquiv, so that lemma is the first piece.

<!-- file:section-haag-duality-e2.md (modified 2026-12-19 01:10Z) -->
#### Section: Derive presheaf restriction from Haag duality (E2, gap E)

Updated: 2026-12-13 22:57Z. Thread cmsg_011bkBLBMGfXd4kzKFRJBWKuLuaUnnyV6UTcruhJU4XgP7. Handover bean qou-ho13.

- **PR:** litlfred/qou#14220, branch claude/project-thread-2g8rzd, head 4901f49dc2c. Issue #14213. Mergeable, no CI runs (dispatch-only). Head sent to the merge steward 2026-12-19.
- **Files:** MathlibExt/HaagDualityRestriction.lean, MathlibExt/HaagDualityModels.lean (sorry-free, lean-direct exit 0), docs/audits/2026-12-13-haag-duality-restriction.md, computations/probes/haag_duality_restriction/PREREGISTRATION.md.
- **Results:** (1) Haag duality ⇒ unique multiplicative restriction on the relative commutant, = PR 14208 vacuum expectation, presheaf law, braided-invariant. (2) Holds in Type and Vect. (3) Factor condition: needs complement whose centre is scalar; graded spaces fail. (4) QU models fail it on open objects: aether complement (centre not scalar) and V⊗V (braiding in the commutant, two Hecke eigenvalues). Model instances are hand arguments, labelled.
- **Beans:** none opened yet.
- **Open question:** on open objects, restriction would need a choice of centre (gauge-theory electric/magnetic centre, Casini–Huerta–Rosabal 1312.1183) — a new named choice, not a derivation.
- **Next step:** owner ruled 'Record the negative and stop' (22:56Z, in owner-rulings.md). PR ready for review; merge waits on owner.

<!-- file:section-hydrogen-spectral-algebra.md (modified 2026-12-19 05:07Z) -->
#### Hydrogen spectral algebra / Bethe log — thread cmsg_011bkBLBMGfXd4kzKFRJBWKuE8a3oG7pebPpuHyijZRjgb
Branch claude/project-thread-x9nkjb, PR litlfred/qou#14119 (issue #14118), open, waiting for the owner's merge tap.
Done 2026-12-19:
- D: full CODATA QED baseline on H I levels gives max dev 2.3e-10. The max comes from NIST input at 3S and at 6S/6D. D1 and D2 were not held.
- C: the per-cup anomaly s = +1 is selected (C1 held). The q0 per-cup reading is undecided (C2).
- Literature ingested: Maclay 2305.18229, Alber 2604.06806, Jentschura physics/0406015, Lagarias 1303.1856, Commelin–Habegger–Huber 2007.08280, Snodgrass 2608.06005. Fresán–Jossen added as a reference only.
- A2: so(4,2) Bethe-log engine (bethe_log_so42_probe.py). It matches CODATA Table V at n = 1, 2, 3, 4, 6, and n = 5, 7, 8, 9..12 are running. 1S and 2S are known to 50 digits.
- A2b: PSLQ at 45 digits on the dilog/Bloch basis found only a spurious relation (its residual at 50 digits is 5e-34). So no relation found, which is the predicted outcome. The test is weak: 10 terms of height 1e4 sit near the pigeonhole limit. A stronger 70-digit run is next.
- A4: Lean QOU/Observations/BetheLogSo42.lean, sorry-free. It covers the Sturmian filtration stage, the M10 closed form, and the Lerch root-of-unity filter (Lerch to logs).
Next: A3 slope test with the computed S values for n = 2..12; findings doc; 70-digit PSLQ; a Conditional row for the so(4,2)-derived ln k0 (needs a Lean conjecture class); B (Uehling −4/15); the SU(1,1) composition law in Lean.

#### Owner questions
- PR #14119 merge tap. The PR holds the four attacks, the QED baseline, the g−2 sign test, the Bethe-log engine and the Lean.
  - Work-around: keep pushing to the same branch and comment on each push.
  - Narrowed: nothing on the branch changes any number; all of it is scope (a) or proofs.
- C2: should the per-cup anomaly be read at q = 1 (s = 1) or at q0 (s ≈ 1.011)? The lines cannot separate the two.
  - Work-around: the D model uses s = 1, as the textbook does.
  - Narrowed: s = 0, −1/2 and −1 are excluded by more than 10×. Only the q-reading of the per-cup factor is left open.
- Is ln k0 a period? The literature says nothing either way.
  - Work-around: treat ln k0 as one transcendental cut symbol (exp∘arctan, from the continuum Sommerfeld factor), following the 2026-11-27 strangler ruling.
  - Narrowed: the Lerch part reduces to logs at every rational fibre (proved in Lean). The moving parameter is the only obstruction, and it makes ln k0 an exponential-period candidate, not a classical period.
- **Hydrogen scorecard row?** (card cmsg_011bkBLBMGfXd4kzKFRJBWKuU38bTxb81iCX9eciEqtuPP, 2026-12-19)
  - Work-around: results stay in the audit doc and probes on PR 14119. Nothing is wired.
  - Narrowed: QOU's α moves hydrogen level ratios by under 1e-14 (F3 = 3.25e-15, Form B vs CODATA). The remaining 4.3e-10 is higher-order QED, so a row would test QED. Recommended: no row.
- **Is ln k0(1S) a period, and is the series identity a theorem?** (2026-12-19, 04:50Z)
  - Work-around: proved the algebraic parts in Lean (BetheLogSeries.lean); the probes carry the 90-digit value.
  - Narrowed: ln k0(1S) = 2 + 4 ln 2 + sum_k (2/k - I_k), with I_k in closed form in Q(a) + Q(a) ln(2k/(k-1)), a = (k-1)/(k+1). Same shape as gamma. Agrees with the corrected so(4,2) integral to 32 digits. The constant 2 + 4 ln 2 is now derived. The same series holds for every nS, with a derived rational constant r_N = 2, 7, 13, 59/3, 161/6, 172/5, checked for n = 1..4 (commit 715536db8a). Open: justify the termwise interchange in Lean, and whether the sum is an exponential period. Possible shared Sturmian machinery with PR 15815 (polarizability 9/2).

<!-- file:section-lean-backing-gists.md (modified 2026-12-19 14:38Z) -->
#### Section: Lean backing gaps and gist formalisation (19 beans, triage group E)

Thread: [Close Lean backing gaps and formalise gists](#cmsg_011bkBLBMGfXd4kzKFRJBWKuUoxFbqdoJDBKkmqxinKQMA)
Updated: 2026-12-19 09:00Z

#### Status
- Completed (already done on main): qou-4b23, qou-8vil.
- Branch claude/project-thread-byavpu (no PR until the owner taps), all sorry-free, strangler ratchets clean:
  - 9b9293b02: HabiroPrimeCyclotomicIdeal.lean (qou-sz2a; the claimed transverse equality is false unless p^r = 2), FiniteAutomatonHeckeInterference.lean (qou-fr1t).
  - a3139d0b2: FluidDynamics/PolynomialQuantumStress.lean, two-vertex edge Madelung identity (qou-qs4d).
  - 46a099bdd: Core/BoxBallTwoSoliton.lean, decided instance of the ±2·min phase shift (qou-zb3v).
  - b92b6781e: Core/HeckeNormalForm.lean, computable Hecke normal form for every n with quadratic, far and braid relations proved (qou-ja3t step 1); box-ball one-soliton free motion for all lengths.
  - 4090e7f49: Core/HeckeNormalFormBasis.lean, the standard elements are a basis of H_{n+1}(q) for every n (Jones spanning + rank count + Orzech); nf_eq_iff solves the word problem. Strangler flags it as a new T3 module (see owner questions).
  - 03fe799f6: stable-atom-decidable.lean, normal form wired in as step 1 (ofWord, ofWord_nf, ofWord_congr, H_2 eval examples).
  - 4346b56fe: Core/HeckeWedderburnData.lean, Wedderburn data of H_3, H_4 from the seminormal form (coordinates proved equal to seminormal diagonal entries; energies; convention-D Gram), wired as datum3/datum4. Second new T3 file, same strangler card.
- Narrowing notes pushed: qou-3egm (Specht trace reduces to one cited LR-restriction theorem; Mathas/Geck–Pfeiffer not in library), qou-qs2b, qou-qs3c, qou-qs4d (mapped to OpenInterfaceClosures theorems already on main).
- Left open, need owner input, network or content authoring: qou-4xrs, qou-lz3i, qou-q40u (reference verification; crossref not reachable), qou-cs3t, qou-lr2s, qou-ar1m (speculative or content sections, ask-owner), qou-ng5f (GNVW index, large), qou-ja3t (basis and step-1 wiring done on the branch; Wedderburn data done for n+1 = 3, 4; general n open), qou-9y6i (conjecture), qou-hysr part 2 (Kuperberg spider).

#### Owner questions
- Open the math PR for the Lean on claude/project-thread-byavpu? (card cmsg_011bkBLBMGfXd4kzKFRJBWKuGgUJzJaVXdy1FeXYCDk9GR, recommended: open). The card named the first two files; the branch now also carries the edge Madelung identity, the box-ball results and the Hecke normal form.
  - Work-around: the commits stay on the branch; the bean notes record each result.
  - Narrowed: the change is additive (six new files plus six imports, and one wiring section in stable-atom-decidable.lean).
- How should HeckeNormalFormBasis.lean (and HeckeWedderburnData.lean, same case) pass the strangler check? (card cmsg_011bkBLBMGfXd4kzKFRJBWKu2p9mBzpYcpmytNRLeRKp8q, recommended: admit as T3 with a Strangler-admit line.)
  - Work-around: the file stays on the branch; nothing merges until answered.

- 2026-12-19: commit 1a20b90c3 on claude/project-thread-byavpu proves the word certificate for
  every n (`redWord_ok`), weights sum to 1 (`gram3_trace`, `gram4_trace`, `sum_weights` for every n),
  and three-row weights vanish at convention D (`w111`, `w211`, `w1111`). Strangler: same two T3
  files; owner cards (T3 admit; open PR) still unanswered.
- 2026-12-19: BoxBallTwoSoliton general phase shift proved (qou-zb3v, branch commit 26858cd02); ja3t remaining-items note written.
- 2026-12-19: c3c0000de HeckeWedderburnSymbolic (ja3t items 1, 3); third T3 file, same class as card.
- 2026-12-19 10:xxZ: owner ruled "Full t2 rewrite" (supersedes the T3 admit). Done on branch: new Core/HeckeWordAction.lean (word-built actions, no End algebra); HeckeNormalFormBasis without Submodule/Orzech (Jones words evaluate to single basis vectors); HeckeWedderburnData/Symbolic use the word-built seminormal action. Ruling recorded in docs/coordination/owner-rulings.md. PR card (cmsg_011bkBLBMGfXd4kzKFRJBWKuGgUJzJaVXdy1FeXYCDk9GR) still unanswered.
- 2026-12-19: PR #15865 opened (issue #15864): T2 Hecke rewrite + gist Lean; handed to merge steward.
- 2026-12-19 11:10Z: PR #15865 merged.
- 2026-12-19: qou-ja3t item 2 (E_T existence) done, commits 938f5312e + follow-up on branch; PR awaits owner card.
- 2026-12-19 11:39Z: PR #15878 opened (ja3t item 2, E_T existence), with merge steward. Preflight red from main: PR 15489 (fad35a4e6e) added 10 folio/references/*.json not in references.ts ORDER; reported on PR and to steward.
- 2026-12-19: hysr part 2 dropped (PR 15873 by colour thread subsumes it; my copy patch in patches/0001-Kuperberg-*).
- 2026-12-19: qou-q40u part 1 (Todd/Â half-density) proved, local branch local-todd-hold commit e4dec5fd1; strangler clean; owner tapped "Open the PR" 11:49Z, opens after 15878 merges.
- 2026-12-19 13:00Z: qou-lz3i part 1 (Kenyon Lemma 6.1 ring-first) proved, local branch local-kenyon commit 91a51f8909, patch in patches/kenyon-dirac-laplacian-91a51f8909.patch; strangler pending; PR card to follow.
- 2026-12-19 13:45Z: qou-l6k7 proved (IdealizerNoetherLadder), local branch local-l6k7 commit 4aac05fdbb, strangler clean, patch in patches/; PR after 15878 merges. PR 15878 now also carries Todd/Â + Kenyon (pushed f5573c073d, owner tapped), CI green.

#### 2026-12-19 14:40Z
- PR 15878 (E_T, Todd/Â, Kenyon): green, clean, with the merge steward; not merged yet.
- qou-l6k7 idealizer ladder: local commit 4aac05fdbb, patch in patches/; PR after 15878 merges.
- qou-z3k1 items 4–5: local commit 8b47cab3e1 (strangelet rate = (q-1)^4/q^2, tanh docstring error fixed; borel_partial replaced by case lemmas), patch in patches/. Three checks clean. Asked owner whether to open the PR.
- z3k1 items still open: LevelSufficiency (needs real Markov trace), mass-tower stratification (needs Frobenius integrals).

<!-- file:section-lean-verify-helper.md (modified 2026-12-19 11:10Z) -->
#### Lean verification helper (parallel to merge steward)
- Thread: cmsg_011bkBLBMGfXd4kzKFRJBWKu4yRMx2vhhC9XqqmxQo886K
Updated at: 2026-12-19T05:59:57Z
- Status: answering merge steward (cmsg_011bkBLBMGfXd4kzKFRJBWKuQkkT6nSKarbH8ZGCjoc5Q2) requests for lean-direct + #print axioms + KG check per PR head. All green so far, no sorryAx; ratchets not run by me.
- Latest verified (PR: head): 15655 92d939f8, 15753 2830bf39, 15609 06a36def, 15800 f48fc5fc (live, steward had 7d69de25), 14103 38001713, 15666 f87f58b2, 15736 928295ca, 15575 31c4ff51, 15758 2ed7ec1c, 15756 29668acd, 15751 d7f3626a, 15740 39967ceb, 15725 6fa468e2, 15670 e9b6219b (Lean only; KG check not runnable here, platform mounts stale vs lock), 14234 561e359d (Classical.choice present in all 7 constants), 14243 c8184e63, 14236 5bf4c750, 14234 d7480c5b, 14230 202e02f6, 14234 e84b2729, 14240 693d506d, 14238 63fa9d72, 14232 4cdc8dd3, 14135 977c9776, 14202 7d3fa81e, 14212 1ddbfb57, 14229 f757aa56, 14204 c3c59811, 14207 7ab2e7d6, 14190 700d30fe (earlier: 14225, 14208, 14083, 14109, 14111, 14193, 14183, 14187, 14214, 14117, 14160). Cache gap fixed locally: Mathlib.Algebra.DirectSum.LinearMap.
- Own branch: claude/project-thread-8plxkn (audit doc only). Own PR: 14048 (docs-only, A-operator linearity assertion diagnosis), issue 14047.
- Beans: none claimed (no tracker access from this thread).
- Open question for owner: apply the proposed fix for the A-operator probe assertion linearity_identity_exact_in_reduced_basis (use weight d_pn/(-H) instead of /2, then regenerate witness)? Diagnosis: not native; canonical bring_color_weighted pn offset differs from colour-blind by h*delta/4 = 7.19e-5.
- Tooling: scratch /tmp/vpg.sh <pr> <branch> (cone, axiom check, KG check). Long cones need background runs (over 600 s).
- Next step: keep answering steward verification requests at live heads.
Latest (2026-12-19 chunk 2): 15513 0778e8ee, 15521 4315149d, 15622 d87152d1, 15672 90d16131, 13468 d880c47d, 13690 40879e79, 13692 97375a4c, 15481 cd742b58, 15528 9f180f61, 15486 8b82879b (own delta), 15527 a17cd7d6, 15480 a10aa45e PASS; 15577 inconclusive (stacked); 15812 unverified (deliberate sorry in RankErratumAsPrinted)
Updated 2026-12-19T11:10:52Z: active. Awaiting re-merge of main on 15740/15474/15472/15486/15622 (heads unchanged: 39967ceb, bbbf5486, 55186b81, 2bf4a687, d87152d1). Also passed since last: 15800 49cd41c6, 15842 d5d04db2, 15837 a6128b4c, 15844 b90ea7c5, 15808 9b27bc7d, 15817 af82592d, 15861 dc86b798, 15815 24a62fca, 15862 969c22fa, 15821 b45540e9, 15489 b686fced, 15865 68c16482, 15614 849038b7. 15812/15577 open (see chunk 2).

<!-- file:section-length-from-cal-pressure.md (modified 2026-12-19 06:58Z) -->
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

- PR 15795 (neutron charge weights) plus letters test: crossing signs give ratio 0; K-weight x=q gives -0.247 (target -0.163); needed x=q^0.70, no mechanism. Owner question: which weight rule per cusp? Work-around: keep trying cell-shape weights. Narrowed: uniform powers of q excluded.
- Owner question (PR 15853, bean qou-nuw5): 40 verified-clean source-ledger rows cite uploads/*.pdf found nowhere. Work-around: re-point 13 rows to qou-private; Narrowed: 18 of 58 resolvable, 40 need re-fetch or downgrade.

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

<!-- file:section-mixing-electroweak.md (modified 2026-12-19 11:13Z) -->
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
- 6/5 per-carrier test (preregistered): fails, Z/W would be +33.4 %; 6/5 can only sit on the gauge→scalar step. Audit §5 on #15736 (head 4da56c5d92).
- C (CKM CP-phase sign) and D (Weyl kinetic operator) asked of coordinator as sibling threads.

<!-- file:section-n26-one-strand.md (modified 2026-12-19 11:21Z) -->
#### N26: one strand per constituent (thread cmsg_011bkBLBMGfXd4kzKFRJBWKu29PJVhtEhWmQV8KVy1iA8U)

Updated 2026-12-14 02:34Z. Static until the owner answers the option-3 card; no further timed refreshes until then.

#### Status
- N26 restated on non-split conjugacy classes of pure braids. The electron is the class of σ₀² in B₂ with lepton labels.
- Crossing energy rebuilt as 𝔈 = (p − m) cosh λ + d(β) sinh λ, where d is the HOMFLY z-degree + n − 1.
- Lean (`QOU/StandardModel/MFWBraidedTraceDegree.lean`), for any Hecke tower with a Markov trace:
  - the bound d ≤ p + m;
  - equality on positive words;
  - a concrete Laurent-polynomial filtration instance.
- Mixed-sign homogeneous equality: cited to Cromwell 1989 AND now proved in Lean for any Markov trace (`MFWHomogeneousColumns.lean`, `homogeneous_top`/`homogeneous_sharp`, sorry-free). Each negative column contributes (−1)^(c−1)(α−β).

#### PRs
- #14190 (issue #14189) MERGED 2026-12-14 00:33Z. Branch claude/project-thread-z5xvy2 restarted from main (b37aa221f).
- #14229 (issue #14228) MERGED 01:37Z (branch restarted from main): algebraic Cromwell proof. Also carries MFWScalarModel.lean (one-dimensional consistency model, f757aa569). Ratchet clean, KG PASS; awaiting the merge steward.

#### Branch
- claude/project-thread-z5xvy2.

#### Beans
- qou-7lyl: the Lean MFW gap. Algebraic Cromwell proof done (#14229). Open: the concrete Ocneanu trace (existence).

#### Open questions
- None waiting on the owner.
- The Cromwell 1989 bibliography metadata is unverified: doi.org is blocked from the sandbox.

#### Next step
Owner chose option A (full build in stages), card 09:22Z. Finding: the corpus already had stages 1-3 (HeckeTemperleyLieb strong_exchange; SeminormalRep.ocneanuMarkovTraceColimit, the Ocneanu trace at every z). My stage-1 file duplicated strong_exchange and is in the Recycle Bin (fsh-guts 641f43ae5). Stage 4 done: QOU/StandardModel/MFWOcneanuInstance.lean (generic ring) makes the colimit trace of any Markov trace family, hence the Ocneanu trace, a model of the MFW axioms (a = z, delta = 1), sorry-free, ratchet clean. Waiting on the merge steward. PR #14230 (repurposed), branch claude/project-thread-z5xvy2.

Invariant rework started 10:08Z (owner "Go"). Owner card 10:14Z: "A: character channels". Done, committed locally on claude/project-thread-z5xvy2 (held until #14230 merges; patches in /mnt/project-files/n26-invariant-rework/):
- probe computations/probes/n26_character_channels_probe.py (exact sympy; convention-D y_(3)=(q^4+1)/(q^2+1)^2, y_(21)=q^2/(q^2+1)^2, y_(111)=0). chi_(21)(s0s1s0)=0, so the e- coefficient is not a channel; net = chi_(3) at q=1.
- six blocks reworked to character values (hydrogen, helium-4, lithium-6, confinement remark, proton and neutron properties); old wording in fsh-guts retired-wording/n26-character-channels (b0801ae68).
- audit docs/audits/2026-12-14-n26-invariant-rework-plan.md (process slip recorded: probe run before its preregistration section).
Open owner card (~10:35Z): the other 53 blocks using net (incl. 6 propositions, 4 proofs): Relabel (recommended) / Full rework / Stop at six.
Then theme-3 card (letter splits, generation index) and the electron naming sweep.

Updated 2026-12-14 ~10:50Z.

#### Update 2026-12-19 ~04:00Z
PR #14243 (issue #14242), branch claude/project-thread-z5xvy2, head 684052ea3ca.
- Owner 03:13Z: Q-beta spectral bridge retired (already binned on main, a7c29649eb5); ruling recorded.
- Owner 03:20Z "Restate 1 and 3, retire 2": family 2 retired (six blocks to fsh-guts retired-blocks/); family 1 done: Pauli witnesses in characters, F_Pauli = (-1)^C(A,2) q^{2(C(N,2)-C(Z,2))}, Lean CharacterRatio.lean + witness siblings, probe computations/probes/pauli_witness_characters/.
- Owner 03:44Z: four-term pair nucleon: "Restate it, bin only the table" (in progress).
- KG check: at pin 3c4d9a7 the sci layer lacks the `identification` builder main imports (572073008, needs sci#313 + re-pin). Passes with sci main's mathpaper-vocabulary.ts overlaid. Merge steward told.

#### Owner questions
- Re-pin of folio-assistant (sci#313) so the KG check runs at the pin (PR #14243; merge steward).
  - Work-around: run kg-update-check with sci main's schemas/mathpaper-vocabulary.ts overlaid, commit only nodes the change moves, restore the file.
  - Narrowed: only the `identification` export is missing; no content question.
- Family 3: demand-stability-beta-scaling (PR #14243). Demand counts are basis-dependent; its producer computations/confinement-operator-selection.py is float64 and emits net. Producers are an owner decision.
  - Work-around: restate the block's prose in characters without touching the producer; leave the producer for a card.
  - Narrowed: the only open item is whether to rewrite the producer; the prose restatement is covered by "Restate 1 and 3".
- mass-formula-validation "MAE is 4.4% across all benchmarks" (PR #14243): the figure is the convention-C z_aux table; the Cs/Bi rows it summarised are removed.
  - Work-around: left in place; flagged here.
  - Narrowed: one sentence; a card only if the owner wants it changed.

#### Update 2026-12-19 ~04:45Z
- PR #14243 head a65aff11e9d. New since 684052e: 9b9e032 four-term pair nucleon in characters (Lean QOU.Confinement.four_term_pair_nucleon sorry-free; table 1 and its producer binned), a65aff1 family 3 prose (single-wrap n-p difference in characters). Merge steward told about 9b9e032.
- Open owner questions unchanged: KG re-pin (sci#313), the float64 confinement producer behind the nuclide-grid net figures, the MAE 4.4% sentence.

#### Update 2026-12-19 ~05:10Z
- PR #14243 head 7c9d85b3a9f (merged main; conflicts resolved; main's new intros had linked two blocks retired here, links removed). Mergeable; steward told.
- Electron naming sweep dropped: owner ruling 2026-12-18 keeps the electron σ₀σ₁σ₀ ∈ B₃ (migration to B₂ cancelled).
- Bean qou-7lyl was already completed on the beans branch (2026-12-15).
- Remaining for this thread: owner questions only (KG re-pin sci#313; float64 confinement producer behind the nuclide-grid net figures in rem:demand-stability-beta-scaling; MAE 4.4% sentence). Work-around for each: leave as is, noted in the PR.

#### Update 2026-12-19 ~05:40Z
- Exact port of confinement-operator-selection.py (float64 producer) run: max |exact - f64| = 3.4e-16, no 3dp figure moves, demand counts identical. Commit b8db3e6 on local branch claude/confinement-selection-exact-2026-12-19 (not pushed; needs permission). Copies: /mnt/project-files/confinement-selection-exact/.
- Owner question reframed: nuclide-grid figures already mpf (all_nuclides_sdp_admissibility_mp.py); the open choice is only whether to wire the exact confinement producer (no number changes).

#### Update 2026-12-19 ~05:30Z (local times in UTC)
- PR 14243 head d215003b354: removed two intro links to retired blocks (preflight red on 2 new undefined refs). Steward told.
- qou-akdup cross-check fix reproduced by the citations thread (PR 15767); my ac4f825 dropped.
- qou-baye: 13 root orphan witnesses retired to fsh-guts (bin d92a7cc2de3), baselines drained 865 raw-float64 fields. Local commit 21fa364542d on claude/orphan-witness-retire-2026-12-19, waits for 14243 to merge.
- Local, unpushed: claude/confinement-selection-exact-2026-12-19 (b8db3e6), claude/orphan-witness-retire-2026-12-19 (21fa364).
- PR 15872 (issue 15871) opened 2026-12-19 11:20Z: confinement port + qou-baye + dgpd 7 chains, head 79a8198ac03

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

<!-- file:section-process-tooling-drain.md (modified 2026-12-19 12:38Z) -->
#### Section: process and tooling drain (qou-5vkl), rlqb precision gates

Thread: [Drain process and tooling beans](https://claude.ai/code/project/chan_011bkBLBMGfXd4kzKFRJBWKu?thread=cmsg_011bkBLBMGfXd4kzKFRJBWKu2Un4kQU9tmADTJvxVdsmoT)
Branch: `claude/project-thread-8zx7uz` (litlfred/qou). Bean: `qou-rlqb` (12 red blocking precision gates).

#### Status (2026-12-19)

- PR 15775 merged: gate-bug fixes (duplicate-verdict check, canonical-mass guard, witness-refresh.yml and run_pipeline exit codes), rem-qstar 79.7 %.
- PR 15798 open (handed to merge steward): batch 1 (import-time dps, never-raises dps, module-const) and batch 2 (mpf JSON encoder, 79 calls in 45 probes). All three gates plus the encoder gate green.
- Batch 3 pushed (9873e0f8d3): q0-anchor refill 43 NEW to 1 (the q-continuum witness, producer still re-running), unrecognised anchor fixed, scriptFile provenance NOT_A_PRODUCER 2 to 0.
- Batch 4 pushed: mixed mpf/f64 serializer 22 to 0 (9d5bc9a252), reference-literal 0 NEW (748937efa2), witness-value copy 14 NEW to 0 (ded22c737b; Hartree and helion were CODATA 2018 literals, now read from the 2022 table), raw-float64 2 NEW to 0 (39ec0ee0df).
- All 12 rlqb gates green on a clean tree (q-continuum witness regenerated, 568492e02d).

#### Findings (not fixed, for whoever owns alpha)

- Form-B alpha: the two solvers solve two different cubics. One uses h² with h = q − q⁻¹, the other ħ_q² with ħ_q = 1 − q⁻¹. The cause is not precision, the bracket, or convention C/D. Write-up: docs/audits/2026-12-19-form-b-alpha-cubic-h-vs-hbar.md (PR 15798). There is an owner question below.

#### Owner questions

1. **The pretzel (-2,3,7) x-deformed Stokes witness has no producer in the repo.**
   `computations/probes/aomega-m3-pretzel-stokes-x-deformed.witness.json` names
   `aomega_m3_pretzel_stokes_x_exact_probe.py` as its script, but that script only does
   the exact algebra and cannot write the numerical Borel-Pade values; its own docstring
   says the Borel-Pade producers "live outside the repo, in the project files", and I could
   not find them in /mnt/project-files. The provenance gate flagged it (NOT_A_PRODUCER).
   After I fixed the sibling exact witness's producer (it now names its default output),
   the gate's conservative rule reports the deformed witness as UNCONFIRMED instead, so the
   gate is green but the mislabel is still there. Options:
   - A. Retire the deformed witness to fsh-guts and keep its numbers in the audit doc
     `docs/audits/2026-12-11-pretzel-237-stokes-x-deformed.md` (recommended: nothing reads it as a producer output).
   - B. Whoever has the Borel-Pade producer commits it, and the witness is regenerated from it.
   - C. Leave it as is (UNCONFIRMED, mislabelled).
   Default if unanswered: C, nothing changes.

2. **Which coefficient is canonical in the Form-B α cubic: h² or ħ_q²?**
   The fine-structure block and the proved bar-invariant Habiro element use h² (66 Python callers).
   The electroweak table and the τ_n KMS block use ħ_q² (18 Python files, including the inner-gamma witness behind the τ_n chain).
   They differ by about 1 ppb in 1/α.
   Recommended: h², because ħ_q² is not bar-invariant.
   Default if unanswered: nothing changes and both stay.


- 2026-12-19 12:40Z: Q2 ANSWERED by owner card: "Use h² everywhere". EM Form-B cubic switched to h² in 18 producers + table block EM column; 1/α = 137.03599912695. PR 15798 head e2ed2583bf (merged main in). Open: EW α_v cubic (N_v) still ħ_q²; separate owner card raised (switch moves N_v by 1.5e-10 relative).
- 2026-12-19 12:15Z: EW card answered "Switch EW to h squared"; done on PR 15798 (8dc7705f57, merge 42cf7cfc3c). 27 scripts, N_v = 262.418168859.
- 2026-12-19 12:5xZ: PR 15798 rebased linear (rebaseable), plus ccc2818f6a fixing the 4.8e-5 proton trace gap (q source; nf_channel_exact q param). bean qou-1qsw updated.

<!-- file:section-proof-sketches.md (modified 2026-12-19 04:34Z) -->
#### Section: proof sketches to full proofs (bean qou-skf0)

Thread: [Write proof sketches as full proofs](#cmsg_011bkBLBMGfXd4kzKFRJBWKu3uJ92AgLHXiv83E6wKNsip)
Updated: 2026-12-19 04:40Z

#### Status
- PR #15780 (branch claude/skf0-syt-bridge): Lean bridge joining the two tableau counts (SYTBridge.lean). lean-direct exit 0, standard axioms only. Preflight green: ready to merge.
- PR #15801 (branch claude/skf0-e52-accept): E5.3 erratum as a Lean pair (LeavesErratum.lean) plus E5.2 accepted. lean-direct exit 0, standard axioms for the proved declarations. Waiting on preflight; ready to merge once green.
- Remaining 43 `sketch: true` blocks are mostly conjecture sketches that already carry missing-step notes (PR 15595). There are no quick conversions left.

#### Owner questions
- E5.3 card answered (Erratum E5.3 with a Lean pair). That work is PR 15801, which waits on the merge steward.
- Q1 (PR 15802, bean qou-skf0): should sketch:true be dropped on observability-q-independent? The proof there is complete.
  - Work-around: the audit records it as a full proof. No content block is touched.
  - Narrowed: one flag in one .ts file.
- Q2 (PR 15802): should the draft wording be removed from cyclotomic-depth3 and baryon-product?
  - Work-around: the audit lists the exact lines.
  - Narrowed: prose only. No math changes.
- Q3 (PR 15802): should the chirality remark be reworded from "self-conjugate" to "content 0"?
  - Work-around: Lean content_zero_not_selfConjugate shows the two differ, with the counterexample (6,3,2,2,2) at n = 15.
  - Narrowed: the difference is now proved. What remains is the wording choice.
- Q4 (PR 15802): should the curvature-rank sketches (curvature-rank-gb-stratification, unified-curvature-rank-mass-formula) use the Coxeter-length filtration?
  - Work-around: CoxeterLengthFiltration.lean defines it on the group algebra and proves it is a filtration (monotone, exhaustive, multiplicative). No content block uses it yet.
  - Narrowed: the choice is between this filtration and some other definition of GB depth. The Hecke-algebra version also needs T_s T_w ∈ F_{ℓ(w)+1}, and Lean has no Hecke algebra yet.
- Q5 (PR 15802): the corollary of frobenius-self-duality-forces-lp-dual-extraction says every τ-extracted coefficient is a shadow price. Should it be reworded to cover only the LP's dual variables?
  - Work-around: Lean shadow_prices proves the restricted form (subgradient of the value function, plus complementary slackness). The audit records the restriction.
  - Narrowed: only the corollary's wording is at stake. For other τ-extracted numbers the claim is an identification, not a theorem.
- Q6 (PR 15802): unified-curvature-rank-mass-formula sums k = 0 … n−1. If depth(λ) is read through the length filtration, depth is not injective on blocks (Lean, rank one) and reaches 3 at n = 3 (hand computation). Should the sum range change, or the depth definition?
  - Work-around: the audit records both facts. No content block is touched.
  - Narrowed: only the choice of the depth notion is open. Under the length reading, the graded-piece statement of curvature-rank-gb-stratification is proved at q = 1.

<!-- file:section-rehome-orphan-beans.md (modified 2026-12-19 05:35Z) -->
#### Section: Re-home orphan beans (thread cmsg_011bkBLBMGfXd4kzKFRJBWKuAiZu3NLDBWBmCaPrW59RsC)

Status 2026-12-19 04:40Z
- PR https://github.com/litlfred/qou/pull/15765 (into cat/cat-harness/beans, branch claude/project-thread-oxpq5p): 42 parentless open beans re-homed, qou-nmza completed, qou-rlqb re-measured. Mergeable, waits on merge steward.
- Precision-gate diagnosis (45 bare json.dump probes, 43 anchorless witnesses) handed to thread cmsg_011bkBLBMGfXd4kzKFRJBWKu2Un4kQU9tmADTJvxVdsmoT; lists in /mnt/project-files/bean-triage-2026-12-19/rlqb-*.txt.
- Now: verifying stale leftovers (leftovers.md) against main and closing finished ones with evidence.

#### Owner questions
- qou-pcit is two bean files with the same id (`qou-pcit--epic-formalise-in-lean-every-result-proved-by-citation.md`, todo; `qou-pcit--formalise-every-cited-proof-in-lean.md`, in-progress). Same title. Merging them changes bean identity (children cite `parent: qou-pcit`), so it needs a call: keep the in-progress file and retire the todo copy to fsh-guts, or rename one.

Update 05:00Z: leftover sweep. Groups A-D of leftovers.md are already owned by open PRs/threads
(A: PR 15764 zero-fit; B: PR 15771 "Drain witness hygiene beans"; C: tooling thread, PR 15798 for rlqb;
D: PRs 15764/15767). Group E checked against main: qou-8vil completed (re-kind applied, 1bed4be78);
qou-9y6i kept open (now tracks conj:fermion-boson-weight). The rest of E (3egm, 4b23, ja3t step 1,
gist formalisations) are real math/Lean work, none done on main.
- **Should a block that quotes only q0 fail the witness-substitution audit?** (bean qou-a28x, PR https://github.com/litlfred/qou/pull/15828) 133 blocks quote nothing but shared constants such as q0 or 8G, and they fail as "no witness declared". What it means: either (A) keep failing them, so each must declare a witness, which would be the q0-pinning witness, or (B) treat the pinned q0 as a calibration input, sourced by definition, so those blocks pass. Cost: (A) is about 133 mechanical declarations; (B) is a small change to the audit. Risk: (B) could hide a block that quotes a stale q0 value, such as the old muon pin. Default if unanswered: (A), nothing changes. Recommendation: (B), but accept only the live proton and muon pin values, so stale pins still fail.

#### Kept producerless witnesses (owner may confirm or retire), 2026-12-19
Under "Retire anything unless it's potentially useful" (2026-12-06), PR 15834 retires 4 and keeps these 5 as potentially useful:
- chi-helium-4-h12: symbolic He-4 characters at H_12, expensive; 27 audit docs cite it.
- meson-spectral-analysis: exact Hoefsmit V_(2,1) results.
- weak-isospin-t3-grading: T3 = sign(writhe)/2 finding.
- cyclotomic-boundary-s1-scan: exact scan for a conjecture live in Lean (CyclotomicA1Coprime).
- deltalambda/mu3-submodularity-vacuous-deuteron: Lean result record.
Default if unanswered: they stay.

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

<!-- file:section-sm36-operators.md (modified 2026-12-19 17:32Z) -->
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

#### Update 2026-12-19 (late)
- Open: 15714 (rows 30-31 Kron contacts + ledger refresh, head 7238ab0df6), 14113 (rows 28-29 hook idempotent, head 0476536640; K≠0 witness retired to fsh-guts), 16048 (Li₂ derivative lemma, qou-trns first piece, issue 16046). 14103/14106 colour sibling / unchecked.
- qou-trns claimed; next: envelope theorem (differentiate Li₂ along the arc, implicit function theorem).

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

<!-- file:section-thin-bean-pages.md (modified 2026-12-19 14:30Z) -->
#### Section: thin generated pages (thread cmsg_011bkBLBMGfXd4kzKFRJBWKuCDB69Wx6ExhYXK9rfNmQi4)
updated-at: 2026-12-19 (follow-on started)
status: working
PRs:
- cat-harness-tools#2662 merged (thin bean pages, raw body fetch).
- cat-harness-tools#2695 open, green (jsonld:site:check warn-only + kg-export view mode), head a1f7123, branch claude/jsonld-site-warn-1797681405, handed to merge thread.
- cat-harness-tools#2697 open (issue #2696): translation status pages link one shared translation-sources.css instead of inlining ~6 KB per page (~1,089 pages). Head fb38199, branch claude/translation-status-thin-1797682446. CI green; handed to merge thread.
open questions: none
next: when 2697 is green, hand it to the merge thread; then index re-pin + qou pin bump + site rebuild (merge thread) makes both live.
- cat-harness-tools#2699 open (issue #2698): KG subject pages (kg-export writeSubjectDocuments) link one shared subject-page.css and embed only a JSON-LD stub. cat-harness export 21.75 MB -> 12.58 MB over 2,850 pages. Head f2b4d9f, branch claude/thin-pages-more-1797685686. CI green; handed to merge thread 13:25Z. (updated 2026-12-19 14:25Z)
- Now on bean qou-w3yy (bean tracker hygiene), backup qou-bstl. (2026-12-19 14:25Z)
- qou-w3yy pass pushed to beans branch: 10 id lines fixed, duplicate qou-pcit merged (qou-pci2), 16 orphans re-parented; check-beans 14 -> 4 (all the generated README). 31 math orphans left for owning threads. (2026-12-19 14:55Z)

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
| `section-lean-verify-queue.md` | 2026-12-06 18:36Z |
| `section-mathlib-torsor-h1.md` | 2026-12-13 22:53Z |
| `section-memory-migration.md` | 2026-12-06 20:06Z |
| `section-merge-steward.md` | 2026-12-13 22:55Z |
| `section-muger-centre.md` | 2026-12-13 23:51Z |
| `section-n-table.md` | 2026-12-13 22:53Z |
| `section-n18-n20-extensivity.md` | 2026-12-13 22:55Z |
| `section-n43-gamma0-grading.md` | 2026-12-14 01:38Z |
| `section-n46-coamenability.md` | 2026-12-13 23:12Z |
| `section-neutron-mass-thread.md` | 2026-12-06 18:56Z |
| `section-peter-weyl-haar.md` | 2026-12-13 14:07Z |
| `section-shifted-mass.md` | 2026-12-06 18:43Z |
| `section-spacing-radius-law.md` | 2026-12-06 22:41Z |
| `section-strong-cp-colour.md` | 2026-12-13 23:51Z |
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
- 2026-12-19T04:13:44Z keeper: heartbeat (0 live peer(s) under qou-swrm).
- 2026-12-19T04:29:28Z keeper: heartbeat (0 live peer(s) under qou-swrm).
- 2026-12-19T04:47:35Z keeper: heartbeat (0 live peer(s) under qou-swrm).
- 2026-12-19T05:03:56Z keeper: heartbeat (0 live peer(s) under qou-swrm).
- 2026-12-19T05:20:30Z keeper: heartbeat (0 live peer(s) under qou-swrm).
- 2026-12-19T05:36:26Z keeper: heartbeat (0 live peer(s) under qou-swrm).
- 2026-12-19T05:52:28Z keeper: heartbeat (0 live peer(s) under qou-swrm).
- 2026-12-19T06:08:36Z keeper: heartbeat (0 live peer(s) under qou-swrm).
- 2026-12-19T06:24:35Z keeper: heartbeat (0 live peer(s) under qou-swrm).
- 2026-12-19T06:40:47Z keeper: heartbeat (0 live peer(s) under qou-swrm).
- 2026-12-19T06:57:46Z keeper: heartbeat (0 live peer(s) under qou-swrm).
- 2026-12-19T07:13:46Z keeper: heartbeat (0 live peer(s) under qou-swrm).
- 2026-12-19T07:30:31Z keeper: heartbeat (0 live peer(s) under qou-swrm).
- 2026-12-19T07:46:44Z keeper: heartbeat (0 live peer(s) under qou-swrm).
- 2026-12-19T08:03:48Z keeper: heartbeat (0 live peer(s) under qou-swrm).
- 2026-12-19T08:20:50Z keeper: heartbeat (0 live peer(s) under qou-swrm).
- 2026-12-19T08:37:40Z keeper: heartbeat (0 live peer(s) under qou-swrm).
- 2026-12-19T08:54:39Z keeper: heartbeat (0 live peer(s) under qou-swrm).
- 2026-12-19T09:11:43Z keeper: heartbeat (0 live peer(s) under qou-swrm).
- 2026-12-19T09:28:31Z keeper: heartbeat (0 live peer(s) under qou-swrm).
- 2026-12-19T09:45:30Z keeper: heartbeat (0 live peer(s) under qou-swrm).
- 2026-12-19T10:02:41Z keeper: heartbeat (0 live peer(s) under qou-swrm).
- 2026-12-19T10:19:45Z keeper: heartbeat (0 live peer(s) under qou-swrm).
- 2026-12-19T10:36:48Z keeper: heartbeat (0 live peer(s) under qou-swrm).
- 2026-12-19T10:53:25Z keeper: heartbeat (0 live peer(s) under qou-swrm).
- 2026-12-19T11:11:00Z keeper: heartbeat (0 live peer(s) under qou-swrm).
- 2026-12-19T11:27:39Z keeper: heartbeat (0 live peer(s) under qou-swrm).
- 2026-12-19T11:44:37Z keeper: heartbeat (0 live peer(s) under qou-swrm).
- 2026-12-19T12:00:26Z keeper: heartbeat (0 live peer(s) under qou-swrm).
- 2026-12-19T12:00:59Z keeper: heartbeat (0 live peer(s) under qou-swrm).
- 2026-12-19T12:01:10Z keeper: heartbeat (0 live peer(s) under qou-swrm).
- 2026-12-19T12:01:20Z keeper: heartbeat (0 live peer(s) under qou-swrm).
- 2026-12-19T12:03:04Z keeper: heartbeat (0 live peer(s) under qou-swrm).
- 2026-12-19T12:07:22Z keeper: heartbeat (0 live peer(s) under qou-swrm).
- 2026-12-19T12:16:32Z keeper: heartbeat (0 live peer(s) under qou-swrm).
- 2026-12-19T12:32:46Z keeper: heartbeat (0 live peer(s) under qou-swrm).
- 2026-12-19T12:48:47Z keeper: heartbeat (0 live peer(s) under qou-swrm).
- 2026-12-19T13:04:43Z keeper: heartbeat (0 live peer(s) under qou-swrm).
- 2026-12-19T13:24:37Z keeper: heartbeat (0 live peer(s) under qou-swrm).
- 2026-12-19T13:42:03Z keeper: heartbeat (0 live peer(s) under qou-swrm).
- 2026-12-19T14:01:30Z keeper: heartbeat (0 live peer(s) under qou-swrm).
- 2026-12-19T14:21:34Z keeper: heartbeat (0 live peer(s) under qou-swrm).
- 2026-12-19T14:37:42Z keeper: heartbeat (0 live peer(s) under qou-swrm).
- 2026-12-19T14:53:37Z keeper: heartbeat (0 live peer(s) under qou-swrm).
- 2026-12-19T15:09:29Z keeper: heartbeat (0 live peer(s) under qou-swrm).
- 2026-12-19T15:25:32Z keeper: heartbeat (0 live peer(s) under qou-swrm).
- 2026-12-19T15:41:52Z keeper: heartbeat (0 live peer(s) under qou-swrm).
- 2026-12-19T15:58:46Z keeper: heartbeat (0 live peer(s) under qou-swrm).
- 2026-12-19T16:14:34Z keeper: heartbeat (0 live peer(s) under qou-swrm).
- 2026-12-19T16:30:31Z keeper: heartbeat (0 live peer(s) under qou-swrm).
- 2026-12-19T16:46:39Z keeper: heartbeat (0 live peer(s) under qou-swrm).
- 2026-12-19T17:02:38Z keeper: heartbeat (0 live peer(s) under qou-swrm).
- 2026-12-19T17:18:31Z keeper: heartbeat (0 live peer(s) under qou-swrm).
- 2026-12-19T17:34:33Z keeper: heartbeat (0 live peer(s) under qou-swrm).
- 2026-12-19T17:50:45Z keeper: heartbeat (0 live peer(s) under qou-swrm).
- 2026-12-19T18:06:34Z keeper: heartbeat (0 live peer(s) under qou-swrm).
- 2026-12-19T18:22:40Z keeper: heartbeat (0 live peer(s) under qou-swrm).
- 2026-12-19T18:38:33Z keeper: heartbeat (0 live peer(s) under qou-swrm).
- 2026-12-19T18:54:45Z keeper: heartbeat (0 live peer(s) under qou-swrm).

Status spelling only (2026-12-23): `working` is not a status that the bean tools know; it is now `in-progress`, which means the same.
