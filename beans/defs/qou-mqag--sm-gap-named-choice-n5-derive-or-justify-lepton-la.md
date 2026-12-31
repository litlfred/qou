---
# qou-mqag
$schema: bean/1.0.0
title: 'SM gap (named choice N5): derive or justify "lepton ladder T(2,2g) and its genus-shift pairing m = g+1"'
status: in-progress
type: task
priority: normal
tags:
    - sm-closure
created_at: 2026-12-13T12:23:53Z
updated_at: 2026-12-31T22:37:08Z
parent: qou-4iop
---

## Gap
N5 is an active named choice in intro-named-choices.md: adopted, not derived. No derivation has retired it.

## Lean class / file
intro-named-choices.md row N5

## What would discharge it
Derive it from the axioms (then retire the row), prove it necessary, or cite it as published mathematics. Derived only with compiled, sorry-free Lean and no measured value in the proof; otherwise a named premise (N-table row) or an honest scope-(a) negative.

## Owner thread
unowned

## Source
PR 14055 §5. Epic qou-4iop, milestone qou-htfv.

Claimed 2026-12-13 by thread 'Close fundamental named choices' (branch claude/project-thread-vlnc31). Attempting derivation or reduction; register wording edits go through the 'Close the N-table choices' thread.

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

## 2026-12-22T16:35:03Z ("Complete the Standard Model and isotope results", round-5 lane F5)
Read against the audits of 2026-12-04 and 2026-12-05: N5 has a scope-(a) negative. The trace of sigma^(2g) satisfies a second-order recurrence that never stops, so the count 1, 2, 3 is not forced by it, and choosing q^2 a cube root of unity to stop at 3 would be a fit. Pure two-braids are sigma^(2k), so linking number g does give T(2,2g). Open: why a lepton has two strands. No new route found; stays a named choice.

## 2026-12-22T16:47:02Z ("Complete the Standard Model and isotope results", round-5 lane F5)
**Missing before this can close:** a reason why a lepton has two strands and why the ladder stops at three; the trace recurrence does not stop it.

## 2026-12-31T22:37:08Z — claimed by the N-table worker (https://claude.ai/code/session_01EucfRqfVRenZDWsqBJLfS1), swarm item qou-sw31
Re-scoped on main: the row no longer chooses "T(2,2g), m = g+1". Three generations is axiom S2; the row is the mass readout along the charged-lepton braids. Wording fixed in PR 22255 (merged): rung 2 is fixed by the calibration through the vacuum volume scale and is not derived from the braid trace.
Owner card taps 2026-12-31 (coordinator session, relayed; this session did not see the cards): "A Test one trace rule (Recommended)"; "A Keep the short list (Recommended)" (the 12-row list and its labels stay).
Preregistration committed first: computations/probes/n5_single_trace_rule/PREREGISTRATION.md (branch claude/n5-single-trace-rule-koide-obstruction-2026-12-31, 8016def5a5). Class C1: m_g = L(σ^{2g}) for one g-independent linear functional. Class C2 (log of the Markov trace) is listed and not run.
Disclosure: the C1 prediction (σ⁴ = (h²+2)σ² − 1, so m₃ = (q²+q⁻²)m₂ − m₁) was worked out by hand before the registration was written; nothing was evaluated numerically.
Next: Lean QOU/StandardModel/N5SingleTraceRuleKoideObstruction.lean.
