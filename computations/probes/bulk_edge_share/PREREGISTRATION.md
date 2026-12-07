# Preregistration: the bulk edge share, port conservation and the rank-4 antisymmetriser

Committed before any probe runs. Owner card 2026-12-07 20:57Z ("Derive the share, then PR"). Exact arithmetic only
(Python `fractions.Fraction`); no AME, CODATA or q0 value; nothing is scored against data; nothing is wired.

## Claims to test

**L (Lean, not numeric).** Port conservation decides the bulk share without the value of p. If a bond uses p > 0
ports at each end, every nucleon has P ports, K4 (the corpus 4He, degree 3) uses every port of each nucleon
(3p = P, the premise of `bond_uses_one_pair`), and a bulk nucleon of degree 12 uses at most its ports
(12 s p <= P, s the bond occupancy), then 4 s <= 1, with equality under bulk saturation. So any multiplicity that is
the same for all bonds (two strands, two orientations, spin or isospin doubling) is absorbed in p and cancels; s = 1/2
needs the bulk p to be half the K4 p (or bulk nucleons to have twice the ports). Stated in
`QOU/Nuclear/BulkEdgeShare.lean`.

**A1 (classical antisymmetriser).** On (C^N)^{(x)(N+1)}, with A_N the antisymmetriser on factors 1..N and s the
transposition of factors N and N+1: A_N s A_N = (1/N) A_N, for N = 2, 3, 4. Reason (prediction): the coset recursion
(n+1) A_{n+1} = A_n - n A_n s_n A_n and Lambda^{N+1}(C^N) = 0. Check on a spanning set of the image of A_N
(the N vectors A_N(e_1 (x) ... (x) e_N (x) e_k)); this suffices because the operator ends in A_N.

**A2 (q-antisymmetriser).** Jimbo's R-matrix representation of the Hecke algebra, (T - q)(T + q^{-1}) = 0, and the
q-antisymmetriser A_N^q = (1/c) sum_w (-q)^{-l(w)} T_w normalised to be idempotent, at q = 11/10 (an exact rational
test point, not q0). Predictions: A_N^q is idempotent; A_N^q T_N A_N^q = (q^N/[N]_q) A_N^q; equivalently
A_N^q (q - T_N) A_N^q = ([N-1]_q/[N]_q) A_N^q, whose q -> 1 limit is (N-1)/N; and with the inverse generator
A_N^q T_N^{-1} A_N^q = (q^{-N}/[N]_q) A_N^q. At N = 2 the first coefficient is q^2/[2]_q = z_D. The strategies doc's
"-1/[4]_q" form is predicted NOT to hold for any of these three operators (the predicted values are listed above).

**F (where the 1/4 acts, FCC count).** Partition the FCC lattice into the disjoint nearest-neighbour tetrahedra of the
conventional cubic cell (basis (0,0,0), (1/2,1/2,0), (1/2,0,1/2), (0,1/2,1/2)). Predictions on a periodic 4x4x4 box:
each site has 3 nearest neighbours inside its quartet and 9 outside; all 6 second neighbours (distance a) are outside
its quartet. So a rule "weight 1 inside a filled quartet, weight 1/N = 1/4 across" averages (3 + 9/4)/12 = 7/16 over
the 12 contacts: neither 1/4 nor 1/2.

## Stop rule / reading
If A1 fails for any N, the antisymmetriser route is dropped. If A2's coefficient differs from q^N/[N]_q, the audit
records the computed value. The 1/4 of A1 is read as the edge share (supporting B) only if it is tied to the degree 12;
the prediction is that it is degree-independent (a cross-quartet exchange coefficient, the same 1/4 as the one-body
density I/4 of a filled [1^4] quartet in `2026-12-06-bridge-contact-singlet-reduction.md`), so it equals the port-cap
3/12 only through 12 = 3 x 4, and acts on cross-quartet contacts, not on every edge.
