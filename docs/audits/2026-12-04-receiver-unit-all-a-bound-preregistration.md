# Receiver-unit all-A bound: preregistration (2026-12-04, written before any computation below)

Setting: sequential capture, bond (i,j) with i<j, receiver j. Multiplicative cumulants K(T) of
sequential-capture rounds 2-8. Connected = shared receiver, or a closed triangle (round 2, L1).
Measured at A=4, q0 (proton pin), z_D: |K-1| pair 5.424e-5 (all four pairs equal), triangle 1.913e-5,
same-receiver triple 7.99e-7 (round 5). Signs not yet recorded.

U1  Sign coherence: every pair and every triangle cumulant has K > 1 at q0 (same sign). Triple sign: no prediction.
U2  Receiver unit at k = 3 (receiver 3 of ppnn, bonds 03,13,23): log u_3 / C(3,2) agrees with log K_pair to 1 %.
U3  Counting (to be proved in Lean, no data): on the complete capture graph the number of same-receiver
    pairs and the number of triangles are each C(A,3); if every receiver has in-degree <= d, each is <= A*C(d,2).
U4  Bounded degree: if every nucleon has total degree <= d, the Kotecky-Preiss sum through a bond over
    sizes 2-3 is S(d) = c2(d-1) + ctri(d-1) + c3 C(d-1,2), independent of A. Predict S(d) <= 1/(3e)
    for d up to about 500, so KP holds for EVERY A at bounded degree (sizes >= 4 remain a hypothesis).
U5  Why not on the complete graph: with coherent signs (U1) the size-2 and size-3 log defect is
    C(A,3)(c2 + ctri), superextensive; predict it reaches 1 (order one, per atom) near A = 44.
    Grouping bonds by receiver cannot change this: the h^6 coefficient of the log defect is fixed at
    fixed A by P2 (coefficient = number of same-receiver pairs), and triangles add another C(A,3).

## Results U1-U5 (2026-12-04 ~01:45Z) — recorded before the round-9 size-4 numbers are known
U1 MISSED: pairs K-1 = +5.4242e-5 (all four equal), triangles -1.9130e-5, same-receiver triple -7.987e-7.
Signs alternate; they are NOT coherent. U2 held (ratio 0.99509). U4 held (d_max = 471).
U5's arithmetic assumed coherent signs, so U5 is withdrawn (its window, A = 43, is not a result).

## U6 (preregistered now, before the A = 5 size-4 cumulant is reported by the sequential-capture thread)
Alternating geometric model inside one receiver: K_m - 1 ~ c2 (-rho)^(m-2), rho = c3/c2 = 0.01473.
  U6a  the same-receiver quadruple has K(T4) - 1 > 0 (sign alternates again).
  U6b  |K(T4) - 1| within a factor 3 of c2 rho^2 = 1.18e-8.
If U6a-b hold, the receiver unit sums to log u_k ~ (c2/rho^2)((1-rho)^k - 1 + k rho), which grows
LINEARLY in k for k >> 1/rho (per bond c2/rho = 3.7e-3), not like C(k,2). That is the mechanism by
which one receiver unit removes the A^2 growth. It is a model reading, not a bound.
