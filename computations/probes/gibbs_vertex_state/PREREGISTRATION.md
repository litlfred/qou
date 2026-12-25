# Preregistration: Gibbs state as the vertex state (scope a, nothing wired)

Written before the probe was run (2026-12-06). Question (owner, verbatim reading): if we assume, as a Conditional hypothesis H_G, that the
vertex state is the Gibbs/KMS state of the pivotal element K, what does it do to eigenvalues and invariant vectors of the U_q(sl2) action on V (x) V and
on braided vertex words?

Setting: V = C^2, K = diag(q, 1/q), E, F standard, coproduct D(E)=E(x)K+1(x)E, D(F)=F(x)1+K^-1(x)F, D(K)=K(x)K. State on End(V^{(x)n}):
omega_D = (D^{(x)n}) / tr(D)^n for a diagonal weight D = diag(a,b). H_G: D = K. Exact arithmetic (sympy, symbolic q or exact rationals).

## Predictions (each can fail)
- P1 Operator spectra (R-matrix eigenvalues q,q,q,-1/q; Casimir; Jucys-Murphy) do not depend on D. Expected: identical for all D.
- P2 The U_q-invariant vector in V(x)V (singlet) is the same for all D. Expected: identical.
- P3 Block probabilities: omega_K(P_singlet) = 1/[2]^2 and omega_K(P_triplet) = [3]/[2]^2; on V^{(x)n}, omega_K(P_j) = m_j [2j+1]/[2]^n, summing to 1 exactly.
  Decoys: uniform D=1 gives (2j+1)m_j/2^n, not q-dimensions; D=K^2, K^-1, diag(2,1) must differ.
- P4 Markov property: the partial quantum trace Tr_2[(1(x)D) R-check] is a scalar multiple of 1 only for D proportional to K (or K^-1 for R-check^-1); not for uniform or generic D.
  Expected scalar = q^2/[2] = z_D for D=K (convention D). If the scalar is something else, record it.
- P5 KMS: omega_K(xy) = omega_K(y K x K^-1); on End(V) the KMS functional for flow Ad K^{it} is unique (solution space dimension 1). Decoy: flow Ad K^{2it} gives K^2 weights.
- P6 Exponent: the ratio omega_uniform/omega_Gibbs on the extremal vector e1^{(x)N} is (1+o)^-N with o = tanh ln q; on the singlet it is 1/(1-o^2); on the zero-weight triplet vector it is
  intermediate. So exponent 2 is forced only by (H_G and vertex on extremal vector of V(x)V); not by H_G alone.

## Null / decoy rule
A prediction counts as supported only if the decoys behave as stated (differ where it says differ, agree where it says agree). No measured value enters any check.
