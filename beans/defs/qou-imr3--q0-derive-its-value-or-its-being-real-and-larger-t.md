---
# qou-imr3
$schema: bean/1.0.0
title: 'q0: derive its value or its being real and larger than 1'
status: completed
type: task
priority: normal
tags:
    - implicit-rules
created_at: 2026-12-27T04:35:00Z
updated_at: 2026-12-28T05:33:08Z
parent: qou-imr0
targets:
    - 'def:quantum-observable-universe'
    - 'thm:universe-with-given-loop-value'
---

q0 is solved from the measured ratio m_p/m_e (a fit, Cal_q), register row F35. That it is real is a separate premise. Tried: complex q0 with a modulus readout is a fit and its alpha test came out against it (`/mnt/project-files/proton-twelve-2026-12-27/complex-q0.md`); |q| = 1 misses the proton by 33 %.

2026-12-27, literature and corpus check (no proof written): **reality follows if a positive trace form is added.** If the sesquilinear trace form is positive on every number of strands, then d^2 = (q + 1/q)^2 is at least 4 or equals 4 cos^2(pi/n) (Jones 1983), so q is real or a root of unity; not a root of unity and d > 0 leave q > 0, and q > 1 against q < 1 is the exchange q <-> 1/q. The page `complex-substrate-interpretation.md` already says that positivity of the Haar functional needs real q > 0. But `def:quantum-observable-universe` assumes no Hilbert space, dagger or unitarity, so positivity is an extra premise there. The question is therefore whether positivity follows from the axioms or should be named. The value of q0 is untouched by this.

## Done when

An equation internal to the model fixes q0, or reality alone follows from the postulates (for example from positivity of the state), or both are recorded as choices.

Index of all rules: `docs/audits/2026-12-27-implicit-rules-ledger.md` on branch claude/project-thread-bivb08.

## Claim 2026-12-27T05:35Z
Thread "Drain the exposition backlog lane": Lean proof of positivity on every strand number => q real or a root of unity; strict positivity excludes the roots of unity.

2026-12-27, result (branch claude/positive-trace-real-q, waiting for the owner's card): **reality is equivalent to a strictly positive Markov trace; positivity is a choice.** `prop:positive-trace-real-parameter`, Lean `positive_trace_and_real_parameter` over commutative rings (reals an Archimedean ordered ring, e.g. R in C), no sorry. (1) A trace positive on every number of strands makes q real or q^(2k) = 1, k >= 3, and then some p != 0 on k - 1 strands has tr(p*p) = 0. (2) A strictly positive trace exists exactly when q is real, so strictness excludes the roots of unity. (3) Positivity does not follow from the postulates: `thm:universe-with-given-loop-value` over C gives a model of rigidity, Haar integration, observability and volume for every nonzero q. (4) The sign of q, and q against 1/q, stay open; the value of q0 is untouched. Literature: Jones, Index for subfactors, Invent. Math. 72 (1983), the necessity half; checked against `jones1983` in references.bib, original text not reachable from here.

2026-12-27, merged in PR 20538 (owner's card, 10:41Z). Closed by the third clause of "Done when": both the value of q0 (a fit) and its being real (strict positivity of the trace) are recorded as choices in row F35. An equation that fixes the value stays unknown.

- 2026-12-28T01:31Z: the sign of q0 is not a separate premise (PR #21054, merged 01:30Z; issue #21051; owner tap "Add proof and wording"). prop:sign-of-q-from-lepton-relation, Lean T2SignOfQ.sign_of_q: braid words, the normaliser of F_Bor and the coupling do not distinguish q from -q, up to the sign of a word; the lepton relation with m_mu/m_e > Vol(4_1) forces q0 > 0. It rests on the lepton relation, a conjecture (F33). Open: q0 > 1 rather than q0 < 1, and the value.

- 2026-12-28T03:41Z: q0 > 1 is not a separate premise (PR #21128, merged 03:40Z; issue #21125; owner tap "Add proof and wording"). prop:q-above-one-from-mass-relations, Lean T2QAboveOne.q_above_one: the lepton and proton relations with m_mu >= 4 Vol(4_1) m_e and m_p + 12 m_e < 12 m_mu force q0 > 1. It rests on both relations, which are conjectures (F33), and on the normaliser of F_Bor (F32). Open: that q0 is real, and its value.

- 2026-12-28T05:33Z: that q0 is real is not a separate premise (PR #21175, merged 05:32Z; issue #21169; owner tap "Add proof and wording"). prop:real-q-from-lepton-relation, Lean T2RealQ.real_q: the lepton relation M (1 - 1/q)^2 = v with M, v > 0 makes q real. It rests on that relation, a conjecture (F33), read with the square and not the modulus squared. Of F35 only the value of q0 is open; q0 is solved from m_p/m_e.
