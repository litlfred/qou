---
# qou-xpgq
$schema: bean/1.0.0
title: 'qnnq cross-knot: the Stokes constant set {3,4} is SHARED by 4_1 and 5_2 — prunes crossing-number / #connections / block-size as its index; braid-index (Hecke H_3 Wedderburn) survives; 6_1 predicts {5,10} vs R1''s {5}'
status: completed
type: task
priority: normal
created_at: 2026-08-19T19:47:35Z
updated_at: 2026-12-27T18:05:00Z
---

## Finding (scope-(a), probe exit 0, 7/7)

`computations/probes/qbeta_qnnq_stokes_constant_set_crossknot_probe.py`

4₁ and 5₂ carry the **same** GGM Stokes-factorization constant set `{3,4}`
while differing in every other candidate driver:

| driver | 4₁ | 5₂ | same? |
|---|---|---|---|
| crossing number | 4 | 5 | NO |
| #bdry-parabolic connections | 3 | 4 | NO |
| geometric block size | 2×2 | 3×3 | NO |
| **braid index** | **3** | **3** | **YES** |
| Stokes constant set | {3,4} | {3,4} | YES |

Sources (both committed, not re-derived): `aomega-qzero-dt-count.witness.json`
(4₁, Lean-proved q→0 anchor) and `qbeta-g3-5two-stokes-sandwich.witness.json`
(5₂, exact against GGM's printed (96/97) factorization, constants {3,4}; the
`−9` entry is `3·3`, a composite of the product, not an elementary constant).

**What this prunes.** The corpus flagged "braid index 3 / crossing number 4"
as an untested coincidence-trap pair (2026-08-02 symmetry-constant-target
audit §3). The 5₂ point separates them: crossing number goes 4→5 while the
constant set does not move, so **crossing number cannot index {3,4}**. Same
argument prunes #connections (3→4) and block size (2→3) *as the index of the
constant set* — this does NOT touch R1's live `DT_max = #connections` handle,
which is a different quantity.

**What survives (CANDIDATE, not derived).** A braid-index-indexed reading:
the Wedderburn pair of `H_n` at the braid index,
`(#blocks, Σ_λ dim V_λ) = (p(n), I(n))` with `I(n)` the involution count
(Frobenius–Schur; verified from hook lengths in the probe). `n=3 → (3,4)`.

**Discriminating prediction on the corpus's own missing datum.** `qou-btvl`
records 6₁'s independent resurgence DT count as *the* missing third-knot test
point. 6₁ has braid index 4, #connections 5:
- R1 (#connections) predicts a **5**
- Wedderburn candidate predicts the pair **{5, 10}**

The **10** is the discriminator; R1 does not produce it.

## Discipline

Two knots of equal braid index do **not** force a rule. The AGENTS.md bar is
"across knots AND structurally forced" — the *forced* half is absent, so
`{3,4}` is **not** declared derived and **qou-qnnq stays open**. Nothing
wired, no fit, no c_k touched, no tier change. All arithmetic exact integer.

Incidental: `precision-gates.sh --changed` is green, and its no-free-parameter
certificate reports exactly one untraceable literal on the canonical
prediction path — `A_omega = 3` at `qbeta_t4_stokes3_crux_probe.py:60`, i.e.
this very open leg.


## RETRACTED 2026-08-19 — duplicate of PR #4567, and the framing was wrong

The probe is **deleted**; the claims are **withdrawn**. Full write-up:
[`docs/audits/2026-08-19-stokes-constant-set-shared-across-fourone-fivetwo.md`](../docs/audits/2026-08-19-stokes-constant-set-shared-across-fourone-fivetwo.md).

Three defects, in increasing order of seriousness:

1. **Duplicate.** `fivetwo_crossknot_34_distinguisher.py` +
   `FiveTwoDTSpectrumSplit.lean` + `2026-08-02-fivetwo-crossknot-34-resolution.md`
   (PR #4567, 2026-08-02) already did this. My claim that the corpus had read
   `5₂` "for its shape, not its constants" is **false** — the Lean file is named
   for the constants.
2. **Misrepresented the corpus.** `5₂` does not carry `{3,4}` flat; it **splits
   it across chirality** (`S⁺`→4, `S⁻`→3). And the corpus assigns the two
   integers **separate geometric origins for `4₁`** — the `4` is a boundary slope,
   the `3` is the boundary-parabolic connection count (attack-options §2c). My
   "prune #connections as the index of the set" attacked a position nobody held.
3. **Missed the stronger contrary finding.** The distinguisher already showed the
   `4₁` symmetry constant is **not** q-exact for either `5₂` block — *no single
   scalar clones across the two knots*, which cuts against my braid-index reading.

**Grep lesson (the reusable part).** My §"Before declaring open" sweep returned
clean because I grepped my own vocabulary — `5₂`/`5two`, in `docs/audits/` and
`computations/probes/`. The work is filed under `fivetwo`/`crossknot`, and the
decisive artifact is **Lean**, in a tree I never grepped. PR #5293 self-reported
this exact defect in this exact arc and I repeated it after reading it. Grep
alternate spellings AND `content/**/lean/`.

**Surviving residue:** the `(p(n), I(n))` Wedderburn-pair guess and its `6₁`
`{5,10}` prediction, demoted to a bare falsifiable guess with its support
explicitly withdrawn (two knots of *equal* braid index test nothing; it does not
reproduce the chirality split). `6₁`'s braid index is unverified in-repo.

`qou-qnnq` unaffected — open before, open after.

## 2026-12-27 — 13a sweep (qou-7sin)

Stays completed: retracted duplicate; qou-qnnq (todo) stays the tracker. Ledger: docs/audits/2026-12-27-13a-completed-bean-sweep.md.
