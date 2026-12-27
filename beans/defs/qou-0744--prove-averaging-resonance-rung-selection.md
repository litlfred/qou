---
# qou-0744
$schema: bean/1.0.0
title: 'Prove or refute the averaging-resonant rung selection k_res = floor(n/2) + wrap (conj:averaging-resonance-rule)'
status: todo
type: task
priority: normal
tags:
    - result-completeness
    - tracking
created_at: 2026-12-11T14:19:31Z
updated_at: 2026-12-15T12:45:00Z
parent: b9cj
targets:
    - 'conj:averaging-resonance-rule'
---

Demoted from thm:averaging-resonance-rule by the result-completeness drain 2026-12-11 (owner standing rule, verbatim "Yes, standing rule (Recommended)", rule 1). The Lean (averaging-resonance-rule.lean) only defines kRes n w := n/2 + w and proves it by rfl, with the wrap indicator a free parameter; the resonance of sigma_avg, the cancellation above the half-fill floor, the uniqueness of the resonant rung and the magnitude 1/2 are not encoded or proved anywhere.

## Done when

A definition of sigma_avg-resonance of a rung in the Markov-trace expansion of a typed B_3 braid, a definition of the wrap indicator from the braid, and a Lean proof that the resonant rung is unique and equals floor(n_total/2) + wrap; or a counterexample and retirement to fsh-guts with the owner consent.



2026-12-11: the content block now cites this work item as its tracking work item (owner card "Apply all", worker R1).

## Fill-lean 2026-12-11 (qou PR #13688, branch claude/fill-lean-B1-2026-12-11)

RESEARCH: the rung index is the Q_beta c_k ladder index (undefined, see qou-eflf); sigma_avg-resonance and the wrap indicator need definitions from the braid first. Blocked on qou-eflf.

## 2026-12-15 — re-measured, still open (milestone drain round 2, conjectures slice; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Checked against main 129211883 and the 124 PRs merged since 2026-12-14 20:00Z: no merged PR or main commit since then names this bean or its labels; nothing in it is done or superseded.
Theme: mass, binding and molecule conjectures (card G2).
