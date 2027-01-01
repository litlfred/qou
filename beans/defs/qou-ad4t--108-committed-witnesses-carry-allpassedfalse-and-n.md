---
# qou-ad4t
$schema: bean/1.0.0
title: 111 committed witnesses carry a recorded assertion failure and nothing reads them
status: in-progress
type: bug
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-21T15:08:23Z
updated_at: 2027-01-01T22:50:50Z
parent: qou-5vkl
---

Found while fixing `qou-4e5k`: the witness whose assertion named that defect had
been sitting on main, failing, for twelve days. It is not alone.

## Measured on origin/main, 2026-08-21

Scanned every `*.witness.json` under `computations/` excluding `_deprecated/`:

    2681 dict-shaped witnesses scanned
     108 carry allPassed == false   (4.0%)

By month of `computedAt`:

    2026-05:  1      2026-06: 38      2026-07: 25      2026-08: 44

These are not detector *gaps*. The detectors fired, wrote a correct verdict to
disk, and the file was committed with the failure recorded in it. Nothing
consumes the field.

## The instance that proves it matters

`computations/tr-m-algebraic-q.witness.json`, computedAt 2026-08-09:

    allPassed: false
    symbolic_delta_matches_li2q   computed=1.3381598e-06  tol=1e-12  passed=FALSE

That assertion names, precisely and numerically, a real defect: two definitions
of the colour split δ disagreeing by exactly ℏ³. I rediscovered it independently
twelve days later by measuring a deuteron trace, having no idea the repo had
already written it down. Fixed under `qou-4e5k`; the same witness now reports
6.51e-19 and `allPassed: true`.

Its sibling assertion is the other half of the lesson. `algebraic_q0_matches_transfer`
was **passing** at `6.88e-08` against `tolerance=1e-07` — 69% of a budget whose
`source` string explained the residual away as a *"~1e-8 float64-eval floor of
the exact ℚ(q) form"*. It was not a floor; it was the same δ error. With δ
corrected the value is 3.50e-15, so the "floor" sat ~17 orders above the real
one. **A tolerance chosen to fit an unexplained gap converts a detector into a
rationalisation**, and it will pass forever.

## Why this is worth more than 108 individual fixes

A recorded-but-unread failure is strictly worse than no check, because the
existence of the check is what stops anyone looking. Three of the four items in
this arc's PR were found by hand-measuring things the corpus had already
measured.

Sample of what is sitting there (full list reproducible with the scan below):

    2026-08-15  canonical-derivation-pipeline-compliance   contract: WitnessBuilder usage (P30)
                                                           contract: Witness reproducibility (P32)
    2026-08-15  chi-convention-audit                       no_unknown_convention
                                                           no_unlabeled_chi_witness
    2026-08-19  audits/fitted-labelled-canonical-audit     no_fitted_labelled_canonical
    2026-08-10  probes/canonical-ordering-dof              closed_form_matches_full_trace

The `chi-convention-audit` and `fitted-labelled-canonical-audit` rows are
especially pointed: those are *the corpus's own discipline checks*, red, ignored.

## Next step

Two things, in order:

1. **A gate.** Something must fail when a witness with `allPassed: false` is
   committed. `scripts/precision-gates.sh` is the established hand-run preflight
   and has the right shape; a `--changed` mode makes it cheap. Note the standing
   ruling (AGENTS.md, 2026-08-09) that `witness-staleness.yml` stays
   `workflow_dispatch`-only — so this belongs in the preflight, not in CI, and
   re-proposing the trigger is out of scope.
2. **Triage the 108, oldest first.** Each is one of: a real defect (fix it), a
   tolerance that was always wrong (fix the tolerance and say why), or a probe
   recording an expected negative (which should not be using `allPassed` at all).
   The third category is the one to identify first, because it is the reason the
   field became ignorable.

## Reproduce

    python3 - <<'PY'
    import json, pathlib
    for p in sorted(pathlib.Path("computations").rglob("*.witness.json")):
        if "_deprecated" in str(p): continue
        try: w = json.loads(p.read_text())
        except Exception: continue
        if isinstance(w, dict) and w.get("allPassed") is False:
            fails = [a.get("name") for a in (w.get("assertions") or [])
                     if isinstance(a, dict) and a.get("passed") is False]
            print(str(w.get("computedAt",""))[:10], p, fails)
    PY

## GATED 2026-08-21 — and the count was 111/137, not 108

`computations/witness_failed_assertion_audit.py`, wired **blocking** into
`scripts/precision-gates.sh`, baselined at 111 witnesses / 137 failed
assertions. Self-test 8/8. Full suite: all blocking gates green, exit 0.

**Correcting my own figure above.** I reported 108. The real count is **111
witnesses / 137 assertions**. My first scan keyed only on `allPassed is False`
and therefore missed witnesses carrying a per-assertion `passed: false` **while
`allPassed` is not set false** — an inconsistency that is itself worth
surfacing, and which the checker now reports. The bean's "4.0%" becomes 4.1% of
2681. Low, not stale-high.

### Why a ratchet and not a boolean

A gate red on arrival gets skipped — `precision-gates.sh` records that reasoning
in its own comments about the provenance audit, and that is exactly how a
checker goes quiet. So the backlog is baselined and tolerated, on the same terms
as the raw-float64 and padding ratchets: **a witness not in the baseline that is
red fails; a baselined witness whose count grows fails; counts shrink, never
grow.** The class stops growing today, and the drain proceeds on its own clock.

This is the mirror of `witness_hollowness_audit`, which catches `allPassed: true`
with `assertions: []` — green with nothing behind it. Nothing caught the
opposite, which measures commoner.

### What the checker deliberately does NOT catch, named where it will be looked for

The `tr-m-algebraic-q` sibling assertion that **passed** at `6.88e-08` against a
`tolerance=1e-07` whose `source` explained the residual away as a "~1e-8
float64-eval floor". It was a real defect; post-fix the value is `3.50e-15`, so
the claimed floor sat ~17 orders above the real one. No mechanical check sees a
tolerance chosen to fit an unexplained gap. It is written into the module
docstring because that is where someone will go looking.

### Distribution — the drain order this implies

    66  (59.5%)  computations/ (top level)
    17  (15.3%)  computations/probes/
    14  (12.6%)  computations/qbeta/
    11  ( 9.9%)  computations/audits/
     2  ( 1.8%)  computations/markov/
     1  ( 0.9%)  computations/substrate/

I expected `audits/` to dominate and it does not — 11 of 111. But its *shape*
is the structural finding, so check it first anyway: **all eleven assert
`no_<something>`** —

    content-block-label-audit        no_missing_labels
    fitted-labelled-canonical-audit  no_fitted_labelled_canonical
    float64-leak-audit               no_i8_violations
    guarded-off-audit                no_guarded_off_candidates
    hardcoded-literal-audit          no_hardcoded_registry_matches
    i1-no-probe-audit                no_i1_no_probe_blocks
    i2-probe-only-audit              no_i2_probe_only_witnesses
    lean-ref-resolution-audit        ok_count_matches_total_minus_failures
    stale-probe-audit                no_stale_probes
    validation-as-input-audit        no_i11_violations
    witness-provenance-audit         no_missing_provenance

— i.e. each asserts "this backlog is empty" and is red because it is not. These
are **backlog counters wearing a pass/fail assertion**, and they will stay red
until their backlogs drain, which is category 3 of the module docstring. Eleven
permanently-red discipline audits is a large share of the reason a reader learns
that a red witness is normal. Fixing them is a schema change (carry the count in
`data`, assert on the ratchet), not a maths change, and it is the cheapest way
to make the remaining 100 legible.

The top-level 66 are the real defect surface and need per-file reading.

### Next step

1. Re-schema the 11 `audits/` backlog counters so red means red.
2. Then drain the 66 top-level, oldest first.

## RETRACTION 2026-08-21 — my "next step" was wrong, and so was my reading of it

I proposed re-schemaing the 11 `computations/audits/` witnesses as category 3,
"backlog counters wearing a pass/fail assertion". **Retracted.** I checked three
before touching them:

    fitted-labelled-canonical-audit  no_fitted_labelled_canonical  computed=8   expected=0
    witness-provenance-audit         no_missing_provenance         computed=10  expected=0
    stale-probe-audit                no_stale_probes               computed=0.0 expected=1.0

These are **honest reds**. Each asserts a discipline invariant, and each is red
because the invariant is violated — 8 real hardcoded-literal sites, 10 real
missing-provenance witnesses. Converting them to ratchets would turn "no
violations" into "no NEW violations", which is precisely the baseline-widening
AGENTS.md forbids in the strongest terms. **The 11 audits are category 1 — fix
the violations — not category 3.** They are the system working, and the only
correct response is to drain what they name.

That reclassification does not change the gate committed above: it is a
meta-check on the witness FILE, and baselining these 11 records them rather than
excusing them.

## And I misread the thing I went to drain — twice over

I opened `fitted-labelled-canonical-audit`'s 8 rows expecting anti-fit
laundering. They are **hardcoded q₀ literals** — a practice defect (type the
number instead of importing `q_parameter`), not a fitted value passed off as
canonical. Already covered by the `q0-value drift ratchet` already wired into
`precision-gates.sh`.

Then, on two of them (`metallic_q_n4_character_sweep.py:59`,
`metallic_q_wenzl_sign_sweep.py:61`), I measured the literal `1.1099785955541805`
against the muon string in `q-pinning-50-digit.witness.json`, found a 2.84e-12
gap, and drafted it as a **corrupted muon transcription**. It is the opposite.
From `computations/q0_provenance_audit.py:44`:

    Q_MUON = 1.1099785955541805        # <- the CANONICAL muon
    Q_MUON_50 = "1.10997859555418057528159407960950937799328227995870"
      "DERIVED not typed: q_muon_at(60) from CODATA m_mu/m_e and Vol(4_1)
       reproduces exactly this. Owner ruling 2026-08-15: the muon string is
       the correct one."

The string I compared *against* — `1.10997859555733471989…`, carried by **243
witnesses** — is the NON-REPRODUCIBLE one. So the literal in those two sweeps is
the correct muon, and my "corruption" was me holding the wrong reference.

Worth carrying forward, because that file already calibrates it and I would have
overclaimed the same way: the 2.84e-12 gap is **431× smaller than the
experimental uncertainty on q_muon** (CODATA `m_mu/m_e = 206.7682830 ± 4.6e-6`
→ 1.22e-9 relative). Both strings are physically meaningless past ~digit 8.
What is wrong with the 243-witness string is **reproducibility, not accuracy** —
it cannot be regenerated from the stated inputs.

Net: the two sweeps are off-canon only by *pin choice* (proton is the compute
default per the 2026-08-07 directive and R2), which is `qou-1c4y`'s migration and
is explicitly not authorised as a bulk sweep. No unclaimed drain for me here.

## Corrected next step

Not the 11 audits as a schema change. Drain what they NAME, and the cheapest
honest unit is `witness-provenance-audit`'s 10 missing-provenance witnesses —
`witness_provenance_audit.py` already ships `--strict`/`--list`, already runs
advisory in `precision-gates.sh`, and its offences are per-file and independently
fixable. The top-level 66 remain the real defect surface and need per-file
reading.

## An unread red witness does not just sit there — it DECAYS

Went to drain `witness-provenance-audit`, per the corrected next step. Re-ran it.
The result is the sharpest argument in this bean:

    committed 2026-08-01   scanned 2296   missing 10   ratio 0.995209
    re-run    2026-08-21   scanned 2682   missing 44   ratio 0.983221

The backlog grew **10 -> 44**, 4.4x, while 386 new witnesses landed. Nobody read
the red, so nobody re-ran the audit, so the audit's own witness went three weeks
stale — and its stale number **understates the problem by 4.4x**. Anyone who
finally did read it would have been misled downward.

That is the second-order form of this bean's thesis. An unread failure is worse
than no check not only because the check's existence stops people looking, but
because the recorded number rots toward optimism while it waits.

Committed the refresh. It stays RED (44 > 0) — this is not making a red green,
it is making a stale understatement current. Failed-assertion count is unchanged
at 1, so the ratchet granularity holds and the gate stays green.
`completeness_ratio` was already a float in the committed version, so no new
float64 enters.

### The missing-provenance backlog is concentrated in the chi-* family

Of the 44, the visible majority are `chi-*-at-q0-50dps*` — missing
`['engine', 'scriptFile', 'commitSha']` or just `['scriptFile']`. That is the
same family carrying the nine colour-blind chi caches (`45789ddfa0`) and four of
the five remaining structurally-convention-C witnesses. A family with no
`scriptFile` cannot be regenerated by `run_pipeline`, which is plausibly WHY its
convention staleness persisted: nothing downstream knew how to rebuild it.
Worth checking as a common cause rather than a coincidence.

### Hazard found on the way: two files share one basename

`computations/audits/witness-provenance-audit.witness.json` records
`scriptFile: witness_provenance_audit.py` — a bare basename, and there are TWO:

    computations/witness_provenance_audit.py         verdicts WRITES / UNCONFIRMED /
                                                     NOT_A_PRODUCER / SCRIPT_MISSING
    computations/audits/witness_provenance_audit.py  prov_ok / prov_missing /
                                                     no_missing_provenance

They are different tools. I resolved the claim to the first, ran it, got
`NOT_A_PRODUCER 0 / SCRIPT_MISSING 0`, and had drafted "the committed red is
stale, a re-run turns it green" — the opposite of the truth. The right script
makes it worse, not better.

The claim is not false, it is **under-qualified**, and the file it names is
precisely the checker whose job is to verify that `scriptFile` writes the
witness. `scriptFile` should be repo-relative wherever a basename is ambiguous;
until it is, a provenance check that resolves by basename can confirm against
the wrong file. Worth its own small fix.

## Correcting myself again, and the exemption that rhymes with the whole bean

**"The visible majority of the 44 are chi-*" was wrong.** It is **14 of 44
(32%)**. I read a `tail -25` of the audit output, which happened to show the chi
block contiguously, and generalised from a truncated sample. Fifth draft of mine
this session to invert or overstate under checking.

### The regenerability hypothesis: confirmed for chi-matrix-m, NOT general

Tested directly — do the convention-stale witnesses lack `scriptFile`?

    witness                                    PROV_MISSING?   scriptFile
    chi-helium-3-h9-...-matrix-m               no (exempt)     ABSENT
    chi-helium-4-h12-...-matrix-m              YES             ABSENT
    chi-tritium-h9-...-matrix-m                YES             ABSENT
    derived-chi-catalogue                      no              derived_chi_catalogue_build.py
    y-lambda-macdonald-telescope               no              y_lambda_macdonald_telescope.py

**3 of 3 `chi-*-matrix-m` convention-stale witnesses have no `scriptFile`**, so
`run_pipeline` cannot regenerate them — a real mechanism for why their staleness
outlived the migrations that reached other families. But it is **3 of 5**, not a
universal cause: the two non-`matrix-m` entries both have working producers and
are stale anyway. Do not carry this forward as "the" explanation.

### The exemption is the finding

`chi-helium-3-h9-at-q0-50dps-matrix-m` lacks `engine`, `scriptFile` AND
`commitSha`, and is **not** counted in the 44. It sits in
**`PROV_EXEMPT_NO_READER`** — exempted because nothing reads it.

It is read. `convention-c-witness-audit.py` reads it, and flags it as one of the
five witnesses still structurally on convention C (25 entries).

And that bucket is not small:

    PROV_OK                  2322
    PROV_EXEMPT_NO_READER     239     <- 5x the flagged count
    PROV_AUDIT_EXEMPT          74
    PROV_MISSING               44
    PROV_EXEMPT_ACKNOWLEDGED    2
    PROV_PARSE_ERROR            1

So the headline "44 missing provenance" **excludes 239 witnesses that also lack
provenance**, on the grounds that nobody consumes them.

That exemption has the same shape as the defect this whole bean is about. "No
reader" is a statement about the present, not about correctness — and a witness
with no reader and no provenance is exactly the one that will sit stale and
wrong indefinitely, because nothing will prompt a re-run and `run_pipeline`
cannot rebuild it. The exemption is applied precisely where the risk of silent
rot is highest. Two of the five convention-C survivors are in that population.

I am NOT claiming the 239 are all wrong, or that the exemption should be
deleted — an unread scratch witness genuinely does not need provenance. The
claim is narrower and testable: **`no_reader` is being used as a proxy for
`doesn't matter`, and at least one member is demonstrably read by an audit.**
The exemption should key on "no reader **and** no audit reads it", which is a
cheap change to the same scan.

### Next step

Re-scope `PROV_EXEMPT_NO_READER` to exclude witnesses that an audit reads, and
re-measure. That is a one-predicate change and it will move witnesses from a
silent bucket into a counted one — the right direction, and it will make the
number worse, which is the point.

## My fix to the exemption was WRONG — measured, 10/10 false positives

Implemented the "no reader AND no audit reads it" idea as: when a witness has no
`scriptFile`, treat a single `.py` mention as a real reader rather than as its
own producer (threshold `> 1` -> `>= 1`). Result:

    PROV_EXEMPT_NO_READER   239 -> 72     (-167)
    PROV_MISSING             44 -> 210    (+166)

Then I sampled the newly-flagged class (no `scriptFile`, exactly 1 `.py`
mention; 162 members) and asked whether that single mention WRITES the witness
or reads it. **10 of 10 were writers** — filename-matched producers containing
`WitnessBuilder` / `json.dump`:

    qbeta-5two-route13-rogers-extension  <- qbeta_5two_route13_rogers_extension_probe.py
    hh1-h5-bar-parity                    <- hh1_h5_bar_parity.py
    c-knot-not-universal                 <- deltalambda/c_knot_not_universal_probe.py
    ... 7 more, same shape

**REVERTED.** My premise was a category error, and the same one I have now made
repeatedly today: `scriptFile` absent means *provenance was not recorded*, NOT
*no producer exists*. Almost all of these have producers that simply never wrote
themselves down. The original `> 1` heuristic is right for them, and my change
turned one true positive into ~162 false ones.

The `chi-helium-3-h9-...-matrix-m` miss is still real. The correct predicate is
not "does a producer field exist" but **"does the single mentioning `.py`
actually WRITE this witness?"** — which is exactly the WRITES/UNCONFIRMED verdict
that `computations/witness_provenance_audit.py` (the *other* file of that name,
see the basename hazard above) already computes. Wiring that verdict into
`has_reader` is the right fix and is not a one-predicate change; it needs the two
tools joined.

## And the count itself is not reproducible

While reverting I re-ran on a clean tree, twice:

    total scanned 2682   PROV_MISSING 55   PROV_EXEMPT_NO_READER 227   (stable, x2)

My commit two steps earlier recorded **44 / 239** from the same script on what
should have been the same tree, and I cannot reproduce it. I am not going to
guess at the cause — `py_counts` is built from a `grep` over `computations/`,
so anything that adds or removes a `.py` mention of a witness name shifts the
exemption boundary, and this session added files. But that is a hypothesis, not
a finding.

What it demonstrates is worth more than the number: **this audit's headline
count depends on the state of unrelated files**, so two honest runs days apart
can disagree without anything relevant having changed. A gate cannot be built on
it until that is understood. Committing the reproducible 55/227.

In-progress in Round 99 PR litlfred/qou#8444.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-15 round-2 reconcile (milestone drain, thread "Drain the stability backlog chores")

Category: witness/producer hygiene. Verdict: open; needs producer re-runs or witness work; its last in-progress note names a batch-round PR that was closed unmerged on 11-20/11-27, so that work is not on main. Checked against origin/main and the merged/closed state of every PR this bean names; no merged PR after this bean's last update settles it. Not re-measured beyond that. Ledger: /mnt/project-files/milestone-drain-2026-12-15/batch-stability-specz-gist-work/reconcile.tsv.

2026-12-19: claimed by thread 'Drain citation and exposition beans' (session_0151ZZJyjnZMK9NuavehPVTU), coordinator assignment: triage into retire / regenerate / investigate.

## 2026-12-19 triage (thread Drain citation and exposition beans)

Re-measured: 215 witnesses with allPassed false or a failed assertion (was 111 on 2026-08-21; the ratchet baseline is 107). Full table: /mnt/project-files/ad4t-triage-2026-12-19/triage.md. Method: a reader is a non-generic file (not a baseline, ledger, audit script, script-qa sidecar or other witness) naming the witness stem; same test for the producer stem.

- retire, 8: witness and producer both unread, computed before November: cap-free-trm-prototype, casimir-mode-indexed-derivation, habiro-to-precision-ladder-verification, mass-sweep-bar-sym-h2-coefficient, qbeta-l1-ceiling-is-one-point-of-a-family, qbeta-phib-fibre-heat-boundary, qbeta-sp2-n2-fractional-part, y-lambda-q-schur-lean-verify. Each witness goes to fsh-guts with its producer (12-06 ruling). Queued until PR 15767 merges, so the retirement is its own PR.
- kept out of retire, 4: the three aomega-m3 2026-09-14 preregistered negatives (their failure is the finding, sibling probes are cited in audits), and gap-a4-T2-per-knot-vol-probe-perknot-rerun (PR 15771 regenerates it).
- investigate, 18: read by a content block.
- regenerate or fix, 78: read by code or docs.
- investigate, 47: witness unread but producer cited by audit docs or code.
- investigate, 60: computed in Nov/Dec, mostly recent preregistered negatives that should not use allPassed.

## 2026-12-19 — re-ran the 18 that content blocks read
0 of 18 turn green. Full mpmath 1.4.1 + pyhecke_native env; nothing committed. Groups: 7 recorded negatives (keep), 5 honest accuracy misses, 5 real cross-computation inconsistencies (a4-brunnian tau_L4 exact vs f64; qbeta-per-block sum y chi vs tau_M; qbeta-symbolic-chain alpha vs N3 witness; qbeta-c3-imq-qstar anchors; vol-density per-block vs production), 1 cannot run (qbeta-decay-sdp-full-ck, blocked on qou-cds1). Numbers moved on re-run for b3-charge-decomposition-a3, delta-lambda-canonical-residual and vol-density-per-block-wiring (stale, refresh needs owner). Several producers do not set their own dps (h2-molecular-binding 15, mu3 30). Report: /mnt/project-files/ad4t-triage-2026-12-19/regen-18/report.md

## 2026-12-19 follow-up (PR 15767: edc888efbf, 757472fffe, 13125cf518, 7915735ae1)
Precision pinned in 4 producers; mirror-split -0.23% claim corrected to live -81%; qbeta-symbolic-chain-alpha-b now green (hardcoded C alpha replaced by N3 witness read). Diagnoses: a4 tau_L4 is C-vs-D (re-measured under D = 1.000128431 = exact pipeline; refresh touches 4 Lean tauL4Measured defs, owner Q); per-block Sigma y chi target -0.14207293 is C (D gives -0.158016), needs independent D tau_M; q* S(q) shifted +0.309 at both pins (shared input, root cause untraced; q* now -544% muon-ward); vol-density gate tests retired lambda_A identity. Owner questions in /mnt/project-files/ad4t-triage-2026-12-19/regen-18/report.md.

- 2026-12-19: q* +0.309 shift traced to the CODATA-2022 Q_beta switch (8bebfd5ad); targets re-pinned, witness green (cee6cca9a9, PR 15767).


2026-12-19 (78 code/doc-read witnesses): all 78 re-run with full env. ~50 reproduce committed red; 11 are corpus-scan audits (red by design); 4 mechanical producer fixes landed on PR 15767 @49bca46dac (compliance format crash, difference-knot missing import, h1 + keystone float64 leaks). 6 move numbers/verdicts (all-nuclides-v2 turns green, probe-4c-li6 verdict flips, light-band-oes P29/P30 flip, perknot-pn one check passes, difference-knot volumes move, lean-ref new fothleitner2003 prefix finding) -> owner card. 6 hit 10-min cap; 2 refuse by design; e-0-lp-dual-h3 input beta-decay-energy-scale.witness.json is missing with no bin copy (7 readers). Report: /mnt/project-files/ad4t-triage-2026-12-19/regen-78/report.md

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

2026-12-22: claimed (thread "Clear stalled milestone items, part 1").

## 2026-12-27 14:15Z claimed
Claimed by thread "Drain stability beans, slice 1 of 5" (session https://claude.ai/code/session_0151ZZJyVQNUCLte9TYHMrta). Earlier claims had no bean update for more than 48 h; taken over per the stalled-claim rule.

## 2026-12-27 17:30Z re-measure (thread "Drain stability beans, slice 1")
Main today: 5163 dict-shaped witnesses, 204 carry allPassed false (was 111 on the title, 108 on 2026-08-21). By folder: 72 top-level, 29 qbeta, 26 probes, 17 probes/shell_coulomb_attribution, 16 audits, 13 deltalambda. Re-ran the six oldest audits/ producers (content-block-label, float64-leak, guarded-off, i1-no-probe, i2-probe-only, validation-as-input): all still red with the same verdict, so they are honest reds whose backlogs are not drained, not stale witnesses. Nothing committed. Released to todo: the remaining work is per-file reading of 204 reds, a tranche of its own.

## 2026-12-27 17:45Z group claimed (thread "Drain stability beans, slice 4 of 5")
Slice 4 takes the producer groups computations/probes/shell_coulomb_attribution/ (17 reds) and computations/deltalambda/ (13 reds). Other folders are open to others. PR #20785.

## 2026-12-27 17:50Z group claimed (thread "Drain stability beans, slice 3 of 5")
Slice 3 takes the producer group computations/qbeta/ (29 reds on 17:30Z count). Measure-only first: re-run each, classify honest red / stale / bug. Plain bugs go to a PR; value changes go to the owner.

## 2026-12-27 17:55Z — producer group claimed: a-K LP-dual probes (thread "Drain swarm handover epics")
Helping slice 1 at the coordinator's request. This thread takes the a-K / LP-dual group only: `computations/probes/ak_lp_dual_face/ak-lp-dual-face.witness.json`, `computations/probes/ak-lp-dual-quotient-probe.witness.json`, `computations/audits/canonical-a-k-magnitude-audit.witness.json` (and any other `*a-k*` / `ak_lp*` red witness). Triage each as defect / wrong tolerance / preregistered negative; fixes ride on PR #20828 or a follow-up. Slice 1 keeps every other group.

## 2026-12-27 18:00Z group claimed (thread "Drain stability epic, third sibling")
Takes the rest of computations/probes/: every red witness there except probes/shell_coulomb_attribution/ (slice 4) and the a-K / LP-dual probes (thread "Drain swarm handover epics"). Measure-only first: re-run each, classify honest red / stale / bug. Plain bugs go to a PR; value changes go to the owner. Top-level (72) and audits/ (16) stay open.

## 2026-12-27 18:10Z qbeta group re-run (thread "Drain stability beans, slice 3 of 5")
All 29 qbeta reds re-run at main bc5eac34446, measure-only, nothing committed. 20 are honest reds that reproduce. 8 move on re-run. 1 refuses by design (decay-sdp-full-ck, needs qou-cds1). Of the movers:
- 2 carry the old c_3 of about -2.069 (c3-barodd-hs-matrix-resolvent, c3-boost-factor-normalization, both from August). On re-run A_measured goes 2.13 to 67.6 and the "A = 2" check fails.
- qlommel moved because today's qou-jq13 refresh of delta-lambda-canonical-residual changed its input.
- symbolic-sdp moved about 8 %; not traced.
- The rest are a reference switch (CODATA 2022), noise, or a deliberate pin change.
No plain bugs found. Table: /mnt/project-files/slice3/ad4t-qbeta-reds.md. Refresh is an owner call.
- 2026-12-27 18:30Z (slice 3): the two old-c_3 witnesses were refreshed in PR 20910 (issue 20909), with before/after in the PR body. symbolic-sdp's 8 % move is environment-driven: same code, a different clarabel transport (CLI vs pyhecke_native PyO3). The LP optimum is zero to 1e-44, so x* is not unique. Not refreshed. Card cmsg_011bkBLBMGfXd4kzKFRJBWKuSsPhgfSa2uLKhpdDqgCzdY covers the other refreshes and the _path_bridge sweep.

## 2026-12-27 18:05Z group claimed (thread "Drain stability beans, slice 3 of 5")
Slice 3 takes computations/audits/ (the 16 reds, minus any a-K one held by "Drain swarm handover epics"). Slice 1's six re-runs are kept and not repeated. Measure-only first. Top-level (72) stays open.
- 2026-12-27 18:45Z (slice 3), owner card "Refresh 5 and fix imports": five more qbeta witnesses refreshed on PR 20910 (now 7 total). The _path_bridge bootstrap was added to 372 scripts in PR 20932 (issue 20931).
- audits/ group, 9 re-run at main: q0-anchor-consistency-audit and q0-hardcoded-pin-audit now PASS (the backlog drained; refresh candidates). braid-encoding, fitted-labelled-canonical, hardcoded-literal, hardcoded-q0-literal-families, muon-pin-three-values and witness-provenance stay red with the same failures (honest; corpus-scan counts move). lean-ref-resolution is still red after 9 min (1324 ok, check unchanged).
- 2026-12-27 18:35Z (slice 3): q0-anchor-consistency-audit and q0-hardcoded-pin-audit refreshed green on PR 20910.

## 2026-12-27 18:35Z group claimed (thread "Drain stability beans, slice 3 of 5")
Slice 3 takes the top-level computations/*.witness.json reds (72 on the 17:30Z count). Measure-only first; same method as qbeta.

2026-12-27 19:0xZ slice 4 (PR #20785 abafcfd2c7): deltalambda group done. 13/13 still red after re-run on main. 4 refreshed (stale inputs): he4-binding-k-averaged-interface (He-4 canonical tr_M 0.161 -> 0.0112 after a6a56c2374; miss 22.8% -> 1006%), extensivity-gap-synthesis, two perknot T/3He (target 1.3671 -> 1.3775). Need arc author: deltalambda-o1-manybody (B_dim/A now peaks at He-4, hardcoded verdict premise A3 fails); theta-lambda-magnitude-kernel (kappa 29.08 vs literal 6.04 from another witness). Rest recorded negatives; a4-brunnian is the known C-vs-D owner question. Table: /mnt/project-files/ad4t-slice4-2026-12-27/deltalambda.md. Shell/Coulomb (17) re-runs in progress.
- 2026-12-27 19:05Z (slice 3), top-level re-run at main, 72 witnesses (60 s limit; report /mnt/project-files/slice3/ad4t-top-level-reds.md):
  - 21 red and identical; 20 red with metadata-only moves (engineVersion, scriptHash, precisionMetadata): 41 honest reds.
  - 19 red with substantive moves: per-file attribution not yet done.
  - 1 now passes: he4-rho-F-cpt-mechanism-refuted.
  - 3 timeouts: atom-braid-active-partitions, probe-4c, probe-9b-laurent-degree-10a5.
  - 8 crash or refuse:
    - probe-4e: string-eigenvalue bug, fixed in PR 20942 (code only). The verdict flips on current inputs.
    - per-irrep-pole (5): the harness passed no atom argument. With one, neutron and deuteron are honest reds (pole 18 vs 22, 46). The witness records 15 dps under the sympy engine.
    - proton per-irrep: refuses a producer takeover.
    - two-term-qed: guard refuses an uncalibrated Q_beta cell.
    - e-0-lp-dual-h3: needs the deprecated beta-decay-energy-scale witness.
- 2026-12-27 19:30Z (slice 3), the 19 top-level movers traced (report section "Why the 19 moved"):
  - 7 are tail digits only.
  - 6 are corpus-scan audits whose population grew.
  - 6 are real value moves: atom-vhyp-bar-trace-test, b3-charge-decomposition-a3, binding-observe-last, delta-lambda-z4N-phase4, vol-density-per-block-wiring, and li2q-fbor (a CODATA reference change).
  - he4-rho-F-cpt now passes; refreshed on PR 20910.
  - The probe-4e flip is not from probe-4 (1e-13 noise); its source (1b, 4b or 4c) is still untraced.


2026-12-27 (thread Drain stability epic, third sibling): probes/ group re-run, measured only, nothing committed. 21 honest reds, 1 refusal by design, 6 whose numbers move (owner call), 3 at low compute precision. Table: /mnt/project-files/ad4t-probes-2026-12-27/probes-group.md

## 2026-12-27 18:50Z, thread "Drain stability beans, slice 1 of 5"

Batch 1 on PR #20831 (commit abb119813e). New helper `computations/probes/preregistered_outcome.py` records the outcome of a preregistered prediction in `data.preregistered_outcome` (category 3) and asserts only that each id is named in PREREGISTRATION.md. Applied to 4 shell/Coulomb probes that reproduce their committed run exactly (frdm_refit, gap_attribution, half_c_gap, oes_level_spacing): data and outcomes identical, now green. Audit NEW 140 -> 137.

Held for the owner: 17 other preregistered probes (14 shell_coulomb_attribution, coulomb_nodeless_shape, light_band_oes x4, shell_sign_test x3) read live inputs (production Coulomb site sum 2026-12-07; mass table regenerated 12-11..12-18). Re-run today their numbers move, and light-band-oes-smooth-curvature flips P29, P30, P32 to holding. Options: pin each probe's inputs to the SHA of its preregistered run (as the later SCA probes do) and re-run, or re-score on today's inputs. Agent recommendation: pin.

qbeta group (29 reds): triaged, not mechanical. Most are c_3 (CODATA 2022 re-derivation) or convention-D findings that belong to qou-00ot / qou-1g6q / the Phi_8 owner (commit 624f5061f2). Example: qbeta-hopf-cubic-shadow-bridge's near-coincidence |C_Hopf(y0) - c_3| < 0.1 no longer holds on the live c_3. a-K / LP-dual group is claimed by another thread.

2026-12-27 19:5xZ slice 4: shell_coulomb_attribution group done (no commit). All 17 reds are preregistered predictions (PREREGISTRATION.md D1-D22) that failed: the red is the finding. Producers unchanged since the witnesses. budget-baseline re-run byte-identical (pinned inputs); dirac-point re-run on the live table moved numbers (heavy RMS 10.31 -> 11.26) but P5/P6 still fail. The other 15 take 30 min-2 h each and would test a different baseline, so not re-run. Recommendation (deferred): set_audit_only(PREREGISTRATION.md) next time these producers are touched. Table: /mnt/project-files/ad4t-slice4-2026-12-27/shell-coulomb.md. Slice 4 groups (deltalambda 13, shell/Coulomb 17) both done; releasing my group claim.

## 2026-12-27 18:50Z group claimed (thread "Drain stability beans, slice 4 of 5")
Slice 4 takes computations/audits/ (16 reds). Slice 3 holds top-level and qbeta; migration thread holds probes. Shell/Coulomb decision is with slice 1 (its card).
2026-12-27 (thread Drain stability epic, third sibling): probes/ group re-run, measured only, nothing committed. 21 honest reds, 1 refusal by design, 6 whose numbers move (owner call), 3 at low compute precision. Table: /mnt/project-files/ad4t-probes-2026-12-27/probes-group.md


2026-12-27 (third sibling): six value-moving probe witnesses refreshed under recorded libs, PR litlfred/qou#20957 (issue #20956). Verdict change: h1-exponent-location predicted slopes turn negative, assertion 7 (H1 forbidden) now fails; owner call whether to rewrite its conclusion. Next: precision fixes for frobenius_repose, shell_sign_test, binding_color_vs_charge.

2026-12-27: precision PR litlfred/qou#20959 (issue #20958) fixes binding_color_vs_charge (parent + perknot) to canonical dps; values agree on shared prefix. Open: frobenius_repose (needs mpf NF route) and shell_sign_test (float64 grid-solver chain in shell_coulomb_attribution) need rewrites. Raw-float64 ratchet reports 7 NEW dirty witnesses on main: bond_motion_share x6, pair_word_two_nucleon_states.

2026-12-27: frobenius_repose blocked on infra: solve_frobenius_dual_lp is float64-only, no mpf LP solver in corpus (G, t, NF have exact routes). Recorded on issue #20958.

2026-12-27 19:3xZ slice 4 (PR #20785 af99f7885d): audits group done. 16 re-run: q0-anchor-consistency and q0-hardcoded-pin now GREEN (the latter: contradiction sweep now excludes computations/audits/ like its off-pin sweep; 14 AUDIT_SELF). Draining: fitted-labelled 8->5, witness-provenance 85->46. 8 closure gates red by design (content-block-label, float64-leak, guarded-off, hardcoded-literal, i1, i2, validation-as-input, lean-ref 1324/1327; lean-ref producer >15 min, not refreshed). Flag: braid-encoding tr_M routes 0.629 vs closed form still disagree; canonical-a-k "differs" assertion mis-encoded (abs(dI-1)=1+-0.5, value 0.49); hardcoded-q0-literal-families and muon-pin-three-values findings resolved (red now stale in meaning; bin candidates). Table /mnt/project-files/ad4t-slice4-2026-12-27/audits.md.

2026-12-27 19:15Z slice 4 (PR #20785 ab33bc6d9f, bc2d77efbc): braid-encoding-audit GREEN (assertion now recomputes tr_M(p,q0) on canonical_word_for(1,0) via pyhecke_native MPFR chars x Wenzl y; agrees with assembly chain 6.3e-51; option-b 1.8843 is the all-positive word, kept as caveat). canonical-a-k-magnitude-audit GREEN ("differs" now dI != 1 in mpf; dI 0.5082). pair_word_two_nucleon_states on exact route (mpmath, proton pin; its retired q0 input is gone); raw-float64 ratchet NEW 1 -> 0. Content block markov-trace-axiomatic-closed-form.md still quotes 1.88432 (all-positive word) as tr_M(p): owner call.
- 2026-12-27 20:05Z (slice 3), commits behind the 6 real top-level moves (bisected; report section "Commit behind each"):
  - vol-density and binding-observe-last: the 2026-09-05 word-ordering ruling (qou-92u9, qou-k54t).
  - b3-charge-decomposition-a3: inputs regenerated under qou-sdx0.
  - delta-lambda-z4N-phase4: input phase3 regenerated in PR 16096.
  - li2q: CODATA 2018 to 2022 reference.
  - atom-vhyp: never reproduced on main; computed on a branch.
  Card raised to the owner on which to refresh.
- 2026-12-27 19:25Z (slice 3): owner tapped "Refresh 5, hold atom-vhyp". The 5 are refreshed on PR 20969 (all stay red); atom-vhyp-bar-trace-test is held.
- 2026-12-27 19:40Z (slice 3): atom-vhyp traced. It is a native-backed witness; main holds a 06-22-wheel value that the qou-nm6y revert (7ce3014c39) restored. Values: Aug rebuilt wheel 2.175 (unmerged branch, 9a5d18462c); today's correct wheel 1.4547. Card offered to the owner.

2026-12-27 (correction): the note above is wrong. pyhecke already has an exact rational simplex (pyhecke/exact_simplex.py, used by solve_frobenius_dual_lp). frobenius_repose now uses it and mpmath solves: PR litlfred/qou#20994 (G is exactly singular, rank 5). shell_sign_test is moving to an mpmath shell solver (branch claude/shell-solver-mpmath-2026-12-27).

## 2026-12-27 19:40Z slice 3: the 3 timeouts, re-run with a 25-minute limit
- atom-braid-active-partitions: 56 s, honest red, no change.
- probe-9b-laurent-degree-10a5: 315 s, honest red, only wall times move.
- probe-4c-li6-large-d-scan: 330 s, flips red to PASS. Every large-d non-rectangular eigenvalue spread shrinks about 20x (min_eig -110.3 to -5.06, etc.), and beats_rectangular goes True to False on all 4. Cause not traced; not refreshed. Output kept at /tmp/to3out (container-local).
- atom-vhyp-bar-trace-test refreshed to today's native build on PR #20969 (owner card 19:20Z).

## 2026-12-27 21:30Z — slice 1 (thread "Drain stability beans, slice 1 of 5")

Owner card 18:56Z: preregistered probes that read live inputs are **pinned to the inputs of their registered run**, not re-scored (row in docs/coordination/owner-rulings.md). New `computations/probes/pinned_inputs.py` reads files and modules from git at a commit; `shell_coulomb_attribution_probe.pin_inputs(sha, coulomb=True)`. Expected negatives are recorded under `data.preregistered_outcome` (helper `computations/probes/preregistered_outcome.py`), not as failed assertions.

Green on PR #20831 so far, data byte-identical to the committed run, outcomes unchanged: budget_baseline, shell_energy_scale, light-band OES ×4, coulomb_nodeless_shape, dirac_point, folded_yukawa, shell_sign_test, main shell_coulomb_attribution, kruppa_radius (plus batch 1: frdm_refit, gap_attribution, half_c_gap, oes_level_spacing).

Still re-running: deformed_well (~2 h on 4 shared cores), two_strand_range, tensor_arm, square_well, redetrend_shell, radial_plus_shell, depth_and_deformation, surface_gap, thomas_profile. shell-sign-test-extended was already green and is not re-run.

agvb leftovers (not in this bean): 11 witnesses whose traced producer does not mention them or lives outside computations/ — need hand-reading.

## 2026-12-27 22:10Z probe-4c-li6-large-d-scan traced (slice 3)
Cause: the 2026-09-05 intra-ordering ruling (bean qou-hu1f, commit 7db032fb48; atom_braid_word_3A now emits beta_Bor). Checked directly: shape (10,4,4) with intra_order="grouped" gives min/max -80.6796/+84.0237, matching the July witness to 1e-10; with the current "borromean" order it gives -6.6773/+5.6119, matching today's re-run.
The PASS is an artifact. The probe compares each shape with a hard-coded rectangle benchmark of -96.52, which is a grouped-word number. The live rectangle witness (probe-4-li6-rectangular-python-targeted, 2026-12-16, current word) gives (6,6,6) min_eig -4.8032. Against that, 2 of the 4 shapes go below the rectangle: (5,5,5,3) at -5.058 and (10,4,4) at -6.677. So the rectangle conjecture is falsified under the current word, not confirmed. The rectangle probe's own threshold of -10 is also a grouped-era number, and that is why it is red.
Do NOT refresh probe-4c as it stands. Owner card raised in the slice-3 thread.

## 2026-12-28 — pinned preregistered group done (slice 1 thread)
All 17 preregistered probes from the owner's 2026-12-27 pin ruling are green on PR #20831. They were re-run on their registered inputs and give identical data and identical outcomes, with three cosmetic exceptions noted in the commits: an eigensolver residual in deformed-well, a 12th digit in depth-and-deformation, and a tie in square-well's closures list. deformed_well had a moved-file path; it now reads D18 at e8060d8c32. Helper: computations/probes/pinned_inputs.py. agvb: 5 more scriptFile entries (b283a3a288); 6 remain with producers outside computations/, which the scriptFile convention cannot express.
Next: remaining ad4t reds from /tmp/reds.tsv (excluding the a-K group and the qbeta research reds).

## 2026-12-28 group claimed (thread "Drain stability beans, slice 1 of 5")
Slice 1 takes the 14 reds outside the claimed folders: computations/{alpha_em, habiro (3), meson, nuclear (4), phase5 (4), substrate}. Method is the same as the other slices: re-run on the branch (merged with main), then classify each as honest red, stale or bug. Plain bugs go to PR #20831; value changes go to the owner.

## 2026-12-28 last unclaimed group of 14: outcome (slice 1, PR #20831)
- Fixed: phase1c proton H3 decomposition (`7819b10b5e`). Path bug after the move to phase5/; now exactly the Lean form. Green.
- Converted: blocked and two-sided quasiparticle Q_β (`c2ed5ce4d9`). P1 is recorded as a verdict through `preregistered_outcome.record_outcomes`. PRECISION FLAG: arm values differ by up to 3.8e-13 relative between identical runs, so a float64 step sits in the producer cone. Not yet traced.
- Left red, expected negatives with a single assertion each (converting them would make the witness hollow per witness_hollowness_audit): habiro x3, phase2c `q_deformation_improves`, phase3 `h2_cancellation_extends`. habiro_normalization_bridge also compares via float().
- Left red, intentional: wlambda `qplancherel_sum_dq2_eq_qfact` (source says "Do not 'fix' it").
- Need an owner or author call, because each changes a checked value:
  1. alpha_em V3: range check wants q15 in (0.6, 0.65), but the root search runs on [3, 4] and finds 3.732. Convention change, or a wrong window?
  2. meson binding_cut_entropy `overshoot_band_lower_edge`: hardcoded 1.6878, but min ratio is now -0.0351 (W2 born-deuteron weighting went negative). A1 `no_derived_weighting_reaches_ame` computes 1, because W2 E0*S_vN is below B_AME by being negative.
  3. phase2 m_e Hecke `approach_C_path_a_lands_at_minus_m_e`: path_a ratio 0.9855 against 1835.15 (-9.99e8 ppb). The witness `finding` text ("hits to ~470 ppb") is stale; the placeholder values it relied on have changed.
  4. dn2m stage20 mw24/mw98: the producer reads `QOU_DN2M_S8_DIR`, default `/tmp/s19`, so it cannot be reproduced from the repo. The inputs need committing or pinning.

### 2026-12-28 diagnosis of the four value-changing reds
1. alpha_em period_qdeformation V3: the live y_λ gives r(q) = y_[2]/y_[1,1] = q^2 + 1 + q^-2 (convention D), so r = 15 has roots 2 ± sqrt3, i.e. 0.2679 and 3.7321. The docstring's q15 = 0.62556 comes from the old (convention C) y_λ. The root window [3, 4] and the range check (0.6, 0.65) disagree with each other and with D. Its "matches NO candidate" conclusion needs recomputing at q15 = 2 - sqrt3.
2. meson binding_cut_entropy: W2 reads cost_t_lambda from computations/deuteron-real-sdp.witness.json, which now has t_(5,1) = -0.0539 (and float64 values). The docstring premise "all four support characters positive (addendum 17)" no longer holds, so W2 is not a probability vector and its S_vN = -0.0187 means nothing. Both reds (A1 and A4) come from that.
3. phase2 m_e Hecke approach C: path_a ratio 0.9855 against 1835.15. The "~470 ppb" finding rested on placeholder M_p, M_e values that have since changed.
4. dn2m stage20 mw24/mw98: inputs come from /tmp/s19 (QOU_DN2M_S8_DIR) and cannot be reproduced.

- 2026-12-28: item 1 (alpha_em) is fixed in b2fe5a02f2 under convention D, approved by the swarm manager; q15 = 2 - sqrt3, still a structured null. Items 2, 3 and 4 stay red for their authors, for the reasons above.

### 2026-12-29 CORRECTION: the blocked-quasiparticle drift is NOT a float64 step
On 2026-12-28 I wrote (here, in commit c2ed5ce4d9 and on PR #20831) that a 3.8e-13 relative run-to-run drift showed a float64 step in the producer. Both halves of that were wrong.
- The producer is deterministic. Two runs at HEAD give byte-identical data, and so does a run under mpmath 1.3.0 (the old witness used 1.3.0, the new one 1.4.1).
- The shift is a real input change. The witness was last computed at b1d7848 (2026-12-27 10:53Z). After that, the owner card "Move them all to Form C" (2026-12-27) switched alpha_EM from Form B to Form C (solve_form_c_alpha, which adds the c_2 = H(zeta(3) - Li_3(q^-2))/(8 pi) slot) in tetrahedral_3d_simplicial_binding, radial_star_qalpha_and_prolate_wkb_probe and unified_bstarstar_joint_probe. All three are in this probe's import cone, found by tracing the files it opens. That moves the Coulomb term in every arm by the same amount (identical binding and Q_beta offsets across B0 to B2), which is what was measured.
- Nothing contaminated: no other bean, audit or content block repeated the float64 claim. The re-run witnesses on PR #20831 are correct for Form C.

2026-12-29: PR #20831 merged (main 0d29dd84dd), which carries the slice-1 work above. The open items listed above stay open.

## 2026-12-30 Wave-7 Post-`#21664` Live Measurement & Ready PR `#21744` (`qou-sw29` S1)

Measured cold on post-`#21664` `origin/main` (`1416b836a58`) across `5,208` live dict witnesses (excluding `_deprecated/`):

- **Pre-`#21744` live red witnesses:** `195` witnesses (`255` failed assertions; `3.74%` of live corpus), against `computations/witness-failed-assertion-baseline.json` at `104` witnesses (`29` `DRAINED`, `119` `NEW`, `4` `GROWN`).
  - Folder distribution (`195`): `probes/` (incl. subdirs) `82`, top-level `computations/*.witness.json` `38`, `qbeta/` `33`, `deltalambda/` `13`, `audits/` `12`, `nuclear/` `6`, `habiro/` `3`, `phase5/` `3`, `probes/h2plus/` `3`, `meson/` `1`, `substrate/` `1`.
- **Landed in Ready PR `#21744` (`Closes #21743`, HEAD `4a9e6f70e1b4b3c0864aff00567a4caf9669dc82`, `0` numerical/algebraic data drift):**
  1. Hardened `computations/witness_failed_assertion_audit.py --write-baseline` with a monotonic drain-only ratchet (`_monotonic_ratchet_witnesses`, `12/12` `--self-test` checks passing) that prunes/lowers drained entries while refusing `NEW` and capping `GROWN` entries at their existing baseline floor.
  2. Monotonically shrank `computations/witness-failed-assertion-baseline.json` from **`104 -> 76` witnesses** (`29` drained entries banked: `28` cleared to `0` + `1` partially lowered; `+0` added, `+0` grown; `81` baselined failed assertions).
  3. Drained **10 fast disjoint Category-3 probes (`195 -> 185` live red witnesses, `255 -> 244` failed assertions, `119 -> 109` `NEW`)** with zero data drift:
     - `4` custom-schema preregistered claim probes (`adelic_least_action_probe.py`, `braid_word_doublet_words_probe.py`, `c1_gevrey_linear_coeff_probe.py`, `least_action_agreement_probe.py`): renamed top-level `allPassed` -> `preregistered_all_claims_held` (`SILENT` under `vacuous_green_witness_audit.py`, `0` `VACUOUS-GREEN`).
     - `6` `aomega_m3_*` SymPy blocker/negative-outcome probes (`gate3_determinant_ladder`, `pairing_matrix_from_companion`, `pairing_propagation_blocker`, `sister_i13_block_index_certification`, `wronskian_bar_involution_constraint`, `wronskian_casoratian_gauge`): moved expected negative/retracted outcomes into `data.expected_negative_outcomes` while preserving positive SymPy assertions (`15/15` `witness_shape_guard` OK).
- **Remaining `185` live red witnesses (`76` baselined + `109` unbaselined `NEW`, `4` `GROWN`) for subsequent waves:**
  - Longer-running `aomega_m3_pretzel_*` Category-3 SymPy probes (`> 15s` runtime each).
  - Historical exploratory falsification probes in `qbeta/` (`33`), `deltalambda/` (`13`), top-level `computations/` (`38`), and `probes/` (`72` remaining) — each must be triaged per producer into Category 1 (real defect), Category 2 (miscalibrated finite-truncation tolerance), or Category 3 (preregistered negative outcome -> `data.preregistered_outcome`).
  - `12` self-reporting audit witnesses in `computations/audits/*.witness.json` (contended tree-measuring outputs tracked under `qou-v0t8`).

## 2027-01-01 22:50Z (slice 3 thread)
PRs #20942 (probe-4e exact eigenvalue read) and #21057 (probe-4c live benchmark) were closed by the owner after being salvaged onto main via Merge Train 18b (#22678). Both changes are on main.
