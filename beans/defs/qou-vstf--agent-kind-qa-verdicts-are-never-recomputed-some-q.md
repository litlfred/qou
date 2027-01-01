---
# qou-vstf
$schema: bean/1.0.0
title: Agent-kind QA verdicts are never recomputed — some quote prose that was never in the block
status: in-progress
type: task
priority: normal
created_at: 2026-09-04T22:05:10Z
updated_at: 2027-01-01T00:43:42Z
parent: qou-5vkl
---

Found 2026-09-04 while re-encoding the eight §3b-cond item-5 violations of `qou-tmmt`.

## The mechanism

`qa-sweep` recomputes `script`-kind criteria on every run. It does **not**
recompute `agent`-kind ones — an agent verdict stands until an agent replaces
it. So a wrong or outdated `fail` persists indefinitely and reads to every later
agent as a live defect on the block.

`scripts/check-sidecars.sh` does not catch it either: it keys on *changed files*,
not on missing or stale entries.

## Two confirmed instances, both verified against `git log`

- `mass-endomorphism/hecke-branching-trace-decomposition`, `trap-nonspeakable`,
  recorded 2026-08-22. Quotes copular substitution — *"A^lambda_{mu,nu}(I) …
  **constructs** the operator-valued coefficient"*. Grepping **every revision**
  of that `.md`: the wording never existed. The block has always read *"**is**
  the operator-valued coefficient"* — the copula the criterion asks for. Its
  `field_hash` still matches the file, so the verdict is not stale; it was
  wrong when written.
- `stochastic-mechanics/classical-limit-adelic-assembly`, `trap-superlative`.
  Quotes *"the rigorous mechanism behind the loss of quantum information"*. The
  `.md` has exactly one revision and the phrase is not in it.

Three more (`rho-k-h3a-refinement` ×2, `sigma-shell-…` ×1) were genuinely stale
rather than fabricated — they quoted prose this branch had just deleted — and
are re-adjudicated in the same PR.

## Triage tool

[`scripts/qa-stale-agent-verdicts.py`](../scripts/qa-stale-agent-verdicts.py)
splits two independent axes: **STALE** (recorded `field_hash` ≠
`sha256(file)[:12]`) and **UNFINDABLE** (no quoted prose run survives in the
block). Unfindable-and-stale = edited away; unfindable-but-current = the verdict
quotes prose that is not in the very file it was recorded against.

Measured on `main` 2026-09-04, over 3630 sidecars and 1103 agent-kind FAILs:

| bucket | count | unfindable | present | undecidable |
|---|---|---|---|---|
| STALE (hash mismatch/absent) | 179 | **27** | 62 | 90 |
| current (hash matches disk) | 924 | **166** | 560 | 198 |

## 🛑 Do NOT quote 166 as a count of bad verdicts

It is a **triage list**. Two separate over-counts were found and only one is
fixed:

1. **Fixed.** A plain substring test reported 393 in the current bucket. Evidence
   quotes ASCII-ise LaTeX (`$\lambda$` → `lambda`), so the quote cannot match
   the source verbatim. Comparing only *prose runs* (≥ 5 alphabetic words,
   ≥ 25 chars, math and punctuation as separators) gives 166 — the substring
   method over-reports by **2.4×**.
2. **Not fixed.** The tool cannot distinguish a quotation *of the block* from
   the reviewer's own prose set in quotes. `outro-stochastic-mechanics` is
   flagged on *"…'s own opening para…"*, which is the reviewer describing the
   block, not quoting it. So 166 is still an over-count of unknown size.

Confirm each case against `git log -p` on the block. A span absent from HEAD may
still have existed when the verdict was written.

## Next

- Triage the 27 stale-and-unfindable first: those are the cheap ones, since the
  block demonstrably changed.
- Decide whether `qa-sweep` should mark an agent verdict `needs-agent` when the
  `field_hash` drifts, rather than leaving it asserting `fail`. That is an
  owner/platform call — the change is in `litlfred/folio-assistant`, not here.
- Note the related trap found the same day: dropping a criterion and re-running
  `qa-sweep --only <crit>` prints `[needs-agent]` but writes **no entry**, so
  the criterion goes *absent* and a naive "any failing criteria?" check reads
  clean. An absence is not a pass.


---

## 🛑 2026-09-05 — RETRACTION: the "quotes text that was never in the block" claim is WRONG

**What I published on 2026-09-04** (bean above, PR #6681 body, commit
`1dca78c61f`): two verdicts were "confirmed against `git log`" as quoting prose
that **never existed at any revision** — hecke's `trap-nonspeakable` and
`classical-limit-adelic-assembly`'s `trap-superlative`.

**What is actually true.** Both quotes existed and were removed:

    git log --all --oneline -S "constructs the operator-valued" -- '*.md'
      5a5c153f72  qa(trap-drain): in-flight checkpoint — g01/h00/i00 partial [qou-ujp8]

    git log --all --oneline -S "rigorous mechanism behind the loss of quantum information" -- '*.md'
      e365b47d95  qa(trap-drain): in-flight checkpoint — n02/p01 partial [qou-ujp8]

Both are `qou-ujp8` trap-drain commits — i.e. the findings were **genuine**,
someone fixed the prose, and the verdicts outlived the fix. Ordinary staleness.

**How I got it wrong.** My check walked `git log --format=%h -- <current path>`,
which is not the file's history. Without `--follow` a renamed or moved block
shows a truncated log, and blocks here move between chapter directories — one
case returned **1** revision where `--follow` returns **12**. So "searched every
revision" searched almost none, and an empty result read as proof of absence.

**The rename-proof check**, which finds the text wherever it lived:

    git log --all --oneline -S '<distinctive phrase>' -- '*.md'

An empty path-limited log is not evidence. An empty `--all -S` search is.

**What survives, unchanged and still the point.** `qa-sweep` recomputes
`script`-kind criteria every run and **never** `agent`-kind ones, so a verdict
outlives the fix that addressed it and reads to every later agent as a live
defect. Five instances hit this session (hecke, rho-k ×2, sigma-shell, lr-tensor,
gb-residue). `check-sidecars.sh` does not catch it either — it keys on changed
files, not stale entries. Every re-adjudication recorded this session stands on
its own merits: in each case I read the current text and confirmed the finding
was addressed. Only the *explanation* was wrong.

**Confirmed fabricated quotes: ZERO.** Do not repeat that claim.

## A second method defect, found the same hour

The quote extractor `'([^']{25,})'` treats an **apostrophe as an opening quote**,
so a possessive or contraction in the reviewer's own prose — "the block's final
section is …", "the corpus's named token substitution" — opens a phantom
quotation running to the next apostrophe. That captures reviewer commentary that
was never in the block and never could be found there.

Fixed by requiring the opening `'` not to follow a letter. Measured effect on the
corpus:

| | before | after |
|---|---|---|
| unfindable, current bucket | 166 | **125** |
| unfindable, stale bucket | 27 | **21** |

About a quarter of the flags, not "most" — I wrote "most" in the script docstring
one command before I had the number, and corrected it. The substring-vs-prose-runs
over-report factor was also re-measured with the fix in place: **2.9×** (359
against 125), where the pre-fix figures were 393 against 166.

**So the triage list is now 125 + 21, and every entry still needs the
rename-proof per-case check before anything is cleared.**


## 2026-09-05 — the "never existed" question is CLOSED as unanswerable here, and the answer keeps moving toward "it existed"

After the retraction above I tried to get an honest count of the 21
stale-and-unfindable. Three methods, each overturning the last:

| method | confirmed genuinely stale, of 21 | why it under-reports |
|---|---|---|
| `git log --format=%h -- <path>` | 2 | not a file's history — truncates at a rename (1 revision where `--follow` gives 12) |
| `git log --all --follow -p -- <path>` | **8** | follows ONE rename chain; misses a block split, copied, or duplicated under another path |
| `git log --all -S '<phrase>' -- '*.md'` | ≥ 9 | best of the three, but only a POSITIVE test |

The third overturned the second on a case the second had cleared:
`yekutieli-quantum-li`'s *"This multiplicative integral provides the precise
formulation…"* was "no history hit" under `--follow -p`, and `-S` finds it in
`3e28f95d1e`, a `qou-ujp8` trap-drain. Note also that one `-S` hit was in an
**agent-scratch directory copy** — a path in no block's rename chain at all,
which is precisely what `--follow` cannot see.

**Every single case chased to a conclusion has turned out the same way: the
prose existed, a trap-drain fixed it, and the verdict outlived the fix.** The
count of confirmed-stale has risen at every attempt (2 → 8 → 9+) and the count
of confirmed-fabricated has stayed at **zero**.

**So the right conclusion is not a number, it is a reframing.** `UNFINDABLE`
means *the quote is not in the block now* — a staleness signal, nothing more.
The script now says so, records all three methods and why the first two
under-report, and states that its silence is not evidence a verdict was
fabricated. Do not try to produce a "never existed" count from this repo; no
method here supports one.

**What this does not change.** The mechanism is untouched and is the finding:
`qa-sweep` never recomputes `agent`-kind criteria, so a verdict outlives the fix
that addressed it. If anything this strengthens the case for the fix — if
essentially all of the 125 + 21 are drained findings rather than bad verdicts,
then the whole population is stale-and-clearable, and the right change is in
`litlfred/folio-assistant`: mark an agent verdict `needs-agent` when its
`field_hash` drifts, instead of leaving it asserting `fail`.

## Parented 2026-11-15 (owner-approved bean triage)

Parent `(none)` → `qou-5vkl`. The old parent was missing or absent, so the bean had no epic; this attaches it to the subtree its subject belongs to. No other field changed.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-15 round-2 reconcile (milestone drain, thread "Drain the stability backlog chores")

Category: process/tooling. Verdict: open; process or tooling. Checked against origin/main and the merged/closed state of every PR this bean names; no merged PR after this bean's last update settles it. Not re-measured beyond that. Ledger: /mnt/project-files/milestone-drain-2026-12-15/batch-stability-specz-gist-work/reconcile.tsv.

## 2026-12-22 — claimed (thread "Clear the stabilization platform chores", lane R5-N4)

## 2026-12-22 — thread "Clear the stabilization platform chores", lane R5-N4
PR #17409. Remainder: marking a verdict needs-agent when a block field changes is upstream in folio-assistant.

## 2026-12-22 — thread "Clear the stabilization platform chores", lane R5-N4
PR #17409 merged (b8c4dc88b1d).


## 2026-12-27T17:20Z (thread "Drain stability beans, slice 5 of 5")
Read at the platform pin on disk. Detection is already there for every reviewer kind: `qa-utils.ts summariseFreshness` (used by `qa-staleness.ts`) splits each criterion's entries into fresh and stale by `entryIsFresh` on `field_hash`, agent entries included. So a drifted agent `fail` is reported as stale by `qa-staleness.ts`. What is still missing is the write: `qa-sweep.ts` does not change the stored agent entry to `needs-agent` when its hash drifts. That code is in cat-harness-tools, which this thread cannot push to (repo scope: qou, folio-assistant, qou-private). Left for a thread with cat-harness-tools access. Nothing more to do on the qou side.

## 2026-12-27T17:40Z (thread "Link drafts board from banner and navbar")
The cat-harness-tools write is in PR https://github.com/litlfred/cat-harness-tools/pull/2756 (handed to the merge thread). qa-sweep now adds `needs_agent: true` to the latest agent entry when it is a non-fresh fail or warn, and keeps the verdict. The schema change (TS, zod, JSON, Python) is additive. Close this bean once 2756 merges and a sweep has run on qou.

## 2026-12-30T11:55Z — Post-#21664 5-Volume Live Attestation Census & Open-PR Cross-Reference (Worker S7, `qou-sw29`)

Measured live on post-`#21664` `origin/main` (`1416b836a58edb38e00fac849ad1028ba4913e71`) across `test/attestations/block-qa/folio/{meqou-foundations,meqou-geometry-and-mass,meqou-standard-model,meqou-empirics,meqou-annexes,speculative-open-problems}` using `folio-assistant-sci/pipeline/lean-formal-ref.ts` + `LEAN_PACKAGES` (`formal_ref_configured: true`, `2,093` Lean-resolved blocks) and `cat-harness-tools/pipeline/qa-utils.ts` (`entryIsFresh` over `freshnessKeys(def) = depends_on ∪ also_invalidated_by` with `lean_statement` signature hashing):

### 1. Store Inventory & Post-Move Orphaned Attestation Files
- **Total `.attestations.json` stores across the 6 active paper folders:** **`4,717`** = **`4,582` live blocks** + **`135` orphaned stores** whose `.md` and `.ts` no longer exist at that block root (`3` `meqou-foundations`, `12` `meqou-geometry-and-mass`, `85` `meqou-standard-model`, `21` `meqou-empirics`, `10` `meqou-annexes`, `4` `speculative-open-problems`).
- **Legacy pre-split directory (`test/attestations/block-qa/folio/quantum-observable-universe/`):** **`6` additional orphaned stores** (`3` under `q-geometric-langlands/*` — retired in open Ready PR `#21709` — and `3` under `appendix-qvalues/{proton-mass-substrate-identity,qbeta-ck-truncation-canonical,qvalue-derivation-chain}.attestations.json`).

### 2. Per-Paper Breakdown of Latest `agent`-Kind Verdicts Across `4,582` Live Blocks
Total latest `agent`-kind verdicts: **`92,338`** (`90,098` `pass`, `872` `fail`, `508` `warn`, `859` `n/a`, `1` `advisory`).

| Paper | Att Stores | Live Blocks | Orphan Stores | `pass` Total | `pass` No `field_hash` | `pass` Stale `.md` | `pass` Stale `.lean` (eff / raw) | `pass` Quote Absent `.md` | `fail` Total | `fail` No `field_hash` | `fail` Stale `.md` | `fail` Stale `.lean` (eff / raw) | `fail` Platform Stale / Fresh | `fail` Quote Absent `.md` |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| `meqou-foundations` | 1,012 | 1,009 | 3 | 21,180 | 11,369 | 8,877 | 6,202 / 1,619 | 604 | 99 | 0 | 95 | 17 / 20 | 96 / 3 | 51 |
| `meqou-geometry-and-mass` | 872 | 860 | 12 | 16,767 | 8,672 | 7,342 | 4,628 / 925 | 437 | 88 | 0 | 87 | 12 / 16 | 88 / 0 | 32 |
| `meqou-standard-model` | 1,892 | 1,807 | 85 | 37,072 | 19,563 | 16,035 | 11,419 / 2,607 | 1,200 | 505 | 3 | 490 | 31 / 60 | 499 / 6 | 206 |
| `meqou-empirics` | 435 | 414 | 21 | 8,164 | 3,831 | 3,724 | 880 / 187 | 188 | 101 | 0 | 95 | 5 / 4 | 100 / 1 | 32 |
| `meqou-annexes` | 443 | 433 | 10 | 5,383 | 2,358 | 2,649 | 964 / 147 | 91 | 28 | 0 | 28 | 3 / 3 | 28 / 0 | 11 |
| `speculative-open-problems` | 63 | 59 | 4 | 1,532 | 939 | 578 | 453 / 74 | 44 | 51 | 0 | 51 | 0 / 0 | 51 / 0 | 28 |
| **Total** | **4,717** | **4,582** | **135** | **90,098** | **46,732** | **39,205** | **24,546 / 5,559** | **2,564** | **872** | **3** | **846** | **68 / 103** | **862 / 10** | **360** |

Key findings:
- **98.9% (`862 / 872`) of live agent `fail` verdicts (and `507 / 508` `warn` verdicts) are platform-stale under `entryIsFresh`**; only **`10`** agent `fail` verdicts across all 6 papers are fresh against current `.md`/`.lean` hashes (`3` `proof-narrative-lean-equiv`, `1` each on `proof-no-false-premise`, `proof-statement-integrity`, `proof-substantive`, `trap-nonspeakable`, `trap-superlative`, `trap-thesis-restatement`, `trap-triples`).
- **`.ts`-only `#21664` split churn vs platform `freshnessKeys`:** `2,051` `pass` and `14` `fail` entries have `fh.ts != current.ts` with unchanged `.md` and `.lean`; platform `entryIsFresh` properly keeps `md`-only criteria fresh on `.ts`-only edits (whereas `scripts/qa-stale-agent-verdicts.py` checks `ts` indiscriminately and misses library `lean.ref`s).
- **Missing `field_hash` entirely:** `46,732` legacy `pass` verdicts (`da-*`, `voice-branch-jargon`, `milnor-*`, `proof-rater-*`), `169` `warn` verdicts, and exactly **`3` `fail` verdicts** — all three on `proof-no-false-premise`: `folio/meqou-standard-model/mass-habiro-plancherel/jet-filtration-binding-extensive`, `folio/meqou-standard-model/mass-habiro-plancherel/magic-A-binding-formula`, and `folio/meqou-standard-model/mass-theory/three-calibration-inputs`.
- **Quoted snippets absent from live `.md` (staleness triage signal per `2026-09-05` ruling above — `0` confirmed fabricated quotes):** `360` `fail` (`355` with stale/missing `field_hash.md`, `5` fresh-`md` reviewer commentary; `423` when double-quoted runs are included) and `2,564` `pass` (`3,164` with double quotes). By `fail` criterion: `trap-superlative` (`133`), `trap-nonspeakable` (`55`), `trap-thesis-restatement` (`52`), `trap-closing-aphorism` (`42`), `trap-meta-commentary` (`17`), `proof-narrative-lean-equiv` (`15`), `trap-em-dash` (`13`), `trap-negation-contrast` (`12`), `trap-triples` (`7`), `proof-substantive` (`5`), `trap-rhetorical-pivot` (`4`), `expo-milnor-clarity` (`3`), `proof-statement-integrity` (`1`), `wall-side-proof` (`1`).

### 3. Cross-Reference Against Open PRs (`#21645..#21725`)
- **Upstream blocker `litlfred/cat-harness-tools#2756` (`qa-sweep: mark a stale agent fail/warn as needs_agent`):** Still `state: "open"`, `merged: false` (`qou` `index.lock.json` currently pins `cat-harness-tools` @ `02dbc5a5580b`). Keeping `qou-vstf` `in-progress` per the `2026-12-27T17:40Z` close gate.
- **In-flight `litlfred/qou` Ready PRs touching `.attestations.json` (`13` open PRs):**
  - `#21658` (`96` stores / `95` live blocks): refreshes **`8`** stale `fail` and **`618`** stale `pass` verdicts;
  - `#21669` (`25` stores / `24` live blocks): refreshes **`9`** stale `fail` and **`354`** stale `pass` verdicts;
  - `#21678` (`23` stores / `10` live blocks): refreshes **`1`** stale `fail` and **`112`** stale `pass` verdicts;
  - `#21688` (`23` stores / `16` live blocks): refreshes **`1`** stale `fail` and **`81`** stale `pass` verdicts;
  - `#21709` (`8` stores / `5` live blocks): retires **`3 / 6`** legacy `quantum-observable-universe/q-geometric-langlands/*` orphan stores and refreshes **`3`** stale `fail` + **`66`** stale `pass` verdicts;
  - `#21715` (`6` stores): **`44`** stale `pass`; `#21717` (`11` stores): **`2`** stale `fail` + **`44`** stale `pass`; `#21721` (`7` stores): **`3`** stale `fail` + **`123`** stale `pass`; `#21723` (`1` store): **`2`** stale `fail` + **`38`** stale `pass`; `#21647/#21660/#21671/#21680/#21684/#21719` (`53` stores): `4` stale `pass` + fresh cold reviews.
  - **Deduplicated union refreshed by open Ready PRs:** **`24 / 862`** stale `fail` verdicts, **`1,233 / 87,778`** stale `pass` verdicts, and **`3 / 141`** orphan stores — leaving **`838` genuinely remaining stale `fail` verdicts** and **`138` unretired orphan `.attestations.json` files**.

### 4. Actionable Drain Batches
1. **Batch 1 (Merge `cat-harness-tools#2756` + repin + `qa-sweep`):** Merge `litlfred/cat-harness-tools#2756`, repin `index.lock.json`, and run `qa-sweep` across the 5 `meqou-*` papers + `speculative-open-problems` to stamp `needs_agent: true` on all `838` remaining stale `fail` and `507` stale `warn` verdicts (satisfying `qou-vstf`'s mechanism gate).
2. **Batch 2 (Orphaned `.attestations.json` retirement — `138` files):** Remove the `135` blockless `.attestations.json` stores across `meqou-*` + `speculative-open-problems` and the `3` remaining `quantum-observable-universe/appendix-qvalues/*.attestations.json` stores (after `#21709` removes `q-geometric-langlands/*`).
3. **Batch 3 (Stale `trap-*` / exposition `fail` re-adjudication — `715` stale `fail`s incl. `338` quote-absent):** Cold-review drained `trap-superlative` (`301`), `trap-nonspeakable` (`117`), `trap-thesis-restatement` (`98`), `trap-closing-aphorism` (`64`), `trap-em-dash` (`37`), `trap-meta-commentary` (`33`), `trap-negation-contrast` (`29`), `trap-triples` (`20`), `trap-rhetorical-pivot` (`9`), `expo-milnor-clarity` (`5`), `voice-statement-no-interpretation` (`2`).
4. **Batch 4 (Stale `proof-*` & missing-`field_hash` `fail` re-adjudication — `131` stale `fail`s):** Cold-review the remaining stale `proof-narrative-lean-equiv` (`86` gross, `~65` net of open PRs), `wall-side-proof` (`17`), `proof-statement-integrity` (`14`), `proof-substantive` (`12`), and the `3` missing-`field_hash` `proof-no-false-premise` fails (`jet-filtration-binding-extensive`, `magic-A-binding-formula`, `three-calibration-inputs`).

### 2026-12-30T12:21Z — Batch 2 Ready PR #21740 Opened (Worker S7, `qou-sw29`)
- Opened file-disjoint Ready PR **#21740** (Closes #21739, head `5a0064d2ae6342d1141c0864494a9a39ec6804da`, `merge-guard` `9/9 PASS`):
  - Archived **`137`** verified orphaned/superseded `.attestations.json` stores (`131` across `meqou-*` + `speculative-open-problems`, `6` under `quantum-observable-universe/{appendix-qvalues,q-geometric-langlands}`) byte-identically to `cat/cat-harness/fsh-guts @ d155f88d242` (`fsh-guts/deprecated/orphaned-attestations/`) via `scripts/retire-to-fsh-guts.sh` (`fsh-guts-deletion-guard.py --base origin/main`: `OK`).
  - Relocated **`1`** 4-key byte-matching moved store (`sdp-weak-duality-proof.attestations.json`: `appendix-mass-binding-algorithms -> appendix-finite-duality`) and updated `subject.id`/`subject.path`.
  - Combined with `#21709` (`3` stores), **`141 / 141` (`100%`)** of MEQOU + `speculative-open-problems` + legacy `quantum-observable-universe` blockless `.attestations.json` stores are retired or relocated (leaving only 1 companion-paper store `unital-groebner-bases/unital-groebner-bases-chapter/buchberger-converse.attestations.json`).


### Batch 4A Cold Re-Review Landed in Ready PR `#21775` (`2026-12-30T13:33:39Z`, Sibling S7)

- Opened **Ready PR `#21775`** (`Closes #21760`, branch `claude/vstf-batch4a-proof-qa-rereview-2026-12-30`, HEAD `7e1b02e811d39a0d908cc3278e8a1365f50e0cb6`, `merge-guard` **`9/9 PASS`**, `KG-UPDATE: PASS`, `strangler-ratchet-diff --fast` clean across all 16 ratchets).
- Cold-reviewed **`18` strictly file-disjoint post-`#21664` blocks (`19` `proof-*` verdicts total, `0` content edits)** via `qa-agent-entry.ts`:
  - **Emptied all `3` missing-`field_hash` `proof-no-false-premise` `fail` verdicts across the corpus (`3 -> 0`):**
    1. `meqou-standard-model/mass-habiro-plancherel/jet-filtration-binding-extensive`: `pass` (`QOU.Mass.jetBinding_extensive` sorry-free under inhabited sign hypotheses).
    2. `meqou-standard-model/mass-habiro-plancherel/magic-A-binding-formula`: `proof-no-false-premise` -> `pass` (`conj:magic-numbers-bring` dropped `2026-12-27`); `proof-narrative-lean-equiv` -> honest fresh-hash `fail` (`MagicABindingFormula.rho_F : Nat -> Nat -> R` unconstrained per `(Z, N)`, filed child bean **`qou-mabf`** under `qou-5vkl`).
    3. `meqou-standard-model/mass-theory/three-calibration-inputs`: honest fresh-hash `fail` (`Z[q_0^{+-1/2}]` in `.md:9-23` / `ThreeCalibrationFactorisation.factorises` contradicted by `E_0 = m_e/(q_0(q_0-1))` in `.md:25-28` and period observables; tracked by open bean **`qou-ro86`** under `qou-5vkl`).
  - **Drained `15` platform-stale `proof-substantive` (`9`) and `proof-statement-integrity` (`6`) `fail` blocks to cold-verified `pass`** (`braid-chirality-blind-to-hypercharge-sign`, `alexander-theorem`, `markov-theorem`, `pontryagin-dual-coxeter-character`, `trace-locality-meets-gs-nonlocality`, `trm-hopf-sigma1-sq-closed-form`, `q-heat-equation-unique`, `r-matrix-braiding-structure`, `mi-sw-abelianisation`, `feynman-markov-identification`, `topological-mass-cat-eigenspace`, `atom-word-unique`, `sorting-color-energy`, `box-braid-irreducibility`, `nucleon-ordering-factorization`).
- **Sidecar migration note for Batch 4B:** `4` additional already-verified blocks (`knot-eigenbasis-complete`, `spectral-sequence-collapse`, `hyperelliptic-z5-classification`, `rj-canonical-inner-product`) carry un-migrated co-located `<block>.qa.json` sidecar judgements (`agent:lane2-2026-12-22`) that require `bun run cat qa:attestations:migrate` before `qa-agent-entry.ts` writes to their stores.

### Wave 4 Progress — Batch 4B (`2026-12-30`, Ready PR `#21789` @ `0a982163193025947023063dbe0e7c20011424e8`, `Closes #21785`)
- Migrated non-script judgements from `7` co-located `<block>.qa.json` sidecars into `test/attestations/block-qa` stores (`copy, never strip` per `migrate-qa-attestations.ts`; `0` `.qa.json` edits or deletions): `knot-eigenbasis-complete`, `spectral-sequence-collapse`, `hyperelliptic-z5-classification`, `rj-canonical-inner-product`, `cohomologous`, `universal-braid-branching`, and `schur-weyl-mass-decomposition`.
- Cold-verified `20` stale `proof-*` `fail` verdicts across `18` strictly file-disjoint blocks (`0` edits to `.md`/`.ts`/`.lean`):
  - `11` sorry-free Lean `pass` verdicts with fresh `md` + `ts` + `lean` + `lean_statement` hashes (and canonical `md` + `ts` on `MathlibContrib`-shimmed `skein-mass-from-linking`): `knot-eigenbasis-complete` (`proof-substantive`), `spectral-sequence-collapse` (`proof-narrative-lean-equiv`), `hyperelliptic-z5-classification` (`proof-substantive`), `rj-canonical-inner-product` (`proof-narrative-lean-equiv`), `cohomologous` (`proof-narrative-lean-equiv`), `universal-braid-branching` (`proof-narrative-lean-equiv`), `pieri-photon-shift` (`proof-statement-integrity`), `schur-weyl-mass-decomposition` (`proof-narrative-lean-equiv`), `confinement-sdp` (`proof-statement-integrity`), `skein-mass-from-linking` (`proof-statement-integrity`), and `atomic-lp-stability` (`proof-statement-integrity`).
  - `1` Case-(c) externally cited proposition `n/a` retirement (`bring-harmonic-area-ratio`, `provedIn: martelli2016`, `tracking: ["qou-bh2a"]`).
  - `8` `n/a` retirements across `6` blocks demoted or restated to `conjecture`/`definition`/`remark` outside `proof-*` `applies_to` (`em-coupling-bring-zero-mode`, `photon-ir-zero-mode-bring`, `six-term-mass-formula-complete`, `six-term-per-derivation-weights`, `jet-prefix-gb-filtration`, `atomic-nf-witness`).
- Cumulative Batch 4A (`#21775`) + Batch 4B (`#21789`): `36` blocks / `41` `proof-*` verdicts cold-re-reviewed (`0` content file edits). Remaining `proof-*` `fail` backlog for Batch 4C+ consists primarily of demoted non-provable `conjecture`/`remark`/`definition`/`identification` blocks (`n/a` retirements) and standalone `proof` blocks.

### Wave 5 Progress — Batch 4C (`2026-12-30`, Ready PR `#21799` @ `2e80d485b18252d1ad2c6c72eafc8a6b3f2fbb05`, `Closes #21795`)
- Inspected all `40` `.ts` manifests across `40` strictly file-disjoint blocks demoted or restated to non-provable kinds (`16` `conjecture`, `11` `definition`, `11` `remark`, `2` `identification`), migrated `1` co-located `.qa.json` sidecar (`lepton-bring-surface-h3-3channel`, copy-never-strip, `0` deletions), and recorded `40` cold-verified `proof-narrative-lean-equiv` `n/a` retirements via `qa-agent-entry.ts` (`0` content edits).
- Cumulative Batch 4A (`#21775`) + Batch 4B (`#21789`) + Batch 4C (`#21799`): `76` blocks / `81` stale `proof-*` `fail` verdicts cold-re-reviewed (`0` content file edits), leaving `21` demoted blocks + `14` standalone `proof` blocks for Batch 4D.

### Wave 6 Progress — Batch 4D (`2026-12-30`, Ready PR `#21808` @ `debc068361029b55c3f0e0f4604d5b0f7122f28c`, `Closes #21802`)
- Individually inspected all `35` `.ts` manifests across the final `21` demoted non-provable blocks (`10` `conjecture`, `10` `remark`, `1` `definition`) and `14` standalone `proof` blocks carrying stale `proof-narrative-lean-equiv` `fail` verdicts outside `applies_to`, and recorded `35` cold-verified `n/a` retirements via `qa-agent-entry.ts` (`0` content edits, `0` deletions).
- Cumulative across Batch 4A (`#21775`), Batch 4B (`#21789`), Batch 4C (`#21799`), and Batch 4D (`#21808`): **`111` blocks / `116` stale `proof-*` `fail` verdicts cold-re-reviewed** (`0` remaining disjoint non-provable stale `proof-*` `fail` blocks in the repository).

### Wave 7 Progress — Post-Koszul Stale-Fail Census & Batch 5 (`2026-12-30`, Ready PR `#21877` @ `d794d2b7a912d969901ed82ebb306df79f70d9d5`, `Closes #21873`)
- **Post-`#21775/#21789/#21799/#21808` & Post-Koszul (`f9e0a965ad63`) Census (`542` failing stores out of `4,685`):** `proof` down to `3` stale + `4` fresh (`0` `outsideAppliesTo`); `wall` `17` stale (`0` fresh); `voice` `2` stale (`0` fresh); `da` `5` stale + `4` fresh; `expo` `5` stale; `detangler` / script-quality `4` stale (`automated: true`); `trap-*` `699` stale + `13` fresh.
- **Koszul Bridge Intersection Findings (`17` Stage-`T2` bridges):** Zero `proof-*`/`wall-*`/`da-*` contradictions. Three `trap-*`-failing molecular/H-bond blocks directly intersect `CoreValenceKoszulHybridizationAndBondAnglesBridge` (`9c4a365d478`) and are prime prose-update candidates: (1) `molecular-construction/domain-weight-vsepr-angles` still says *"the base for a third-row atom is chosen, not derived"*, now algebraically derived via coupled core-valence Koszul SES Schur `l=1` barrier `kappa_p(n,q) = (n-2)[3]_q` (`kappa_p(2)=0` `sp^3`, `kappa_p(3)=[3]_{q_0} > 3`); (2) `molecular-construction/h2s-angle-s3-braid-holonomy` uses ad-hoc Bring `f_s = (1/sqrt(5))/(n-1)^2`, superseded/complemented by the 12-molecule Coulson-Bent Koszul atlas (MAE `0.215 deg`); (3) `information-theory/molecular-hbond-phase-transition` intersects `water_k4_koszul_cooperativity_identity` (`[2]_{q_0} - 1 = 1.01090`, cutting `L_vap(H_2O)` error `4.76x` to `-0.286%`).
- **Batch 5 (`#21877`):** Migrated `5` co-located `.qa.json` sidecars (`copy, never strip`) and recorded `22` cold-verified verdicts across `20` disjoint blocks (`14` `pass` + `8` `n/a`), reducing remaining disjoint stale `proof-*` fails to **`0`**, stale `voice-*` fails to **`0`**, and stale `wall-side-proof` fails from `17` to **`1`** (`weak-spectral-completeness`).

### Wave 8 / Batch 6 Progress (2026-12-30T18:38:57Z, Sibling S7)
- Opened Ready PR `#21899` (`Closes #21887`, branch `claude/vstf-batch6-da-expo-trap-2026-12-30`, HEAD `aff68e324de76dbce9ba75e26f499bdd6676ec99`, `merge-guard` `9/9 PASS`).
- Cold-adjudicated `33` stale `block-qa` verdicts across `25` strictly file-disjoint `.attestations.json` stores (`5` legacy `.qa.json` histories merged via copy-never-strip; `0` `.md`/`.ts`/`.lean`/`.qa.json` edits or deletions):
  * Drained `100%` of remaining disjoint stale `wall-side-proof` (`1/1`), `da-*` (`5/5` stores / `9` verdicts), and `expo-milnor-clarity` (`5/5` stores) fails (`10` unique non-trap stores) plus `15` disjoint `trap-*` stores.
  * Verdict breakdown: `16 pass`, `1 n/a` (`electroweak-higgs-torus-link-triplet` `expo-milnor-clarity`, `kind: identification`), `16` honest fresh-hash `fail` verdicts where live defects or `[qsb4 triage]` / `qou-aw45` flags remain.

### Wave 9 / Batch 7 Progress (2026-12-30T18:51:45Z, Sibling S7)
- Opened Ready PR `#21915` (`Closes #21903`, branch `claude/vstf-batch7-trap-rereview-2026-12-30`, HEAD `d79749d44e72aad1daecb8397a0d99edc20f94ca`, `merge-guard` `9/9 PASS`).
- Cold-adjudicated `46` stale `trap-*` verdicts across `30` strictly file-disjoint `.attestations.json` stores in `meqou-annexes` and `meqou-empirics` (`0` `.md`/`.ts`/`.lean`/`.qa.json` edits or deletions): `20 pass` and `26` honest fresh-hash `fail` verdicts (`480 -> 450` remaining disjoint stale `trap-*` stores).

### Wave 10 / Batch 8 Progress (2026-12-30T19:06:00Z, Sibling S7)
- Opened Ready PR `#21935` (`Closes #21917`, branch `claude/vstf-batch8-trap-rereview-2026-12-30`, HEAD `970c8cc6d7e2d944a6b1913049aea183e1dcbc19`, `merge-guard` `9/9 PASS`).
- Cold-adjudicated `38` stale `trap-*` verdicts across `30` strictly file-disjoint `.attestations.json` stores in `meqou-empirics/predicted-spectra` (`0` `.md`/`.ts`/`.lean`/`.qa.json` edits or deletions): `24 pass` and `14` honest fresh-hash `fail` verdicts (`450 -> 420` remaining disjoint stale `trap-*` stores).

### Wave 11 / Batch 9 Progress (2026-12-30T19:18:50Z, Sibling S7)
- Opened Ready PR `#21944` (`Closes #21938`, branch `claude/vstf-batch9-trap-rereview-2026-12-30`, HEAD `0be035f6c690675838a31a29d43b2772934f9a5d`, `merge-guard` `9/9 PASS`).
- Cold-adjudicated `34` stale `trap-*` verdicts across `30` strictly file-disjoint `.attestations.json` stores in `meqou-empirics` and `meqou-foundations` (`0` `.md`/`.ts`/`.lean`/`.qa.json` edits or deletions): `22 pass` and `12` honest fresh-hash `fail` verdicts (`420 -> 390` remaining disjoint stale `trap-*` stores).

- **2026-12-30 (S7 Wave 12 — Batch 10 Ready PR `#21960`, `Closes #21954`, `9/9 merge-guard PASS`, HEAD `24a37ae813cc47689a21a85638ce915906df8625`):** Cold re-reviewed `30` more strictly file-disjoint stale `trap-*` `.attestations.json` stores across `folio/meqou-foundations/quantum-observable-universes/` and `quantum-universes/` (`34` verdicts total: `26 pass` where prose rewrites eliminated the flagged rhetorical/structural trap; `8` honest fresh-hash `fail` across `7` blocks where the flagged defect persists in live `.md`: `j1e-local-states`, `q-laplacian-spectral-tower` [$r=4$ $\mathbb{Q}(\zeta_r)$ vs $\mathbb{Q}(\zeta_{2r})$ overclaim], `q-logarithm-properties`, `quantum-torsion-motivation`, `reeb-contact-universal-computer` [$2\times$: `trap-thesis-restatement` + `trap-nonspeakable`], `simplicity-from-category`, and `spin-labels-su2`; remaining stale `trap-*` backlog `388 -> 358`).

- **2026-12-30 (S7 Wave 13 — Batch 11 Ready PR `#21988`, `Closes #21970`, `9/9 merge-guard PASS`, HEAD `2ba4d1d20b7f72b991c7f8f32ea5923cd37d02d3`):** Cold re-reviewed `30` more strictly file-disjoint stale `trap-*` `.attestations.json` stores across `folio/meqou-foundations/quantum-universes/` and `folio/meqou-geometry-and-mass/` (`36` verdicts total: `24 pass` where prose rewrites eliminated the flagged rhetorical/structural trap; `12` honest fresh-hash `fail` across `10` blocks where the flagged defect persists in live `.md`: `monoidal-justification` [DHR hypotheses omitted], `rigid-monoidal-intro`, `rigid-monoidal-vect` [$\mathbb{C}[z]$ modules vs $\mathcal{O}(\mathrm{SU}(2))$ comodules], `scheme-notation`, `unit-simplicity`, `t211-ideal-annihilation`, `categorical-chain-convergence-mechanisms-table-data` [row $N=3$ `0.0094 ppm = 9.4 ppb` annotated `clears 1 ppb`], `finite-connes-forces-trivial-kernel` [$2\times$], `frobenius-gram-matrix-context`, and `hecke-radical-is-temperley-lieb` [$2\times$]; remaining stale `trap-*` backlog `358 -> 328`).

- **2026-12-30 (S7 Wave 14 — Batch 12 Ready PR `#22003`, `Closes #21994`, `9/9 merge-guard PASS`, HEAD `5a0c50ae0fec6902737a00625490439725d043f6`):** Cold re-reviewed `30` more strictly file-disjoint stale `trap-*` `.attestations.json` stores across `folio/meqou-geometry-and-mass/` and `folio/meqou-standard-model/` (`41` verdicts total: `26 pass` where prose rewrites eliminated the flagged rhetorical/structural trap; `15` honest fresh-hash `fail` across `11` blocks where the flagged defect persists in live `.md`: `per-block-hopf-jones-absorption-pattern` [excised convention-C `-0.142` vs convention-D `-0.158016` and missing $P(q)$ factor on $V_{(2,1)}$], `phi-d-syt-count-conjecture`, `phi-n-global-section` [$2\times$], `qou-motivic-galois-instance-per-cell` [mixed numerator/full $|F|$ table cells], `quantum-bloch-group-framework-connection`, `hyperbolic-knot-shape-fields`, `kummer-bloch-wigner-identity`, `crossing-parity-test` [$2\times$], `gas-constant-derivation`, `force-knot-identification` [$2\times$: post-table restatement + false 3-vs-30 $S_3$-subgroups-of-$S_5$ presupposition], and `torus-knot-prime-powers` [$2\times$]; remaining stale `trap-*` backlog `328 -> 298`, breaking below `300`).

- **2026-12-30 (S7 Wave 15 — Batch 13 Ready PR `#22016`, `Closes #22006`, `9/9 merge-guard PASS`, HEAD `4cf6c64f02edbcc79d88c8ba00a9ed108603908d`):** Cold re-reviewed `30` more strictly file-disjoint stale `trap-*` `.attestations.json` stores across `folio/meqou-standard-model/{knots-particles-confinement,mass-archimedean-realisation}/` (`45` verdicts total: `26 pass` where prose rewrites eliminated the flagged rhetorical/structural trap; `19` honest fresh-hash `fail` across `15` blocks where the flagged defect persists in live `.md`: `archimedean-image-table`, `atomic-mass-gb-nf-interpretation` [$2\times$], `bring-figure-eight-depth-2-witness`, `bring-trilog-imaginary-tate-rational` [self-contradictory `stands alone` closer after 2D real-part span], `cl3-zeta5-orbit-sum-identity`, `conj-canonical-knot-id-sdp`, `conj-im-q-physical-role` [$2\times$], `conj-lepton-tower-h-n-plus-1-branching` [$2\times$], `crystal-bases-path-a` [`hours to milliseconds` vs `13.7 s` in `.ts` status note], `derived-mass-formula-light-isotopes-context` [`systematically under-predicts ... 30% to 76%` contradicted by deuteron `+41%` row], `dt-spectrum-bar-eigenspace`, `figure-8-archimedean-illustration` [incl. `realises on 4 strands` for a $B_3$ word], `flavor-dressing-functor`, `frobenius-antipode-neutron-tower-closure` [$2\times$], and `frobenius-antipode-unifies-chirality-and-tower-interpretation`; remaining stale `trap-*` backlog `298 -> 268`).

- **2026-12-30 (S7 Wave 16 — Batch 14 Ready PR `#22029`, `Closes #22022`, `9/9 merge-guard PASS`, HEAD `c9c8b98fff14a6b81b6582dae58e4a0b1a6601d9`):** Cold re-reviewed `30` more strictly file-disjoint stale `trap-*` `.attestations.json` stores in `folio/meqou-standard-model/mass-archimedean-realisation/` (`47` verdicts total: `28 pass` where prose rewrites eliminated the flagged rhetorical/structural trap; `19` honest fresh-hash `fail` across `14` blocks where the flagged defect persists in live `.md`: `frobenius-cocasimir-refuted-deuteron`, `frobenius-packing-density`, `frobenius-self-duality-forces-lp-dual-extraction-interpretation`, `habiro-precision-ladder-equivalence-context` [$2\times$], `hecke-baer-star-generic-interpretation` [$2\times$], `hecke-quandle` [$2\times$], `jet-tower-uniform-delta-max` [witness-contradicted `decays geometrically by exactly hbar_q^2`], `jones-faithfulness-crossing-8`, `kashaev-as-archimedean-realization`, `knot-factor-frobenius-pairing`, `knot-factor-spectral-summary`, `knot-indexed-convolution-grid-context` [$2\times$], `knot-mass-formula-unified` [$2\times$], and `lp-dual-scaling-conjecture`; remaining stale `trap-*` backlog `268 -> 238`).

- **2026-12-30 Wave 17 (`qou-vstf` Batch 15 — Ready PR `#22038`, `Closes #22033`, HEAD `432e883e29b4`):** Cold full-text re-review of `30` strictly disjoint stale `trap-*` stores (`45` verdicts: `28 pass`, `17` honest fresh-hash `fail` across `13` blocks) in `folio/meqou-standard-model/mass-archimedean-realisation/`, draining the disjoint stale `trap-*` backlog `238 -> 208` (`9/9 merge-guard PASS`). Flagged real remaining prose/table defects including the 1-sentence destroyed-table stub in `rho-k-graded-expansion-table1-data.md`, broken space-containing anchors in `mass-tower-syt-cells.md:6,60`, escaped-markdown artefacts in `mass-endomorphism-tower-sketch.md:23-24`, and `10x` vs `50x` speedup contradiction in `qmn-recursive-memoized`.

- **2026-12-30 Wave 18 (`qou-vstf` Batch 16 — Ready PR `#22057`, `Closes #22044`, HEAD `5ff117f46368`):** Cold full-text re-review of `30` strictly disjoint stale `trap-*` stores (`44` verdicts: `27 pass`, `17` honest fresh-hash `fail` across `13` blocks) across `meqou-annexes`, `meqou-foundations`, `meqou-geometry-and-mass`, and `meqou-standard-model`, breaking the disjoint stale `trap-*` backlog below `200` (`208 -> 178`, `9/9 merge-guard PASS`). Flagged real remaining defects including the 1-sentence destroyed-section stub in `tau-M-asymptotic-rep-theory-interpretation.md:13-15` (Section 2 Jucys–Murphy elements), dimensionful `m_n - m_p` misclassified as a dimensionless ratio in `two-tier-scaling-pq.md:56`, and unbacked witness claims in `gluing-certification-mechanical-reach.md:41` and `tower-binding-energy.md:17`.

- **2026-12-30 Wave 19 (`qou-vstf` Batch 17 — Ready PR `#22070`, `Closes #22061`, HEAD `103bec0047b6`):** Cold full-text re-review of `30` strictly disjoint stale `trap-*` stores (`45` verdicts: `24 pass`, `21` honest fresh-hash `fail` across `13` blocks) across `mass-endomorphism`, `mass-archimedean-realisation`, and `mass-habiro-plancherel`, draining the disjoint stale `trap-*` backlog `178 -> 148` (`9/9 merge-guard PASS`). Flagged real remaining defects including in-place self-corrections in `gram-matrix-spectral-connection.md`, verbless sentence / nonexistent 'continuous strong-duality theorem' in `confinement-nf-structure-forcing.md:13`, false knot-triviality claim in `feynman-classical-limit-interpretation.md:7`, and 4-digit 'exact' isospin claim in `brane-tower-z-habiro.md:74`.

- **2026-12-30 Wave 20 (`qou-vstf` Batch 18 — Ready PR `#22082`, `Closes #22078`, HEAD `51fa71d19069`):** Cold full-text re-review of `30` strictly disjoint stale `trap-*` stores (`37` verdicts: `27 pass`, `10` honest fresh-hash `fail` across `8` blocks) across `information-theory` and `mass-habiro-plancherel`, draining the disjoint stale `trap-*` backlog `148 -> 118` (`9/9 merge-guard PASS`). Flagged real remaining defects including the 6x overstated `80x` vs `13.5x` gap-closure ratio and `'canonical formalism'` / `'**canonical witness**'` sweep artefacts in `magic-A-binding-formula-context.md`, `'The canonical formalism computes...'` in `lr-coefficient-hecke.md:21`, and duplicated `<a, b>_F` mediation display in `hecke-charge-mass-duality.md`.
- **2026-12-30 Wave 21 (`qou-vstf` Batch 19 — Ready PR `#22102`, `Closes #22095`, HEAD `e170917473e0`):** Cold-reviewed 30 strictly disjoint stale `trap-*` `.attestations.json` stores across `mass-habiro-plancherel` (draining the chapter to `0`) and `mass-theory` (`44` verdicts: `28 pass`, `16` honest fresh-hash `fail`; `9/9 merge-guard PASS`; disjoint repo backlog **`118 -> 88`**, breaking `< 100`).
- **2026-12-30 Wave 22 (`qou-vstf` Batch 20 — Ready PR `#22117`, `Closes #22108`, HEAD `48e10c99075d`):** Cold-reviewed 30 strictly disjoint stale `trap-*` `.attestations.json` stores across `mass-archimedean-realisation`, `mass-theory`, `measurement-observation`, `molecular-construction` (draining all four chapters' remaining disjoint stale `trap-*` stores to `0`), and `nuclear-interactions` (`36` verdicts: `24 pass`, `12` honest fresh-hash `fail`; `9/9 merge-guard PASS`; `72` disjoint stores remaining including 14 newly unblocked from merged content PRs).
- **2026-12-30 Wave 23 (`qou-vstf` Batch 21 — Ready PR `#22125`, `Closes #22118`, HEAD `1b2bf2e30227`):** Cold-reviewed 30 strictly disjoint stale `trap-*` `.attestations.json` stores in `nuclear-interactions` (`40` verdicts: `24 pass`, `16` honest fresh-hash `fail`; `9/9 merge-guard PASS`; disjoint repo backlog **`71 -> 41`**, breaking `< 50`).
- **2026-12-31 Wave 24 MILESTONE (`qou-vstf` Batch 22 — Final Drain Ready PR `#22143`, `Closes #22134`, HEAD `57e6b35451d1`):** Cold-reviewed **all 44** remaining strictly disjoint stale `fail` `.attestations.json` stores across the entire repository (`41` `trap-*` stores + `3` newly unblocked non-trap stores across `nuclear-interactions`, `organic-chemistry`, `particles-defined`, `stochastic-mechanics`, `observations`, `knots-particles-confinement`, and `speculative-open-problems/q-geometric-langlands`; `78` verdicts: `49 pass`, `1 n/a`, `28` honest fresh-hash `fail`; `9/9 merge-guard PASS`). **MILESTONE REACHED: `480 -> 0` — `0` disjoint stale attestation `fail` verdicts remain across ALL categories repo-wide!** (Only stores touched by active/queued PRs remain until those PRs land.)

- **2026-12-31 Phase 2 Remediation Batch R1 (`qou-vstf` R1 — Ready PR `#22256`, HEAD `bc65bd44f61e`):** Remediated `13` strictly non-`PROVABLE` monograph prose/formula/witness-consistency/metadata defects logged in Phase-1 cold reviews across `meqou-standard-model` (`benzene-ring`, `weight-identification-consequences`, `o16-derived-nf`, `calibration-inputs`, `magic-A-binding-formula-context`, `domain-weight-vsepr-angles`, `feynman-classical-limit-interpretation`, `q-zero-stokes-region-identification`, `y-lambda-sign-pattern`, `gram-matrix-spectral-connection`, `confinement-nf-structure-forcing`, `kashaev-as-archimedean-realization`, `hecke-quandle`), regenerated `2` `.jsonld` KG nodes, and recorded `25` fresh-hash `pass` attestations via `folio/pipeline/qa-agent-entry.ts` (`0` `PROVABLE` blocks touched, `0` Lean edits, `0` `.qa.json` edits). All gates green (`KG-UPDATE: PASS`, `0` unresolved `.md`/`.ts` citation keys, `check-ts-string-escapes: PASS`, `paper-preflight: pass`, `fsh-guts-deletion-guard: OK`, `voice-leak-diff: none new`, `strangler-ratchet-diff: 16/16 clean`, `merge-guard: 10/10 PASS`; labelled `ready-to-merge`, `#never-self-merge`).

- **2026-12-31 Phase 2 Remediation Batch R2 (`qou-vstf` R2 — Ready PR `#22265`, HEAD `e22e0434a467`):** Remediated `15` strictly non-`PROVABLE` monograph prose/formula/witness-consistency/metadata defects logged in Phase-1 cold reviews across `meqou-standard-model` (strictly disjoint from R1 PR `#22256` and all other open PRs: `chirality-residue-mass-term-interpretation`, `frobenius-antipode-neutron-tower-closure`, `knot-indexed-convolution-grid-context`, `habiro-precision-ladder-equivalence-context`, `jones-faithfulness-crossing-8`, `lp-dual-scaling-conjecture`, `option-e-isospin-test`, `rho-k-h3a-refinement-interpretation`, `wedderburn-as-noncomm-fourier-context`, `borromean-baryon-interpretation`, `conj-canonical-knot-id-sdp`, `crystal-bases-path-a`, `frobenius-cocasimir-refuted-deuteron`, `qmn-recursive-memoized`, `nuclear-operator-regimes-interpretation`), regenerated `2` `.jsonld` KG nodes, and recorded `19` fresh-hash `pass` attestations via `folio/pipeline/qa-agent-entry.ts` (`0` `PROVABLE` blocks touched, `0` Lean edits, `0` `.qa.json` edits). All gates green (`KG-UPDATE: PASS`, `0` unresolved `.md`/`.ts` citation keys, `check-ts-string-escapes: PASS`, `paper-preflight: pass`, `fsh-guts-deletion-guard: OK`, `voice-leak-diff: none new`, `strangler-ratchet-diff: 16/16 clean`, `merge-guard: 10/10 PASS`; labelled `ready-to-merge`, `#never-self-merge`).

- **2026-12-31 Phase 2 Remediation Batch R3 (`qou-vstf` R3 — Ready PR `#22272`, HEAD `cab97a511db6`):** Remediated `15` strictly non-`PROVABLE` monograph prose/table/formula defects logged in Phase-1 cold reviews across `meqou-standard-model` (strictly disjoint from R1 `#22256`, R2 `#22265`, and all other open PRs: `conj-lepton-tower-h-n-plus-1-branching`, `bound-state-frobenius-self-dual-channel`, `markov-lambda-knot-operations`, `hecke-baer-star-generic-interpretation`, `e-infinity-page-identifications`, `x5-bring-prym-jacobian`, `frobenius-self-duality-forces-lp-dual-extraction-interpretation`, `qz-bicompletion-properties`, `li6-derived-nf-table-data`, `soft-confinement-at-q0`, `mass-from-generators`, `confinement-sdp-spectral-gap`, `q-integer-mass-formula`, `categorical-quantity-map`, `confinement-misdp`), and recorded `21` fresh-hash `pass` attestations via `folio/pipeline/qa-agent-entry.ts` (`0` `PROVABLE` blocks touched, `0` Lean edits, `0` `.qa.json` edits). All gates green (`KG-UPDATE: PASS`, `0` unresolved `.md`/`.ts` citation keys, `check-ts-string-escapes: PASS`, `paper-preflight: pass`, `fsh-guts-deletion-guard: OK`, `voice-leak-diff: none new`, `strangler-ratchet-diff: 16/16 clean`, `merge-guard: 10/10 PASS`; labelled `ready-to-merge`, `#never-self-merge`).

- **2026-12-31 Phase 2 Remediation Batch R4 (`qou-vstf` R4 — Ready PR `#22280`, HEAD `c31b6e8811f6`):** Remediated `15` strictly non-`PROVABLE` monograph prose/formula/witness-consistency/metadata defects logged in Phase-1 cold reviews across `meqou-standard-model` (strictly disjoint from R1 `#22256`, R2 `#22265`, R3 `#22272`, and all other open PRs: `crossing-parity-test`, `lepton-bring-surface-h3-3channel`, `knot-mass-formula-unified`, `operator-valued-magnitude-budget`, `weinberg-angle-categorical`, `jet-tower-uniform-delta-max`, `knot-factor-spectral-summary`, `assembly-emission-ledger`, `knot-factor-frobenius-pairing`, `terms-2-6-higher-operations`, `derived-mass-formula-light-isotopes-context`, `bring-trilog-depth-3-witness`, `pre-tau-vs-post-tau`, `meson-color-tube-uniqueness`, `negative-debt-confinement`), regenerated `2` `.jsonld` KG nodes, and recorded `20` fresh-hash `pass` attestations via `folio/pipeline/qa-agent-entry.ts` (`0` `PROVABLE` blocks touched, `0` Lean edits, `0` `.qa.json` edits; cumulative Phase-2 remediated: `58` blocks, `85` pass attestations). All gates green (`KG-UPDATE: PASS`, `0` unresolved `.md`/`.ts` citation keys, `check-ts-string-escapes: PASS`, `paper-preflight: pass`, `fsh-guts-deletion-guard: OK`, `voice-leak-diff: none new`, `strangler-ratchet-diff: 16/16 clean`, `merge-guard: 10/10 PASS`; labelled `ready-to-merge`, `#never-self-merge`).

- **2026-12-31 (Phase-2 Remediation Batch R5, PR #22287):** Remediated 15 additional strictly non-`PROVABLE` blocks (+18 fresh-hash `pass` attestations; cumulative **73 blocks / 103 pass attestations** across R1 #22256, R2 #22265, R3 #22272, R4 #22280, R5 #22287) in `folio/meqou-standard-model/` (`claude/vstf-phase2-remediate-batch-r5-2026-12-31` @ `aaf3bc8f69187ffe659e554c0cc675936f4b3aa3`, 10/10 `merge-guard PASS`, `ready-to-merge` applied, `#never-self-merge`): `sdp-degeneracy-at-metallic-coincidence`, `h2s-angle-s3-braid-holonomy`, `pre-archimedean-derivation-chain`, `tower-binding-energy`, `skein-binding-lagrangian-derivation`, `carbon-valence`, `archimedean-realization-functor-interpretation`, `feynman-classical-limit`, `threading-link-weight`, `gas-constant-derivation`, `frobenius-packing-density`, `co-lp-dual-orthogonal-channels`, `flavor-dressing-functor`, `three-calibration-inputs-proof`, `three-parameters-wedderburn-context`. Gates: `KG-UPDATE PASS`, `check-citation-keys` 0 non-Lean unresolved, `check-ts-string-escapes PASS`, `paper-preflight meqou-standard-model PASS`, `fsh-guts-deletion-guard OK`, `voice-leak-diff` none new, `strangler-ratchet-diff` 16/16 clean.

- **2026-12-31 (Phase-2 Remediation Batch R6, PR #22292):** Remediated 15 additional strictly non-`PROVABLE` blocks (+20 fresh-hash `pass` attestations; cumulative **88 blocks / 123 pass attestations** across R1 #22256, R2 #22265, R3 #22272, R4 #22280, R5 #22287, R6 #22292) in `folio/meqou-standard-model/` (`claude/vstf-phase2-remediate-batch-r6-2026-12-31` @ `5e5b460418f2fd76e9fd4b55aa31860bd1757686`, 10/10 `merge-guard PASS`, `ready-to-merge` applied, `#never-self-merge`): `nucleon-pair-isospin-channel`, `hyperbolic-volume-transcendence`, `torus-knot-prime-powers`, `force-knot-identification`, `mass-tower-syt-cells`, `graded-trace-strutinsky-interpretation`, `frobenius-antipode-unifies-chirality-and-tower-interpretation`, `audit/wigner-su4-alpha-cluster-probe`, `helium-hopf-diagram`, `mass-endomorphism-tower-sketch`, `hecke-charge-mass-duality`, `brane-tower-z-habiro`, `archimedean-image-table`, `bring-figure-eight-depth-2-witness`, `two-tier-scaling-pq`. Gates: `KG-UPDATE PASS`, `check-citation-keys` 0 non-Lean unresolved, `check-ts-string-escapes PASS`, `paper-preflight meqou-standard-model PASS`, `fsh-guts-deletion-guard OK`, `voice-leak-diff` none new, `strangler-ratchet-diff` 16/16 clean.

- **2026-12-31 (Phase-2 Remediation Batch R7, PR #22298):** Remediated 15 additional strictly non-`PROVABLE` blocks (+16 fresh-hash `pass` attestations; cumulative **103 blocks / 139 pass attestations** across R1 #22256, R2 #22265, R3 #22272, R4 #22280, R5 #22287, R6 #22292, R7 #22298) in `folio/meqou-foundations/` (`claude/vstf-phase2-remediate-batch-r7-2026-12-31` @ `b34f67ba354c98b90fdbcb5aacd6ed6b8c5787ec`, 10/10 `merge-guard PASS`, `ready-to-merge` applied, `#never-self-merge`): `reeb-contact-universal-computer`, `categorical-fourier-transform-exists-harmonic`, `j1e-local-states`, `q-logarithm-properties`, `simplicity-from-category`, `enveloping-algebras`, `i-as-braiding-orientation`, `quantum-torsion-motivation`, `monoidal-justification`, `rigid-monoidal-vect`, `unit-simplicity`, `archimedean-encounter-intro`, `jones-polynomials`, `step-geometric`, `symmetric-point-resolution-loss`. Gates: `KG-UPDATE PASS`, `check-citation-keys` 0 non-Lean unresolved, `check-ts-string-escapes PASS`, `paper-preflight meqou-foundations PASS`, `fsh-guts-deletion-guard OK`, `voice-leak-diff` none new, `strangler-ratchet-diff` 16/16 clean.

- **2026-12-31 (Phase-2 Remediation Batch R8, PR #22307):** Remediated 15 additional strictly non-`PROVABLE` blocks (+24 fresh-hash `pass` attestations; cumulative **118 blocks / 163 pass attestations** across R1 #22256, R2 #22265, R3 #22272, R4 #22280, R5 #22287, R6 #22292, R7 #22298, R8 #22307) in `folio/meqou-empirics/predicted-spectra/` (`claude/vstf-phase2-remediate-batch-r8-2026-12-31` @ `3c537084e3e183633538d08745a9c15b5103268c`, 10/10 `merge-guard PASS`, `ready-to-merge` applied, `#never-self-merge`): `alpha-em-derivation-open-problems`, `e-hartree-categorical-derivation`, `hadron-q-self-correction-interpretation`, `diophantine-valley`, `em-coupling-projection-discussion`, `em-coupling-bring-zero-mode`, `golden-quartet-galois-interpretation`, `golden-skew-dual-node-interpretation`, `spectrahedral-phase-collapse-interpretation`, `formal-chain-transcendence-remark`, `alpha-em-shift-multiplicative-chain-significance`, `reidemeister-action-table-reading`, `stable-nucleus-valley`, `spectrahedral-phase-collapse-melt`, `shell-closure-normal-form-interpretation`. Gates: `KG-UPDATE PASS`, `check-citation-keys` 0 non-Lean unresolved, `check-ts-string-escapes PASS`, `paper-preflight meqou-empirics PASS`, `fsh-guts-deletion-guard OK`, `voice-leak-diff` none new, `strangler-ratchet-diff` 16/16 clean.

- **2026-12-31 (Phase-2 Remediation Batch R9, PR #22310 — Vol III clean non-`PROVABLE` backlog 100% drained!):** Remediated the remaining 12 clean strictly non-`PROVABLE` blocks (+12 fresh-hash `pass` attestations; cumulative **130 blocks / 175 pass attestations** across R1 #22256, R2 #22265, R3 #22272, R4 #22280, R5 #22287, R6 #22292, R7 #22298, R8 #22307, R9 #22310) in `folio/meqou-empirics/` (`claude/vstf-phase2-remediate-batch-r9-2026-12-31` @ `4027aa470c9c8914df62a0be23e438a2957f7c9e`, 10/10 `merge-guard PASS`, `ready-to-merge` applied, `#never-self-merge`): `skein-coulomb-enhancement-interpretation`, `parity-violation-skein-interpretation`, `substrate-consistency-window`, `chirality-trefoil-electron-positron`, `q-deformed-nuclear-models-comparison`, `hadron-half-life-fermi`, `francium-extremal-metal`, `metallic-character-knot-interpretation`, `schrodinger-color-falsifiability`, `em-coupling-chern-simons`, `lepton-number-categorical-properties`, `beta-decay-skein-properties`. Gates: `KG-UPDATE PASS`, `check-citation-keys` 0 non-Lean unresolved, `check-ts-string-escapes PASS`, `paper-preflight meqou-empirics PASS`, `fsh-guts-deletion-guard OK`, `voice-leak-diff` none new, `strangler-ratchet-diff` 16/16 clean.

- **2026-12-31 (Phase-2 Remediation Batch R10, PR #22319 — Vol 0 + Vol I clean non-`PROVABLE` backlogs 100% drained!):** Remediated the remaining 15 clean strictly non-`PROVABLE` blocks (+17 fresh-hash `pass` attestations; cumulative **145 blocks / 192 pass attestations** across R1 #22256, R2 #22265, R3 #22272, R4 #22280, R5 #22287, R6 #22292, R7 #22298, R8 #22307, R9 #22310, R10 #22319) across `folio/meqou-foundations/` (7 blocks) and `folio/meqou-geometry-and-mass/mass-endomorphism/` (8 blocks) (`claude/vstf-phase2-remediate-batch-r10-2026-12-31` @ `d2bf64d013e83cc4c2c31a41334b0dbd4103bc34`, 10/10 `merge-guard PASS`, `ready-to-merge` applied, `#never-self-merge`): Vol 0: `brings-geometric-connection`, `categorical-fourier-transform-properties`, `observation-fermion-action`, `q-torsion-existence`, `spin-labels-su2`, `rigid-monoidal-intro`, `scheme-notation`; Vol I: `categorical-chain-convergence-mechanisms-table-data`, `frobenius-gram-matrix-context`, `hecke-radical-is-temperley-lieb`, `per-block-hopf-jones-absorption-pattern`, `phi-d-syt-count-conjecture`, `phi-n-global-section`, `qou-motivic-galois-instance-per-cell`, `quantum-bloch-group-framework-connection`. Gates: `KG-UPDATE PASS`, `check-citation-keys` 0 non-Lean unresolved, `check-ts-string-escapes PASS`, `paper-preflight meqou-foundations & meqou-geometry-and-mass PASS`, `fsh-guts-deletion-guard OK`, `voice-leak-diff` none new, `strangler-ratchet-diff` 16/16 clean.
### Phase-2 Remediation Batch R11 — FINALE! (2026-12-31, PR #22329)
- **PR:** `litlfred/qou#22329` (branch `claude/vstf-phase2-remediate-batch-r11-2026-12-31`, HEAD `14b5befa28f5fcfd90626a29382ae40bd496ffdb`, `ready-to-merge`, `10/10 merge-guard PASS`).
- **Scope:** Final **9 clean strictly non-`PROVABLE` Vol II (`meqou-standard-model`) blocks** + **10 fresh-hash `pass` attestations** (`agent:vstf-phase2-r11`): `conj-im-q-physical-role` (2), `figure-8-archimedean-illustration` (fixed $B_3$ strand count $4 	o 3$), `cyclotomic-boundary-at-keystone` (8 prose em-dashes cleared), `q-beta-c-k-recursion-from-habiro-q-difference`, `qbeta-toroidal-harmonics-basis`, `unified-curvature-rank-mass-formula-table-data`, `two-filtration-bridge-general-proof`, `confinement-selection-intro`, `periodic-table-demand-conjecture` (fixed $C_{nn}^2 = -h_A C_{nn} + 1$ sign + bounded $A \le 209$ + allowed stable isobars).
- **MILESTONE — 100% CLEAN NON-`PROVABLE` DRAIN ACROSS VOLS 0–III:** **154 cumulative blocks / 202 fresh-hash `pass` attestations** across R1–R11 (`#22256`, `#22265`, `#22272`, `#22280`, `#22287`, `#22292`, `#22298`, `#22307`, `#22310`, `#22319`, `#22329`). Zero remaining clean non-`PROVABLE` fail blocks in Vol 0 (`meqou-foundations`), Vol I (`meqou-geometry-and-mass`), Vol II (`meqou-standard-model`), or Vol III (`meqou-empirics`) outside active `qou-axp1` directories.
- **Remaining Quarantined / Blocked Non-`PROVABLE` Exceptions (9 total across Vols 0–III):**
  - Vol 0 / Vol I (outside active `qou-axp1` dirs `braids-and-knots/`, `quantum-networks-and-entanglement/`, `brings-surface/`, `climax-volume-mass/`): **0**.
  - Vol II (**7**): `observation-braid`, `observation-intent-energy` (`[qsb4 triage]` author-choice holds); `magic-A-binding-formula` (`qou-mabf` / `qou-5vkl`), `three-calibration-inputs` (`qou-ro86` / `qou-5vkl`); `rho-k-graded-expansion-table1-data`, `tau-M-asymptotic-rep-theory-interpretation` (destroyed stubs requiring content restoration); `transfer-matrix-operator-properties` (identically zero algebraic defect, sibling in open PR).
  - Vol III (**2**): `recomputed-low-isotope-mass-table-table4-data` (destroyed 1-line stub requiring data restoration); `n-v-tower-depth-ninety` (empirical fragility tracked by `qou-aw45`).
### Phase-2 Remediation Batch R12 — Annexes 5th & Final Volume! (2026-12-31, PR #22332)
- **PR:** `litlfred/qou#22332` (branch `claude/vstf-phase2-remediate-batch-r12-annexes-2026-12-31`, HEAD `7fd24c4b24c60fe090c74f4e27a66d1ce6c63ae1`, `ready-to-merge`, `10/10 merge-guard PASS`).
- **Scope:** ALL **5 remaining clean strictly non-`PROVABLE` blocks** (+5 fresh-hash `pass` attestations via `agent:vstf-phase2-r12`) across the 5 allowed `folio/meqou-annexes/` dirs (`appendix-formalisation-notes`, `appendix-surreals`, `appendix-knot-periodic-table`, `appendix-mass-binding-algorithms`, `notation`): `bloch-wigner-mathlib-filler`, `clausen-function-mathlib-filler`, `three-substantive-mathlib-fillers`, `qou-infra-discharges-goncharov-zeta5-table2-data`, `notation-register`.
- **MILESTONE — 100% CLEAN NON-`PROVABLE` DRAIN ACROSS ALL FIVE VOLUMES (Vols 0–III + Annexes allowed dirs):** **159 cumulative blocks / 207 fresh-hash `pass` attestations** across R1–R12 (`#22256`, `#22265`, `#22272`, `#22280`, `#22287`, `#22292`, `#22298`, `#22307`, `#22310`, `#22319`, `#22329`, `#22332`; 12/12 first-try `10/10 merge-guard PASS`).
- **Remaining `meqou-annexes` VSTF Fail Inventory (after R12):**
  - Allowed 5 dirs (`appendix-surreals`, `appendix-formalisation-notes`, `appendix-knot-periodic-table`, `appendix-mass-binding-algorithms`, `notation`): **0 non-`PROVABLE` remaining** (2 Lean-backed `PROVABLE` theorems skipped in `appendix-surreals`: `birthday-axioms-do-not-pin-the-birthday`, `diophantine-birthday-trajectory`).
  - Excluded dirs: `appendix-standard-model/` (`0`), `appendix-finite-duality/` (`0`), `appendix-knot-stokes-data/` (`2` `PROVABLE` propositions: `fivetwo-envelope-transport`, `fivetwo-saddle-sum-rule`), `appendix-transfer-matrices/` (`2` non-`PROVABLE` tables avoided per coordination scope: `tm-heavy-atom-examples-table7-data`, `tm-notation-table1-data`).
### Phase-2 Stub Restoration — Final 3 Destroyed Blocks! (2027-01-01, PR #22341)
- **PR:** `litlfred/qou#22341` (branch `claude/vstf-restore-3-stubs-2027-01-01`, HEAD `51708d3a2e5470199f3f1e2e583a385d1d0c867d`, `ready-to-merge`, `10/10 merge-guard --gate strict PASS`).
- **Scope:** Restored ALL **3 historically destroyed stubs** (overwritten at `a35390773c6`) from git history + **live `origin/main` witnesses & proved conventions** (+6 fresh-hash `pass` attestations via `agent:vstf-phase2-restore3`):
  1. `folio/meqou-standard-model/mass-archimedean-realisation/rho-k-graded-expansion-table1-data.{md,ts,jsonld}` (`trap-thesis-restatement`, `trap-superlative`): replaced 1-line stub (whose pre-destruction `dbd21026eed` cited 3 retired witnesses) with live 10-nuclide ($Z=1..10$) table interpolated from `computations/rho-k-graded-atomic-mass.witness.json` (mean `0.494%`, max `0.620%`, open pair-gen+ residual).
  2. `folio/meqou-standard-model/mass-archimedean-realisation/tau-M-asymptotic-rep-theory-interpretation.{md,ts,jsonld}` (`trap-thesis-restatement`, `trap-superlative`): restored Section 2 (Jucys–Murphy elements) using exact proved multiplicative JM convention ($L_k v_T = q^{2 c_T(k)} v_T$, symmetric polynomials generate $Z(H_n(q))$, wired `meqou-geometry-and-mass:thm:explicit-central-idempotent-cross-checks` in `uses[]`), fixed Anchor 1 SSYT vs SYT distinction, and grounded $c_3$ Hahn–Exton $q$-Bessel exclusion.
  3. `folio/meqou-empirics/observations/recomputed-low-isotope-mass-table-table4-data.{md,ts,jsonld}` (`trap-thesis-restatement`, `trap-superlative`): replaced 1-line stub (whose pre-destruction `d4c43529829` cited retired float64 `10^{-14}` timings) with live 3-path performance summary (`atomic-tr-m-mpfr-50dps-proton`, `tr-m-q-hecke-seminormal` at 80 dps / `4.8 s` / max rel. err. `9.85e-49`, `low-isotope-mass-table` at `7 ms`).
- **Cumulative Phase-2 Totals (R1–R12 + Restore-3: `#22256..#22341`, 13 PRs):** **162 remediated non-`PROVABLE` blocks / 213 fresh-hash `pass` attestations** (`13/13` first-try `10/10 merge-guard PASS`). Quarantined destroyed stubs reduced from `3 -> 0` (only 6 remaining blocked/author-hold items across Vols 0–III outside active `qou-axp1`/excluded Annex dirs).
