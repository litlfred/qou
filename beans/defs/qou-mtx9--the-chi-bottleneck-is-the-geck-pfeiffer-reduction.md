---
# qou-mtx9
$schema: bean/1.0.0
title: the chi bottleneck is the Geck-Pfeiffer reduction, it scales with WORD LENGTH, and a batched entry point already exists unused in 9 producers
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-26T07:11:37Z
updated_at: 2026-12-22T21:18:29Z
parent: qou-5vkl
---

## Where the time actually goes

Not Python, not mpmath. The wrapper `chi_rust_at_q_mpf` calls Rust for an
exact integer Laurent and sums ~1-40 terms with binary exponentiation —
microseconds. All the cost is inside `chi_q_via_gp`, in the
**Geck-Pfeiffer reduction**: the search for minimal-length class
representatives via cyclic-shift completion.

**The driver is WORD LENGTH, not n.** Measured:

    n=6  |word|=5    0.00s      n=8  |word|=7     0.00s
    n=6  |word|=10   0.00s      n=8  |word|=14    >15 min, did not finish

Doubling the word at fixed n crossed from instant to intractable.
`block_swap_binding` runs 8 words of ~47 letters at n=12, and called the
per-shape entry point 77 times per word.

Caveat: that probe word is every generator in ascending order, repeated,
which is plausibly adversarial for a minimal-length search. The cliff is
real; its position on production words is not measured.

## The fix already exists in the bindings

`chi_lambdas_via_gp(shapes, n, word)` is registered in
`tools/pyhecke-native/src/lib.rs` and does **one** GP reduction for all
shapes. Its own docstring states the case:

> The GP reduction is the expensive part (depends only on `(n, word)`,
> not on `λ`); sharing it across the partition loop gives ~O(p(n))x
> speedup vs calling `chi_q_via_gp` per partition.

At n = 12 that is up to **77x**. Measured adoption: **6 producers use the
batched call; 22 use the per-shape one, 12 of them inside a partition
loop** — repeating an identical reduction once per shape for a result
that provably does not depend on the shape.

Composes with the two-row cap (`qou-e9le`): pass 7 shapes, not 77, to a
single reduction.

## The stale warning that keeps producers on the slow path

`computations/deltalambda/he4_binding_k_stage2_probe.py` carries:

> ⚠ GP KERNEL BUG ... `chi_lambdas_via_gp` returns WRONG characters on
> some plain braid words ... All GP-based results must be validated per
> word-class against the seminormal engine **until the Rust bug is
> fixed** (bean filed).

**The bug is fixed and that bean is completed** (`qou-b2ie`). Verified
directly against the warning's own minimal reproducer,
`[(1,6),(1,7),(-1,9),(1,8),(-1,7)]` at H12, with pyhecke_native 0.9.0:

    chi_[12](repro) = 1.1099785827513808076
    q^writhe        = 1.1099785827513808076    (writhe = 1)
    match to 40+ digits, in 0.000s

The historic wrong value was 0.7926. `qou-b2ie` also landed a **guard**:
the GP path now panics on trivial-rep disagreement rather than returning
silently-wrong, and `chi_gp_trivial_rep_consistent` is exported as a free
pre-check. So batching cannot quietly produce bad characters.

That warning should be dated and retired — it is a live instruction to
avoid the fast path for a reason that no longer holds.

## Scope of the conversion — 9 producers, not 12

Three of the twelve loop-callers must be left alone: the per-shape call
is the *subject* of the measurement, and converting them would destroy
what they measure.

    LEAVE   derived_chi_catalogue_matrix_m_multi_a_benchmark   BENCHMARK
    LEAVE   derived_chi_catalogue_rust_gp_crosscheck           CROSSCHECK
    LEAVE   derived_chi_catalogue_production_wire_demo         DEMO

    CONVERT block_swap_binding                  (done, this bean)
            chi_4he_via_rust_lossless
            chi_via_rust_lossless
            chi_at_q0_via_matrix_m_mpfr
            derived_chi_catalogue_matrix_m_mpfr
            derived_chi_catalogue_matrix_m
            derived_chi_catalogue_matrix_m_numerical
            derived_chi_catalogue_bridge_factor_deuteron
            derived_chi_catalogue_consumer_q0

Six of the nine have committed witnesses, so each conversion needs its
witness diffed against the committed baseline, not just an exit-0.


## CORRECTION — "scales with WORD LENGTH, not n" is too simple, and lever 3 is dead

Two measurements landed after that claim, and they pull in opposite
directions. Both are real; the one-line summary was not.

### Length matters steeply — WITHIN a family

Measured on this producer's own words at n = 12, batched + two-row pruned:

    id       |word| = 47      ~60 s for the row (two tr_M calls)
    swap_p   |word| = 56      > 470 s and still running

**Nine more letters cost roughly 8x.** So within a family of structurally
similar words the growth is steep, and the `swap_pn` word (65 letters)
should be worse again.

### But structure dominates ACROSS families

My benchmark's probe word — every generator 1..n-1 in ascending order,
repeated twice — did **not finish in 15 minutes at n = 8 with 14
letters**. This producer's 47-letter word at n = 12 completes in ~30 s
per call. A production word **3x longer at higher n is >30x faster.**

So the probe word is pathological, more severely than the caveat I
attached to it allowed. The GP reduction's cost is a function of how far
the word sits from a minimal-length class representative — which
correlates with length inside a family and not at all across families.
Do not quote the n=8/14-letter figure as a length scaling law; it is a
worst case for the search, not a point on a curve.

### Lever 3 (word shortening by free reduction) is DEAD

Measured — every word is already freely reduced, zero headroom:

    id       atom  47 -> 47      free  44 -> 44
    swap_p   atom  56 -> 56      free  53 -> 53
    swap_n   atom  56 -> 56      free  53 -> 53
    swap_pn  atom  65 -> 65      free  62 -> 62

No adjacent `sigma_i sigma_i^-1` pairs anywhere, including at the
junction where `w_atom + beta` is concatenated. Free reduction cannot
shorten these words at all, so the third optimisation I proposed does not
exist. Anything that shortens them has to use braid relations, not free
cancellation — a real search, not a scan.

### What this means for the batching result

Batching removes the **x77** on reduction COUNT. It does nothing about
the per-reduction cost, which is the steep term. So the honest projection
for this producer is that it may still exceed its budget on the longest
row — and if it does, that is the finding: the partition loop was never
the dominant cost, one GP reduction on a 65-letter word is.


## RESOLVED — and the fix is NOT batching. It is the wrong engine.

`block_swap_binding`, measured end to end:

    TIMEOUT at 25 s, 180 s (twice), 900 s      original (77 per-shape GP calls)
    TIMEOUT at 1800 s                          batched GP + two-row prune
    5 SECONDS, exit 0, assertion passes        SEMINORMAL + two-row prune

So the recommendation in the first half of this bean was wrong. Batching
removes the x77 on how many minimal-length searches you run; it cannot
help the search itself, and the search is the whole cost. Measured with
the SAME seven shapes and the same batched call shape:

    |word|      GP                     seminormal
      47        0.12 s                   1.26 s
      56        > 90 s (unfinished)      1.56 s
      65        —                        2.12 s

GP wins on short words and then falls off a cliff. The seminormal route
is ~linear and has none. This producer's words are 47-65 letters, so all
but the shortest sit past the cliff — it was timing out while doing
nothing wrong.

**Correctness, checked before switching.** The two engines are
independent implementations. On this producer's own words they agree to
the 50-dps floor: `W_atom` rel **2.6e-50**, `W_free` rel **5.4e-50**.

**The two-row prune is exact, verified numerically as well as in Lean.**
7 shapes vs all 77 through the identical call, same word:

    tr_M   7 two-row shapes : 2.89958832139990569
    tr_M  all 77 shapes     : 2.89958832139990569
    difference              : 0.0   (exactly)

Largest >2-row contribution `|y*chi|` = 9.7e-72. The Lean said zero; the
arithmetic agrees.

**Note the two levers are separable and BOTH are needed.** Seminormal
alone is not the answer: `chi_lambda_all_partitions_mpfr` — the
all-77-shapes seminormal entry point — ran for **over 15 minutes without
finishing** on the same word, because n = 12 includes blocks of dimension
2310. It is seminormal RESTRICTED to the two-row shapes that is fast.
Any conversion of the other producers must carry both halves.

## What this makes newly measurable — a 45th stale witness

`block-swap-binding.witness.json` (committed 2026-06-22) could never be
checked, because the producer could not run. At 5 s it can. Every
substantive field moved:

    atom_traces/id        0.885616920  ->  2.899589970    3.3x
    atom_traces/swap_pn   0.189970763  ->  3.267857280     17x
    free_traces/swap_pn   0.353734913  ->  5.529478284   15.6x
    S_atom                0.535257897  ->  1.062554528
    S_free                0.374220678  ->  0.690782618
    binding_signal        -0.357903009 ->  -0.430606035    20%

`binding_signal_log_Sfree_over_Satom` is this producer's headline result
and it moves 20 %. The drift is upstream, not from the engine swap —
established by the two checks above (engines agree to 1e-50; prune is
exact to 0.0).

**The refreshed witness is deliberately NOT committed.** A re-run
establishes non-reproduction, not correctness, and a 20 % move on a
producer's headline scientific number is not something to land silently
at the end of a session. Someone should decide which value is right.

## Revised recommendation for the remaining producers

Do NOT batch-convert the other eight to GP. The triage question per
producer is **word length**, not shape count:

  * words comfortably under the cliff -> GP is fine and faster
  * words at or past it -> seminormal, restricted to the two-row shapes

The cliff sits somewhere between 47 and 56 letters at n = 12 on this
word family, and its position is a property of the word's distance from
a minimal-length representative, not of length alone (see the correction
above). Measure per producer; do not inherit this boundary.


## CORRECTION — "triage on WORD LENGTH" is WRONG. Length predicts nothing.

The recommendation this bean closed with, and which went into commit
`17a3a38ee8` and the PR body verbatim, was:

> the triage question is **word length**, not shape count

**That is refuted.** Measured at n = 12, same seven two-row shapes, same
batched call, each in its own subprocess with a hard 300 s kill:

    word            len        GP    seminormal
    prefix47         47      0.07s       0.24s
    real_atom47      47      0.07s       0.23s
    prefix56         56      0.29s       0.22s
    real_swap_p      56     >300s        0.25s   <-- same length, >1000x

`prefix56` and `real_swap_p` are **both 56 letters**, both at n = 12,
both through `chi_lambdas_via_gp` with the identical shape list. GP does
one in 0.29 s and cannot do the other in 300 s. A length-based rule
cannot separate them, because they differ only in structure: `prefix56`
is a prefix of the atom word repeated, `real_swap_p` is
`w_atom + block_swap_braid`.

So the useful statements are:

1. **There is no cheap static triage.** You cannot read a producer's word
   length — or its shape count, or its n — and predict which engine it
   needs. The only reliable test is running it.
2. **Seminormal is the safe default**, precisely because it has no cliff:
   0.22-0.25 s across every case above, and 0.07 s at 20 letters rising
   to 0.32 s at 56 in a separate prefix sweep. Flat.
3. **GP is the better choice only where it is already known fast.** It
   beats seminormal ~3x on short words (0.07 s vs 0.24 s), so it is worth
   keeping where a producer is measured and comfortably clear of the
   blowup. It is never the safe *default* for an unmeasured producer.

This supersedes the length-based rule for the eight unconverted
loop-callers. Convert on measurement, or convert to seminormal blind —
but do not sort them by inspecting their words.

### Why the earlier claim looked supported

The first evidence was `block_swap_binding`'s own rows: `id` (47) fast,
`swap_p` (56) hanging. Length was the visible difference and I took it as
the cause without varying it independently. The prefix sweep — same
lengths, structure held constant — is what breaks the correlation, and it
was only run because I had promised "measure, don't inherit" and then
written a rule that inherited.

### Measurement caveat on the absolute numbers

An earlier probe of mine was still running (1.9 h; its `signal.alarm`
cannot interrupt `chi_lambdas_via_gp`, which releases the GIL and sits in
Rust) and was stealing CPU throughout the first sweep. The same call
measured **0.12 s** with it alive and **0.07 s** after it was killed — a
~2x inflation on every GP timing in the prefix table. The qualitative
result is far outside that (0.29 s vs >300 s), but do not treat the
prefix numbers as a calibration curve.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-07 — new machinery that may unlock this (bean scan)

Thread "Scan beans for newly tractable compute wins", 2026-12-07. A match, not a result: nothing below was run.

Still tractable with existing tools: today 7 files call the batched `chi_lambdas_via_gp` and 26 call the per-shape path. Add `pyhecke.support_split.factored_trace` (2026-12-06): a word whose generator support has a gap splits into shorter-strand runs before any GP reduction, which also shortens the word length that drives the cliff. Pairs with qou-za3q (row cap: 7 shapes, not 77).

## 2026-12-07 — claimed (thread "Batch the chi computations")
Claimed by branch `claude/project-thread-v9j24d`, session https://claude.ai/code/session_01Qmmkt7QwJrEfnNh2Tyq6iX. Task (owner card "Do all of these" on the bean scan): move per-shape `chi_q_via_gp` callers to the batched `chi_lambdas_via_gp`, with `support_split` and the row cap only where exact. Pass criterion, preregistered before code: byte-identical committed outputs.

## 2026-12-07 — batched conversion done, PR #12734 (issue #12720)
Five producers now make one `chi_lambdas_via_gp` call per word (⁴He lossless cache, general lossless gp backend, matrix-M cross-check, catalogue consumer, catalogue sweep default). Preregistered P1–P3 pass: exact Laurent equality per shape on D/T/³He/⁴He; 11 witnesses identical on main vs branch with timing fields dropped; ⁴He 466 s → 6.6 s (71×), 4-thread sweep 116 s → 6.6 s. Row cap already applied where exact; `support_split` does not apply to per-λ characters (atomic words also have full support). Evidence: `computations/probes/chi_batched_gp/RESULTS.md`. Left alone: per-shape benchmark harnesses and the n ≤ 6 bridge-factor harness. za3q's Plancherel-weight decision 1 is untouched (still open).

## 2026-12-07 — follow-up: catalogue atom cells were on the pre-ruling word (issue #12735, PR #12740)
`derived-chi-catalogue.witness.json` atom cells were on the grouped word; consumer_q0 failed vs Rust on main. PR #12740 re-derives D/T/³He/⁴He (148 cells) on the canonical word and adds a guard. **Open:** ⁵Li (n = 15, 176 cells) still on the old word — one batched GP reduction on the canonical ⁵Li word had not finished after 10 min (4 cores). Needs an engine that returns exact q-Laurents without the GP cliff, or a longer run.

## 2026-12-07 06:25Z — ⁵Li exact recompute in progress
One batched `chi_lambdas_via_gp` on the canonical ⁵Li word (n = 15, 176 shapes), single core, running since ~04:00Z (>2.5 h, not finished; no progress signal). Output will land at /tmp/li5_laurents.json in the "Batch the chi computations" thread's container; branch `claude/catalogue-li5-1796616835` holds the builder change (skip atoms already canonical). Decision card in the thread offers: keep running here / run on the owner's computer / leave ⁵Li refused.

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

## 2026-12-22 lithium-5 solved (PR #17581, issue #17580)
Thread "Clear stalled milestone items, part 1", session https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE. chi_window_transfer.chi_laurents_window gives all 176 characters of the canonical 5Li word exactly in Z[q,1/q], in under 2 minutes on one core: exact transfer over Q at q = 2^64 and 2^128, coefficients read as digits. Equal to chi_lambdas_via_gp on all 148 shapes of D, T, 3He, 4He. Degrees are in q; the GP route counts in q^(1/2). The catalogue's 176 stale 5Li cells are replaced. That was the last open item here: close when #17581 merges.

## 2026-12-22 closed
PR #17581 merged (e0037a767e). Re-read on main: `chi_laurents_window` is in computations/chi_window_transfer.py, and the catalogue witness on main is the file from that PR, with the 176 lithium-5 cells on the canonical word. That was the last open item. The batched conversion landed in #12734 and the other atoms' cells in #12740.

## Summary of Changes
Exact characters no longer go through one Geck–Pfeiffer reduction per shape: producers batch per word, and long words use the exact window transfer over Q.
