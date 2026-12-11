# Gibbs-state reading of the one-sided vertex rule (preregistered, scope a)

Written before running probe.py. Nothing here is Derived.

Setting: U_q(sl2), V = C^2, K = diag(q, q^-1). Quantum-trace (Gibbs) state on V
has p+ = q/(q+q^-1), p- = q^-1/(q+q^-1). Weak weights W_R = q, W_L = q^-1.

Claims tested, each pass/fail exactly in sympy:
- G1: p+ = (1+o)/2, p- = (1-o)/2.
- G2: avg/W_R, with avg = (q+q^-1)/2, equals 1/(1+o) = (uniform weight)/(Gibbs weight of the up state).
- G3: on V(x)V with K(x)K the Gibbs state is the product measure, so the per-state
  factor (1/2)^2/p_s is (1+o)^-2 for s=++ (k=2 from two independent vertices).
- G4: on the quantum trace of V(x)V decomposed into spin 1 and spin 0 blocks
  (weights [3]/[2]^2 and 1/[2]^2) the ++ state has the same probability as G3
  (consistency of trace and tensor-state readings).
- G5: if the two vertices share ONE state (fused vertex) the exponent is 1, not 2,
  so k=2 is tied to the vertex count and is not derived by this test.
Falsifier: any of G1-G4 fails, or G5 gives k=2.
Not tested: R-matrix eigenvalue tilt (q, -q^-1), q-ILP weights, strong/EM vertices.
