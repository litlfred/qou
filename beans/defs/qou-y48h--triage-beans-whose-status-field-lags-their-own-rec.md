---
# qou-y48h
$schema: bean/1.0.0
title: Triage beans whose status field lags their own recorded outcome
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-10T13:56:57Z
updated_at: 2026-12-31T15:35:00Z
parent: qou-5vkl
---


## Why this exists

`vred` ("Content validation is RED on main — 32 issues") sat at
`status: todo`, `priority: high`, `type: bug` while its own body carried a
`## 2026-08-08 — RESOLVED` section. An agent picking the backlog by
priority reads it as the highest-value open bug in the repo and re-does
finished work. This one cost ~10 minutes before the body was read.

Verified on `origin/main` @ 21ac80c881 before closing it:

    bun run scripts/run-validate.ts folio/quantum-observable-universe
    → ✓ Valid — 5 issue(s)      (4 ⚠ + 1 ℹ, zero ✗)

Better than the 13 the bean recorded, so the fix held and the corpus
improved since. `vred` is now `completed`.

## Scope — and why this is NOT a bulk status sweep

A scan for open beans whose body contains a resolution-style verdict
heading returns **35** (negations such as "Definition of done", "Why not
done here", "NOT CLOSED" excluded; the unfiltered number is 95 and is
meaningless).

**Most of the 35 are correctly open.** The verdict heading almost always
announces a *sub-item* closing, not the bean:

| bean | heading | actual state |
|---|---|---|
| `qou-orph` | "STEP 1 DONE for 153 of the 757 orphans" | 604 left |
| `qou-7loj` | "CODE FIXED and verified; WITNESSES STILL STALE" | says so itself |
| `qou-krvm` | "PARTIAL — (i) DONE, (ii) REFUTED" | partial |
| `qou-6e88` | "DONE — hypothesis added, `≤` half proved" | one half |
| `qou-gkco` | "CONTINUATION STEP CLOSED; the gap moved" | moved, not gone |
| `qou-htk4` | "Additive direction CLOSED — one shape left" | one shape left |

No regex separates "this bean is finished" from "a step inside it
finished" — only reading the bean does. So this item is a **read-per-bean
triage**, and any agent taking it must not bulk-flip on heading text.

## Method for whoever takes this

1. Read the bean, not just its headings.
2. Re-run the check the bean itself names, against current `main`. A
   recorded outcome is evidence about the past; the gate is evidence
   about now. (For `vred` the two disagreed in the *good* direction —
   13 warnings recorded, 5 measured.)
3. Flip to `completed` only when the bean's own definition of done is
   met in full. Leave partials open and, if useful, add a line naming
   what remains.
4. Genuine sub-item progress that leaves the bean open needs no status
   change at all.

Candidates worth reading first, because their verdicts read as whole-bean
rather than sub-item: `cmiy`, `qou-f7je`, `qou-n1dj`, `qou-58r5`,
`qou-8vt2`, `qou-vhv6`, `qou-z3k1`.

## Priority

Normal, not high. It misleads the §4 idle-backlog policy, which is real
but bounded — unlike the 14,688 duplicate beans (`qou-2ryn`), it does not
drown the signal, and one misread bean costs minutes, not a session.

## 2026-12-15 round-2 reconcile (milestone drain, thread "Drain the stability backlog chores")

Category: process/tooling. Verdict: open; process or tooling. Checked against origin/main and the merged/closed state of every PR this bean names; no merged PR after this bean's last update settles it. Not re-measured beyond that. Ledger: /mnt/project-files/milestone-drain-2026-12-15/batch-stability-specz-gist-work/reconcile.tsv.


## 2026-12-19 — triage pass (thread "Finish flavour mass PRs")
Read each bean and its own definition of done; flipped none.
- Named seven: cmiy scrapped; f7je, n1dj, 8vt2, vhv6 already completed. 58r5 stays open (the ρ_F cap is an open identity; Lean covers small cases only). z3k1 stays open (both items honestly labelled, neither fixed; note added).
- Wider scan: 2111 open beans, 88 carry a resolution-style heading. Read 48is and 36i2, the two clearest whole-bean "closed" headings: both are superseded by later sections in the same bean that keep it open on purpose (note added to each). The remaining 86 headings mostly close a sub-item, not the bean.
- Lesson for the next pass: a "CLOSED"/"ANSWERED" heading is not evidence of status lag until the bean's LAST section is read; the §13a reopen sweep (qou-7sin) already reversed several.

## 2026-12-22 — claimed (thread "Clear the stabilization platform chores", lane R5-N4)


## 2026-12-27T14:20:00Z (thread "Drain stability beans, slice 5 of 5")
Claimed by thread "Drain stability beans, slice 5 of 5" (milestone qou-5vkl drain, last fifth).

## 2026-12-27 pass over the open children of milestone qou-5vkl (thread "Drain stability beans, slice 5 of 5", status-lag pass for qou-y48h)
Scanned the last section of all 102 open children for a stated closing condition. Flipped three whose condition is met on main 801f7d798f: qou-wym2 (Biane Theorem 1 proved, audit says proved, #18582 merged; qou-0v3h, its Theorem 2 twin, was closed the same hour by slice 1), qou-zjfs (#18484 merged), qou-dr25 (#19846 merged). Also qou-vn63 (its last producer is current). Read and left open: qou-bxeb (stage 6 done, but stage 2 converse, Moise-Bing and transversality are still open math).

## 2026-12-29 pass over open descendants of milestone qou-5vkl (Worker S2, qou-sw29)
Read the full body and last section of all eligible open `qou-5vkl` descendants (`139` open before pass; respected `< 2h` single-writer lock and active sibling exclusions). Verified PR merge status via GitHub REST API and live `origin/main` @ `34ebbd0a6ca1` state + Rule-13a conjecture checks before flipping **9** completed beans (`139 -> 130` open `qou-5vkl` descendants): `qou-6irj` (#20785), `qou-5qgy` (#21319), `qou-yoqw` (#21323), `qou-f32q` (#21573/#21562), `qou-qrs1` (#18825), `qou-mbl2` (#20290), `qou-flgf` (#20692), `qou-vrtx` (#20749), and `qou-6qu2` (32/32 Group A-E PRs merged). Intentionally left open: `qou-qzvs` (18/18 children done, but cited by 10 `-- Ref: [leitner2026]` Lean conjecture classes under Rule 13a), `qou-lpc1` (still needs Lean cache reseed), `qou-s2gt` (patch not yet on `main`), `qou-9f1c` (#8010/#9104 still open under `qou-rlqb`), and beans whose closing PRs remain unmerged (`qou-vstf` cat-harness-tools#2756; `qou-ghum` cat-harness-tools#2750 + sci#373; `qou-lpf6` #20255; `qou-1bug` #20368; `qou-lei1` #21393; `qou-4jbd`/`qou-9hrk`/`qou-jv66`/`qou-kvok`/`qou-xcpn` #21410; `qou-aue6` #21414).

## 2026-12-29 — Batch 2 verified status-lag closures (Worker S2, `qou-sw29`)
Swept remaining open `qou-5vkl` descendants (including newly frontmatter-repaired beans from `qou-w3yy`) and R5-N7 stabilization beans against `origin/main` (`728e4fdb41c8`) and GitHub PR/Issue state (Rule §13a `0` open conjecture references verified on each):
- Closed **4** additional 100%-merged status-lag beans (`13` total across Batches 1–2):
  1. `qou-isp1` — PR `#21559` merged (`169ca762e829`, `StrandsSplit.lean` & 5 independent-strand blocks live on `main`).
  2. `qou-swlk` — PR `#20631` merged (`419431713b5`, Issue `#20607` closed `2026-12-27`, quantum Schur–Weyl proof links + second-reader fixes live on `main`).
  3. `qou-elwh` — PR `#21305` merged (`8b1fbbed226`, Issue `#21298`, `jvw_tractable_orders_every_item` + 8 Jones easy points live on `main`).
  4. `qou-hvti` — PR `#20851` merged (`dd94f8551ed`, Issue `#20825`, `QOU.HyperbolicVolume.volume_eq_of_homeomorph` + `thm:hyperbolic-volume-topological-invariant` live on `main`).
- Verified genuinely partial / open PRs kept open (`qou-aue6` `#21414` open, `qou-1bug` `#20368` open + `pre-transcription-audit.py --check` rc=1, `qou-4jbd`/`qou-9hrk`/`qou-jv66`/`qou-kvok` `#21410` open, `qou-lpf6` `#20255` open, `qou-uf8n` `#20933` open, `qou-8bxv` `#20353`/`#20395` open).

## 2026-12-30 — Batch 3 Verified Status-Lag Closures & Full `qou-5vkl` Descendant Reconcile (Worker S6, `qou-sw29`)
Audited all `156` open direct and indirect descendants of `qou-5vkl` against live `origin/main` (`0eccf6c1084`), GitHub PR states (including cross-repo `cat-harness`, `cat-harness-tools`, `folio-assistant-core`, `folio-assistant-sci`), live gate runs, and Rule §13a (`0` open conjecture references):
- Closed **5** additional 100%-verified-landed status-lag beans (`18` total across Batches 1–3, clearing `1` stale `critical` and `3` stale `high` items):
  1. `qou-atpth8ap7` (`high`) — `scripts/attestation-subject-paths.py --check` exits `0` (`0 / 4,788` store mismatches; PR `#18127` `a9a67ee93b1` + `check-sidecars.sh` guard `f40451cda8e`).
  2. `qou-oumk` (`normal`) — upstream `folio-assistant-core` Tools (`#1019..#1021`), `PR #18601` script retirement, and commit `b1d2fa0201e` listing all 5 unlisted blocks (`0` `no-unlisted-block` issues in live `run-validate.ts`).
  3. `qou-qzvs` (`high` epic) — `18 / 18` children closed (`17` `completed`, `1` `scrapped`), `0` conjecture `class` declarations across all 10 referencing Lean modules.
  4. `qou-anx0` (`high` epic) — PR `#9280` (`837abe80f23`) & PR `#9316` (`52721aa56f3`, `2cc641e792b`) merged Annexes A–F and 80-dps Fréchet-Jacobian master tables; all `blocked_by` & companion beans `completed`.
  5. `qou-hksc` (`critical` session epic) — `2026-11-23` session container with `8 / 8` direct children `completed`, ongoing topical epics re-homed to milestones (`2026-12-03`), `0` `folio/` refs.
- Verified genuinely partial / open-PR descendants kept open: `qou-vstf` (`cat-harness-tools#2756` open), `qou-ghum` (`cat-harness-tools#2750` & `folio-assistant-sci#373` open), `qou-spr1` (`cat-harness#1518` open), `qou-nr6r` (`cat-harness#1519` open), `qou-feso` (`P2/P5/Q2/Q4` open after `sci#360` & `core#1017`), `qou-mh27` (`7 / 30` PRs still open), `qou-m8zb` (`#21690` open), `qou-en18` (`#21703` open, reparented to `qou-tcvs`), `qou-2b8w` (`#21707` open), `qou-sm3f` (`#21701` open), `qou-w3yy` (`check-bean-parents.ts` now `0` violations; waiting only on `#21688` merge for `check-beans.sh`).
- Accounted for `100%` (`8 / 8`) of non-(#21658 + #21669) `result-completeness` `NEW` blocks under `qou-5vkl`: `qou-fw9n`, `qou-hfb3`, `qou-otpr`, `qou-2b8w` (`#21707`), `qou-fb5o` (`BarEvenVertexConjugateMass.lean` pure-Lean package), and `qou-ksa9` (`3` verified-equivalent `agreement:stale` blocks).

## 2026-12-30T11:55Z — Round 3 Post-#21664 Verified Status-Lag Closures (Worker S7, `qou-sw29`)
Re-audited `qou-5vkl` descendants and store-wide high-priority / merge-handoff candidates against post-`#21664` `origin/main` (`1416b836a58edb38e00fac849ad1028ba4913e71`), GitHub PR/Issue states, live baselines, and Rule §13a (`0` open `conj:` `tracking:` or Lean conjecture-class references):
- Closed **6** additional 100%-verified-landed status-lag beans (`24` total across Batches 1–3 + Round 3, clearing `1` stale `critical` task and `1` stale `high` epic blocking `qou-xip2`):
  1. `qou-da6d` (`critical` task, parent `qou-ncxf`) — `4 / 4` children `completed`, `1,099 / 1,099` blocks swept through Pass 56, and all Ranks 1–6 + tidy PRs merged on `origin/main` through `#21624` (`aa6860268017`), `#21643` (`4728ad9a8394`), and `#21649` (`cd6a176610f8`, *"Ranked list fully drained"*).
  2. `qou-1scg` (`high` epic, parent `qou-10v9`, `blocking: [qou-xip2]`) — `13 / 13` child beans (`qou-y7ek` `#9864` through `qou-w1u2`, incl. `qou-q0rf` `#9293`, `qou-sogb` `#10062`, `qou-j540` `#8048`, `qou-5c64` `#10145`) `completed`, `0` open YAML children, `0` `folio/` refs.
  3. `qou-dwya` (`normal` task, parent `qou-uisz`) — PR `#21173` merged (`5793ff10b3b1`, `MathlibExt/ColouredBraidRetract.lean`, `HeckeTemperleyLieb/ColouredHeckeTrace.lean`, `folio/meqou-standard-model/mass-theory/embedding-independence.{ts,md}`).
  4. `qou-sbgk` (`normal` task, parent `qou-10v9`) — PR `#20448` merged (`3852f24e4c2a`, `PureBraidFlavourFirstOrder.lean`, `WeakVertexCellRange.lean`, `WeakVertexElectronTraces.lean`, `RESULTS-electron-words.md`).
  5. `qou-w14g` (`normal` bug, parent `qou-d4kh`) — PR `#21208` merged (`788d70f22b34`, `folio/meqou-foundations/quantum-universes/quantum-universe-su2.ts`).
  6. `qou-kzjb` (`normal` task, parent `qou-o9ge`) — PR `#18138` merged (`5844ef16e294`, `HAdicDrinfeld/ConjugacyAllLevels.lean`, `BMWFormalConjugacy.lean`), discharging the split Drinfeld–Kohno / Jimbo braid-conjugacy target.
- Verified genuinely partial / blocked items kept open (including 1 false-closure trap disarmed):
  - `qcz15` (**false-close trap disarmed**): its `2026-12-27` note said *"litlfred/qou#20684 is open ... Close this bean when it merges"*, and `#20684` merged (`2231ac0249ca`), but `#20684` only converted `conj:collatz-contact-boundary` to a remark (bookkeeping) while `qcz15`'s core `Done when` ($H_n(q)$ lift + zero-instance `MarkovTraceConvergence` in `collatz_three_forms.lean`) remains open under Rule §13a — recorded guard note on `qcz15`.
  - `qou-mvsp`: `#21664` merged (`1416b836a58`), but `cat-harness-tools#2777` repin (2 simulator refs + qualified refterms), per-paper site/PDF build, Vol 1/2 intros, and README links remain open.
  - `qou-w3yy`: `check-bean-parents.ts` at `0` violations and `0` real bean warnings in `check-beans.sh`; awaiting open PR `#21688` (`beans/defs/README.md` skip).
  - `qou-vstf`: post-`#21664` census recorded (`862 / 872` `fail` verdicts stale, `24` refreshed in open PRs `#21658..#21723`); awaiting upstream `cat-harness-tools#2756`.
  - `qou-tnz5` (`43` Drinfeld/KZ/Kohno modules / `286` debt still in `transcendental-per-theorem-baseline.json`) and `qou-9f1c` (Issues `#8010` & `#9104` still open under `qou-rlqb`).

## 2026-12-31 — Verified Closed
Verified landed-bean reconciliation completed through `origin/main` `8238b4b1a4d` (31 stale landed/superseded `qou-5vkl` beans closed/scrapped and `0` off-vocabulary statuses remaining).
