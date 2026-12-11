---
# qou-fxdg
$schema: bean/1.0.0
title: he4_magnus_mpfr_probe hardcodes A3 sign = -1 against its own witness, and would erase the 14-field Wenzl column it cannot compute
status: completed
type: task
priority: high
created_at: 2026-12-04T17:52:20Z
updated_at: 2026-12-04T21:30:00Z
---

## What is live on main

Verified against `origin/main` `001b11413d5` on 2026-12-04. Both halves are still
present; the file's last touch (`8530ca74206`, 2026-11-22) was an unrelated
Jimbo-family bridge commit.

`computations/deltalambda/he4-magnus-omega2-sign.witness.json` has **two**
producers:

| producer | emits the Wenzl column? | cross-A signs |
|---|---|---|
| `he4_magnus_omega2_sign_sparse_probe.py` — named in the witness's own `scriptFile` | yes | derived from the sibling witnesses |
| `he4_magnus_mpfr_probe.py` | **no** | **hardcoded** |

### Defect 1 — a hardcoded sign contradicting a witness the same file opens

`he4_magnus_mpfr_probe.py:366-367` on main:

```python
"A2_P_total_sign": -1, "A3_P_total_sign": -1,
"sign_vs_A": {"A2": -1, "A3": -1, "A4": P_sign},
```

`run_gate()` in that same file loads
`triton-magnus-omega2-sign.witness.json`, whose `results.P_total_sign` is
**`+1`** on main. So the producer asserts `A3 = -1` against an artifact it reads
itself, and the sparse probe's own witness records the derived
`A3_P_total_sign = 1`.

Why it survived: `-1` is the A=3 sign in the **Wenzl** column
(`P_total_wenzl_sign = -1`). The hardcode is a Wenzl value under a Plancherel
field name, and it is *correct* at A=2, where both families agree in sign. A
two-entry hardcode right on one entry reads as plausible.

### Defect 2 — a re-run deletes the result, and the hole has GROWN

The mpfr producer mentions Wenzl nowhere, yet writes the shared path
(`:381`). Measured today, an overwrite would delete **14** `results` keys:

`weight_family`, `weight_family_note`, `headline_pairing`, `P_total_wenzl`,
`P_total_wenzl_sign`, `sign_indefinite_across_partitions`, `sign_flip_vs_A3`,
`A2_P_total_wenzl_sign`, `A3_P_total_wenzl_sign`, `sign_flip_vs_A3_wenzl`,
`sign_vs_A_map_plancherel`, `sign_vs_A_map_wenzl`, `sign_vs_A_maps_agree`,
`germ_hecke_check_partitions_measured`

plus 10 top-level keys (`diagnostic_frame`, `method`, `inputs`, `notes`,
`scriptHash`, `scriptCommitSha`, `commitSha`, `durationMs`, `q0Anchor`,
`q0Value`). **In September the figure was 8 results keys.** The sparse probe has
since gained six more Wenzl fields and a `diagnostic_frame`; the mpfr probe
gained none, so the gap widened while nobody was looking. The overwrite reads as
a routine refresh: same filename, same `computation` name, a plausible verdict.

## The 2026-11-22 rescope makes this MORE urgent, not less

`qou-za3q` records that the three sign tables come from
`atom_braid_word_3A(1,1)/(1,2)/(2,2)`, whose single-crossing interface letters
were superseded by the γγ rule on 2026-11-15, and that the corrected task is to
**redo `P_total` on a γγ-selected word per nucleus** once #7876 lands.

That redo is exactly when someone re-runs an A=4 producer. If they reach for the
mpfr one — it is ~4× faster on the inner arithmetic, which is its whole reason
for existing — the new result lands **single-arm**, with the Wenzl column (the
production weight, adopted by owner ruling 2026-09-13, `qou-q2q7`) silently
absent. Defect 1 is word-independent: a wrong literal is wrong whichever braid
word is canonical.

## What was done in September, and did not land

A fix was written and pushed on PR #7218's branch
(`claude/za3q-derive-the-pairing-2026-09-12`, commit `99b305e60`): derive both
signs via a `_sibling_sign` helper mirroring the sparse probe's `_sign`, and a
`_refuse_to_clobber` guard that exits naming the owning `scriptFile` and the
fields it would destroy, with `--allow-clobber` as the deliberate override.
7/7 behavioural checks passed and `precision-gates.sh` was run unconditionally
on the branch and on a pristine-main worktree with identical RED/NEW/REGRESSED
output.

**The Lean half of #7218 merged; this commit did not.** Neither did the bean
recording it (`qou-k1xe`), which is why this is being re-filed from scratch.

## Open question for the owner — which producer owns the path

The guard is a holding action. Which producer should own
`he4-magnus-omega2-sign.witness.json` is a design call, not an agent's:

- **Teach the mpfr probe the Wenzl column** → it becomes the successor on its
  speed. Costs a second copy of the weight code to keep in step.
- **Redirect the mpfr probe to its own witness path** → the sparse probe stays
  canonical. One path string plus a docstring; nothing reads a mpfr-specific
  path. Agent's recommendation in September, offered as judgement: the sparse
  probe *did* finish H₁₂ and its output is what is committed, and the A ≥ 5 plan
  needs a branching tower rather than a faster backend, so the mpfr probe's
  niche does not extend.
- **Guard only** → nothing can be clobbered; the ambiguity stays recorded here.

Defect 1 needs no decision and can be fixed on its own.

## Class note — the sibling instance is CLOSED, this one was not

`qou-pgdw` (`precision-gates.sh` running the raw-float64 audit twice, the narrow
advisory run clobbering the full gating run's witness) is now **completed**. It
is the same shape as this: **two writes to one `*.witness.json` path, the
narrower silently replacing the richer.** Neither is a detector blind spot —
both detectors work. The gap is that **nothing audits the write surface.**

Still not built, and still worth building: a static scan enumerating every
witness path written anywhere under `computations/`, flagging any path with more
than one writer, and diffing the key sets those writers emit. No compute, no
producer runs. Two instances found independently three months apart, both by
accident; one is closed and this one was lost.



### Provenance correction (same session, 2026-12-04)

`#7218` was **closed UNMERGED** (`merged=false`), so "the Lean half of #7218
merged" — which an earlier paragraph here says — is wrong about the route. The
two theorems nevertheless reached main, carried in by `8530ca74206`
(2026-11-22, *"Bridge A: specialisation of the Z[q,q^-1] Jimbo family"*), an
unrelated commit that evidently swept them along; #7218 itself was closed in the
W4 batch-closure sweeps. That is **why the split is what it is**: the Lean
content arrived while the Python fix (`99b305e60`) and the beans did not, and
nobody reviewed the loss, because no merge of #7218 ever happened to notice it
in. Same commit `8530ca74206` is also the last to touch
`he4_magnus_mpfr_probe.py`, leaving the hardcode in place.

2026-12-04 (thread "Fix repo hygiene beans from watch batch 1"): Producer fixed in PR #11435: A2/A3 signs read from the sibling witnesses; the mpfr probe now writes he4-magnus-omega2-sign-mpfr.witness.json (the September recommendation), so it can no longer clobber the sparse probe's Wenzl column. Pre-existing on main: its --gate fails (sign disagree) because atom_braid_word_3A(1,2) no longer matches the committed triton witness, see qou-za3q. Close when #11435 merges.
PR #11435 merged into main 2026-12-04. Closed.
