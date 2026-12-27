---
# qou-bstl
$schema: bean/1.0.0
title: Open beans whose work has already landed — measured, and it cost this session three times
status: completed
type: task
priority: high
tags:
    - reorg-2026-10-04
created_at: 2026-09-04T08:40:00Z
updated_at: 2026-12-27T15:15:00Z
parent: qou-5vkl
---

## The finding

A bean left at `status: todo` after its work has landed is not a bookkeeping
lapse. AGENTS.md §"Agent work-plan policy" makes the bean list the agent's
source of truth for "what next", so a stale high-priority `todo` sends the next
agent to re-derive something the corpus already holds.

**It is the corpus-grep failure one level up**, and it defeats the checklist by
construction: paths 1-6 come back clean *because the work is done*, and the only
thing that disagrees is the tracker the agent trusted enough not to grep.

## Measured, not asserted

Of the first three high-priority `todo` beans this session picked up:

  * `qou-e4eu` — already `completed` by a sibling at 02:12 the same day.
  * `qou-w2vy` — fixed by `d943f2acfac`, *"fix(qou-w2vy): port the COO object
    fallback to atom_character_raw"*, landed after the bean's own `updated_at`.
  * `qou-1ucq` — headline claim fixed four days earlier by `df719b5baf1` and
    `9b00d47036a`, neither absorbed.

Two of three were done; the third was two-thirds done. Each cost several steps
of re-derivation before `git log` stopped it.

Corpus-wide, `scripts/bean-completion-candidates.py` reports **82 open beans
(12 high-priority) whose ID appears in a later commit SUBJECT carrying a
completion verb.**

## The number NOT to quote

**784** open beans have *some* commit naming them after their `updated_at`.
That is an upper bound on staleness and nothing more — it catches progress,
mentions and scope-widening alike. Do not report it as a staleness count; the
script deliberately does not print it.

## The candidate list is ~40 % false positives, and both classes are structural

Measured on the 12 high-priority candidates, at least 5 are visibly not done
from the subject alone:

  * **Partial completion.** *"ITEM 4 CLOSED"* closes one item of a queue;
    *"named failures drained, but the cascade class recurred"* says outright the
    bean survives; *"item 3 fully closed; the remaining item is …"* names what
    is left.
  * **The verb governs a DIFFERENT bean.** *"qou-mfst is fixed on main — close
    it, and name the pattern it shares with qou-lkrd"* matches on `qou-lkrd`
    while the verb governs `qou-mfst`. The script flags a multi-id subject
    rather than guessing.

  * **The verb is QUOTED or NEGATED — the commit reports a REOPENING.** The
    worst class, because it inverts the meaning. `qou-hok7`'s later subject is
    *"resurgence(qou-hok7): deuteron-wall 'resummation closed' is a
    wrong-transform artifact"* — `closed` appears **in scare quotes**, inside a
    subject whose whole point is that the closure was an artifact, and that
    commit **reopened** the bean. A regex over a subject cannot see quotation
    marks.

So this is a READ QUEUE, not a close list. **Do not bulk-close from it.**

## Reading the BODIES raises the rate — measured on four

The ~40 % above is what is visible from subjects alone. Four high-priority
candidates were then opened and read:

| bean | verdict from its own body |
|---|---|
| `qou-hok7` | **open** — *"REOPENED. OPEN next step: q-Borel-Laplace resummation"* |
| `qou-54g5` | **open** — *"Bean stays open on (1)-(4)"* |
| `qou-qspc` | **open** — the later commit records a finding, not a closure |
| `qou-c1ln` | arguably done — *"the axis is finished as far as anything needs it"*; the rows still open are explicitly recorded as having **no downstream consumer** |

**Three of four survived the read.** n = 4 is small and I am not turning it into
a rate, but it points one way: expect most of the print-out to survive. The
tool's value is that it tells you which beans are worth OPENING — not which are
finished.

`qou-c1ln` is left for its owner to close. Its remaining rows are open-but-
consumerless, which is a scope judgement, and making that call on someone else's
bean is exactly the bulk-closing this bean warns against.

## Independently corroborated, months earlier, by another agent

`qou-c1ln`'s own body already reached this finding from the other direction:

> *"Third instance of the same staleness failure in two days … Both are
> summaries that went stale against work recorded elsewhere in the same corpus,
> and both were read as current by a later agent … the pattern is worth a
> systemic look — **a stale-summary check has no owner today**."*

That is this bean's thesis, written by a different agent before this session,
sitting inside one of the very beans the audit flagged. It went unowned until
now. `scripts/bean-completion-candidates.py` is the owner it asked for.

## The audit caught one of mine

`qou-vtau` — I did the work this session, merged it to `main`
(`3bd8b7689c3`, `711a163a8c1`), and left the bean `todo`. It was found by the
audit written in the same session to catch this in *other people's* beans.

That is the argument for the audit rather than for resolving to be more careful:
an agent that has just spent a session on backlog hygiene will still drop the
close. `qou-vtau` is now closed.

## 🛑 CORRECTION — the detector's precision is 2 in 12, not 6 in 10

**I published a false-positive rate of "~4 in 10". Having now read all twelve
high-priority candidates, it is 10 in 12.** That overstates the tool's precision
by roughly 3.5x and it is my error, made by estimating from commit subjects
instead of opening the beans.

| verdict | n | beans |
|---|---|---|
| **TRUE positive** — work landed, bean stale | **2** | `qou-vtau`, `qou-w2vy` |
| arguable | 1 | `qou-c1ln` (open rows have no consumer) |
| **FALSE positive** | **9** | `qou-rstq`, `qou-lkrd`, `qou-mln9`, `qou-f8lit`, `qou-j3w6`, `qou-hok7`, `qou-54g5`, `qou-qspc`, `qou-9iwt` |

Every one of the nine says it is open, in its own words: *"Closing it does not
close the sum rule"*; *"What blocks end-to-end verification now is not a proof
failure"*; *"REOPENED. OPEN next step"*; *"Bean stays open on (1)-(4)"*;
*"What remains of item 1: ..."*. `qou-9iwt` proposes **three** renames and the
commit did **one**.

### A FOURTH false-positive class: deliberately parked

`qou-mln9` reads *"**Left `todo` deliberately.** ... #5761 is a draft awaiting an
owner merge decision — until it lands, main stays validate-RED ... **Closing is
the author's call.**"* That bean is not stale; it is correctly parked, with the
reason stated. No commit-message heuristic can tell a parked bean from a
forgotten one, because the difference is intent and lives in the body.

### What survives, and what does not

**The phenomenon is real and is NOT weakened by this.** It rests on four
instances established by DIRECT inspection — `git log` on a named file, a
sibling's `completed` status, my own merge commits — not by this tool:
`qou-e4eu`, `qou-w2vy`, `qou-1ucq`, `qou-vtau`. Two of those four the tool found;
`qou-e4eu` it correctly excluded (already `completed`), and `qou-1ucq` I found by
hand.

**The detector does not do what I named it for.** It is not a staleness list. At
2-in-12 it is a "beans with related recent activity, worth opening" list — which
is still worth 12 reads if it prevents one re-derivation, and today it would have
prevented two. But that is a much smaller claim than the one this bean shipped
with, and the earlier wording is corrected rather than softened.

**A better detector cannot be built from commit messages.** All four
false-positive classes — partial completion, verb-governs-another-bean, quoted
or negated verb, deliberately parked — are semantic and live in the bean body or
in the author's intent. The check that works is an agent reading the bean, which
is what produced this table.

## Next

Done: all 12 read, see the correction above. Two were genuinely stale and
are closed (`qou-vtau` here; `qou-w2vy` needs its owner). Nothing further is
queued on this bean.


## A THIRD pathology — duplicates — and a detector for it that DOES NOT WORK

Reported as a measured negative. I built a second heuristic this session and it
failed in both directions; shipping it would have been worse than not having it.

### The pathology is real

`qou-3v8h` (2026-08-26, 158 lines) and `qou-eu0r` (2026-08-30, 70 lines) are
**the same defect filed twice, four days apart**: `authorNotes` silently dropped
on `prose` / `table` / `equation` / `diagram`. The later, thinner one does not
know what the earlier one records — that a fix **exists on a folio-assistant
branch** (`affcec4`, suite green) and has not landed on that repo's `main`. An
agent who picked `qou-eu0r` would reimplement a fix that exists, which commit
`8dfba1fa820` explicitly warns against.

`qou-3v8h` itself is **exemplary** and is correctly left open: *"NOT closing: the
defect is fixed on a branch, not in the product. Closing on 'someone has a fix
somewhere' is the failure mode this corpus keeps paying for."*

### The detector fails on precision AND recall

Title-token Jaccard over open beans, threshold 0.45:

  * **It MISSED the one pair I had found by reading.** `qou-3v8h` /
    `qou-eu0r` score **0.375** — below threshold — because one says
    *"authorNotes is silently dropped on ..."* and the other
    *"Schema silently drops authorNotes on ..."*. Same defect, different verbs.
  * **Nine of its top hits are TITLE TEMPLATES, not duplicates.** Seven
    `cj*` *"Conjecture carrier: X (X.lean) — §3b, famous-open"* beans differ
    only in the declaration (`QCollatz`, `ClassicalRiemannHypothesis`,
    `SingleVolumeIrrationality`, …); two more are *"Remark interpreting
    [madison2000]"* vs *"[gauthier2019]"*. Boilerplate dominates the token set.
  * **A 1.00 title match was still a FALSE POSITIVE.** `qou-r3vt` and
    `qou-ty08` have byte-identical titles — *"PROVE(lean):
    instance:archimedean_agreement"* — and are **different Lean files**:
    `.../protonExample/archimedean_agreement.lean` vs
    `.../HabiroResidueSumEquivalence/archimedean_agreement.lean`. The only
    distinguishing field is the path, which the title omits.

Of three pairs verified by reading: **one likely genuine** (`qou-ii3w`, a 9-line
stub, vs `qou-csdp`, 85 lines, same audit), **one borderline** (`qou-uea1` /
`qou-6n93` — the same PDF ingested twice under `…(1).pdf`, but targeting
different blocks and different sections), **one false positive**.

### Not shipped, deliberately

No `--dupes` mode was added. A detector with poor precision *and* poor recall is
worse than none: it would be quoted, and it would both mislead and reassure.
Recorded here so the next agent does not rebuild it.

**Same shape as the completion heuristic above, which is the durable lesson of
this bean:** what makes two beans the same, or one bean finished, lives in their
bodies and in their authors' intent. Neither is recoverable from titles or
commit subjects. The signal that *does* work — `--active` — works precisely
because it asks only WHEN.


## Worked 2026-09-05 — the queue read, plus a NEW class this bean does not carry

### The tool's own precision line is now the authority, and it is worse than this bean's tentative note

The body above says *"Three of four survived the read ... n = 4 is small and I am not
turning it into a rate."* The script now prints, from a full read of all twelve
high-priority bodies: **MEASURED PRECISION 2 IN 12** — only `qou-vtau` and `qou-w2vy`
were genuinely stale. Quote the 2/12, not the 3-of-4.

### Independently reproduced on the SEVEN candidates that postdate that read

The high-priority list has grown past the twelve; these were unread. Bodies opened:

| bean | verdict from its own body |
|---|---|
| `qou-56qy` | **open** — a numbered "What is still open" list of 4 items |
| `qou-cite` | **open** — *"Latent, and deliberately not fixed here"* (cause 4, parked) |
| `qou-f8lit` | **open** — *"What remains of item 1"*, a witness description needing a producer re-run |
| `qou-z9fx` | **open** — records *"do not ship this detector"*, a recommendation, not a closure |
| `qou-keu7` | reads complete; left for its owner |
| `qou-i7ju` | body says UNBLOCKED; later commit claims CLOSED — left for its owner |
| `qou-74ns` | **CLOSED by this session** — all three of its "next steps" measured individually |

So **1 of 7 closed**, against a 2-of-12 prior. The two figures agree: this print-out is a
*worth-opening* list and most of it survives the read. That is now measured twice, by two
agents, on disjoint samples.

### NEW CLASS — the bean's own REMEDIATION LIST can be stale on arrival

This bean's taxonomy has four causes, all about the *commit subject* misleading the
matcher. `qou-74ns` supplies a fifth, one level in: **the bean body's own "next honest
step" list can name work that is already done.**

`qou-74ns` item 2 read *"Decide what `hecke_character_symbolic.py` was meant to name. The
Hoefsmit character route does exist in the corpus under other filenames."* Measured: the
file exists at `computations/hecke/hecke_character_symbolic.py`, landed by merge
`b831ff34c3d` on **2026-08-29**, i.e. **six days before that bean's own updated_at of
2026-09-04T11:15:59Z** — and all five citing derivation chains already write exactly that
path. An agent following the remediation list would have hunted for a phantom that had
existed for a week.

This is strictly worse than a stale status, because a status says *"maybe done"* while a
next-step list says *"do this"*. `scripts/bean-completion-candidates.py` cannot see it:
it matches bean IDs in commit subjects, and nothing about that merge names `qou-74ns`.

Item 1 of the same bean carried a **wrong count** in the same way — it says *"the three
`T_w(Z,N)` steps"*; measured across every `computations/*.derivation.json` there are
**five** without a `script:` note, and all five are correct as they stand (their own text
says *"Pure algebra"*, and this bean's item 1 already allows dropping the citation when
the step is not script-backed).

### Four more instances of the headline pattern, from this session

Beans picked up this session that turned out already resolved by sibling work, none of
which the tracker showed:

* `qou-2ht2` — the bare-array tolerance was already retired.
* `qou-1b9c` — four "stale" witnesses: all three producers re-run, 0 substantive diff,
  committed values already matching the bean's own post-fix targets.
* `qou-74ns` — closed above.
* `qou-3v8h` / `qou-eu0r` — the four-schema zod gap, fixed upstream by folio-assistant
  `a117daa` and verified by parse; both closed.

**And this bean's own lesson reproduced on me.** I verified `qou-74ns` green early in the
session, wrote *"cheap honest closeout available"*, and then did not close it — in the
same session in which I had read this bean's sentence *"an agent that has just spent a
session on backlog hygiene will still drop the close."* It took running the audit to
catch it. That is the second recorded instance of the audit catching its own author's
miss, after `qou-vtau`.


---

## 2026-09-05 — the NORMAL-priority tier has a ~4× higher true-positive rate than the high tier

The caveat block in `bean-completion-candidates.py` reports **MEASURED PRECISION
2 IN 12**, and that figure is stamped *"on the full high-priority list"*. It has
since been read as the tool's precision. It is not — it is the precision **of one
tier**, and the tier it does not describe behaves very differently.

**Measured 2026-09-05 on the normal/unset-priority tail** (PRs #6804, this
branch). Eight candidates read in full; **six closed on evidence**:

| bean | verdict | why |
|---|---|---|
| `qou-jgew` | **CLOSED** | both gates cleared; all 6 producers re-run, 0 substantive diffs |
| `qou-tean` | **CLOSED** | all three freeze mechanisms verified live |
| `qou-0a0z` | **CLOSED** | WALL-2 sorry-free on main, 6 days after the bean's last update |
| `qou-jtc6` | **CLOSED** | fix live; and 4 sibling instances surveyed |
| `qou-rjuj` | **CLOSED** | fix live, probe re-run ASSERTIONS PASS |
| `qou-y82a` | **CLOSED** | producer hardening + 3 self-corrections all live |
| `qou-f9th` | open | cause 3, sharply — see below |
| `qou-myk3` | open | cause 1: 1 of 41 scanners fixed, 40 explicitly "candidates, NOT a work order" |

**6 of 8 (75 %) against 2 of 12 (17 %).** Small sample and not a claim about the
whole tail, but the direction is large and has a mechanism behind it, below.

### Why the tiers differ — and it is not about the beans

A high-priority bean is one an agent flagged as *important*, so it gets picked up,
argued with, partially closed, reopened, and superseded — accreting exactly the
four structural causes this tool documents. A normal-priority bean is more often
**one defect, fixed once, status never moved**. The tool is measuring the *shape
of the bean's history*, not its priority, and priority correlates with how much
history a bean has.

**Practical consequence: read the tail, not the head.** The high tier is where
the false positives concentrate, and it is also the tier every prior pass has
already read. The ~70 untouched normal-priority candidates are the cheaper half.

### `qou-f9th` is cause 3 in its purest form, and worth naming

The matched "later" commit is `4d86daa3eab` — *"the certificate corpus is not
reproducible — closed question, do not retry"* — which is **precisely the claim
the bean's own retraction says was wrong**. The bean was reopened by its author
as a scope-(b) over-narrowing (*"I turned a failed probe into a structural
exclusion and told the next agent not to look"*). So the completion verb here is
attached to a *withdrawn* conclusion.

That is worse than a neutral false positive: acting on it would re-close a bean
whose entire current content is the retraction of the thing the commit asserts.
What actually remains in it is an **owner call** — `--write` on 22 re-anchorable
certificates rewrites committed published data — not agent work.

Generalisation for the tool's caveat block: **a completion verb over a claim the
bean later retracted looks identical to a completion verb over work the bean
later absorbed.** Only the body separates them, which is the argument for the
read queue rather than a filter.

In-progress in Round 101 PR litlfred/qou#8450.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.


## 2026-12-03 — tracker drain (thread "Drain the bean tracker", session https://claude.ai/code/session_0151ZZJypLeTKo9DvKHHZBmx)

Read queue worked again on beans at e19a785 (main shallow since 2026-11-15).

- `bean-completion-candidates.py --all --since 2026-11-15`: 5 candidates (qou-frso, qou-f64g, qou-lz8f, qou-p6tm, qou-7g4i). **0 closed.** qou-p6tm says Markov II is still open; qou-frso says the scale is not derived; qou-7g4i's Lean landed sorry-free in #10864 but was not compiled in this check; qou-f64g and qou-lz8f look done by #10867 (both gates blocking on main) but are owned by the thread fixing the red precision gates.
- Second pass, by close condition: 119 open beans whose tail says "close when / awaiting merge / pending PR". Of the PRs they name, 11 merged; most were the 81xx-83xx batch PRs closed unmerged (#8531). **4 closed**, each on its own stated condition: qou-kb8t (#10909), qou-zspc (#10925), qou-syit (#9469), qou-lww5 (#10915).
- Read and left open: qou-5lib, qou-y7o7, qou-iiz4 (derivation still open), qou-wg3c, qou-2k68, qou-lpio (needs a check whether #8058 drained all 9), vvcw (Lean sorry-free on main but conditional on a sign-structure class), qou-pn77 (Lean on main, one owner card on choice routing pending).

Precision of the close-condition pass: 4 of 11 merged-PR hits. Still a read queue, not a close list.

## 2026-12-15 round-2 reconcile (milestone drain, thread "Drain the stability backlog chores")

Category: process/tooling. Verdict: open; process or tooling. Checked against origin/main and the merged/closed state of every PR this bean names; no merged PR after this bean's last update settles it. Not re-measured beyond that. Ledger: /mnt/project-files/milestone-drain-2026-12-15/batch-stability-specz-gist-work/reconcile.tsv.



## 2026-12-23 claim (lane 3, session https://claude.ai/code/session_01Qmmkt8HDzHDC9BvCbvJ2tW)

Claimed 17:15Z for the stabilization drain (owner: "Try all that you can").


## 2026-12-23 sweep of the qou-5vkl tree (lane 3, session https://claude.ai/code/session_01Qmmkt8HDzHDC9BvCbvJ2tW, for qou-bstl)
Measured on origin/main 25f7442672 with the beans mount of 17:15Z. The tree holds 650 beans: 116 open (61 todo, 49 in-progress, 6 draft), of which 16 are epics.
1. bun cat-harness-tools/scripts/beans-landed.ts --all --days 120 (shallow clone, 4,558 merges seen): 27 open beans corpus-wide are named by a merged PR title. Three are in this tree: qou-6irj, qou-vn63, qou-s12u. All three are still partly open by their own bodies (s12u: stop creating the folio-assistant/ link; 6irj/vn63: witnesses whose values move on re-run, waiting on owner acceptance).
2. GitHub search for each of the 100 non-epic open beans' ids in merged PRs: 16 are named by a PR merged after the bean's last update (list: /mnt/project-files/milestone-drain-2026-12-22/round5/lane3-bookkeeping/bstl-merged-pr-search.jsonl). I read each one against the bean's own remaining items: qou-1bug, qou-1qsw, qou-26f2, qou-5glq, qou-9f1c, qou-agvb, qou-akdup, qou-gjkv, qou-k54t, qou-nuw5, qou-po7i, qou-pt02, qou-rlqb and qou-vewd each still have a stated remainder after those PRs. qou-hd05 is unclear (note appended). One hit is an id that does not resolve (dgpd).
Result: no bean in the tree is closed, because none has all of its work landed. Notes were appended to qou-akdup and qou-hd05 (qou-1bug had the same re-measure from the lane 1 thread at 17:15Z). The finding that this bean records still stands as a method, so it stays open.

## 2026-12-24 11:41Z — post-merge reconciliation audit (Worker 11, origin/main `c02fe860a7a`)

Cross-checked open `todo`/`in-progress` beans (1,582 total; 211 high/critical; 969 updated/created 2026-12-15..2026-12-24) against:
- Latest 300 merged PRs (#18117..#18734) + ~1,627 merged PRs mentioning `qou-` across 2026-12-15..2026-12-23 evaluated via `scripts/close-merged-pr-beans.py`;
- Last 500 commits on `origin/main` via GitHub API (`212bb86fc54..c02fe860a7a`);
- All open non-epic beans citing merged PRs or closed GitHub issues in their tail (GraphQL batch verification + direct deliverable checks on `origin/main`).

### Closed on verified evidence (12 leaf beans; all merge commits verified ancestors of `origin/main` `c02fe860a7a`)
- `qou-jmb1` — PR #18697 (`0ab59914a4c`): `JimboEndBridge.lean` retired, `JimboOperators.lean` & `BraidRepBlockCorner.lean` on main.
- `qou-2ef1` — PR #18665 (`7e1183b3be1`): `gwTheorem17` / `gwTheorem17b` (`Cited result: modularqholonomicmodules#theorem:1.7`) on main.
- `qou-wdkt` — PR #18626 (`c155eeebc4f`): `Fig8WadaKitano.lean` (`Kern.det_toEnd`, `kitano_word`) on main.
- `qou-b56c` — PR #18621 (`eb1151d72a5`): `bpp_a_dependence_bound_probe.py` & witness retired to `fsh-guts`.
- `qou-40n1` — PR #18614 (`9cbab5bf055`): `TableauBirthdayGrading.lean` + `tableau-birthday-grading` on main, `conj:jones-birthday` retired.
- `qou-kmnk` — PR #18614 (`9cbab5bf055`): `ChiralitySelfPairingValues.lean` + `chirality-self-pairing-values` on main.
- `qou-fcn8` — PR #18352 (`5d68f0382ed`): `BondExtensiveBinding` retired (0 refs in Lean) per 2026-12-15 rescope & owner ruling.
- `qou-bb2z` — PR #17770 (`b7b8dc177b0`) + PR #17880 (`923d52f0e23`): `notation/definition-index.md` regenerated + 4 broken links fixed.
- `qou-fpjy` — PR #17526 (`688b674034f`): `scripts/lean-external-input-inventory.py` & `docs/audits/2026-12-22-lean-external-inputs.md` on main.
- `qou-7o3f` — PR #17282 (`41b799307fc`, closes #17194): both conjectures restated as proved propositions (`qou-ga2n`, `qou-sq0y` completed).
- `qou-hjnx` — PR #15905 (`1b2fe7f3670`): `tjon_band_position_probe.py` & witness on main.
- `qou-6q2c` — PRs #13226, #13244, #13246, #14269 (`1ce1b5485ae`): all 4 batches of the a–h mass-theory drain landed & independently passed.

### High-signal candidates audited and intentionally kept open (false-positive / partial-delivery guards)
- `qou-rm32`, `qou-sch2` (PR #18606): Lean theorems landed, but Done-when comment-locator fixes are incomplete on main (14 Lean files still cite `Ram 1997 Thm 4.1`; 4 still cite `Mathas §3.43`).
- `qou-wbd3` (PRs #18716, #18721, #18730): all 3 PRs merged, but the 2026-12-24 'Keep these 17' permanent-exceptions entry in `docs/coordination/owner-rulings.md` has not landed on `origin/main` yet (still on `qou-fbrh` branch).
- `qou-7ko6` (PR #18478): `.claude/commands/prepare-merge.md` still references `schemas/lean-packages.ts`.
- Open companion/text PRs still unmerged: `qou-lrf1` (#18361 OPEN), `qou-hc2l`/`qou-3egm`/`qou-hysr` (#18769 OPEN), `qou-x2ob` (#18823/#18840 OPEN), `qou-1lt2` (#18798 OPEN), `qou-cdhk`/`qou-cnse`/`qou-vfmg` (text PRs pending).
- Multi-wave/research trackers kept open: `qou-sdx5..10`, `qou-sa14`, `qou-840k`, `qou-3f7a`, `qou-9f1c`, `qou-p77d`, `qou-mkem`, `qou-tcnr`, `qou-v42n`, `qou-ss52`, `qou-ghum`, `qou-uivm`.

### Tooling follow-ups discovered in `scripts/close-merged-pr-beans.py`
1. **Shallow-clone ancestry failure:** `git merge-base --is-ancestor <oid> origin/main` fails on `depth=1` clones for every merged PR except HEAD; add a GitHub Compare API (`repos/<repo>/compare/<oid>...main`) fallback when the repo is shallow.
2. **Shared-line caveat masking:** `OPEN_CAVEAT_RE` checks the full PR-body line, so `Beans: qou-fcn8 (can close on merge), qou-jn4w and qou-5zjp (stay open...)` (PR #18352) falsely skipped `qou-fcn8`; scope caveat checks to the bean's own clause when multiple beans share a line.

## Post-merge audit 2026-12-24T13:18:09Z (80 PRs merged since 2026-12-24T11:00Z + PR #18856 tooling)

- **Tooling PR #18856** (OPEN, Ready, `antigravity/bstl-7ko6-beans-tooling-2026-12-24`): adds GitHub Compare API shallow-clone ancestry fallback and clause-scoped `OPEN_CAVEAT_RE` matching in `scripts/close-merged-pr-beans.py` (22/22 `--selftest`), and accelerates `scripts/check-beans.sh` (`>10m -> ~4.3s` across 8,192 bean files).
- **11 verified leaf beans closed:** `qou-7ko6` (#18478 `0b207bbe24b` + live `schemas/lean-packages.ts`), `qou-yh62` (#18774 `7ab6766599`), `qou-dkt3` (#18705/#18817 `d8584f17d3`), `qou-vp34` (#18838 `61960b8c24`), `qou-cdhk` (#18684/#18759 `c80708b265`), `qou-vfmg` (#18717/#18767 `a4dd73c778`), `qou-hc2l` (#18723/#18769 `90a6a0b988`), `qou-3egm` (#18616/#18769 `90a6a0b988`), `qou-a3lh` (#18635 `c14cb8019e`), `qou-slck` (#18799 `02dc713b37`), `qou-x2ob` (#18840 `58b4cdf8e1`, subsumes #18823).
- **Intentionally kept open:** `qou-hysr` (paper text #18769 merged, but linear independence / item 3 refs open), `qou-djv9` (PR #18818 only rules out scalar Helmholtz; Done-when unmet), `qou-28qh` (knot half still open), plus multi-wave trackers (`qou-sdx7`, `qou-sdx10`, `qou-6irj`, `qou-vn63`, `qou-bstl`).

## Post-merge audit sweep #3 2026-12-24T14:25:28Z (37 PRs merged since 2026-12-24T13:15Z; #18856 & #18861 merged)

- **Tooling PRs:** `#18856` (`52cd3e632d9`, MERGED — shallow-clone compare fallback & clause-scoped caveats in `close-merged-pr-beans.py`; accelerated `check-beans.sh`), `#18861` (`8466a96a916`, MERGED — Unicode `𝓕` under `open FourierTransform` in `transcendental-per-theorem-audit.py`), `#18863` (OPEN, Ready — KMS witness refresh + `ACCURACY.md` 3-hash sync unblocking site publish).
- **5 verified leaf beans closed:** `qou-brx1` (#18783 `05c81ac6097`), `qou-rsff` (#18783 `05c81ac6097`), `qou-gw12` (#18740 `88d58c68f2f`), `qou-kf23` (#18738 `0eb32d229cc`), `qou-pw9z` (#18378 `341a611fc87`).
- **Intentionally kept open (conservative guards):** `qou-vn63` (`em_linking_invariant_scoping.py` 7% shift), `qou-o6v0` (`kappa` still open after #18656), `qou-wbd3` (`Keep these 17` ruling row still absent from `main` `owner-rulings.md`), `qou-fbrh`/`qou-tnz7`/`qou-dr17`/`qou-w4la` (batch-1 / partial drains), `qou-af5p`/`qou-ii93`/`qou-x5zq`/`qou-cojh`/`qou-v0gn` (conjectures explicitly kept open), plus multi-wave trackers (`qou-sdx10`, `qou-sdx7`, `qou-6irj`, `qou-bstl`).

## Post-merge audit pass #4 2026-12-24T14:54:24Z (22 PRs merged since 2026-12-24T14:20Z)

- **2 verified leaf beans closed:** `qou-lrf1` (#18361 `ae665d8871`, completing #18195/#18233/#18562/#18361), `qou-t04l` (#18766 `3fcd14c0c1`).
- **Recent merges noted:** `#18863` (`9b4689e3a8`, KMS witness + `ACCURACY.md` site-publish unblocker), `#18862` (`ee4cf50eef`, `qou-6irj`), `#18864` (`aba0b56d85`, PDF fence fix), `#18865` (`dc4983e72f`, CI green), `#13521` (`41a536be24`, sign bits Lean + audit).
- **Kept open:** `qou-atpth8ap7` (PR #18866 still open; close once merged), `qou-yidh` (#17172 probe-only), `qou-ijqk` (#15931 partial T2), `qou-3aii` (epic), `qou-ar1m` (multi-part).

## 2026-12-27 14:20Z claimed
Claimed by thread "Drain stability beans, slice 2 of 5" (coordinator split of the epic-less stability beans, 2nd fifth by id). Re-measure on main before acting.

## 2026-12-27 15:20Z sweep of the qou-5vkl direct children (thread "Drain stability beans, slice 2 of 5")
`scripts/bean-completion-candidates.py --since 2026-12-01`: 0 candidates (1160 open of 8329).
Second detector, by PR state: for the 86 open non-epic children of qou-5vkl, every PR a bean names was looked up; flagged where all named PRs are merged and the last merge is after the bean's updated_at. 15 flagged. Bodies read:
- Looks done, owner should close: qou-zjfs (both remaining wording sites, integration-watcher.md:209 and qou-work-plan.md:269, now say top-level source_hashes can lag; PR 18484 merged 12-23).
- Partly done, bean names what is left (keep open): qou-9aor (valuation gaps, N=5,6), qou-9x7m (claim released, open items listed), qou-po7i (1674 baseline), qou-prop3b, qou-rlqb (red ratchets), qou-szd6, qou-tits (Shoji thm stays cited), qsb4 (five blocks), qou-26f2, qou-3saf, qou-dr25, qou-nrsf, qou-qrs1, qou-t2ax (updated today, active threads).
Same result as before: the PR-state signal is a "worth opening" list; 1 of 15 genuinely closeable. Not closing others' beans from here.

## 2026-12-27 15:15Z claim
Claimed by thread "Drain stability beans, slice 3 of 5", session https://claude.ai/code/session_0151ZZK1VcLF44Aw1bQ6mBnk.
