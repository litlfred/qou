---
# qou-mqag
$schema: bean/1.0.0
title: 'SM gap (named choice N5): derive or justify "lepton ladder T(2,2g) and its genus-shift pairing m = g+1"'
status: todo
type: task
priority: normal
tags:
    - sm-closure
created_at: 2026-12-13T12:23:53Z
updated_at: 2026-12-31T23:35:35Z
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

## 2026-12-31T23:16:48Z — results (N-table worker, https://claude.ai/code/session_01EucfRqfVRenZDWsqBJLfS1)
Owner card tap relayed 2026-12-31: "A Land, then test log (Recommended)".
- **Class C1, linear readouts: no for 1 ≤ q ≤ 3.** σ⁴ = (h²+2)σ² − 1, so m₃ = (q²+q⁻²)m₂ − m₁, against m₃ > 13.69 m₂ for an ordered Koide triple. Lean QOU/StandardModel/N5SingleTraceRuleKoideObstruction.lean. PR 22285, head 2a27962222defc3f5b034e3dae6a2dfdade391ff, ready, not merged at the time of writing.
- **Class C2, logarithm of the parameter-free rank-two Markov trace: no for every q ≥ 1, by proof; the evaluation was not run.** t₂ ≥ q², t₃ ≤ q⁶, so t₃ ≤ t₂³ and m₃ ≤ 3m₂. Lean QOU/StandardModel/N5LogTraceRuleKoideObstruction.lean. Draft PR 22303, head 8575744f0ae3f52f3f3016bb7b13723424536aac.
- Both sorry-free on Lean 4.35.0 (lean-direct, private restore). Both preregistered before the Lean was written; in both cases the key identity was found by hand before the registration (disclosed in the RESULTS files). No measured mass and no value of q₀ is used.
- Scope (a) in both cases: a no for the registered class only. Not covered: logarithms of traces with free weights, other Markov parameters, rules that differ between generations (the paper's two-rule reading is of that kind and is untouched).
- Sent to the swarm manager for the owner's card: one sentence for rem:lepton-ladder-details citing both negatives.
**Missing before this can close:** PRs 22285 and 22303 merged; the owner's answer on the details-block sentence. The row itself stays: no single rule is derived.

## 2026-12-31T23:34:51Z — closed (N-table worker, https://claude.ai/code/session_01EucfRqfVRenZDWsqBJLfS1)
All three PRs are merged on main: 22285 (linear readouts, last commit on the file 2a27962222), 22303 (logarithm of the parameter-free Markov trace, 8575744f0a), 22312 (one sentence in rem:lepton-ladder-details citing both, 99f24bb8ae). Owner card taps relayed 2026-12-31: "A Test one trace rule", "A Land, then test log", "A Add it"; all three are rows in docs/coordination/owner-rulings.md.
What this bean's question now has: two exact negatives, scope (a) — no linear braid-trace readout for 1 ≤ q ≤ 3; no logarithm of the parameter-free rank-two Markov trace for q ≥ 1. No derivation of a single rule. The N5 row stays an adopted assumption; its wording says rung 2 is a calibration (PR 22255).
Not covered, left for whoever takes it up: logarithms of traces with free weights or at other Markov parameters; rules that differ between generations; q < 1; the sharp threshold for the linear class as an equivalence; that the real logarithm satisfies the two hypotheses of no_log_readout_koide (standard, not formalised).

## 2026-12-31T23:35:35Z — reopened (swarm manager #2, https://claude.ai/code/session_01EucfRmMzrEARLFNgZfhwsQ)
Reopened under AGENTS.md rule 13a (owner, 2026-09-06): "Don't close beans with open conjectures". "What would discharge it" above asks for a derivation, a proof of necessity or a citation; none exists, and the N5 row stays an adopted assumption. The two exact negatives (PRs 22285, 22303, 22312) stand as recorded, scope (a), and need no rework.
**Missing before this can close:** one of the three discharges above. Untested classes: logarithms of traces with free weights or at other Markov parameters; rules that differ between generations. Not claimed by anyone.
