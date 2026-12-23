---
# qou-wu04
title: Prove cited result cspaper#theorem:1 (neumann-cspaper) in Lean
status: todo
type: task
tags:
    - cited-result
    - stabilization
created_at: 2026-12-23T17:29:33Z
updated_at: 2026-12-23T17:29:33Z
parent: qou-5vkl
---

Cited result `cspaper#theorem:1` (neumann-cspaper) is stated in Lean but not proved: `cited-result-audit.py` puts it on the rung **stated**, i.e. the linked declarations are named hypotheses with no proof (origin/main 25f7442672, 2026-12-23).

Lean: `QOU/Transcendental/MathlibExt/NeumannChernSimonsRogers.lean`
Declarations: `MathlibExt.NeumannChernSimonsRogers.NeumannTheorem1`

Statement as extracted (may be garbled by PDF extraction): Given any solution c ∈C2n to (∗), there exists a constant α = α(c) such that if M ′ is the result of hyperbolic Dehn surgery on M, then V(M ′) = α −π h X j=1 λj −i n X ν=1   R(zν) −iπ  c′ν log(1 −zν) 

## Done when
- [ ] A theorem with no `sorry` or axiom states the result, over a commutative ring where the result allows it (owner rule 2026-12-23), and carries `Cited result: cspaper#theorem:1` in its doc comment.
- [ ] `cited-result-audit.py` reports it as **proved**.

No empirical values in the proof. List: /mnt/project-files/milestone-drain-2026-12-22/round5/cited-34-unproved.tsv. Filed by lane 3 (session https://claude.ai/code/session_01Qmmkt8HDzHDC9BvCbvJ2tW) at the request of the lane 1 thread.
