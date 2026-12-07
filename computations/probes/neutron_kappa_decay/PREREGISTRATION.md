# Preregistration: κ from the de-excitation of the raised strands (pass 5)

Written 2026-12-07, before any computation for this pass. This follows
`docs/audits/2026-12-07-neutron-static-reading.md` pass 4.

## Target

Pass 4 needs the static factor to take the form q⁻²(1 + κP), where P = [2] − 2 = (q−1)²/q
is the quantum pressure. To match F_req, κ must be 1.50298. The candidate q⁻²([2]/2)³ gives
κ = 3/2 to first order in P. It was chosen after seeing the data, so it is flagged as
post-hoc.

## Rule, fixed now

R1. The pair-production step V = σ₀σ₁⁻¹ acts on the three strands of B₃.
R2. Each strand that V raises releases one factor [2]/2 = 1 + P/2 as it comes back down.
    The release per strand is fixed by the decay rate Γ ∝ 1/P, as the owner suggested:
    "divide by the pressure" to get the rate.
R3. The number of strands raised is read from the braid word, NOT from the target:
    count the strands whose T_w coefficient in V³ changes under raise.

## Predictions (to be checked, not tuned)

P1. R3 counts 3 strands, so the factor is ([2]/2)³ and κ = 3/2 at first order.
P2. If R3 counts 2 or 4 strands, the rule fails, and I report that.
P3. The residual against F_req after P1 must be ≤ 0.01 %. If it is larger, the rule fails.

## Out of scope

No measured value enters any Lean statement. F_req is a comparison target only.
