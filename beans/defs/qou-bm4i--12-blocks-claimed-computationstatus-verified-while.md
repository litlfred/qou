---
# qou-bm4i
$schema: bean/1.0.0
title: 12 blocks claimed computation.status verified while their witness FAILED — status corrected, the mathematics is not
status: completed
type: task
priority: normal
created_at: 2026-08-23T12:22:58Z
updated_at: 2026-12-27T18:05:00Z
---

MEASURED + FIXED 2026-08-23 (`cd19e98ac8`). This bean tracks what the fix did
**not** do.

`ComputationStatus` is explicit — `"verified"` = witness matches expected values
within tolerance, `"failed"` = it does not — and **nothing compared the two**.
No Zod constraint, no sweep, no CI step. Of 166 blocks marked `verified`, **12**
cited a witness whose own top-level `allPassed` is false.

The status field is corrected on all 12 and a gate now exists
([`scripts/check-computation-status.py`](scripts/check-computation-status.py),
wired into `check-sidecars.sh`). **The mathematics is untouched**, and some of it
needs a real look:

| block | what its own witness says |
|---|---|
| `prop:he4-two-row-dominance` | computes `tr_M(β_⁴He)(q₀) = 0.16097` vs the **0.05534835** the block states, tol 5e-07 — a **factor of 3** — plus 8 more failing assertions |
| `conj:gs-graded-markov-trace-existence` | `tr_M_at_q0_archimedean` fails for **both** proton and neutron |
| `prop:h2-lp-dual-binding` | "H2 binding energy within 5% of observed (no calibration)" fails |
| `prop:gram-matrix-h3-symbolic` | `gram_h3_symbolic_matches_pyhecke` fails |
| `prop:q-beta-c-2-eq-neg-one-structural` | `alpha_q0_matches_probe_n3_witness`: 5.82e-09 against a **1e-30** tolerance |
| `rem:hadron-level-knot-table` | `LP_stable` fails for c14, o16, ne20, si28, ca40, fe56 |
| `prop:mirror-baseline-cancellation` | `slope_10A5_refuted_at_A_ge_5` |
| `conj:binding-qbeta-complex-volume` | `c2_gate`: computed 0, expected 1, tol 0 |
| `prop:markov-trace-axiomatic-closed-form` | `anti_self_reciprocal`, `symmetric_under_q_inv` |
| `prop:deuteron-fusion-frame` | assertions not in dict form; `allPassed` false |
| `prop:y-lambda-cyclotomic-factorization` | `denominator_factors_as_cyclotomic_product` |
| `conj:h2s-angle-s3-braid-holonomy` | the +2.1° residual is not bar-antisymmetric as claimed |

## What each needs, and it is not one job

Three different dispositions are mixed together here, and telling them apart is
the actual work:

1. **The block's stated number is wrong** — ⁴He is the clear case. Either the
   witness is right and the block's `0.05534835` must change, or the producer
   regressed. Either way something in the corpus is currently false.
2. **The assertion's tolerance is unreachable** — `1e-30` on a float pipeline is
   not a physics claim, it is a gate nobody can pass. Per AGENTS.md that must be
   fixed at the producer, **never** by widening the baseline.
3. **The assertion encodes an expected NEGATIVE** — `slope_10A5_refuted_at_A_ge_5`
   reads as "this is refuted", and a refutation that holds should not be an
   `allPassed` failure. That is an assertion-authoring defect, not a result.

Do **not** batch-resolve these. (1) is a correctness bug, (2) is a producer fix,
(3) is a naming fix, and only (1) changes what the paper claims.

## Why it went unnoticed

`status` is author-set metadata that reads exactly like a machine verdict.
Nothing downstream distinguished "an agent typed verified" from "a checker
concluded verified". The gate closes that.

**The semantic half stays open and is not machine-checkable**: `verified` says a
script ran and its own assertions passed — not that the script tested the
proposition the block states. Worked instance in `qou-lrnd`:
`habiro-frobenius-probe` asserts the Galois norm is an integer, while the block's
Lean assumes a constant collapse to a value that appears nowhere in the witness.


---

## ⁴He CLOSED (`a107525051`) — 11 of 12 remain

`prop:he4-two-row-dominance` is fixed end to end: block prose, producer
constants, witness, and status.

**The diagnosis, since it generalises.** Installing the missing scientific
stack and re-running the producer reproduced the committed witness
**byte-for-byte** — so the witness was current and the block stale, not the
other way round. Then, per assertion:

* Hoefsmit characters `χ^λ` **agree** with the old table to 3+ digits;
* only `y_λ` differs, by a **non-uniform** factor of 2.66–4.04.

Non-uniform rules out a normalisation — it is a **different formula**. This is
the `y_λ` / `w_λ` / `w̃_λ` conflation AGENTS.md warns about, caught in the wild.
The q₀ re-pin was also ruled out by arithmetic: 11.5 ppb cannot move a smooth
function of q by 190 %.

**The proposition got stronger, not weaker.** The two-row ratio is not 86.6 %
but **exactly 1** — all 70 partitions with more than two rows contribute 0. The
≥ 80 % claim holds and λ* = (9,3) is unchanged. Only the table was wrong.

**Method worth reusing on the other 11**, in this order:

1. Install what the witness's `environment` block records, then re-run. If the
   producer reproduces the committed witness, the *block* is stale — which
   settles the direction before any editing.
2. Compare assertion by assertion. Which quantities agree pins the fault: here
   χ agreeing and only `y_λ` moving localised it to the weight family in one
   step.
3. Check whether the ratio is uniform. Uniform ⇒ normalisation; non-uniform ⇒
   different formula. Different fixes.
4. Regenerate tables **from the witness**, never by hand.
5. Restore provenance before committing a witness. The first re-run here would
   have dropped `clarabel` and `pyhecke_native` and downgraded mpmath. Building
   `pyhecke-native` from source gave `pyhecke_native_build =
   30fd920c241a54fa`, **matching** the original — so the build is identical and
   nothing was lost.

**On CITED_* constants.** Correcting them is not the banned "widen a baseline to
make a red run green": they are the producer's snapshot of the block's *prose*,
and the check is "does the block still match the computation". Tolerances were
untouched (5e-07 on tr_M, 0.15 on the percentages) and the mismatch was fixed at
its source. If a future case tempts you to move a *tolerance* instead, that is
the banned move.


---

## `conj:gs-graded-markov-trace-existence` — diagnosed, NOT fixed. It is import-cone drift, and it is the documented one.

Second of the 12. Different failure mode from ⁴He, and the answer is "do not
touch this witness".

**First, a near-miss of my own.** The recorded tolerances read `9.2323329` and
`1.0653062`, which look enormous beside a 6.7e-8 difference — I was one step
from reporting a broken comparator. My own display had truncated the string at
9 characters and eaten the exponent: they are `9.232332971861535e-10` and
`1.065306228613167e-09`. The assertions fail honestly, by **72.9x** and
**79.2x**.

**What is actually being compared.** Two independent pipelines evaluate
`tr_M(q_0)`:

    realizer  markov-substrate-realization.witness.json   computed 2026-06-22
    term6     term6-full-pole-sum.witness.json            computed 2026-08-10

Seven weeks apart. They agree to 7.3e-8 (neutron) / 7.9e-8 (proton) against
`AGREEMENT_RTOL = 1e-9`. Both values are stored as float64, whose floor is
~1e-16, so the gap is real arithmetic disagreement, not rounding.

**Re-running the realizer makes it worse, and that is the finding.**

    atom        committed (Jun)   fresh re-run (today)    move
    proton         1.0653062          1.1457597          +7.5 %
    neutron        0.9232333          0.9877437          +7.0 %
    deuteron        (absent)          0.5751722            —

The deuteron's absence is the third failing assertion,
`no_atoms_only_in_term6 = 1`: the June realizer covered 2 atoms, term6 covers 3.

**The producer is byte-identical.** `scriptHash 23130ffe0ffc` in the committed
witness matches a fresh sha256 of `markov_substrate_realizer.py` exactly. So
nothing in the producer changed — something it *calls* did. That is
**import-cone drift**, and it is not a new instance:

    AGENTS.md: "tr_M_atom moved 0.388 -> 0.575 (48 %) because
                tr_m_atom_via_transfer.py, which computes that quantity, changed."

    measured here: term6 deuteron 0.3882864 -> realizer fresh 0.5751722, +48.1 %

Same numbers, same 48 %. The corpus already documents this drift; this witness
is one of its downstream casualties.

**Deliberately NOT committed.** The regenerated realizer witness was restored to
the committed version. Which side is correct is a research question about the
import cone, not a metadata fix, and AGENTS.md measures this class at ~39 %
actionable — re-running is a diagnosis, not a work order. `status: "failed"`
(set in `cd19e98ac8`) is correct and stays.

**One thing here IS mechanically actionable**, separately from the drift: both
witnesses declare `precisionMetadata: {compute_dps: 70, output_dps: 60}` while
storing `tr_M_at_q0` as a **bare JSON float** — 16 significant figures, not 60.
Both producers emit the `raw-float64` warning on every run
(`markov_substrate_realizer`: 7 fields; `probe_he4_...`: 108). So a comparison
advertised at `rtol = 1e-9` is being run on values serialised at ~1e-16, and the
witness's own provenance block overstates its precision by 44 digits. That is
the "carry mpmath.mpf from the source, do NOT stringify the float" rule, and it
is worth fixing before anyone tries to adjudicate the 7e-8.


---

## Precision fix landed (`fb3a4009d4`) — and it UNMASKED the disagreement

The `output_dps: 60` vs stored-float64 mismatch is fixed in both markov
producers. Three things came out of it that the bean should carry.

### 1. It was worse than float64

    q_0 = float(CANONICAL_Q)                                   50-digit -> f64
    u_0 = sp.sqrt(sp.Rational(q_0).limit_denominator(10**12))   -> ~12 digits
    float(sp.N(p_val / d_val, 30))                              30-digit eval
                                                                of a 12-digit
                                                                input, then f64

`limit_denominator(10**12)` is the binding loss — it caps the INPUT, so nothing
downstream can recover it. The witness advertised 60 digits and carried ~12.
Now mpf end to end (Horner over exact `domain="ZZ"` coefficients, `fmt` out),
with `set_compute_dps()` in `main` — without that call the conversion is
cosmetic, since `_precision` leaves `mp.dps` at 15 on import.

### 2. The ratchets caught two of MY attempts

* `mp.mpf(q_parameter.Q)` faithfully lifts a **float64** — `Q` is one — so `fmt`
  padded its binary expansion to 60 digits. The float64-padding ratchet flagged
  it as NEW. Fixed with `Q_50_DIGIT_STR`.
* The mixed-arithmetic audit then caught `AGREEMENT_RTOL = 1e-9` as the last
  float in the path. It is a string now.

Neither was baselined or annotated away. Worth recording because the obvious
"lift it with mpf" move is exactly the trap: **`mp.mpf(<float>)` launders a
float64 into something that reads as high precision.**

### 3. The stale witness was MASKING the disagreement

The precision fix does **not** move the value — mpf agrees with the float64 run
on every float64 digit. But re-running with current inputs does, and the
cross-validation goes from an apparent near-agreement to the truth:

    before (Jun realizer vs Aug term6)   7.3e-08 / 7.9e-08
    after  (both current)                6.53e-02  n
                                         7.02e-02  p
                                         3.25e-01  D

The witness was stale on **three independent axes**, which is why:

    q_0 pin     1.1099785955573347 (MUON) -> proton 50-digit. It predates the
                producer's own switch to canonical Q — the exact staleness the
                producer's comment describes.
    precision   ~12 digits -> 60
    inputs      import-cone drift (deuteron 0.388 -> 0.575, +48.1 %)

So the earlier "they agree to 7e-8" was an artifact of comparing two different
epochs. **Two pipelines that exist to cross-validate each other disagree by 7 %
to 32 %.** That is the real state, it is now recorded, and adjudicating it is
research — not attempted here.

Also newly visible: term6 serialises as `0.3882864240747888000000…`. The
trailing zeros are its own float64 deficit, exposed by the realizer's full
width. term6 is the next producer to give this treatment.


---

## RESOLVED (`cb2e2d0ec2`) — and it CORRECTS what this bean said two entries ago

term6 got the same treatment as the realizer. Same root cause: `Q_0` is
`q_parameter.Q`, a float64, and the load-bearing field went through
`float(complex(sp.N(tr_M_expr.subs(q, Q_0))).real)` — where `sp.N` also
defaults to 15 digits, so the loss was independent of the `float()`.

**With BOTH sides exact, the pipelines agree byte-for-byte at 60 digits.**

    markov_pipeline_cross_validator: PASS
      D  realizer=0.5751722439  term6=0.5751722439  rel_diff = 0
      n  realizer=0.9877436881  term6=0.9877436881  rel_diff = 0
      p  realizer=1.1457596925  term6=1.1457596925  rel_diff = 0

`rel_diff` is **exactly 0**, not merely inside `rtol = 1e-9`, and far past the
~16-digit float64 floor. Two independently implemented pipelines agreeing to 60
digits is a genuine cross-validation result — and it was invisible for as long
as either side was truncated.

### Retracting the "7–32 % disagreement"

The entry above says these pipelines "disagree by 6.5 % to 32.5 %" and calls it
"the real state". **That was wrong**, and wrong in an instructive way: it was
measured with the realizer fixed and term6 still stale. The whole history was
epochs, not mathematics:

    7.3e-08    Jun realizer (muon q₀, ~12 digits) vs Aug term6 (float64)
               — two stale values that happened to land close.
    6.5–32.5%  current realizer vs Aug term6. One side fixed.
    0          both current, both exact. The truth.

Every intermediate reading was an artifact. The lesson is narrower than "check
staleness": **fixing ONE side of a cross-validation makes the comparison worse
before it makes it better, and the intermediate number looks like a finding.**
I published that intermediate as a finding. Do not repeat it — fix both sides,
then read.

### The status gate fired in its other direction, correctly

`check-computation-status.py` flagged `conj:gs-graded-markov-trace-existence`
as "failed but every cited witness all-passed" and I flipped it back to
`verified`. First time that arm has fired. Note this block round-tripped
verified → failed → verified inside one day, and each state was correct when
set — which is an argument for the gate, not against it.

### Score

    ⁴He                          block's number was wrong          FIXED
    gs-graded-markov             staleness both sides              FIXED
    remaining                    10 blocks                         open

Both resolved cases were **stale artifacts**, not mathematical errors in the
framework. That is worth knowing before triaging the other ten: the prior
should be "something drifted", not "the physics is wrong".


---

## 3rd of 12: `prop:h2-lp-dual-binding` — a convention casualty, split out to `qou-wjw8`

Third disposition, and a **fourth kind** of cause beyond the three this bean
started with. Not a wrong number, not an unreachable tolerance, not a
mis-authored assertion — a **convention-frame change**.

H₂ dissociation energy, parameter-free: **4.6231 eV (+3.2 % vs the observed
4.478) under convention C; 0.8645 eV (-80.7 %) under D.** The producer is
byte-identical across the 2026-08-21 migration and exactly one input moves
beyond ppb — `z: 0.49932033 -> 0.61268804`, which is C -> D verbatim. Split to
its own bean because it belongs with the convention-D re-derivation tranche
(`qou-cds1`, `qou-102c`), not with witness staleness.

**Revising the prior recorded above.** After ⁴He and gs-graded-markov I wrote
that the prior should be "something drifted, not the physics is wrong". Two for
two was too small a sample: this one is neither. Better prior, three in:
**assume a mechanical cause, but the mechanism differs each time** — a wrong
transcription, a stale witness, a convention change. What has held all three
times is that the *diagnosis* is cheap (re-run, diff the inputs, see which one
moved) and the *fix* is not.

**Lead for the remaining 9:** `hadron-knot-table.witness.json` is both a
`verified`-but-failing block here AND still on convention C (see the sweep in
`qou-wjw8`). Take that one next — two independent symptoms on one witness.


---

## 4th of 12: `rem:hadron-level-knot-table` — the producer was DEAD. Crash fixed; a decision is owed.

The two-symptom lead paid off, but not the way I predicted. I expected the same
convention story as H₂. It is worse: **this producer has not been able to run at
all.**

    TypeError: no supported conversion for types: (dtype('float64'), dtype('O'))
      hecke_core_legacy.unified_iterative_correction

`_PROTON_G1` / `_NEUTRON_G1` carry `d = -h` as an **mpf** — correctly, it is ℏ_q
— so the first such crossing promotes the running `M` to dtype object, and the
sparse fast path (`sig_sparse.T.dot(M_run.T)`, a float64 optimisation) cannot
consume it. The precision migration did the right thing; that branch was never
updated. Fixed in `da645cf0f3` by branching on dtype and doing object arithmetic
over σ's COO nonzeros, NOT by coercing `c`/`d` back to float.

### The witness was stale on THREE axes, and this is the reason

    q          1.1099785955573347   MUON pin
    z_markov   0.49932033403356124  convention C
    scriptHash 5ef79c35997f         vs current e28a8ee83da5 — producer changed

computedAt **2026-06-17**, two months ago. Nobody could refresh it because the
script raised on import of the first heavy atom. The `verified` status was
therefore describing a run that could not be reproduced at all.

### It runs now, and it is still not practical — measured

    dim   float64      object      slowdown
      8   0.0031 ms     1.4 ms        460x
     16   0.0024 ms     8.6 ms       3630x
     32   0.0056 ms    68.2 ms      12200x
     64   0.0323 ms   565.2 ms     17475x

Three of nineteen atoms in five minutes; ca40 and fe56 are far larger than the
three that finished. My first fix densified σ (O(dim³)) and did not clear the
A=2 atom in ten minutes — keeping the sparsity is a big win and still not
enough. The slowdown is intrinsic to Python-level object arithmetic, so **no
data structure closes it.**

### The decision I did not make

The mixed-arithmetic audit offers `# float64-intentional: <reason>` for exactly
this. Taking it would make the producer fast again. But justifying it requires
knowing what precision `check_frobenius` (`Gx ≥ 0`) actually needs, and that is
a judgement about the pipeline's physics, not plumbing. **Options, for whoever
decides:**

1. Annotate the crossing loop `float64-intentional` — fast, and needs an
   argument that LP stability is not precision-sensitive at ~1e-16.
2. Move the hot loop to `pyhecke-native` (Rust), which is why that crate exists.
   Keeps the precision, recovers the speed, costs real work.
3. Leave it as-is: correct, honest, and effectively unrunnable for A ≥ 4.

Option 3 is the current state, and it is at least no longer a *silent* failure.

### Score, 4 of 12 — four different causes

    ⁴He               block stated a wrong number              FIXED
    gs-graded-markov  staleness on both sides                  FIXED
    h2-lp-dual        convention C -> D casualty               split to qou-wjw8
    hadron-knot-table producer dead since the mpf migration    crash fixed, perf open

Four blocks, four unrelated mechanisms. The "one root cause" hypothesis is dead;
what generalises is only the *method* — re-run, diff the inputs, see which one
moved — and that the `verified` label was load-bearing in every case.


## 2026-08-23 — blocks 5 and 6 of 12 done; both were convention casualties

**5/12 `prop:gram-matrix-h3-symbolic`** — `verified` (unearned) -> `failed`
(correct) -> `verified` (guard repaired). The red assertion was never drift:
the guard compared convention-C Lean entries against a convention-D reference,
and its 0.17218519049094 is exactly the C-D gap. Deeper: the determinant
factors as `-(z-q)^5(qz+1)^5((q^2+1)z-q^3)(q^3z+qz+1)/q^8`, so **convention D
is a ROOT** — the canonical Gram is singular for every q, and the block's
headline `gramMatrix_det_ne_zero` is FALSE canonically. Added the D frame
alongside C: 8 new sorry-free declarations incl. `gramMatrixD_det_eq_zero`
(proved from the explicit radical, not a det_fin_six expansion) and
`gramMatrixD_not_posDef`. lean-direct exit 0; `#print axioms` clean on all 9.

**6/12 `prop:markov-trace-axiomatic-closed-form`** — `failed` -> `verified`.
The block declared convention D and printed three C numbers (1.63315, 1124.3,
`q^{10}(q+1)^3`); corrected to 1.88432, 974.44, `q^7(q^2+1)^2`. The producer
was separately broken and is rewritten — it asserted two **mutually exclusive**
properties (both expected=1.0, so it could never have gone green), on the wrong
braid word, citing two block sections that do not exist, in float64.

### What these two together say about this bean

Both were found by the `computation.status` gate, and **neither** would have
been found by the convention detectors, which key on how `z` is *spelled*. The
gate keys on whether the witness *passes*. That is the "test the ANSWER, not
the source" counter-move AGENTS.md describes, arrived at from the status side:
a mislabelled block still has to produce a number, and the number disagrees.

Corollary, and it is the uncomfortable half: the gate is blind to a witness
with **no assertions**. `prop:markov-trace-antipode-polynomial-symmetry` is
`verified` against exactly that, while its witness carries a q-sweep of C-frame
values and a recorded `max_relative_diff_across_q` of 7.89. Nothing can fail
there, so nothing does. Tracked in qou-zf9n.


---

# CLOSED 2026-08-23 — 12 of 12 dispositioned, 0 disagreements corpus-wide

`scripts/check-computation-status.py` over the whole corpus: **398 block/witness
pairs carry a top-level `allPassed`, 0 disagreements.**

## The twelve, by cause — and there are five, not one

| # | block | cause | ends at |
|---|---|---|---|
| 1-3 | (earlier session) | mixed | verified |
| 4 | `rem:hadron-level-knot-table` | producer DEAD since the mpf migration (crash) | failed + perf decision open |
| 5 | `prop:gram-matrix-h3-symbolic` | convention mislabel; D is a determinant ROOT | verified |
| 6 | `prop:markov-trace-axiomatic-closed-form` | convention mislabel; C numbers under a D label | verified |
| 7 | `prop:deuteron-fusion-frame` | stale witness; deliberate tripwire nobody re-ran | verified |
| 8 | `prop:y-lambda-cyclotomic-factorization` | producer left behind by its own block | verified |
| 9 | `conj:binding-qbeta-complex-volume` | **failing correctly** — records a refutation | failed (terminal) |
| 10 | `conj:h2s-angle-s3-braid-holonomy` | parity PREMISE fails under D, not just numbers | failed (terminal) |
| 11 | `prop:mirror-baseline-cancellation` | true refutation bundled with a false conjunct | failed (terminal) |

**Four of the twelve end at `failed`, and that is the correct answer for all
four.** "Disposition" was never "make it green": three of them record genuine
negatives, and one has a dead producer. Any sweep that treated this bean as a
red-to-green exercise would have destroyed three recorded refutations.

## What the gate is good at, and its one blind spot

Every convention casualty here (5, 6, 10) was invisible to the convention
detectors, which key on how `z` is **spelled**. This gate keys on whether the
witness **passes** — the "test the ANSWER, not the source" counter-move, reached
from the status side. A mislabelled block still has to emit a number, and the
number disagrees.

**The blind spot is a witness with no assertions.** It has no `allPassed`, so
there is nothing to disagree with, and `verified` against it costs nothing to
claim. `prop:markov-trace-antipode-polynomial-symmetry` sits there right now
with a `max_relative_diff_across_q` of 7.89 recorded inside it. That class is
`qou-vfy1`'s, and this gate cannot see it. Tracked in qou-zf9n.

## Recurring shapes worth naming

1. **A producer's prose contradicting its own assertion** — four times (blocks
   6, 10, 11, and the block-9 probe). Descriptions are written once and asserted
   independently of the result; they should be printed from the run.
2. **Frozen tables rot; structural claims do not.** Block 8's probe compared
   against a hardcoded C-frame list. Rewritten to assert what the proposition
   actually says — the denominator IS a cyclotomic product — it survives
   convention changes by construction, and coverage went 3 -> 10 cases.
3. **A finding filed under the wrong criterion is close to unfiled.** Block 6's
   convention mislabel was diagnosed completely and correctly a day earlier —
   under `trap-superlative`, a prose check. Nobody triaging prose acts on it.
4. **Numeric coincidence is not identification.** Block 9's witness matched a
   named constant to fifteen digits; a re-run moved it 6.8%, because the
   extraction amplifies input error ~7e5.
5. **A raw-float64 count is not a score to minimise** (my own error, block 11).
   Lifting float64 through mpmath zeroes the count by inventing digits. The
   padding ratchet caught 26 new fake-precision values.

## Left open, deliberately

- Block 4's perf decision (`check_frobenius` precision vs speed) — an owner
  judgement about the pipeline's physics, three options recorded, none picked.
- The convention-D migration of the H_3 Gram Lean file and
  `prop:spectrahedral-phase-collapse`, whose claim does not survive D (qou-zf9n).
- The untraced Δ_λ residual drift and the A=3 mirror pair that fails to cancel
  (qou-zf9n).

---

## 2026-12-25 — who still uses the mislabelled (convention-C) weight family

Report only; nothing was changed. The "other family under the y_λ label" that
this bean diagnosed in ⁴He is the **convention-C Markov weights**, parameter
`z_C = 1/(q^{1/2}+q^{-1/2}) ≈ 0.4993203` (C weight vector `(0.415396, 0.280930,
0.022745)` on H₃), not the canonical `z_D = q³/(q²+1) ≈ 0.6126880`. At z_D every
y_λ with ℓ(λ) ≥ 3 is 0 (Lean `markov_trace_eq_sum_rows_le`), so any C-frame
figure that gives a ≥3-row block a nonzero share is wrong under the canonical y_λ.
Survey of main at 267a1924623 (thread "Write proof sketches out as full proofs").

| user | kind | survives under canonical y_λ? |
|---|---|---|
| `conj:active-set-trace-concentration` (⁴He paragraph and comparison items 1–2) | block | **No.** Quotes the C-frame ⁴He fingerprint: two-row stratum ≈ 92.7 %, (9,3) 29.0 %, (8,4) 23.6 %, (8,3,1) ≈ 4 %, sign block ≈ 5×10⁻¹⁰. Canonical: stratum 100 % exactly, every ≥3-row block 0, (9,3) +64.4 %, (8,4) −31.7 % (signed). The conjecture's support bound ℓ(λ) ≤ A itself is unaffected. Correction is on Carl's card (thread above). |
| `prop:he4-two-row-dominance` (.md, .ts, .lean `HasHe4TwoRowDominance`) | block + Lean | **Yes.** Already migrated: exact theorem `he4_trace_eq_two_row_sum`, class records `ratio := 1`. Only history notes mention 86.6 % / ≥ 80 %. |
| `rem:two-row-stratum-scope` (from `def:two-row-stratum`) | block | **Yes.** States the 100 % identity. |
| Q_β categorical precision ladder: `q-beta-categorical-precision-ladder` (+ table2/table3 data) and producer `computations/qbeta/qbeta_precision_ladder_n5.py` | block (experimental remark) + probe | **No.** Producer says "EVERYTHING HERE IS CONVENTION C … the D-frame ladder does not exist (qou-cds1)". α = (z−1)h/2 uses z_C; at z_D, c₃ moves ≈ −2.07 → ≈ −974 (`qbeta_ladder_required_phase_probe.py`), and Lean `decayLadder_zC_threeRow_ne_zero` proves the C ladder and two-row forcing exclusive. The +0.0071 / +0.0377 ppm residuals are C-frame only. Block is already `status: experimental`; not a formal result. |
| `rem-qstar-decay-sector-q0` | block | **Yes (as stated).** Gives both z values and the 23 % shift in α explicitly; a labelled comparison. |
| `interface-band-between-isospin-weights` | block | **Yes.** z_C appears only as a labelled auxiliary comparison. |
| `prf:markov-trace-axiomatic-closed-form`, `prop:deuteron-fusion-frame`, `q-beta-cos-resummation` | blocks | **Yes.** Migrated to D; C survives only in dated notes. |
| `probe_he4_canonical_tr_m_fingerprint.py` | probe | **Output yes, docstring no.** Witness `he4-canonical-tr-m-block-fingerprint` passes under D; the docstring still cites the C figures (29.0 %, 23.6 %, 92.7 %, "≥ 80 %"). |
| `qbeta_utils.markov_parameter` C arm, `CanonicalMarkovWeightsH3.explicitInstance` | library + Lean | **Yes.** Deliberate, gated C arm (Lean def fixes z_C on purpose). |
| Lean `MarkovZFullBarCondition`, `WedderburnWeightDegeneracy.zC`, `PauliChannelBinding`, `DeuteronNaiveZMagnitude`, `JonesNormalisation`, `TemperleyLiebTower`, `GramSignature` | Lean | **Yes.** Theorems *about* z_C (bar parity, failure of the TL pin, degeneracy loci); true as stated, no conclusion transported to D. |
| Witness triage (`computations/audits/convention_c_witness_triage.py`) | witnesses | 7 C witnesses left: 1 deliberate comparison; 6 **unresolved** q-β probes (`qbeta-convention-d-bar-covariant-ladder`, `qbeta-d-frame-eigenphase-window`, `qbeta-d-frame-z-determinations-experimental-budget`, `qbeta-klr-composite4-preflight-run`, `qbeta-ladder-required-phase`, `consumer-control-arm-audit`) — all C-vs-D comparison probes by their own docstrings; they need a look, not a sweep. |
| N/F rows, production mass numbers | production | **None found.** No N-table/F-table row or production mass producer reads z_C; `free-neutron-decay.py` and `hecke_engine.py` carry z_C only in a comment recording the D migration. |

Open after this survey: (1) the active-set conjecture's figures (card to Carl),
(2) the probe docstring, (3) whether the Q_β ladder block should say in its
own text that it is C-frame (tracked in `qou-cds1` / `qou-54g5`).

### 2026-12-25 — the six unresolved convention-C witnesses, classified

| witness | class | why |
|---|---|---|
| `consumer-control-arm-audit` | 2, deliberate | an audit that lists C control-arm consumers; z_C appears as data |
| `qbeta-convention-d-bar-covariant-ladder-probe` | 2, deliberate | evaluates D and checks `bar(z_C) = z_C` side by side |
| `qbeta-d-frame-eigenphase-window` | 2, deliberate | `zC_is_bar_even` / `zD_even_ne_zC` comparison |
| `qbeta-d-frame-z-determinations-experimental-budget` | 2, deliberate | prices four determinations of z, both arms |
| `qbeta-ladder-required-phase` | 2, deliberate | distance of α_C and α_D from the required phase |
| `qbeta-klr-composite4-preflight-run` | 3, live C by blind spelling | `tr_M(p_2^JW) = −1/[2]_q` in the symmetric convention equals −z_C (witness `tr_M_p2_JW_sym = −0.4993203…`); a June preflight gate, also calls c₂ = −1 "proved", which `qbeta-d-frame-z-determinations` shows is a C-frame empirical statement. No paper block or production number reads it; needs a frame label, not a re-run |

Docstring of `probe_he4_canonical_tr_m_fingerprint.py` corrected in PR #19320 (numbers unchanged).

## 2026-12-27 — 13a sweep (qou-7sin)

Stays completed: subject settled. Ledger: docs/audits/2026-12-27-13a-completed-bean-sweep.md.
