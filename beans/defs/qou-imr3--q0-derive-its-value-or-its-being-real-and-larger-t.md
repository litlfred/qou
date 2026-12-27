---
# qou-imr3
$schema: bean/1.0.0
title: 'q0: derive its value or its being real and larger than 1'
status: in-progress
type: task
priority: normal
tags:
    - implicit-rules
created_at: 2026-12-27T04:35:00Z
updated_at: 2026-12-27T04:35:00Z
parent: qou-imr0
---

q0 is solved from the measured ratio m_p/m_e (a fit, Cal_q), register row F35. That it is real is a separate premise. Tried: complex q0 with a modulus readout is a fit and its alpha test came out against it (`/mnt/project-files/proton-twelve-2026-12-27/complex-q0.md`); |q| = 1 misses the proton by 33 %.

2026-12-27, literature and corpus check (no proof written): **reality follows if a positive trace form is added.** If the sesquilinear trace form is positive on every number of strands, then d^2 = (q + 1/q)^2 is at least 4 or equals 4 cos^2(pi/n) (Jones 1983), so q is real or a root of unity; not a root of unity and d > 0 leave q > 0, and q > 1 against q < 1 is the exchange q <-> 1/q. The page `complex-substrate-interpretation.md` already says that positivity of the Haar functional needs real q > 0. But `def:quantum-observable-universe` assumes no Hilbert space, dagger or unitarity, so positivity is an extra premise there. The question is therefore whether positivity follows from the axioms or should be named. The value of q0 is untouched by this.

## Done when

An equation internal to the model fixes q0, or reality alone follows from the postulates (for example from positivity of the state), or both are recorded as choices.

Index of all rules: `docs/audits/2026-12-27-implicit-rules-ledger.md` on branch claude/project-thread-bivb08.

## Claim 2026-12-27T05:35Z
Thread "Drain the exposition backlog lane": Lean proof of positivity on every strand number => q real or a root of unity; strict positivity excludes the roots of unity.
