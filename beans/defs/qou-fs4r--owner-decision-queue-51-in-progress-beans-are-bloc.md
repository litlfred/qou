---
# qou-fs4r
$schema: bean/1.0.0
title: 'Owner-decision queue: 51 in-progress beans are blocked on a ruling, uncounted until now'
status: in-progress
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-09-04T10:28:57Z
updated_at: 2026-12-30T11:50:00Z
parent: qou-5vkl
---

## Owner ruled 2026-09-05: triage + propose a default, owner vetoes (Q2 option 3)

Ledger: [`docs/coordination/2026-09-05-owner-gated-bean-triage.md`](../docs/coordination/2026-09-05-owner-gated-bean-triage.md).

**The count was wrong three times, and the correction is the useful part.** I
quoted 51, then 67, then 81 — three keyword scans, three patterns, none
authoritative. Split by whether the owner-phrase is a LIVE ASK or a CITATION of a
past ruling:

    PENDING (live ask)          33
    HISTORICAL ONLY             18   <- "by owner decision", "Owner ruling 2026-08-15"
    (pending + citing history)   3   <- counted in PENDING

So **18 of the apparent backlog was the owner being quoted back to himself.** The
real queue is 33.

**One adjustment to the chosen option, applied deliberately.** Where a default
would land a PHYSICS OR CONVENTION claim, no default is proposed — those are
marked NO DEFAULT and get options instead. Silence-as-assent is right for
mechanics and is exactly the laundering route for a physics ruling.

Pass 1: 6 Class A (default proposed), 17 Class B (no default), 2 Class C (close),
10 unclassified. Two Class B items are already in front of the owner by another
route: `qou-goc9` is the SAME question as today's Q4 (chain A-1 vs complete graph
C(A,2)), and `qou-cds1` is authorisation-to-spend rather than a judgement.

`qou-zzwm` flagged out of band: it reports the C->D excision left PUBLISHED
accuracy figures behind. If true that is a correctness defect in reader-facing
numbers and does not belong in a veto queue at all. First item of pass 2.


## Pass 2 (2026-09-05) — four MORE false positives, same root cause as the 18

Of the 33 "pending", **4 were already answered inside their own bean**:

- `qou-zzwm` — its ask was "either the dashboard records the frame, or the ladder
  is re-derived under D". **The first branch was taken.** Verified live:
  `per-observable-100x-status.witness.json` carries `convention_frame_qbeta`,
  `reproducible_under_canonical_convention`, and text naming the C frame and the
  2026-08-15 ruling. Live remainder is `qou-cds1`.
- `qou-zdz5` — its own text: "a name is not revising a finding, so no ruling was
  needed. HAD any site carried a wrong value ... that WOULD HAVE BEEN the owner's
  call." Conditional, condition not met.
- `qou-52i4` — "the 4459-vs-7268 obstacle predicted above is NOT ACTUALLY
  ENFORCED". Moot.
- `qou-e9pp` — answered by the owner ruling of 2026-08-30 (proton unless E1/E2).

**So 22 of the original 81 were stale sentences, not open questions** — 18 citing
a past ruling, 4 answered inside their own bean. ~27 % noise, and each would have
cost a round-trip to a physically-disabled author.

**The cheap fix is a convention, not a tool: when a bean answers its own
owner-ask, EDIT THE ASKING SENTENCE rather than appending the answer below it.**
A grep sees the first sentence.

### Where the 33 landed

    A  default proposed   10   veto to change; silence applies
    B  NO DEFAULT         19   physics / convention / claim change
    C  not pending         6   close or reclassify

Class A veto list: 9h6x qou-agvb qou-jvav qou-pwut qou-7yj0 qou-52i4 qou-58zw
qou-9xla qou-qflp qou-r765

Pass 3: options for the 19 Class B.


## Pass 3 (2026-09-05) — the 19 Class B collapse to 7 clusters; one already has its answer measured

**CLUSTER 1 retires FOUR asks with one ruling** — `qou-goc9`, `qou-im4m`, `t7qv`,
and Q4 of the 2026-09-05 analysis are the SAME question: chain (`A-1`) vs
all-pairs (`C(A,2)`) inter-nucleon topology.

**`t7qv` RESULT 4 already measured it** (AME read-only, no fit):

    model              2H/3He             3H/3He
    chain (adjacent)   0.50000 (+73.5%)   1.17024 (+6.5%)
    all pairs          0.40361 (+40.0%)   1.20327 (+9.5%)
    EXPERIMENT         0.28823            1.09896

**But `t7qv` RESULT 5 says NEITHER IS RIGHT**: solving each ratio for one
distance-2 weight gives `f = +2.030134` (A-scaling) against `f = -0.696951`
(mirror) — inconsistent, one negative, **a one-parameter falloff refuted
outright**. So all-pairs is the better of two topologies that are both wrong, and
quoting RESULT 4 without RESULT 5 turns a preference between refuted options into
a result.

What this needs is not "pick one" but a ruling on **whether the two builders may
keep disagreeing silently** — one reaches the paper (`demand-stability.ts` ->
all-pairs), the other the binding numbers (`binding_canonical` -> chain).

**CLUSTER 2 — `qou-1jw9` should LEAVE the veto queue.** It reports a **fourth
calibration**: `0.6870125 x 27.2961432 x 0.2387911 = 4.478000 eV`, H2's measured
bond energy, where the same witness's `H2_cross_check` records the uncalibrated
`18.75279 eV` and `4.478/18.753 = 0.23879` exactly. Under the standing NO FITTING
EXCEPT CAL-1/2/3 directive that is a discipline violation to adjudicate, not a
preference. Two riders: `E_hartree_eV` is +0.31% off CODATA (so not the Hartree),
and the witness contradicts its own content block on which of sigma/pi carries the
largest |V|.

Remaining clusters: 3 convention-D spend (`qou-cds1`, `qou-2tuv`); 4 Lean
class/axiom shape (`qou-t7mt`, `qou-w1g8`, `qou-octr` — the last PROVES 8 of 8
context-class sorries unclosable in current form, so not optional); 5 notation
(`qou-d7h1`, cheapest); 6 `qou-aemx` (its own later entry withdraws its earlier
"nothing argues for one"); 7 seven one-offs, of which **`gm4q` is decision-ready**
with a full options doc and recommendation already written.

**The queue is now drained to decisions.** Nothing further is triageable without
owner rulings.



## Claim reset 2026-10-04

Was in-progress with no bean update since 2026-09-05 and no main commit naming it since 2026-09-20 (owner decision 3). Re-claim with `bun run beans:claim` if you pick it up.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-15 round-2 reconcile (milestone drain, thread "Drain the stability backlog chores")

Category: needs-owner. Verdict: open; tagged needs-owner. Checked against origin/main and the merged/closed state of every PR this bean names; no merged PR after this bean's last update settles it. Not re-measured beyond that. Ledger: /mnt/project-files/milestone-drain-2026-12-15/batch-stability-specz-gist-work/reconcile.tsv.

Claimed 2026-12-24 00:34Z (thread "Clear the stabilization platform chores"): re-measure the owner-decision queue on main.

2026-12-24: re-measured. The list is in the project files, milestone-drain-2026-12-22/round5/owner-decisions.md. Most items waited only for permission to open a Lean pull request, which the owner has given until 15:59 UTC on 24 December when the paper and the predictions do not change. Open cards, held pull requests and items that still need a drafted card are listed there with the thread that holds each.


## 2026-12-30 Wave-1 `qou-5vkl` Reconciliation Against `docs/coordination/owner-rulings.md` & `origin/main @ 1416b836a58` (Post-`#21664` Five-Paper Split)

Reconciled every bean named in `qou-fs4r` / `docs/coordination/2026-09-05-owner-gated-bean-triage.md` (`35` beans), all `44` currently open `*owner*`-tagged beans across `origin/cat/cat-harness/beans` (`8,649` bean files), and the newly filed `2026-12-30` `qou-5vkl` stabilization beans (`qou-ro86`, `qou-tzxt`, `qou-6nsn`, `qou-hfb3`, `qou-otpr`, `qou-mc2c`) against `docs/coordination/owner-rulings.md` (`2,777` lines) and `origin/main @ 1416b836a58edb38e00fac849ad1028ba4913e71` (note: PR `#21664` five-paper split is **MERGED**, unblocking post-`#21664` `folio/meqou-*` cards).

### 1. Status of `qou-fs4r`'s Original `35` Named Beans
- **`24 / 35` (`68.6%`) CLOSED (`20 completed` + `4 scrapped`):**
  - *Class A (`9/10` closed):* `9h6x` (completed), `qou-jvav` (completed), `qou-pwut` (completed), `qou-7yj0` (completed, `owner-rulings.md:1644`), `qou-52i4` (scrapped), `qou-58zw` (completed), `qou-9xla` (scrapped), `qou-qflp` (completed), `qou-r765` (completed).
  - *Class B (`12/20` closed):* `gm4q` (completed, `owner-rulings.md:1888`), `qou-8na1` (completed), `qou-aemx` (completed, Form C canonical `2026-12-15`, `owner-rulings.md:391,685,892`), `qou-c66b` (completed), `qou-d7h1` (completed), `qou-goc9` (scrapped), `qou-hey2` (completed), `qou-imkb` (completed), `qou-t7mt` (completed), `qou-w1g8` (completed), `t7qv` (completed), `qou-octr` (completed).
  - *Class C (`3/5` closed):* `qou-gwe9` (scrapped), `qou-zzwm` (completed), `qou-zdz5` (completed).
- **`7 / 35` OPEN BUT ALREADY RULED ON OR RECLASSIFIED TO AGENT / RESEARCH WORK (Not Waiting on an Owner Ruling):**
  - `qou-agvb` (`in-progress`, `qou-5vkl`): canonical `scriptFile` provenance migration already ruled (`owner-rulings.md:301,2066`; PRs `#20831` & `#21510` merged `2026-12-29`; ~11 non-Python/external script rows remain as mechanical tooling).
  - `dgpc` (`in-progress`, `dgap`): witness family-chain drain (`34 -> 5` on PR `#20787`, `2026-12-27`), not an owner ruling.
  - `qou-e9pp` (`todo`, `qou-5vkl`): answered by `2026-08-30` proton-pin ruling; kept open as standing `witness_staleness_triage.py` re-measure ledger (`6th` run `2026-12-27`).
  - `qou-fq0f` (`todo`, `qou-rtxm`): settled by `2026-09-07` D7 Option-1 channel-scoped ruling (`ConventionDFrobeniusMarkovTower.lean` Wenzl level `r = 2`).
  - `qou-cds1` (`in-progress`, `qou-wxhi`): owner tapped *"Ingest first"* & *"Preregister the CVC reading"* on `2026-12-27 23:15–23:30Z` (`QOU.Nuclear.CVCWard.CVCWardReading` + `conj:qbeta-cvc-ward-reading` landed on `#20785`, merged); open input is deriving model quark-mass splitting `dmq` (Rule-13a research).
  - `qou-48is` (`todo`, `qou-v2om`): `2026-09-13` D1 disclosure ruling applied (`owner-rulings.md:1672`); `2026-12-15` AST audit verified production `arm_4` (`lipkin_nogami`) has zero ordering dependence; open remainder is pure math research.
  - `qou-r4ya` (`todo`, `qou-r9ih`): reclassified `2026-09-05` & `2026-11-22` as pure mathematics research (balanced `D`-function theta-limit).
- **`4 / 35` GENUINELY OPEN OWNER CALLS REMAINING FROM THE `2026-09-05` LEDGER:**
  - `qou-1jw9` (`folio/meqou-standard-model/molecular-construction/co-triple-bond-energy.md:22`): block already discloses the retired `4.478/18.753` fourth-calibration scale (`+21.1%` vs `D_0(CO)`); owner call is whether to strip the retired calibrated eV readout (matching `2026-12-27` molecular propositions ruling, `owner-rulings.md:64`) or retain the disclosed caveat.
  - `qou-2tuv` (`qou-v2om`): `2026-09-13` D3 allowed `(Cal_pi)` on binding (`owner-rulings.md:1381`) and `#10488` removed the `p(3A)` compute wall; remaining owner call is whether the 8 labelled mass-context heavy-atom producers may switch from the diverging `Phi_q` form to `-Li_2^q(-x)` (`n/p ~ 0.90-0.91`).
  - `qou-im4m` (`qou-v2om`): 11-crossing vs 13-crossing neutron word in `hecke_core` (check alignment against `2026-12-29` `N26`/`N71` `def:hadron-braids` full-turn ruling, `owner-rulings.md:2746,2765`).
  - `qou-324i` (`qou-cdx1`): re-scoping the `independent` `q_0`-disposition check (override-sensitivity vs true `q_0`-independence across 7 witnesses; held on `2026-12-22` D2 card).

### 2. Reconciliation of Repo-Wide `*owner*`-Tagged Open Beans (`44`) + New `2026-12-30` `qou-5vkl` Beans
- **`21 / 44` `*owner*`-Tagged Open Beans Are ALREADY RULED ON OR SUPERSEDED (Candidates to Close or Drop `needs-owner` Tag):**
  - *All `12` `fit-audit-2026-12-25` beans (`qou-myts` + `qou-nt00`) ruled `2026-12-25..29`:* `qou-0ylb` (`F29`), `qou-5qyl` (`F24`), `qou-tvtd` (`F23`) (`owner-rulings.md:2277`, `#19344`); `qou-2laq` (`F18` retired as corollary of `N12`, `owner-rulings.md:2372,2429`); `qou-r4q4` (`F30`) & `qou-znn7` (`F22/F25`) (`owner-rulings.md:2338,2358,2425,2438`); `qou-vcai` (`N43` reinstated, RMF Conditional, `owner-rulings.md:2279`); `qou-ef5s` (`N66` retired into `N64` clause 3, `owner-rulings.md:2397`); `qou-4ty0` (`N63` retired into `N64` clause 4, `owner-rulings.md:2417`); `qou-yu95` (`N20` narrowed to finite slot-strand degree, `owner-rulings.md:2343,2755`); `qou-iuhz` (`N44` narrowed, stays Conditional, `owner-rulings.md:2754`); `qou-qfdt` (`N69` split in merged PR `#21562`, `owner-rulings.md:2747,2765`).
  - *`9` further ruled/superseded beans:* `qou-gl58` (ruled `2026-12-24` `#18667` & `2026-12-29` RT-3 Q4 `{n}_q` vs `[n]_q`, `owner-rulings.md:24,139`); `qou-sq2r` (ruled `2026-12-24` `#18663` & `2026-12-26` `#19976` merged, `owner-rulings.md:140`; only `ACCURACY.md` note check left); `qou-slfm` (ruled `2026-12-27` & `2026-12-29`, `#21492` merged retiring old horizon class; remaining `LCQHorizonCorpusAreaConjecture` is Rule-13a research); `qou-99qc` (`2026-12-24` note: *"no card needed"*, premise failed & functional ruled); `qou-q1a4` (ruled `2026-12-19` `#15808` & `2026-12-26` `owner-rulings.md:2317` retiring `rem:neutron-proton-splitting`); `qou-7p7d` (superseded by `2026-12-27` retirement of `Geom(K)` conjectures, `owner-rulings.md:41`); `qou-ocal` (both items executed, ready to close); `qou-dap4` (`ALREADY-DONE` per `2026-11-22` review); `qou-1f1w` (Lean v4.35 cache infra `qou-cr35`, not an owner ruling).

- **Genuinely Open Owner Decisions Grouped by Domain (Post-`#21664` `origin/main @ 1416b836a58`):**
  1. **Domain A — `qou-5vkl` Post-`#21664` Statement-vs-Lean Equivalence & `da-*` QA Drain (`6` items, all unblocked now that `#21664` merged):**
     - `qou-otpr` (`folio/meqou-empirics/observations/lamb-literature-cut-moment.md`, added in `#21581`): italic statement asserts analytic branch cut `g_lit(t)` and improper integral `K_lit = pi(95 + 192 ln 2)/768`, whereas `LambSelfEnergyRealState.literatureCutMoment_assembly` proves linear combination `768(I_1 + I_2) = p(95 + 192 l)` assuming `I_1, I_2` as hypotheses.
     - `qou-6nsn` Item 2 (`folio/meqou-annexes/appendix-standard-model/ckm-fibre-is-h1-multiplicity-plane.md:8`): italic Item 2 includes unformalised `R = R` smooth Riemann-surface Hodge-star sentence (Item 1 Lean bundling of 3 modules is mechanical).
     - `qou-hfb3` (`folio/meqou-geometry-and-mass/brings-surface/bring-reflection-parity.md:1`): italic statement includes cited smooth-curve conformal/hyperbolic-isometry group `S_5 x Z/2` (`riera-rodriguez-1992`) explicitly excluded from `BringReflectionParityStatement.lean:15-19`.
     - `qou-mc2c` (`priority: high`, `folio/meqou-geometry-and-mass/mass-endomorphism/{mass-identity,braid-trace-never-zero}.md` & `folio/meqou-standard-model/mass-theory/vacuum-volume-scale-not-mass.md`): per-component `[2]_q^{n-c}` (`def:mass-identity`) vs `[2]_q^n` (`MassTraceMarkovClass.massClass`) normalization drift on `c > 1` links.
     - `qou-ro86` (`folio/meqou-standard-model/mass-theory/three-calibration-inputs.md` + `ThreeCalibrationInputs.lean`): `1` live `da-non-sequitur` fail (`Z[q_0^{+-1/2}]` claim vs `Q(q_0^{1/2})` + closed periods `pi, G, Vol(4_1), Li_s` used at `.md:137-139`).
     - `qou-tzxt` (`folio/meqou-standard-model/measurement-observation/{observation-braid,observation-intent-energy}.md`): `4` live `da-*` fails on observer-intent prose; coordinate directly with open PRs `#21350` (*"Define intention and observation in the category"*) and `#21682` (*"Move the measurement chapter to Volume 0 (Foundations)"*).
  2. **Domain B — Decay / Complex-Volume / Callout & Witness Framing (`5` measured items):**
     - `qou-ep6t` (six-decay skein baseline: `60Co` & `137Cs` excited-endpoint `Q` vs AME2020 ground-to-ground `Q`), `qou-wzgm` (`folio/meqou-geometry-and-mass/mass-endomorphism/binding-qbeta-complex-volume.md`: retire/restate `Im V = Q_beta` conflicting with `gamma-gamma` `Q_beta` route), `qou-1xck` (`folio/meqou-geometry-and-mass/climax-volume-mass/noether-theorem-callout.md:6` pairing writhe `p_q(beta)` with Markov II stabilisation, which shifts writhe by `+-1`), `qou-6nd0` (57 C->D witness sign-flip/value review), `qou-324i` (`independent` `q_0`-disposition test).
  3. **Domain C — Nuclear / Molecular / Mass-Tower Framing (`5` items):**
     - `qou-1jw9` (`co-triple-bond-energy.md:22`), `qou-2tuv` (mass-context `-Li_2^q(-x)` tower), `qou-im4m` (11- vs 13-crossing neutron in `hecke_core`), plus legacy July-2026 `qou-59i6` & `qou-8du0` (Kashiwara `1/32` / quaternionic density wiring proposals predating `arm_4` LN production).
  4. **Domain D — Open Research / Deferred Walls Carrying Legacy `needs-owner` Tag (Not Card-Ready):**
     - `qou-innq` & `qou-pa7n` (`q`-NS Part A wall), `qou-l1h5` (`P/NP/#P` wall), `qou-fl4t`, `qou-unob`, `qou-kzka`, `qou-fth5` / `qou-hfiw` / `wpvo` (`qou-mub3` deferred), `qou-dgw2`, `qou-bmz8`, `qou-i5d7`, `qou-prjo`, `qou-qb9e`.

### 3. Top 5 Highest-Leverage Stabilization Rulings Ready for 6-Part `🟡` Owner Cards
1. **Card 1 — Batched 3-Block RT-3 Italic-Statement Analytic/Cited Clause Alignment (`qou-otpr` + `qou-6nsn` Item 2 + `qou-hfb3`):** Clears `3` `result-completeness-ratchet.py` `NEW` agreement-gated propositions in one card (matching `2026-12-29` RT-3 cards, `owner-rulings.md:17-20`) by either moving the unformalised smooth-curve / improper-integral clauses into explicit hypotheses or post-statement remarks, or authorising `Transcendental/` / algebraic-automorphism Lean proofs.
2. **Card 2 — `[2]_q^{n-c}` Per-Component Mass-Class Alignment (`qou-mc2c`, `priority: high`):** Reconciles `def:mass-identity` (`[2]_q^{n-c}`, `m([1_n]) = 1` for all `n >= 1`) with `MassTraceMarkovClass.massClass` (`[2]_q^n`) across `prop:braid-trace-never-zero` and `prop:vacuum-volume-scale-not-mass`.
3. **Card 3 — `conj:three-calibration-inputs` Value-Ring Alignment (`qou-ro86`):** Drains `1` live `da-non-sequitur` fail by choosing between widening `Z[q_0^{+-1/2}]` to `Q(q_0^{1/2})` + closed periods (`pi, G, Vol(4_1), Li_s`) with zero new fits, vs scoping `conj:three-calibration-inputs` strictly to cleared-denominator Hecke/Laurent invariants.
4. **Card 4 — Observer-Intent Remarks Coordinated with Open PRs `#21350` & `#21682` (`qou-tzxt`):** Drains `4` live `da-false-claim` / `da-physical-implausibility` fails on `rem:observation-braid` and `rem:observation-intent-energy` (`5` `da-*` fails drained across Cards 3+4).
5. **Card 5 — Zero-Compute 3-Item Reader-Accuracy Cleanup (`qou-1xck` + `qou-1jw9` + `qou-ep6t`):** Fixes `noether-theorem-callout.md:6` Markov II vs writhe row, retires the disclosed `4.478/18.753`-calibrated eV readout in `co-triple-bond-energy.md:22`, and aligns `60Co`/`137Cs` endpoint vs ground-to-ground `Q_beta` in the unscored six-decay skein baseline.

## 2026-12-30 Wave-2 Execution Summary (`origin/main` @ `1416b836a58e`)

Executed Wave-2 tracker reconciliation across all already-ruled `*owner*`-tagged beans and reclassified `qou-fs4r` beans:
- **`17` ruled beans verified 100% landed on `origin/main` and marked `status: completed` (`needs-owner` removed):** `qou-0ylb` (`F29`), `qou-5qyl` (`F24`), `qou-tvtd` (`F23`), `qou-2laq` (`F18`), `qou-r4q4` (`F30`), `qou-znn7` (`F22/F25`), `qou-vcai` (`N43`), `qou-ef5s` (`N66`), `qou-4ty0` (`N63`), `qou-yu95` (`N20`), `qou-iuhz` (`N44`), `qou-qfdt` (`N69`), `qou-gl58` (`#18667`), `qou-ocal`, `qou-dap4`, `qou-7p7d` (`60348f56932`), plus **`qou-ep6t`** (verified 100% landed via `owner-rulings.md:1929`, `e721623f341`, `a9e444d5a90`, and `ACCURACY.md:963,965,1015,1017` — removed from Card 5 to prevent a duplicate ask).
- **`5` ruled beans untagged from `needs-owner` / `needs-owner-ok` (kept `todo`/`in-progress` for mechanical or Rule-13a follow-up):** `qou-sq2r` (mechanical `ACCURACY.md:1012,1014-1018` footnote cleanup), `qou-q1a4` (Rule-13a `ScaleHypothesis` / `(H_alpha)`), `qou-slfm` (Rule-13a `LCQHorizonCorpusAreaConjecture`), `qou-99qc` (Rule-13a decay functional), `qou-1f1w` (`qou-cr35` / `qou-lpc1` Lean cache infra).
- **`7` reclassified `qou-fs4r` beans annotated with Wave-2 verification notes (`0` `*owner*` tags):** `qou-agvb`, `dgpc`, `qou-e9pp`, `qou-fq0f`, `qou-cds1`, `qou-48is`, `qou-r4ya`.
- **Card-4 (`qou-tzxt`) overlap note:** Open Draft PR `#21350` (*"Define intention and observation in the category"*, wording approved `2026-12-28 17:00Z`) already rewrites `observation-braid.md` and `observation-intent-energy.md` (renaming `intent` -> `[probe increment](#def:probe-increment)` / `[intention](#def:observation)`), while open Draft PR `#21682` renames `measurement-observation/*` from `folio/meqou-standard-model/` to `folio/meqou-foundations/`; coordinate `#21350` rebase + line-5 `observation-braid.md` check rather than asking a duplicate standalone card.
