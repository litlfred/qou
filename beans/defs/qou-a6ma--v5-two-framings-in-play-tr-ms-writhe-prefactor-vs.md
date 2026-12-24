---
# qou-a6ma
$schema: bean/1.0.0
title: 'V5: TWO framings in play -- tr_M''s writhe prefactor vs T(t) as a free datum'
status: todo
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-10T18:34:14Z
updated_at: 2026-12-22T11:43:19Z
parent: qou-v2om
---

FOUND IN CORPUS (owner was right, tr_M normalization is there).
braids-and-knots/markov-axioms-primitive.md: 'the negative-crossing loop value z_-
differs from z whenever q != +-1 ... Link invariance of the Jones polynomial is
instead restored by the WRITHE PREFACTOR OUTSIDE THE TRACE.'

So tr_M alone is a FRAMED (regular-isotopy) invariant and the writhe prefactor is
the framing correction -- i.e. the framing implicit in tr_M is the writhe/
blackboard framing, DETERMINED by w.

THE TENSION: strand-twist-datum.md asserts T(t) is a FREE extra datum --
'over any fixed braid word -- hence any fixed writhe w -- there exist framings
with distinct total twist' -- and calls it 'the framing that the ribbon structure
of the braided category carries'. Two problems:
  (a) If T(t) is THE framing, it collides with the tr_M framing, which is fixed by
      the writhe prefactor. Two different framings on the same object.
  (b) In a genuine RIBBON category the twist theta is CANONICAL (determined by the
      braiding), not free. For Hecke its exponent is the content sum. So 'ribbon
      structure' and 'freely assignable' cannot both hold.
And theta = contentSum/3 was already TESTED and FAILS (n=3 gives integer charges
{+1,0,-1}, no n<=8 gives both quark charges) --
computations/ribbon_twist_charge_quantum_probe.py.

QUESTION TO SETTLE: are the tr_M framing and T(t) the same framing? If yes, T(t)
is writhe-determined and the candidate collapses. If no, the corpus carries two
unrelated framing notions and must say so explicitly.

## Round 84 Progress (`litlfred/qou#8309`)
- **Lean 4.24.0 Module**: `folio/quantum-observable-universe/lean/QOU/QBeta/GSWZModuleHarnessAndKerovMomentStructuresBrick.lean` (`0` `sorry`, `0` `axiom`, `0` warnings; `0` CRITICAL, `0` major, `0` advisory across all 7 static audits).
- **80-dps Probe & Witness**: `computations/probes/gswz_module_harness_and_kerov_moment_structures_brick_probe.py` & `computations/probes/gswz-module-harness-and-kerov-moment-structures-brick.witness.json` (`scriptCommitSha = 843d4ad40be5ebf362ac9c1f33db1be9d81b604b`, HEAD `701af74a55bd4d1ae870ab66bcadecbda5438362`, `allPassed = true`).

## 2026-11-20 — claim released (W4 batch-PR triage, owner instruction)

Status `in-progress` → `todo`. The claim came from batch PR(s) #8309, closed on the owner's instruction as vacuous or superseded (`docs/coordination/2026-11-20-batch-pr-triage.md`, PR #8531). `todo` is the status this bean had before that claim. Before the reset, nothing showed this bean completed: it is not completed or scrapped, no open PR outside those batches cites it, and no main commit since the claim names it with a closing word.

_2026-12-22T11:33:41Z_ — Claimed by claude/project-thread-y44opg (drain round 4, lane D2-10v9-part1; https://claude.ai/code/session_01Qmmkt7RJdYHrpgmKHJvLSg).

## 2026-12-22 — drain round 4 re-check (lane D2-10v9-part1; https://claude.ai/code/session_01Qmmkt7RJdYHrpgmKHJvLSg)
**Open, released.** No work on main since its last recorded section; what remains is a derivation, a content re-scope or a new probe, which needs the owner's pick (ask-before-changing). Kept open on the owner's lane card (2026-12-22, "Fix the three defects, keep rest").
Checked against qou `main` at `6395eb2455`.
