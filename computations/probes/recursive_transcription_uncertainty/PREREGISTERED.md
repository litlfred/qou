# Written before the first run (2026-12-28)

Worked example. Group: triples (x, y, w), product (x+x', y+y', w+w'+x y'). Centre: the w's.
Observable map: Phi(x, y, w) = (x, y). Path: velocity X + t Y on [0,1].
One piece on [a, a+l]: the exponential at the midpoint. Depth N: cut every piece in 2, N times.

Expected:
1. x and y agree exactly at every depth. All of the discrepancy is in w.
2. The leftover of a piece of length l is l^3/16, central. Total leftover first seen at depth k is (1/16)/4^k.
3. What remains after depth N is (1/12)/4^N, and the exact value is w = 1/3.
If any of these fails, the definition's example is withdrawn and the failure is reported.

q-ILP test. Two costs a < b with uncertainties u, v.
Expected: order is safe when a+u < b-v; otherwise an admissible reversal exists; a large leftover alone does not force a flip.

# Photon formula, written before its first run (2026-12-28)
Reading: the cups and caps join strand i of the photon to strand i of the particle, so < , > = tr(photon * particle) in H_3.
Trace: Ocneanu trace, tr(1)=1, Markov parameter z = q^3/(q^2+1). Photon: 1 + a s0 + b s1 + c s0 s1^-1.
Expected:
P1. The trace form on H_3 has rank 5; its radical is one line, spanned by the antisymmetriser, which is central.
P2. For a fixed photon position the terms 1, s0, s1, s0 s1^-1 read 4 of the 5 visible directions.
P3. All positions u photon u^-1 together read all 5, never the 6th.
P4. On the block (2,1) (two channels, the middle edge) the four terms span all 2x2 matrices, off a finite set of q.
P5. At four strands the invisible ideal is NOT central.

# Flow along the braid, written before its first run (2026-12-28)
Discrete Dirac operator: the braiding one, whose square is the monodromy (twist defect).
Three strands, one full turn = (s0 s1)^3 =: F.
F1. F is central. It acts by q^6, 1, q^-6 on the blocks (3), (2,1), (1^3).
F2. Turning photon and particle together (conjugating both) changes no reading.
F3. A half turn s0 s1 s0 of the photon alone exchanges its weights a and b.
F4. F times the particle changes the reading, so the curvature of the braiding is central but VISIBLE; only its part on (1^3) is unseen.
