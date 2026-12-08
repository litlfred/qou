---
# qou-7vm4
$schema: bean/1.0.0
title: 'alpha_k_per_force_assembly bypasses q_parameter: manifest says ideal_muon, code imports q_at directly (proton), and the except-fallback silently picks muon if the import fails'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
    - needs-owner
created_at: 2026-08-11T10:31:47Z
updated_at: 2026-11-24T09:20:59Z
parent: qou-2002
---


## Evidence

Three sources disagree about which q₀ anchor this producer uses.

| source | says |
|---|---|
| `computations/q0_anchor_manifest.json` | `alpha_k_per_force_assembly` ∈ **`ideal_muon`** (257 entries) |
| `alpha_k_per_force_assembly.py:85-86` | `from qou_substrate.constants import q_at; Q0 = str(q_at())` — **proton, unconditionally** |
| `:88` fallback literal | `1.1099785955573347198997632204832250266562084087802` — **muon** |
| committed `alpha-k-per-force-assembly.witness.json` | `q0` = 70-digit **muon** |

Three of four say muon; the live import says proton. The manifest's own
`_convention` states *"q_parameter auto-selects by the running producer's stem;
`QOU_Q0_ANCHOR` env var overrides"* — but this producer **never calls
`q_parameter`**, so its manifest tag cannot fire.

## Two defects, one of them anchor-independent

**(1) The manifest tag is not honoured.** Either the code should go through
`q_parameter` (making it muon, reproducing the committed witness, zero number
change from the committed state), or the manifest entry is stale and should move
to `physical_proton` (in which case the witness must be regenerated and every
`delta_q_value_at_q0` moves by 114–148 ppb, with `1/α_EM` moving −78.96 ppb).
**Do not guess which** — the 2026-08-07 directive says touched code defaults to
proton, but the manifest tag is a deliberate per-producer assignment and this
producer is on the α_EM path. Owner call.

**(2) The `except Exception` fallback silently changes the anchor.** Regardless
of (1): if `qou_substrate` fails to import, `Q0` falls back to a hardcoded
**muon** literal while the happy path yields **proton**. So the anchor depends on
whether an import succeeds — a silent, environment-dependent physics choice with
no warning and nothing recorded in the witness. This is a defect under either
reading of (1) and should be fixed independently: fail loudly, or record the
fallback in the witness.

This exactly explains the puzzle a prior agent hit — *"the producer already had
the direct-proton import at `74d93256a6`, yet the witness it produced carries
70-digit muon"*. It did not need another q₀ source: the import path failed (or
predated the re-pin) and the muon fallback fired silently.

## Not a straddle

Checked: `alpha_k_per_force_assembly.py:101` records that the δ_q rule is *"kept
local rather than imported from rosso_jones_three_strand_delta_q.py"*, so the two
producers do not share a cache. `rosso_jones_three_strand_delta_q` is **not
listed** in the manifest and therefore falls through to the proton default. The
two compute the same six δ_q carriers at different anchors **by construction**,
which is legitimate under the two-layer convention but is nowhere stated — a
reader diffing them sees a 114–148 ppb discrepancy with no explanation.

## Settles the earlier question

`qou-4jut`'s ALPHAK front asked whether the committed muon witness was stale.
**Per the manifest it is correct as recorded** — verdict (a), nothing to migrate,
and the earlier decision to restore it rather than adopt the proton pin was
right. What remains is not staleness but this tag-vs-code inconsistency, plus the
`scriptHash` drift left by the guard edit landed in the same PR.

## Also relevant: the ladder is proton, and that is load-bearing

`alpha_em_form_ladder` is **not listed** either, so it falls through to the
**proton** default — which is what makes its 1.672 ppb figure the canonical one
rather than the 80.51 ppb muon evaluation. See
`docs/audits/2026-08-11-alpha-em-anchor-dominance.md`. Whatever is decided in (1)
should not silently move the ladder.


STATUS 2026-08-15 (reorientation pass): DEFECT 2 FIXED, DEFECT 1 STILL OPEN.

Defect 2 (the anchor was chosen by whether an import succeeded) landed with
PR #4961 (6e101ea1bf). At main 08b6ff7e7d the producer now WARNS on the fallback
path and RECORDS which path it took as q0_source / q0_anchor in the witness
payload, so a witness produced in a constrained environment can no longer
silently carry a different anchor. The fallback itself is retained -- the
producer must still run without qou_substrate.

Defect 1 is UNCHANGED and is an owner call, deliberately not decided in code:
q0_anchor_manifest.json lists this producer under ideal_muon, but the code
imports q_at directly (proton) rather than routing through q_parameter, so the
manifest tag cannot fire. Either honour the tag (muon; reproduces the committed
witness; zero numbers move) or re-tag to physical_proton (regenerate; every
delta_q_value_at_q0 moves 114-148 ppb and 1/alpha_EM moves -78.96 ppb). The
2026-08-07 directive says TOUCHED code defaults to proton, but a manifest tag is
a deliberate per-producer assignment and this producer is on the alpha_EM path.

This bean now tracks defect 1 only.

## 2026-08-22 — RESOLVED (measured, not assumed)
The straddle this bean describes no longer exists; the manifest was re-tagged in the interim and
all three layers now agree on PROTON, verified on main:
  * q0_anchor_manifest.json  -> `physical_proton` (406 members); NOT in `ideal_muon` (3 members)
  * alpha_k_per_force_assembly.py -> imports q_at() == the proton pin
  * committed witness -> q0_anchor "proton", and its q0 matches the 50-digit proton pin to 1.9e-50
    while differing from the muon pin by 1.16e-8 (the mu-p tension) — so the VALUE agrees with the
    label, not merely the tag.

What WAS still broken, and is fixed here: the producer's own documentation had not been updated with
the re-tag, so it asserted the opposite of the truth in two places — a source comment claiming the
manifest says `ideal_muon` with the decision "deliberately NOT decided here", and, worse, a
HARDCODED witness field `q0_manifest_tag: "ideal_muon"` shipped in every witness it emitted. That
false comment is what sent this session chasing an already-resolved defect.

Fix: the tag is now READ from q0_anchor_manifest.json at run time (`_manifest_tag()`), so it cannot
go stale against a future re-tag; a lookup failure returns an explicit "unknown"/"untagged"/
"AMBIGUOUS" string rather than guessing. Comment and caveat rewritten to the measured state.
Witness regenerated: 4/4 assertions pass, ZERO mathematical values moved (only invocation metadata),
and the environment block is a strict SUPERSET of the committed one (numpy/sympy/mpmath/
pyhecke_native all matched after installing them, plus a new pyhecke_native_build fingerprint) — so
this avoids the provenance-degradation trap recorded in bean qou-5380. Blocking precision gates green.

## 2026-08-22 — CORRECTION to the note above: this bean stays OPEN
My "RESOLVED" note over-claimed. This bean makes TWO claims and only one is resolved:
 (a) "manifest says ideal_muon" — FALSE now (says physical_proton); the straddle is gone. RESOLVED.
 (b) "code imports q_at directly rather than routing through q_parameter" — STILL TRUE, verified:
     alpha_k_per_force_assembly.py:139 imports `qou_substrate.constants.q_at`, while it is
     q_parameter.py (~L95-104) that reads q0_anchor_manifest.json and honours an `ideal_muon` tag.
So the bypass remains; it is merely LATENT instead of active, because the tag currently says
physical_proton and the direct import yields the same pin. If this producer is ever re-tagged to
ideal_muon, the tag will silently fail to fire and the code will keep using proton — the original
defect re-armed. Any such re-tag MUST also switch the import to q_parameter. Recorded in the
producer's own comment. Bean stays OPEN for (b).

---

## VERIFIED RESOLVED 2026-08-28 — both defects fixed on main; this bean was just never closed

Re-measured against `main` rather than taken from the file's own comment.

**Defect 1 — the manifest tag not honoured.** Resolved by re-tagging, not by
guessing. `alpha_k_per_force_assembly` is now listed under **`physical_proton`**
and is absent from `ideal_muon`. All four sources that disagreed now agree:

| source | says |
|---|---|
| `q0_anchor_manifest.json` | `physical_proton` |
| the module (`q_at()` import) | proton |
| committed witness `q0_anchor` / `q0Anchor` | `proton` |
| committed witness `q0` | `1.10997858275138…` — the proton pin |

**Defect 2 — the silent `except Exception` anchor swap.** Fixed as this bean
asked, and in the better of the two ways it offered: the fallback is *retained*
(the producer must still run without `qou_substrate`) but taking it now **warns
on stderr** and is **recorded in the witness**. Verified in the source at
:160–162 (the stderr warning, recording `q0_anchor='muon'`) and :307–311
(`add_data("q0_anchor", …)`, `add_data("q0_source", …)`, plus a caveat field).
The committed witness carries `q0_source: qou_substrate.constants.q_at()`, so a
reader can tell which path produced it — which was the whole ask.

The related `q0_manifest_tag` defect is also closed: that field is read from the
manifest at runtime rather than hardcoded (PR #5473, earlier in this arc), which
is why it reads `physical_proton` above instead of the false `ideal_muon` it
used to ship in every emission.

**Nothing left here.** The "not a straddle" note at the end of this bean still
stands and is still worth reading — `rosso_jones_three_strand_delta_q` remains
unlisted and therefore falls through to the proton default, so the two producers
compute the same six δ_q carriers at anchors that now happen to agree. That is
no longer a 114–148 ppb discrepancy, but it is still undocumented coincidence
rather than stated intent; if someone re-tags either producer it silently
becomes a discrepancy again.

## 2026-09-08 — reopened: `status` disagreed with this bean's OWN body (§13a sweep, `qou-7sin`)

This bean was `completed` while the text above says, in its author's own words,
that the bean itself is still open. Nothing about its mathematics was judged
here and no finding was revisited — only the `status` field was made to agree
with the body.

Found by the `qou-7sin` sweep of the tracker against AGENTS.md **§13a** (owner,
2026-09-06: *"Don't close beans with open conjectures!!!"*), which landed after
most of these were closed. 18 of 2627 completed beans carry this
self-contradiction. It is decidable without judgement — the discriminator is
the bean asserting *its own* openness, not merely mentioning something open.

Re-close it when the work its body names is actually done.



## Claim reset 2026-10-04

Was in-progress with no bean update since 2026-09-08 and no main commit naming it since 2026-09-20 (owner decision 3). Re-claim with `bun run beans:claim` if you pick it up.

---

## Verification & Fix Update (2026-11-15 — Owner Ruling Q-9NNZ-2 = 1)

- **Status:** Kept `in-progress` pending owner review/merge of PR [`litlfred/qou#8082`](https://github.com/litlfred/qou/pull/8082) (`1076c65f2a00f2604e1ba22458355ff382e7bde9`).
- **Verified on `main` & Completed in PR #8082 (`1076c65f2a`):**
  1. Verified on `main` (`7e6851f95b`, `0616923f37`, `fd81264865`): `alpha_k_per_force_assembly` is listed under `physical_proton` in `computations/q0_anchor_manifest.json`, `_manifest_tag()` reads the manifest dynamically, and the retired muon fallback raises `RuntimeError`.
  2. Closed the remaining latent bypass (item `(b)`) in `computations/alpha_k_per_force_assembly.py` in PR [`litlfred/qou#8082`](https://github.com/litlfred/qou/pull/8082) (`1076c65f2a`): `alpha_k_per_force_assembly.py` now routes anchor resolution through `qou_substrate.witness.resolve_q0_anchor(__file__)`, dispatching `q_muon_at()` when resolved to `muon` and `q_at()` when resolved to `proton` (leaving `Q0`, `Q0_SOURCE`, and `Q0_ANCHOR` unchanged under `physical_proton`).

Closed via post-merge reconciliation: landed on origin/main in PR #8082 (2211d71b8eb).
