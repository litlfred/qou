---
# qou-s5ik
$schema: bean/1.0.0
title: the matrix-m chi producer and chi_via_rust_lossless write the SAME witness filename
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-16T03:43:16Z
updated_at: 2026-12-19T16:41:26Z
parent: qou-5vkl
---

## Two producers, one filename

Both of these write `chi-{atom}-h{n}-at-q0-{dps}dps-matrix-m.witness.json`:

- [`chi_at_q0_via_matrix_m_mpfr.py:185`](../computations/chi_at_q0_via_matrix_m_mpfr.py)
  — `out_path = HERE / f"chi-{atom_name}-h{n}-at-q0-{dps}dps-matrix-m.witness.json"`
- [`chi_via_rust_lossless.py:75`](../computations/chi_via_rust_lossless.py)
  — `out = HERE / f"chi-{atom}-h{n}-at-q0-50dps-matrix-m.witness.json"`

So whichever ran last owns the file, and `witness.producer` / `scriptFile`
flip-flops between `matrix-m-chi-q-via-gp` and the rust-lossless producer
depending on run order. Nothing detects this: the producer-orphan audit checks
that a witness *has* a producer, not that only one producer claims it.

## How it surfaced

Found while draining the raw-float64 ratchet (PR #5163). The two producers
disagree on the *type* of `compute_time_sec` — matrix-m now writes a string
(wall clock, like `chi_at_q0_via_hoefsmit_mpfr.py`), rust-lossless writes an
`int` — and `chi_via_rust_lossless.py:89` reads the cache back with a bare
`int(cached.get("compute_time_sec", 0) or 0)`. Reading a matrix-m-written cache
there raises `ValueError: invalid literal for int() with base 10: '0.05'`.

Patched at the read site (`int(float(...))`) so it tolerates either producer,
which is the right defensive fix but not the root fix.

## How to attack

1. **Decide which producer owns the name.** They are not interchangeable —
   matrix-m is the mpfr matrix-M backend, rust-lossless goes through
   `chi_q_via_gp`. Two different computations should not share an output path.
2. **Rename one.** `-matrix-m` describes the matrix-M backend, so
   `chi_via_rust_lossless.py` is the one carrying the wrong suffix; a
   `-rust-lossless` suffix would say what it is. Check consumers before
   renaming — `li6_h18_amplification_discriminator_probe.py` names
   `chi-lithium-{5,6}-h{15,18}-at-q0-50dps-matrix-m.witness.json` explicitly,
   and there may be others.
3. **Add a guard to the orphan audit**: flag any witness filename that more
   than one producer can emit. That is the check that would have caught this
   without a type mismatch to trip over.

## Worth checking while in there

Whether the two producers actually agree numerically on a shared atom. If they
do, the collision has been harmless so far and the fix is pure hygiene. If they
do not, the corpus has been silently serving whichever ran last.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-15 round-2 reconcile (milestone drain, thread "Drain the stability backlog chores")

Category: witness/producer hygiene. Verdict: open; needs producer re-runs or witness work. Checked against origin/main and the merged/closed state of every PR this bean names; no merged PR after this bean's last update settles it. Not re-measured beyond that. Ledger: /mnt/project-files/milestone-drain-2026-12-15/batch-stability-specz-gist-work/reconcile.tsv.

## 2026-12-15 — guard prototype measured, not landed (milestone drain batch D, session https://claude.ai/code/session_01Qmmkt79rT34hnuXQKJKy76)

Tried step 3 as a static audit: AST-scan every `computations/**/*.py` for witness-filename literals assigned to output-named variables (`out`, `out_path`, `WITNESS`, ...), turn f-strings into globs, and flag globs from different scripts that can match the same name. It finds this collision (`chi_via_rust_lossless.py` and `chi_4he_via_rust_lossless.py` vs `chi_at_q0_via_matrix_m_mpfr.py`), but it also gives about 1,250 pairs, mostly read paths whose variable is called `WITNESS` and catch-all `*.witness.json` globs. Telling a read from a write needs write-site analysis, so this is not usable as a check. `tool-defs/producers.json` doesn't help: it lists 17 witnesses claimed by more than one script, from block manifests, and none of them is this collision. The chi caches are written by hand-rolled `_save_partial` and not by `WitnessBuilder.save`, so a write-time guard in WitnessBuilder would miss this case too. The workable route is a write-time check in the two chi cache writers (refuse to overwrite a cache whose recorded producer differs), together with the step 2 rename. Both touch the chi caches and their six or more readers, so they are left to the chi owners.



## 2026-12-19 (thread Drain witness hygiene beans, PR #15771)
Steps 1-2 done in PR #15771: computations/_witness_owner.py makes the two chi producer families refuse each other's witness file (caches are already partitioned by atom, no rename). Step 3 (orphan-audit guard) not done.


Step 3 as a static orphan audit was already shown unusable above (~1,250 read/write pairs); the route this bean itself named, a write-time check in the chi writers, is what _witness_owner.py does. Complete on merge of #15771.

2026-12-19 16:41Z: fixed in PR #15771 (merged). Producer fixed and witness regenerated; before/after values are in the PR body.
