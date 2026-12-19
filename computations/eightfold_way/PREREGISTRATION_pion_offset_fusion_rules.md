# Preregistration: fusion-to-mass rules normalised at the pion

Date: 2026-12-11. Thread "Settle the kaon-pion ratio status". Bean qou-mk34.
Follows audit `docs/audits/2026-12-05-mk-mpi-fusion-and-gmor-routes.md` §10.

## Question

§10 showed that the reading m_X²/m_π² = [h_π][h_X] gives [3]² for the pion itself.
Any rule of the form m_X²/m_π² = F(h_π, h_X) must satisfy the consistency condition
F(h, h) = 1. Is there a canonical U_q(sl₂) fusion functional with F(h, h) = 1 and F(3, 4) = [3][4]?

## Rules, fixed before evaluation

Each rule is built from the Clebsch–Gordan decomposition V_a ⊗ V_b = [b−a+1] ⊕ … ⊕ [a+b−1]
(a ≤ b), uses no free parameter, and treats every meson the same way.

1. Total, normalised: F = [a][b] / [a][a] = [b]/[a].
2. Lowest channel: F = [b − a + 1].
3. Highest channel, normalised: F = [a + b − 1] / [2a − 1].
4. Lowest times highest, normalised: F = [b − a + 1][a + b − 1] / [2a − 1].
5. Channel count, normalised: F = min(a, b)/a (classical count, q-independent).

Pass criterion: F(3, 4) = [3][4] as an identity in q. Evaluation at q = 1 suffices to refute.
A weight function chosen per channel to hit [3][4] is a fit and is excluded.
No measured value is used. The Lean file is `QOU/EightfoldWay/PionOffsetFusionRules.lean`.
