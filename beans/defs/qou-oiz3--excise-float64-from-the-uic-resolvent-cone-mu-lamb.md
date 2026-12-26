---
# qou-oiz3
$schema: bean/1.0.0
title: excise float64 from the UIC resolvent cone (mu_lambda, s_*) -- owner directive 2026-09-12
status: in-progress
type: task
priority: normal
tags:
    - reorg-2026-10-04
    - compute-accuracy
created_at: 2026-09-12T20:47:33Z
updated_at: 2026-12-26T14:15:00Z
parent: qou-9nnz
---

## Measured surface and the residual (2026-09-12)

Owner directive, verbatim: **excise float64**. Follows PR #7237 / bean `qou-t6be`.

**The surface was NINE sites, not the two #7237 cited** — plus a tenth that is
not a line at all. `origin/main` line numbers:

| site | main | was |
|---|---|---|
| `q_laplacian_eigenvalue` | :292 | `casimir_sum = 0.0` over the float64 `q_int` |
| `S_REEB_PLANCK` | :520 | `(q0 - 1.0) / q0` |
| `q_resolvent_weight` | :325 | `1.0 / (mu + s)`, float64 default s |
| `_partition_table` | :544 | `_resolvent = 1.0 / (_mu + S_REEB_PLANCK)` |
| `_partition_table` | :539 | `math.log` on an mpf |
| `partition_spectral_log_rate` | :508 | `math.log(ratio)` |
| `partition_character_sigma1` | :491 | exact SYT counts x float64 q0/qi/h |
| `conjugate_pair_cross_term` / `_jet` | :2517,:2527,:2641 | `float(h)`, `math.sqrt` on an mpf MeV scale |
| `atom_markov_trace` / `atom_frobenius_norm_sq` | :2781,:2830 | `math.exp` on an mpf log-norm (the `binding_from_frobenius_pairing` leg) |

**Tenth:** `_partition_table` is a CACHE built at whatever ambient `mp.dps` its
first toucher was at — 70 under `unified_iterative_correction`'s own `workdps`,
**15** under any other consumer, no signal either way. Now wrapped.

**Numbers** (mp.dps 70, proton pin, k_exact 4, baseline from
`git show origin/main:...` loaded by path, totals read as mpf out of
`per_step[-1]` rather than through the public `float()` return):

- worst per-atom gated move **8.44176e-16** at Z=4 N=4; worst absolute
  **2.54345e-17 MeV** (at Z=2 N=1).
- worst ungated move **6.65778e-15**, also Z=4 N=4.
- float64 eps is 2.22045e-16, so **the totals DO exceed the floor** — 3.8x
  gated, 30x ungated. Mechanism is **cancellation**, not error growth: ⁸Be's
  ungated total is 1.3e-3 MeV out of O(1) contributions and its absolute shift
  is 1.04e-17 MeV like everything else. So #7237's per-block bound is right
  per block and does not transfer to a total.
- at k_exact 6 nothing exceeds 3e-16.

**OPEN, and it is larger than what was fixed.** `q_hook_product`,
`q_factorial` and `wedderburn_weight` return `mpf` and accumulate
`mp.mpf(1) * q_int(k)` over the **float64** `q_int` — mpf-typed,
float64-VALUED. Measured over the 31 weighted blocks: this excision removes at
most **2.4946976e-16** and leaves **1.0212424e-15** at lambda = (2,2), i.e. 4x
more than it removed. Root fix is `q_int` itself: **124 python files, 243
witnesses**. That is a corpus-wide sweep AGENTS.md excludes from the precision
exemption, so it is put to the owner rather than run.

**Second, smaller residual:** `_Q_MP` is built from `Q_50_DIGIT_STR` and sits
9.9102461e-52 from `q_at(90)` — ~50 digits, BELOW `OUTPUT_DPS = 60`.

PR #7245; audit `docs/audits/2026-09-12-uic-float64-excision.md`.

## The A-series witness staleness is NOT this change's (measured, both arms)

`uic-binding-a-series-kernel-live.witness.json` carries
`B_pred_MeV = -7.271102124876717` for 2H. Post-fix this container gives
`-7.271102124876745` (1233.9 s). The obvious inference — that the excision
moved it — is **wrong**, and the baseline run says so: `origin/main`'s
`binding_energy(1, 1)` also gives **`-7.271102124876745`** (1278.5 s). So the
committed value is 3.9e-15 from BOTH arms and the staleness is upstream drift on
`main`, not this PR. Left untouched; re-running the whole probe needs five atoms
at A = 3..5 against a 20-minute-per-atom floor at A = 2.

**And the two arms agreeing is not evidence the numbers agree.**
`binding_energy` returns `float(B)`, so both were compared after a cast to 53
bits; the UIC leg's own move at A = 2 is 1.66e-17 MeV, about a fiftieth of a
float64 ulp at 7.27. The public `float()` return ABSORBS this entire excision at
this atom. That boundary is deliberate and documented (bean `qou-sv7h`, #6427:
an mpf raises TypeError at `hadron_knot_table`'s `round(B, 4)`), so it is
recorded here, not changed.

## Two housekeeping notes

**`qou-t6be` could not be appended to.** Its bean FILE exists only on the
unmerged branch `claude/uic-functional-resolution-2026-09-12` (PR #7237); it is
not on `origin/main`, so writing to it here would have created a conflicting
copy. The cross-reference — including the correction that its 2.54432e-16
per-block bound does not transfer to a per-atom total — was posted as a comment
on #7237 instead. Intent was also posted on #7229 (`qou-sv7h`, same file).

**This container's clone is SHALLOW and a sibling process moved the graft
boundary mid-session.** `git log --oneline` locally shows 5 of this branch's 7
commits and `git merge-base origin/main HEAD` returns EMPTY, while both missing
commits exist as objects (`git cat-file -t` = commit) and GitHub reports the PR
at **7 commits / 11 files / +1238 -107**. Nothing was lost; a local
`merge-base` / `log` result is simply not evidence about the branch here.
Verify against the API, not the walk.

## Claim reset 2026-11-15

Was in-progress with no bean update since October 2026. Reset to todo by the owner-approved bean triage (same rule as the 2026-10-04 reset). Nothing in the work was judged. Re-claim it if you pick it up.

## 2026-11-20 — W2: main still carries the float64 q_int; #7443 brought up to date
Checked on main at `917b69399`: `qou_substrate/constants.py:190` and `substrate/q_parameter.py:169` are both still float64, and `_DPS_DEFAULT = 50`. #7443 now has main merged in (the one witness conflict was resolved by re-running its producer: gated_sum moves 1.8e-16 relative) and is ready for /prepare-merge. #7440's stage-1 content is already on main. (session_01VQDpPfkCTEiKEWdANj7rYB)

## 2026-11-20 -- #7443 MERGED; the fix is on main, and the W2 note above is stale by hours

The entry immediately above ("main still carries the float64 q_int ... #7443 is
ready for /prepare-merge", session_01VQDpPfkCTEiKEWdANj7rYB, same day) was
correct when written and is now **wrong in both halves**. #7443 merged at
09:02Z. Verified on `origin/main` rather than taken from the PR state:

- `tools/qou-substrate/python/qou_substrate/constants.py` -- the float64 `q_int`
  is gone, replaced by the exact mpmath version carrying the `qou-oiz3` comment
  block (including the correction that PR #7245 mis-attributed the leak to
  `pyhecke/wedderburn.py`, and the n-growth table).
- `computations/substrate/q_parameter.py` -- the second definition is gone too;
  the old body survives only as a comment explaining why fixing one site alone
  would have left the whole muon layer on float64.
- `_DPS_DEFAULT = 70` (was 50).

Landed commits: `83ede53aad7`, `14a9e822427`, `0218c9ba9ad`, `8d3d1af6a9a`,
`cacbddcffb1`, `cbe26df665c`.

## And the audit's section-3 residual -- the one bigger than the fix -- is CLOSED. Measured.

`docs/audits/2026-09-12-uic-float64-excision.md` S3 records that
`q_hook_product` / `q_factorial` / `wedderburn_weight` were left `mpf`-typed and
float64-**valued**, worst relative **1.0212424e-15** at lambda = (2,2) against
**2.4946976e-16** removed -- "the residual is 4x what was removed" -- and defers
the root fix to the owner on the strength of a 124-file / 243-witness blast
radius. **That paragraph is superseded.** The root `q_int` fix landed, and the
same arc gave each primitive an explicit precision context with a floor
(`_DPS_FLOOR = 50`, `mp.workdps(d + 10)`, return rounded to `d`), which is the
other half: mpmath rounds to the CONTEXT's precision, so an exact `q_int` into
an `mp.mpf("1.0")` accumulator under a bare-import ambient `mp.dps` of 15 would
still have thrown the exactness away one multiplication at a time.

Measured on main at `cacbddcffb1`, python3.13 / mpmath 1.4.1, over **125
quantities** (every partition of n = 3, 6, 9, 12, plus the four `q_factorial`),
as self-consistency across ambient precision -- which needs no reference `q` and
so cannot be contaminated by the input question:

    worst | f(ambient 15) - f(ambient 120) | / f(ambient 120)
        = 1.1575853e-51   at lambda = (5,3,2,2), n = 12

Had the ambient trap been live this would sit near 1e-16. So the arithmetic is
ambient-independent to ~1e-51, and the cone is no longer float64-limited in
three of its four factors.

**A measurement of mine that was wrong, and how.** A first pass compared the
module's output against a 120-dps product built from `Q_50_DIGIT_STR` and got
**3.9873e-49**, ambient-independent across dps 15/50/70/100. That is not an
arithmetic error: `q_int` resolves its `q` from `q_parameter` module globals at
call time with its own cache, which is not `Q_50_DIGIT_STR`, so the figure
measures a difference between two `q` values. Do not quote it. The
ambient-sweep flatness is what exposed it -- a genuine floor artifact would have
shrunk once ambient passed 50.

**What the self-consistency test does NOT establish.** It bounds the arithmetic,
not the absolute accuracy against the true `q`. The input ceiling is a separate
and still-open fact, and it is this bean's line-60 item: `_Q_MP` is built from
`Q_50_DIGIT_STR` and carries ~50 significant digits while `OUTPUT_DPS = 60`.
`pyhecke.wedderburn._DPS_FLOOR = 50` is a second expression of the same ceiling
in the same cone. So a value serialized at 60 digits out of these primitives
still has ~10 digits nothing supplies.

**`qou-5eg1` is NOT re-created as a separate bean, deliberately.** Its file is
absent from the authoritative store (`cat/cat-harness/beans`) -- it existed only
on the #7439 branch -- and its one surviving open item is exactly the line-60
channel above. Minting a second bean for it would duplicate this one. The
`_DPS_DEFAULT` half of `qou-5eg1` is landed and closed; the
`mpf(Q_50_DIGIT_STR)` half lives here.

## 2026-11-20 -- owner selected ALL FOUR options; option 1 (identification) is DONE

Put to the owner as four options; the answer was all four. Sequencing finding
recorded first because two of them interact: **option 3 (close the input
ceiling) must land before option 4 (refresh)**, since closing the ceiling moves
the values a refresh would write, so refreshing first means refreshing twice.
Option 2 (binding shape) touches none of the same files and runs in parallel.

### Option 1 result (READ-ONLY; no producer run, no witness written)

[`computations/audits/exposed_witness_identification.py`](../computations/audits/exposed_witness_identification.py),
write-up `docs/audits/2026-11-20-exposed-witness-identification.md`.

| surface | producers | witnesses >50 digits | coarse (no-op) |
|---|---:|---:|---:|
| A  wedderburn trio / q_dimension | 77 | -- | -- |
| B  q_int( | 142 | -- | -- |
| **A u B -- the LANDED fixes (option 4)** | **182** | **88** | 33 |
| C  mpf(Q_50_DIGIT_STR) -- the ceiling (option 3) | 811 | **461** | 134 |

A u B and C are disjoint by construction; without the exclusion C is 498, so
they overlap on 37. 3625 tracked witnesses, 4773 scanned .py.

**Option 4 is 88 witnesses, not 243.** The 243 was a whole-repo count by a
different predicate two months ago, before either fix landed. 33 further
exposed witnesses are too coarse for the fix to show, so refreshing those is a
no-op diff.

**434 witnesses (12 %) record no producer at all**, plus 8 recording an
untracked one. No triage of this shape reaches them; `scriptFile` would have to
be backfilled at the producer first. Neither cleared nor implicated.

### I quoted option 3's cost to the owner WRONGLY, and it is corrected here

Option 3 was put to the owner as "`constants.py` + `wedderburn.py` plus the
consumers that serialize at 60". Measured: **809 producers call
`mpf(Q_50_DIGIT_STR)`**, and **486** of them back a witness fine enough for the
cap to show. That is ~6x option 4 and is not a two-file change. Re-put to the
owner with the real figure rather than started.

### Two things I had wrong about the ceiling itself

- **The `*_MP` family is NOT truncated at 50.** `Q_MP = q_at(_DPS_DEFAULT)` with
  `_DPS_DEFAULT = 70` since `14a9e822427`, and the other ten derive from it
  inside `workdps(70)`. Referencing an `_MP` constant is the full-precision
  path. This bean's own line-60 item should be read as naming the
  `mpf(Q_50_DIGIT_STR)` channel specifically, not the `_MP` family.
- **`pyhecke.wedderburn._DPS_FLOOR = 50` is a FLOOR, not a cap.** `_wdps()`
  returns `max(mp.mp.dps, 50)`, so it raises precision when ambient is low and
  never lowers it -- which is exactly why the ambient sweep is flat at
  1.158e-51 across dps 15/50/70/100. No change to it is needed and it is not
  part of the ceiling.

So the ceiling is ONE channel: `mpf(Q_50_DIGIT_STR)`. `Q_50_DIGIT_STR` itself
must NOT be changed -- its name is its specification and 1216 files import it;
the fix is to move value-consumers onto `Q_MP`, which is already 70 digits.

### Two blind spots in my own audit, found by running it

Both in the detector, both fixed before commit, both recorded because the
audit's numbers would otherwise read as corpus facts.

1. **Family C measured the wrong thing** -- it keyed on `\b[A-Z][A-Z0-9_]*_MP\b`
   (not a ceiling, see above) and that regex cannot match `Q_50_DIGIT_STR`,
   which does not end in `_MP`. The one real channel was invisible to it:
   401 -> 811 producers, 264 -> 461 witnesses on the fix.
2. **The auditor counted itself** -- it names every family-A function in its own
   `A_FUNCS` tuple, so the derived calibration read 96 against 95 and the run
   refused to print. Excluded by path now.

A first version over-matched **6x** (1519 candidates) because its one-hop rule
flagged any producer importing `q_parameter`, which DEFINES `q_int` -- exposure
to the module rather than to the fix, 2463 of 4773 producers. Direct calls only.

The calibration is a **derived identity**, not a band: the audit's "124 files"
is whole-repo (132 = 23 fsh-guts/deprecated + 10 docs/audits prose + 99 live
code), this scan excludes the qou-mass mirror (3) and tools/sage-examples (1),
so it must read exactly 95 -- asserted, exit 2 on a miss. Per taxonomy row 45,
an audit that self-certifies its calibration cannot find its own blind spot;
both of the above were caught by that assertion or by use.

Bounded scope gap, stated because it is checkable: a second computations tree
exists at `folio/quantum-observable-universe/computations/`, measured at **2**
.py files and **2** witnesses. A gap, not a tree.

## 2026-11-20 -- option 3 CLASSIFIED, deliberately NOT swept

`docs/audits/2026-11-20-q50-digit-cap-classification.md`,
`computations/audits/q50_digit_cap_classify.py`.

**The fix direction is proved.** At mp.dps 120 against an independent
`q_at(110)` solve: `mpf(Q_50_DIGIT_STR)` sits 1.91571e-50 away, `Q_MP` sits
6.97057e-72 away -- strictly more correct by 2.75e21, so ASK-OWNER exemption 1.
`Q_50_DIGIT_STR` must NOT change (its name is its spec; 1216 importers); the fix
is at the consumer.

**Why the sweep did not run.** 809 files contain the text; 6 are prose-only;
**803** are real call sites; and **206 of those want 50 digits DELIBERATELY** --
**159 emit an artifact whose own NAME says `50dps`**, so re-pinning their q to
70 digits makes the name a lie while the run still exits 0. A sed would have
corrupted them silently. 589 fixable, 8 with no import to extend; of the 589,
**322** back a witness fine enough for the change to show.

**A figure of mine is WITHDRAWN: the "6 of 6 MOVED".** It compared
patched-vs-committed, so it charged environment churn to the patch -- installing
`pyhecke_native` strengthens the recorded `environment` block and the producer
announces it on stdout. The tell: one of the six, `chi_at_q0_via_matrix_m_mpfr`,
is **prose-only** and never calls the pattern, so it could not have moved from
the substitution. With a control arm in the SAME environment (unpatched -> A,
patched -> B, compare A vs B) the sample completing both arms is **1 MOVED /
1 IDENTICAL**. n = 2. No rate is claimed, and the earlier one should not be
quoted.

**Environment, because it gates every measurement here.** A bare container runs
none of these producers: `sympy`/`numpy`/`scipy` absent (the first sample's five
"IDENTICAL" were rc=1 `ModuleNotFoundError` in 0 s, reported as agreement by a
verdict that never required a successful run -- a verdict must be unreachable
when the run failed); `mpmath` 1.3.0 under `python3` against a corpus needing
1.4.x; `pyhecke_native` not on PyPI, but `maturin build --release` in
`tools/pyhecke-native/` works and gives a cp311 wheel. **171** capped producers
reference it.

**Next, in order:** (1) fix the patcher for parenthesised multi-line imports --
it is why 7 of 10 A/B candidates read UNPATCHABLE, a harness limit not a corpus
fact; (2) A/B a real sample of the 322 with the control arm; (3) sweep the
fixable set EXCLUDING the 206, in reviewable batches, each with its witnesses
refreshed in the same commit. The 206 keep their pin; any one of them being an
accident is a per-file judgement, never a sweep.

## 2026-11-20 -- option 3 SWEPT (588 files) and PARTIALLY refreshed (97 of ~588)

Owner: "Fix any identified issues" / "Go". PR #8560, commits `e925b93b8fb`
(source), `9381528d263` (witnesses).

**Applied.** `mpf(Q_50_DIGIT_STR)` -> `Q_MP` in **588** consumers; the **207
deliberate** pins left alone (159 emit an artifact whose own name says
`50dps`); 1 refused (`borromean_convention_by_evaluation.py`, no ImportFrom to
extend). Three gates, all green on 588/588, any failure reverting the batch:
all parse; zero carry `<alias>.Q_MP`; zero retain a residual call -- checked
through `code_only()`.

**Mover rate 10/20 = 50 %** (A/B, control arm in the SAME environment).
Refresh so far: **97 witnesses rewritten, 61 payload-changed (63 %)**, 36
provenance-only.

### THE REFRESH IS PARTIAL AND THIS IS THE DEBT

~440 producers now carry `Q_MP` in source while their committed witness still
holds the 50-digit value -- genuine `scriptHash` staleness, created
deliberately by this sweep. The run's last checkpoint is 100/589
(ok=82 fail=7 timeout=11) and it was stopped partway into the next 50. The tail
is long-compute: producers past ~100 hit the 45 s budget steadily, which
AGENTS.md says to claim as a bean rather than force. **Next agent: resume the
refresh from ~producer 150 of
`q50_digit_cap_classify.py --emit <dir>`'s fixable.txt ordering.**

### A PATCHER BUG THAT ACTIVELY CORRUPTED FILES, caught by the control arm

The call prefix is a MODULE ALIAS and must be CONSUMED. A pattern allowing only
`mpmath.` or bare matches the `mpf(...)` SUFFIX of `mp.mpf(...)` and rewrites it
to `mp.Q_MP` -- `AttributeError: module 'mpmath' has no attribute 'Q_MP'` at
import. Measured distribution of the 871 sites: **`mp.` 661, bare 197,
`mpmath.` 10, `_mp.` 3** -- so it broke **76 %**. It surfaced as 14 of 20 A/B
candidates failing their PATCHED arm while their CONTROL arm passed. Without
the control arm this would have been read as the corpus being fragile.

### Four measurement figures of mine, all withdrawn

1. option 3 costs "two files plus consumers" -> **486 producers**;
2. "6 of 6 MOVED" -> environment contamination (the tell: one of the six is
   **prose-only** and never calls the pattern);
3. "the patcher fails on parenthesised multi-line imports" -> **invented, not
   observed**; 588 of 589 imports are SINGLE-line and the real cause is a
   trailing `# noqa: E402` defeating a `$` anchor, hitting 535 of 589 (91 %);
4. exposure family C keyed on `*_MP` -> that is the FULL-precision path
   (`Q_MP = q_at(70)`) and the regex cannot match `Q_50_DIGIT_STR` anyway.

### Environment, checked rather than waved past

The refresh records mpmath 1.4.1 / python 3.11.18. That is a CONVERGENCE, not a
deviation: `tools/qou-substrate/pyproject.toml` declares `mpmath>=1.3,<1.5` and
the committed corpus already records **1.4.1 on 1505 witnesses against 976 at
1.3.0**. Payload figures mask the environment block, and the 50 % rate is
attributable to the q change because both A/B arms ran under 1.4.1.

A bare container runs none of these producers: `sympy`/`numpy`/`scipy` absent,
mpmath 1.3.0 too old, `pyhecke_native` not on PyPI (`maturin build --release`
in `tools/pyhecke-native/` works; **171** capped producers need it).

## 2026-11-20 — the two ratchet regressions were NOT the sweep; both producers fixed

Both raw-float64 REGRESSED entries after the 70-digit q sweep are closed. Both gates green (ratchet exit 0, 0 NEW / 0 REGRESSED, drained 78 files / +7,548 fields; padding exit 0). Commits `568693ba12c` (producers) and `da44c4efb5a` (221 witnesses).

**The ratchet counts only NONZERO raw floats.** In both files the float64 was always present and merely masked by the fields being exactly 0.0, so neither 'regression' was introduced by the sweep. A 3 -> 6 on this gate can mean 'three zeros became nonzero', not 'three new float64 paths'.

### probe_d_dressing_is_proton_net
Five serializations used `float()` beside neighbours using `mp.nstr`; now `_precision.fmt`, and the assertions pass strings per `add_assertion`'s own docstring contract (qou-t0rf). Raw floats 7 -> 0.

TRAP, and I got this wrong first: the `binding_candidate_subpercent` failure is **not** the q fix. Control arm (pre-patch source, same container) fails identically. The cause is import-cone drift over 4.5 months — `Delta_tr` moved **4.047x** (0.59517 -> 0.14705) through `tr_m_atom_via_transfer` (the module AGENTS.md already names as THE drift culprit), carrying `B_cand` with the identical ratio while `h`, `net_p`, `net_n`, `abs_delta_net` are unchanged to the last digit. Comparing every recorded quantity by ratio is what isolated it: the two that moved share one factor, and the six that did not bound the cause.

### habiro_q_difference_fourier — a provably-wrong pole classification
`sp.simplify(den.subs(u, zeta)) == 0` is a heuristic zero-test that leans on mpmath, so its verdict flipped with 1.3.0 -> 1.4.1. It had the pole structure **backwards**: pole at d=4, none at d=8. `den_p = 4u^18(u^4+1)^2` gives `u^4 = +1` at zeta_4 (value 4, no pole) and `u^4 = -1` at zeta_8 (value 0, genuine pole). Replaced with **exact cyclotomic divisibility over Q** — zeta_d is a root of a rational polynomial iff the d-th cyclotomic polynomial divides it, by polynomial remainder. Deterministic, no floats, agrees with the hand factorisation. The refreshed witness is CORRECT; the committed one was WRONG.

Also `complex(sp.N(expr, 30))` computed at 30 digits then cast to float64, discarding everything past ~16: d=5 now carries 61 significant digits. Raw floats 24 -> 0. Two hardcoded narrative facts had gone stale — the quoted `|tr_M(p)|=0.6614`/`|dtr_M|=1.5612` (live 0.25 / 0.4330) and a pole asserted at zeta_4 from 'D(u)=4u^19(u^2+1)', which is **not** the live denominator; both now derived from the computation.

### 8 near-match assertions do not reproduce — and the sweep is NOT the cause
Across the 221: 72 moved only below 1e-9 (the intended gain), 12 only in near-zero residuals, 38 material, **8 flipped pass -> fail**. All eight are tightness claims (`sub_ppm`, `residual_under_10ppm`, `S_near_1_plus_hsq`, `ratio_near_qfact5`, `gap_is_sub_ppm`, `deuteron_dressed_subpercent`), six under `habiro/` — the shape of a near-match holding only at 50 digits. Control armed all eight: **7/7 testable fail identically without the patch** (nastokes will not run pre-patch here; inconclusive). **No anti-fit conclusion drawn.** What stands: eight committed sub-ppm claims do not reproduce, for reasons predating this branch — container move (mpmath 1.4.1, python 3.11.18) and/or cone drift, not separated per-witness.

METHOD NOTE (cost me two false claims this session): 'payload-changed' is a useless metric for a precision sweep — 93% of 221 changed, almost all at digit 51. And a relative diff on a residual whose baseline is ~1e-50 reads as 1e+8. Mask timing fields, exclude near-zero baselines, and count **assertion flips**; that is the signal.

**Open decision handed to the owner:** the content block `mass-theory/deuteron-binding-dressing-proton-net.md` asserts +0.12% of AME2020 twice and declares this producer's witness as its source; that witness now reads -75.25%. Not touched — a claim change is not a precision fix.

## 2026-11-20 (C) — the 4.047x Delta_tr move is an OWNER-RULED CORRECTION, not drift

Answered, and it corrects two of my own claims from earlier today.

**Retracted:** I attributed the move to `806d5146227` (2026-11-15, weak chirality) on the strength of `--stat` showing '289 insertions, 0 deletions'. **That commit is a SHALLOW BOUNDARY commit** (it is in `.git/shallow`), so the whole-file-added diff is a fetch artifact. The file was not created then. TRAP: in this clone, `git show --stat <boundary-sha>` reports every file it touches as newly added. Check `.git/shallow` before reading an add as an add.

**The real cause, from the module's own docstring and then the ruling commit:** `atom_braid_word_3A` switched to the interleaved Borromean intra word on **2026-09-05** (`7db032fb48`, owner ruling, bean `qou-hu1f`). `nucleon_gen_chains` commented its B_3 confinement letters as `(sigma_0 . sigma_1^-1)^3` and returned them **bucketed by generator**, so consumers emitted `sigma_0^3 sigma_1^-3`. sigma_0 and sigma_1 do not commute, so that is a **different element of H_3(q)** — 82 % away at q0, where the interleaved word matches the Lean closed form to **5e-60**.

So the pre-2026-09-05 Delta_tr was computed on the **wrong object**, not merely an old one. The `grouped` intra_order path survives, so every published number stays reachable.

**The live value is corpus-consistent, checked three ways rather than assumed:**
- `tr_m_atom_via_transfer` cross-checks `tr_M^atom(D)` against the INDEPENDENT Hoefsmit witness (`atomic-tr-m-mpfr-50dps-proton`, `0.15196833920423160759266569775106`) and passes — and *refuses* a cross-pin reference (q0Value is the proton pin).
- 16 witnesses carry the live Delta_tr against 1 straggler (refreshed in `e8eeb61cfe5`).
- The module's own two assertions are green.

**Stale figure to not repeat:** the module docstring still claims 'tr_M^atom(D) ~ 0.388 (matches the #2080 canonical_tr_m_via_branching value)'. Live is **0.15196834**. AGENTS.md records this quantity as having moved 0.388 -> 0.575; it has now moved again. The module's *assertion* is fine — it compares against a witness, not against the docstring — so the docstring is unguarded prose. 404 files reference `atom_braid_word_3A`.

## 2026-11-20 (B) — magnitude comparison withdrawn, no replacement asserted

`e8d6c9d6374`. `mass-theory/deuteron-binding-dressing-proton-net`: the two `+0.12 %` sites and the `+11.99 %` beside them are withdrawn with the (C) evidence cited inline; a 2026-11-20 `authorNotes` status entry supersedes the 2026-07-04 one (kept as a dated record). The live chain reads **-72.33 % undressed -> -75.22 % dressed** — the dressing now makes the deuteron *worse* — recorded as a measurement, NOT adopted as the block's claim, because that is a re-derivation rather than a renumbering.

`computation.status` **verified -> failed**; the schema is explicit ('script ran, witness does NOT match expected values') and `check-computation-status.py` went 1 disagreement -> 0. Unaffected: the proposition (stated for ANY Delta_tr) and its Lean.

Render-QA preflight battery GREEN (11 checks). The pipeline render is **unavailable** here — the platform is a mounted copy, not a checkout — so the .md is NOT machine-render-validated; stated rather than implied. qa-sweep loads at pin `82b3899` (contra `qou-4jhp`, which reports it failing at `b61e856`) but cannot write sidecars in this container; the committed sidecar is now legitimately stale against the edit, and the attestations file it extracted carries only the OLD field hashes, so nothing attests the new prose.

**next** (D) refreshing the 62 sweep producers still stale by scriptHash — background, ~3.8 h ETA. Scope correction: I told the owner '~100'; the measured figure is **62**. Corpus-wide staleness is far larger (511 distinct stale producers, 472 of them outside the sweep) and is NOT in scope here.

## 2026-11-20 (D) — ENVIRONMENT PROVENANCE: a refreshed witness can move 8 orders unattributably

`759b857c454` reverts `computations/fusion-process-joint-h15-lp.witness.json`, committed in `5428c9c053e`. This changes how the rest of D must be committed, so it is the entry to read.

**What happened.** Three assertions flipped and my commit message said only 'gates green':

    initial_split_multiplicativity   4.24682e-10 (tol 1e-8)  ->  0.127464
    final_split_multiplicativity     2.51527e-9  (tol 1e-8)  ->  0.509668
    active_support_invariant         7, expected 7           ->  6, expected 8

Eight orders on a multiplicativity residual is not a precision effect.

**The sweep is NOT the cause** — control arm byte-identical (0.127464 / 0.509668, both failing). That is **8 of 8** control arms this session exonerating the q patch. The pattern is strong enough to state as a rule: *on this branch, assume a moved witness is NOT the patch until a control arm says otherwise.*

**RETRACTED diagnosis (mine).** The producer tries clarabel (pyhecke_native) and falls back to scipy when absent, and clarabel was not importable — a textbook 'producer branches on what is installed'. I took that for the cause. Installed clarabel 0.11.1 and re-ran with the backend genuinely recorded `clarabel`/`clarabel-mpfr`: **results UNCHANGED**. Not the solver.

**TRAP worth keeping:** in this container `pip` is **python3.13**'s while `python3` is **3.11.18**. `pip install X` reports success and `python3 -c 'import X'` still fails; it also resolves cp313 wheels. Use `python3 -m pip`. This cost me a wrong 'not installable' conclusion on SnapPy too.

**The residual cause is environment provenance.** This container is python 3.11.18 / mpmath 1.4.1 against the witness's 3.11.15 / 1.3.0, and `pyhecke_native_build` moved `110b330d42788fa0` -> `930c010e26215e56` because I rebuilt the extension this session. mpmath cannot be downgraded to test while the refresh is mid-run and using it.

**Consequence for how D finishes — the commit gate.** A refreshed value I cannot attribute, that moves a result materially, does not belong in the corpus. The remaining ~50 are to be committed only when the move is EITHER (a) below 1e-9 — the intended precision gain — OR (b) attributable, as probe_d's 4.047x was to the 2026-09-05 word ruling and cross-validated against the independent Hoefsmit witness. Anything else is flagged for a canonical-environment re-run, not committed. Bulk-committing D's output is no longer appropriate.

**Scope, measured not assumed:** exactly **1** of the 221 in `da44c4efb5a` carries LP/SDP dual fields — `probes/collision-gradient-lagrangian-probe` — and it is **sound**: every assertion passes both ways and its `primal_obj`/`dual_obj`/`y0_star` moved only at the ~50th digit (`…089723648607` -> `…088136197499`). No other committed witness is implicated.

Known D skips: `atomic_chirality_residue` (timeout 420s), `fitted_ideal_low_isotope_calibration` (rc=1, 'cannot create mpf from None' — real producer defect, pre-existing), `m_tau_complex_volume_search` (SnapPy absent).

## 2026-11-21 — D died TWICE at the turn boundary, not in a probe; relaunched harness-tracked

**The refresh was never 27/78-complete — it was 27/78-dead.** Measured: no `python3` process, log silent for 39 minutes, no `/tmp/refresh4_result.json`. Relaunched over the remaining 52, and it **died again at 6/52**. Both deaths looked like probe failures, because the log's last line was mid-producer each time and on a *different* producer (`gamma_gamma_isospin_composition_rule_probe`, then `particle_gram_bond_locality_probe`).

**The timestamps settle it. Both deaths coincided with the turn ending.**

| death | log last written | last tool call that turn |
|---|---|---|
| 1st, 27/78 | 19:19:09 | ~19:19 |
| 2nd, 6/52 | 19:59:27 | ~19:59 |

Cause: the driver was launched as `nohup python3 -u … &` **inside** a `run_in_background: true` Bash call. That forks and the launcher exits at once, so the harness tracked the *wrapper* and the real work was orphaned with nothing holding it through container idle. The completion notification arriving seconds later saying `exit code 0` was the wrapper succeeding — and reading that as "the refresh finished" is how 27/78 got recorded as a completion in the first place.

**Relaunched correctly**: the compute passed to `run_in_background: true` **directly**, no `nohup`, no `&`, so the harness owns it and the notification will be about the compute. Recorded as a TRAP in `.claude/agent-memory/compute-precision-auditor/measurement-hygiene-traps.md` (`d34f5008caa`) with a pointer in that agent's `MEMORY.md`.

**What saved the run is that the driver is STATELESS.** It baselines every candidate against `git show HEAD:<file>`, not an in-memory snapshot, so a resume re-derives verdicts rather than trusting the dead run's. Two deaths therefore cost coverage, not correctness. A driver holding its baseline in memory would have had to start over — or worse, would have committed verdicts computed against a reference that no longer existed.

**MERGED MAIN FIRST, deliberately** (`73854df6192`, 131 commits). The gate baselines against `HEAD`, and main had moved **67 witnesses** since the merge base, so running on the pre-merge reference would have produced verdicts against the wrong baseline. Measured before merging: main changed **0** of the 52 remaining producers, so the merge was safe for the refresh itself.

### Landed this pass

| commit | what |
|---|---|
| `86d22df14d6` | 3 witnesses past the gate (worst `2.81e-34`, `0`, `0`; no flips), each re-verified independently of the driver |
| `73854df6192` | merge of main; 3 conflicts resolved — see below |
| `1d993f366ce` | `qbeta-mn-mixed-base-d-cells` re-run forced by that resolution; KEEP at worst `2.125e-49` over 19 fields |
| `960fdde658b` | `markov_normalisation_convention_span_probe` **could not run at all** — fixed |
| `d34f5008caa` | the `nohup` TRAP in agent memory |

**The merge conflict worth recording.** `qbeta_mn_mixed_base_d_cells_probe.py`: main renamed `derived_masses._q_0 → _q_0_muon` **and** switched the proton pin from `Q_MP` to `mp.mpf(Q_50_DIGIT_STR)`. Resolved by taking one half from each side, measured rather than guessed — **both** names still exist in `derived_masses`, so main's rename was a preference and not a break-fix, and it was taken; but `Q_MP` carries **90** significant digits against `Q_50_DIGIT_STR`'s **50**, agreeing only to `1.9e-50`, and with `OUTPUT_DPS = 60` a 50-digit input pads digits 51–60 of every serialized result — the float64-padding defect one order up. `Q_MP` kept under AGENTS.md exemption 1. The re-run's gate verdict confirms the reasoning quantitatively: worst move `2.125e-49`, which is the expected ~10× amplification of a `1.9e-50` input difference, so the diff is precision at digit 49–50 and touches no physics. **Scoped to that one file — NOT swept corpus-wide**, which needs the owner.

**The producer that could not run.** `markov_normalisation_convention_span_probe.py` raised `UnboundLocalError: cannot access local variable '_qbeta_e0'`. Root cause is a Python scoping trap, not anything numerical: `_qbeta_e0` is imported at module level (line 98), and #8590 added a **function-local** re-import at line 205 inside `main()` (lines 125–270). A local `import X as name` binds that name as a local of the *entire* enclosing function, not from the statement onward — so the use at line ~178, twenty-seven lines *earlier*, stopped resolving to the global. Confirmed by AST, not by eye. The line-205 statement was wholly redundant (line 98 already does the identical `sys.path` insert and import) and was removed.

**That fix changes no number, and that is measured.** Re-running the repaired producer and gating against `HEAD` gives worst relative move **0.000e+00 over ZERO moved fields**, `allPassed` `True → True`. So the committed witness was correct all along: the bug made the producer *un-runnable* without invalidating its recorded output, which is why nothing downstream had noticed.

### Still open

- **47 producers remain** (`/tmp/refresh_todo_r2.json`), the two expensive `gamma_gamma_*` last.
- **`hbar_q_order_of_binding_observables_probe` gated out at worst `1.33e+01`** — a 13× move, not rounding. Correctly refused: the gate cannot distinguish a real upstream change from an environment difference at that size, so the committed witness stands. Not diagnosed.
- **`precision-gates.sh --changed` still owes a clean pass.** It was **SIGTERM'd (exit 143)** by my own 400 s timeout while CPU-starved by D — it never passed, and no commit has claimed it did.

### 2026-11-21 — CORRECTION to the entry above: the `1.33e+01` gate-out is stated against a BASELINE THAT NO LONGER EXISTS

The "Still open" list above records *"`hbar_q_order_of_binding_observables_probe` gated out at worst `1.33e+01` … Not diagnosed."* **That verdict is not re-checkable as stated, and I wrote it twenty minutes after the fact without noticing.**

| event | time |
|---|---|
| the `1.33e+01` was measured (`refresh5.log`) | 2026-11-20 **19:59** |
| the merge of main landed (`73854df6192`) | 2026-11-21 **02:29:50** |

So the gate compared the fresh run against a **pre-merge** `HEAD`, and main has since moved **67 witnesses and 87 Python modules** under `computations/`. The number is a verdict about a reference that was replaced six and a half hours later. It may be larger, smaller or absent now.

**And nothing will re-measure it**: the probe is at index 1 of the resume list, so it was already verdicted and is **not** in `refresh_todo_r2.json` (the 47 D is currently working). It would be silently left as a dangling "open item" pointing at a dead baseline.

**What the diagnosis did establish, and it is read-only so it is safe alongside the running refresh.** The producer's own source is **unchanged** on main since the merge base, and so are the two numeric modules in its direct import cone — `b_over_a_evaluator.py` and `tr_m_atom_via_transfer.py`. That matters because `tr_m_atom_via_transfer` is the module AGENTS.md names as *the* import-cone drift case (it moved `tr_M_atom` 0.388 → 0.575, 48 %, while its caller's source was byte-stable). So **direct cone drift is ruled out** as the cause of the 13×. It does not rule out a *transitive* change — `derived_masses.py`, `canonical_mass.py` and `codata_2022_source.py` are all among the 87 — nor an environment difference, and the gate by design cannot separate those two.

**Deliberately not run.** Re-running the producer now would write a witness into the working tree, and the refresh driver scans `git status --porcelain` after every producer and would gate my file as its own output. Queued instead: re-measure `hbar_q_order_of_binding_observables_probe` against the **post-merge** baseline once D finishes, and only then diagnose.

Also logged by D-r2 and subject to the same caveat going forward (it is post-merge, so this one is sound): `probe-d-symbolic-prospects` gated out at worst `1.81e-03`.

### 2026-11-21 — the value gate was BLIND to provenance regression; found by following a producer's refusal

`97f6f00912e` — [`computations/audits/witness_environment_regression_check.py`](../../computations/audits/witness_environment_regression_check.py), `--selftest` **6/6**.

**The gap, and it is in my own gate rather than in the corpus.** The refresh gate keeps a witness when nothing numeric moved, and to answer that question at all it must mask the fields that change every run — `computedAt`, `durationMs`, `commitSha`, and **`environment`**. Masking `environment` is correct for the *value* question and wrong for the *provenance* question: a witness regenerated in a weaker container can be numerically identical and still record **less** than the file it replaces, and the gate then says KEEP.

`qou_substrate.witness._check_environment_regression` already guards the write path, and its own message states the stakes — *"the numbers can be identical while the provenance silently degrades."* But it is **warn-only by design** and prints to stderr, and the driver reports only `last[-1][:110]` of a **non-zero** run, so the `bits` list is truncated away and a run that exits 0 never shows it at all. The new check reads the committed block out of git and compares directly, so the answer does not depend on catching a warning.

**How it surfaced.** `two_nucleon_binding_law_comparison_probe` exited rc=1 with `⚠ environment: … records LESS than the witness on disk`. First hypothesis — a missing library — was **wrong**: this container has clarabel 0.11.1, mpmath 1.4.1, numpy 2.4.6, scipy 1.17.1, sympy 1.14.0, pyhecke_native 0.9.0, and `cvxpy` is recorded `absent` in all 8 witnesses that mention it, so absent is *correct*. The real cause is a **version downgrade**: that witness was written under **python 3.13.16 / numpy 2.5.3** and this container runs **3.11.18 / 2.4.6**.

**Measured across the queue: 7 of the 47 remaining producers have committed witnesses written under python 3.13**, so refreshing them here downgrades both keys — invisible to the value gate.

| recorded python | witnesses |
|---|---:|
| 3.11.15 | 27 |
| (none recorded) | 7 |
| 3.11.18 | 6 |
| **3.13.16 / 3.13.18 / 3.13.12** | **4 / 2 / 1** |

**A CORRECTION OF MINE, and the trap worth keeping.** `python3.13` (3.13.18, with *newer* numpy 2.5.3 and scipy 1.18.1) **is** installed here, so rerunning those 7 under it looks like the fix. I checked their import cones and concluded **2 of 7** need neither `sympy` nor `pyhecke_native` and were therefore "py3.13 safe". **That is the wrong instrument.** `capture_environment()` records a **fixed package list** read from installed **metadata** and **omits** what is missing — it does not record what the producer imports. Under 3.13 here neither library has metadata, so both keys would be **dropped**, and a *stripped* key ranks worse than a *downgraded* one. Those two witnesses record both libraries precisely because both are installed under 3.11. So **no producer can move to 3.13 without installing sympy and pyhecke_native there first**, and nothing was installed mid-flight.

**Calibrated, not self-certified.** The selftest asserts six cases on real recorded blocks: the measured downgrade fires, the strip trap fires, `cvxpy` installed→absent reads as a downgrade (matching `witness.py`'s own sentinel, where `absent` orders below every version), absent→installed reads as a *repair*, and a pure upgrade and an identical block both do **not** fire. The last three matter as much as the first — an audit that only demonstrates its positives is how a 45 % undercount shipped behind a hardcoded-`True` calibration elsewhere in this corpus.

**First live use confirms it discriminates direction**, which selftest alone cannot: of the five witnesses committed since, every one reports an **upgrade** (`mpmath 1.3.0→1.4.1`, `python 3.11.15→3.11.18`, `pyhecke_native 0.4.0→0.9.0`), not a regression. A checker that fired on everything would be useless here, where most of the queue legitimately upgrades.

**Two producer refusals in the same window, neither a defect** — both guards exiting non-zero by design, which AGENTS.md records as *"a non-zero exit is not a defect"*: `qbeta_ladder_verification_1ppq` (*"Run its producer first."* — a witness dependency it will not fabricate), and the environment guard above.

**Process change for the rest of this refresh:** every batch is verified against **both** gates before commit, not the value gate alone.

### 2026-11-21 — D COMPLETE; both deferred items closed

**D finished for real this time**: `DONE wall=1504s kept=32 gated_out=9 fail=5 timeout=3`, and `/tmp/refresh6_result.json` exists — that file, not the completion notification, is the signal that distinguishes a finish from the two turn-boundary deaths above.

**Landed: 34 witnesses** across 10 commits, every one verified against **both** gates independently of the driver. Refusals came from three distinct reasons, so neither gate is rubber-stamping:

| reason | count | examples |
|---|---:|---|
| value move over 1e-9 | 8 distinct | `qbeta-habiro-tower-1ppq` **4.50e+04**, `qbeta-sa-qa-chain-gamma` **4.70e+02**, `qbeta-ohtsuki-kappa-vs-ck` 1.49e-01, `two-nucleon-binding-law-comparison` 1.00e+00 **FLIP** |
| **provenance regression** | **3** | `qbeta_per_block_chi_borromean_closed_forms`, `shell-binding-transfer-matrix`, `gamma-gamma-nn-pn-selection` |
| producer guard, non-zero by design | 2 | `"Run its producer first."`; the environment guard |

**All three provenance catches passed the value gate at `worst = 0.00e+00` or `6.17e-46`** — i.e. they were exemplary keeps by value and each recorded **three** libraries weaker than the file it replaced. They are 3 of the 7 this container was predicted to downgrade, so the check confirmed a measurement rather than finding an unrelated class.

#### Deferred item 1 — the `1.33e+01` gate-out: real cone drift, and my diagnosis had used the wrong window

`5f5ffd55cc3`. Re-measured post-merge: **still 1.33e+01**, 36 fields, provenance an *upgrade* — so not environmental. **My earlier "direct cone drift is ruled out" was an artifact of comparing against the MERGE BASE (yesterday).** The committed witness was written **2026-09-05** (`commitSha 7082789bfa6`), two and a half months earlier. Over the correct window the whole cone moved: `tr_m_atom_via_transfer.py` **+46/−11**, `b_over_a_evaluator.py` **+20/−4**, the probe itself **+8/−4**.

**The refresh is more correct, which is why it lands** under the gate's attributable clause: the producer confirms the derived floor `c₀(A) = 2^{−A} − 2^{1−2A}`, and the fresh run sits closer to the exact rational — `A=2` err `1.01e-09 → 6.25e-11` (16× tighter), `A=5` `9.41e-09 → 2.40e-10` (**39× tighter**). Closed form unchanged, `allPassed` still True.

**The interpretive moves are large and are flagged, not buried**: classical share at q₀ `4.88 % → 69.96 %` (⁴He) and `22.46 % → 85.01 %` (D). Consumers checked first: **no content block** reads this witness, and the two sibling probes naming `classical_share_percent` both **recompute** it rather than reading the file. But `classical_floor_derivation_probe`'s docstring *cites* the finding as *"confirming it at `A = 5` to 9e-9"* — exactly the figure the refresh tightens — so that was corrected to `2.4e-10` inline.

#### Deferred item 2 — `precision-gates.sh --changed`: exit 1, and it is NOT this branch's

One blocking failure, the **q0-anchor refill ratchet**: baseline 1463, live 1474, 25 drained, **36 NEW unstamped**. Established rather than argued:

- **zero** of the 36 are files this branch committed (my 35 are all refreshes of already-stamped files — intersection empty);
- the baseline file is **untouched** by my commits and **byte-identical** to `origin/main`'s;
- **zero** of the 36 differ between this HEAD and `origin/main`.

So main's ratchet reads the same baseline against the same live set and is red there too — the *"red on the base branch"* case. Attribution of the two resolvable ones points at `806d5146227`, the **shallow-boundary** commit, whose `--diff-filter=A` attribution is unreliable for exactly that reason; the rest lie beyond the shallow horizon.

**The baseline was NOT regenerated.** The ratchet's own output invites it (*"regenerate the baseline to bank these"*), and doing so would bank the 36 NEW along with the 25 drains — growth. Baselines drain, never grow.

Every other blocking gate reads 0 or PASS (`Q0_FLIP: 0`; both detector selftests pass). The 13 tree-measuring audit witnesses the run wrote were reverted per `qou-v0t8`, as the gate's own banner instructs.

#### Still open

- **8 value gate-outs undiagnosed**, two of them large: `qbeta-habiro-tower-1ppq` at **4.50e+04** and `qbeta-sa-qa-chain-gamma` at **4.70e+02**. Both plausibly the same 2.5-month cone-drift class just established for the 13× — the correct window is each witness's **own** `commitSha`, not the merge base.
- **The 3 provenance-blocked refreshes need python 3.13 with `sympy` and `pyhecke_native` installed**, which this container lacks under 3.13. Nothing was installed mid-flight.
- **5 producers failed and 3 timed out** at the 400 s budget; the timeouts may simply be long compute and need a real budget before any of them is called broken.

### 2026-11-21 — the 4.50e+04 gate-out IS the convention C → D switch, at 1.9e8 gain

`d5cbc0146ee`, [`qbeta_c4_gate_out_is_the_convention_switch_probe.py`](../../computations/qbeta/qbeta_c4_gate_out_is_the_convention_switch_probe.py), **9/9**, exit 0. Scope (a); nothing fitted, nothing wired, no witness refreshed.

**The chain, reproduced rather than argued.** `Q_N1` in the upstream witness `q-beta-operator-valued-N3.witness.json` is `Q_A·cos(α_eff)` with `α = (z−1)·h/2` — so it depends on **`z`, the Markov parameter**, i.e. on the convention. The owner ruled convention D canonical on **2026-08-15**, after the committed witness was written on **2026-06-28**:

| | convention C | convention D |
|---|---|---|
| `z` | `0.499320334184` | `0.612688037146` |
| `α = (z−1)h/2` | `−0.05233612027` | `−0.04048577734` (22.6 % change) |
| `Q_N1 = Q_A cos(α_eff)` | `0.7823911675028` | `0.78286150492739` (**6.01e-4** relative) |

The peel **pins** `c_2 = −1` and `c_3 = −2`, so the entire discrepancy lands on the next free rung at a gain of `1/u⁴ = 1.90023e+8`:

    c_4 from the sha-era upstream : -2.543811724   (HEAD records -2.537865912)
    c_4 from the HEAD upstream    : -114136.1531   (the fresh run recorded -114136.0)

**Convention D reproduces the live `Q_N1` to 2.96e-52**; convention C reproduces the committed one to `3.03e-8`, the residual being the `Q_A` precision difference between the two upstreams. So the move is neither drift, nor environment, nor precision — **a 6.01e-4 move upstream becomes a 44867× move in a recorded "tower coefficient."**

**What is already the corpus's.** `docs/coordination/1ppq-qbeta.md` calls this producer *"form-fitting iterative peel"* (2026-05-31), and `qbeta_habiro_integrality_kill_test.py` states that `c_4`/`c_5` have *"NO scheme-independent empirical value … every recorded c_4/c_5 number presupposes a structural choice at a lower rung (extended-ck imposes c_3 = −2)"*. **This producer is that variant.** New here is the exact cause and the two defects below.

**It is a measured case for a standing warning.** AGENTS.md says the ladder *"must be RE-DERIVED under D, and that is NOT a z-swap"*. This is what a z-swap produces: `c_4 = −114136` where the C frame had `−2.54`, with the integrality claim gone vacuous.

**Defect 1 — the integrality test is RELATIVE, so it goes vacuous as `c_k` grows.** Not found in the corpus. `frac = |c − round(c)|/|c| · 100 < 5` admits **±0.127** at `c_4 = −2.54` but **±5706.8** at `−114136`, so *"c_k is an integer"* carries no information there — and the producer then **continues peeling with the rounded value**, so the next rung absorbs the rounding error. The `1 ppQ ACHIEVED` banner is likewise unfalsifiable: `c_k := (R−1)/u^k` followed by `R /= (1 + c_k u^k)` gives `R/R = 1` exactly, so the residual is zero **by construction** at any anchor — the same inversion AGENTS.md records for `qbeta_ck_cache.py`.

**Defect 2 — found by the probe failing its own first version.** The witness's `commitSha` (`69f7ec22fef`) holds `c_4 = −1.14353678` while **HEAD** holds `−2.537865912`: it was re-committed after that sha was stamped, so `commitSha` does not identify the content at HEAD. AGENTS.md records this class for `scriptCommitSha`; it applies to `commitSha` too, and it is why a gate must baseline against **HEAD**, not the recorded sha. Asserted as a check so it cannot silently stop being true.

**Attribution is NOT available, and saying so is part of the result.** The only commit this clone's log attributes to the upstream witness in the window is `806d5146227`, which **is** a shallow boundary (checked against `.git/shallow`), so the log is truncated there. The values are reliable — both read out of git — but which commit moved `Q_N1` cannot be determined here. **Do not quote `806d5146227` as the cause.**



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## Round-3 note 2026-12-15

Exact-arithmetic or witness-hygiene drain: non-math, but multi-file. Grouped on round-3 card R3-C (witness and exact-arithmetic drains), which asks how much agent time to spend (round-3 sweep, thread "Drain figure and chore backlogs").

## R3-C re-measure 2026-12-15
Not re-measured this round (needs its own detector run or a full re-run); stays todo. See /mnt/project-files/milestone-drain-2026-12-15/r3-slice-02-cards/drains-report.md.

## 2026-12-19 12:30Z re-measure (thread "Find what fixes the CKM CP sign")
I checked hecke_core_legacy.py on origin/main. All nine 2026-09-12 sites are mpf now. The float64 that remains is the transfer-matrix Phi_1 path: `_phi1_from_ordering` (math.log over float64 h, z at :883), `_off_22` (math.sqrt at :1100), `_chain_M22`, `compute_phi1_full`, `atom_mass` and `q_value_beta`. None of these has a live consumer outside the file. The probes use `hecke_core_symbolic._phi1_from_ordering_sym`. `atom_mass` and `_step_chain_22` appear only as a local variable name and in a docstring. So excising that float64 moves no witness or dashboard number. I made no change.

## 2026-12-26 — claimed (thread "Finish mixing and electroweak PRs", coordinator ask)
Moving the remaining float64 Φ₁ transfer-matrix path in hecke_core_legacy.py to mpf: `_crossing_coeff`,
`_phi1_from_ordering`, the A=2 branch of `_phi1_nuclear`, `_M22_S1/S2/S3` + `_off_22`, `_chain_M22`,
`q_value_beta` (E_CROSS_MP). Precision increase only; checked against the exact mirror
`hecke_core_symbolic.compute_phi1_full_sym`. Branch claude/uic-phi1-mpf-2026-12-26.
