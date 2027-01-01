---
# qou-n4r9
$schema: bean/1.0.0
title: 'EPIC: migrate qou onto the cat-harness platform (folio-assistant post-split)'
status: in-progress
type: epic
priority: high
tags:
    - platform
    - migration
created_at: 2026-09-26T11:18:14Z
updated_at: 2027-01-01T05:18:00Z
parent: qou-5vkl
---

**Owner direction, 2026-09-26, verbatim:** *"In middle of migration/refactoring
of folio-assistant. Be careful. Do it properly."* / *"Part of reeval of
bean/workplan is plan for qou platform migration to New folio-assistant
cat-harness"* / *"Can move content/ for to folio/ to match. Align to f-asst
unless specific reason not to"*.

This epic is that plan. Six stories, ordered. `qou-ty42` remains the record of
where the PREVIOUS attempt stopped and why; this epic supersedes it as the
forward plan and does not contradict its two owner rulings.

## 🛑 THE TARGET IS MOVING — measure before every step

Platform main went **e53bba80284 → 42ccfb38b63, 80 commits, in about one hour**
(both measured this session). Anything this epic says about platform internals
has a shelf life of hours. **Re-measure at the commit you are actually going to
pin**, and record that sha in whatever you write.

Concrete instance of the cost, from this session: a sibling read of
`harness-config.ts` said *"`<name>.config.json` is the declaration too since
`harness.json` was excised"*. Eighty commits later there are **two** functions,
`instanceConfigFilename` (`<name>.config.json`) and `instanceDeclarationFilename`
(`<name>.json`) — the declaration was not folded in, it was **renamed**. A plan
written on the first reading would have produced one file where two are needed.

## What "align to f-asst unless specific reason not to" changes

It **reverses the premise of `harness.json`**. That file exists, in its own
words, because *"folio-assistant retired `content/` as the folio-root convention
in favour of `folio/` … qou keeps `content/` … so rather than move the tree, it
SAYS where the tree is."* The owner now says the tree may move. So the
declaration stops being a workaround for a divergence and becomes just a
declaration — see `qou-yqko`.

## The ordering, and why

1. **`qou-yf1y`** — the declaration + config pair. Everything else is invisible
   to the platform until an instance is discoverable, and it is the cheapest
   step.
2. **`qou-utbr`** — beans to `beans/`. Independent of the platform pin, and it
   is the half of "reeval of bean/workplan" that is structural rather than
   editorial.
3. **`qou-yqko`** — `content/` → `folio/`. Large and mechanical; do it when
   nothing else is in flight.
4. **`qou-8321`** — the pin bump. Owner-gated, and the step that makes 1-3
   load-bearing rather than preparatory.
5. **`qou-pwp9`** — `build.yml` off `@main`. Should land BEFORE the bump, because
   it is the hole the pin exists to close.
6. **`qou-w5av`** — rendering → justthepages. **Blocked on a definition**: no
   repo named `justthepages` exists and the platform does not mention it.

## What is NOT in scope here

The `.folio-assistant-pin` header's own rule still binds: when the pin moves,
**state the before/after issue counts in the commit message**. And `qou-ty42`'s
ruling that `folio.config.json` must not be deleted holds until `qou-yf1y`
replaces it deliberately rather than as a side effect.



## Reorganisation 2026-10-04

Now the epic for MIG under Platform, tooling and hygiene.


## 2026-12-03 — tracker drain (thread "Drain the bean tracker", session https://claude.ai/code/session_0151ZZJypLeTKo9DvKHHZBmx)

Epic status in-progress -> todo. Epic itself not updated since before 2026-11-25, and after this drain it has no in-progress child (qou-n4r9's only one, qou-kb8t, was closed in the same drain). Its open children are unchanged and still open. Set back to in-progress when someone picks the epic up.

## 2026-12-07 — picked up (session https://claude.ai/code/session_01Qmmkt4s47BGsjsqQdA34Se, thread "Finish the cat-harness migration")
Owner (project chat, 2026-12-07): "keep draining stability ... what open gaps still? launch agents dedicated". Open children re-triaged: 15 todo → p7z5 closed today; bnq7 moving (qou-private#9, qou#12948); mechanical stories next (s12u re-measure, pjfi, 4rhu, feso, 2dsk classify-only); owner-scope items put to the owner on one card (j34j/6r66, mp5u, dma0, 9iks, 1yul, 7ko6, bje0). Also carries the qou-306p detangler stubs (cat-harness-tools#2648).

## Pass-2 Consolidation (2027-01-01, Owner Option B)

- Collapsed the 4 tiny Oct-2026 migration sub-epic wrappers (`qou-5lsb` content/sidecars, `qou-7vh1` skills/rulings, `qou-ahxm` Lean content nodes, `qou-k3er` computations/Tool nodes) directly into `qou-n4r9`; all 7 remaining live migration tasks (`qou-ghum`, `qou-36aa`, `qou-1f1w`, `qou-ag7m`, `qou-qg1u`, `qou-6u3n`, `qou-co63`) are preserved directly under `qou-n4r9`.
