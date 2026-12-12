# Preregistration: order x handedness sign test of the vertex-pair join in H3 (issue 13860)

Written and committed before running `four_signs_probe.py`. Scope (a), exact sympy, symbolic q.

Join of two vertices V1, V2 (each with its crossing-reversal V-bar, the handedness flip s <-> s^-1):
J(c, o) = (V1 + c V1bar)... precisely: handedness-odd (c = -1) J = -(V1 - V1bar)(V2 - V2bar); handedness-even (c = +1) J = (V1 + V1bar)(V2 + V2bar). Order o: the product written V1 V2 (o = +) or V2 V1 (o = -, word reversal). Four combinations (c, o). Vertex models: (A) single generator sigma0, sigma1; (B) photon vertex v = s0 s1^-1 with w = s1 s0^-1 (cross) or v with v (same). Reps: the two 1-dim irreps and the 2-dim irrep of H3 (together faithful for generic q).

Predictions, fixed now:
- P1. (A), handedness-odd: -h^2 times the identity on every irrep, for both orders and both positions.
- P2. (A), handedness-even: same position gives 4 + h^2 times the identity (proved barEven_same); the cross-position join (sigma0, sigma1) is NOT a scalar on the 2-dim irrep.
- P3. (B), handedness-odd, cross position: the two orders differ as matrices on the 2-dim irrep (V1 V2 != V2 V1); same position: the orders coincide trivially.
- P4. No (B) combination is a position-blind scalar equal to the same number on all three irreps; in particular none reproduces -h^2 on the 1-dim irreps (there V = Vbar = 1 so the odd join is 0, the even join is 4).
- P5. The overall sign of the odd join between same and cross position of (B) is opposite on the 2-dim irrep (as in the earlier run), and this sign is the word-reversal factor: replacing w by its word reversal w' = s0^-1 s1 ... is not claimed; only the earlier observed flip is re-checked.
A prediction that fails is reported as a negative. Not a derivation of the sign rule in any outcome.
