# Preregistration (written and committed before any probe ran): beans qou-odi6 and qou-ov94

Scope (a). No row changes, nothing wired, no Derived claim, no measured value in any computation or Lean
statement. Exact arithmetic only (`fractions.Fraction`, integer permutations); no float.
Pass criterion fixed in advance: exact agreement. Negatives are reported.

## Literature read first

- Jimbo 1986 (`jimbo1986`): the gl(n) R-matrix on the fundamental, Hecke normalised, acts diagonally as
  q on e_i (x) e_i and 1 on e_i (x) e_j (i != j), plus the off-diagonal h term.
- Kirillov–Reshetikhin 1990 (`kirillov-reshetikhin1990`), Chari–Pressley 1994 (`chari1994guide`):
  the universal R-matrix carries the Cartan factor q^{sum_i H_i (x) H^i}, with dual bases taken in an
  invariant form; on weights lambda, mu it is q^{(lambda, mu)}. The form's scale is the normalisation.
- Georgi–Quinn–Weinberg 1974 (`georgi-quinn-weinberg1974`): sin^2 theta_W = tr T3^2 / tr Q^2 = 3/8
  for a trace over any complete SU(5) multiplet; the ratio does not depend on which multiplet.
- Rolfsen, Murasugi (`rolfsen`, `murasugi1958`): the closure of a braid has one component per cycle
  of its permutation; T(p,q) has gcd(p,q) components.

## ov94: exponent a in q^{a Q1 Q2}

Definition used: the EM factor is the component along the Q line of the Cartan factor q^{(lambda,mu)},
in the orthogonal decomposition for the trace form of the braided representation.

- E1. Q-line component of (lambda, mu) is (lambda,Q)(mu,Q)/tr(Q^2). For basis weights e_i, e_j of the
  fundamental it is Q_i Q_j / tr(Q^2). So a = 1/tr_rep(Q^2) per crossing, 2/tr_rep(Q^2) per full twist.
- E2. On 5 = V (+) W* with the charges that HyperchargeInputs forces up to sign, (0, -1 | 1/3, 1/3, 1/3):
  tr Q^2 = 4/3, a = 3/4 per crossing.
- E3. On the same form tr T3^2 = 1/2 and tr T3^2 / tr Q^2 = 3/8, the corpus tree value of sin^2 theta_W.
- E4. Domain dependence: V alone (gl(2)) gives a = 1; one chiral generation gives tr Q^2 = 16/3, a = 3/16;
  the ratio 3/8 is the same for the 5 and the generation. So 3/8 does not fix a; the trace domain does.
- E5. Readings A2 = 8 (per T3 T3) and A3 = 2 (per h h) of probe t1 are one reading in two units (h = 2 T3),
  and both are the full gl(2) diagonal factor (central part included); the traceless sl(2) part is half.
- E6. Reading A1 = 1 is the q-exponent of p_+ [2] = q, independent of the charges: not a coefficient of Q1 Q2.
- Expected status: a reduces to one named premise (which representation's trace form normalises the
  Cartan factor); with the fundamental 5 = V (+) W*, a = 3/4. Not Derived.

## odi6: weak carrier T(2,4) versus T(3,5)

- W1. Permutation of sigma_0^4 in S_2 is the identity (2 components); of (sigma_0 sigma_1)^5 in S_3 is a
  3-cycle (1 component).
- W2. With the N12 rule (each electroweak particle is a two-component link), T(3,5) cannot be an
  electroweak particle carrier; W = T(2,4) stands.
- W3. Every number the corpus computes from T(3,5) is either the [10]_q tree coefficient of alpha_EM
  (weights (1, 0, -1): symmetric minus antisymmetric) or the weak-vertex trace W(q), which no scored
  row reads. Zero ACCURACY rows read T(3,5) as a weak quantity.
- W4. The corpus labels T(3,5) both "weak" (force-knot table blocks) and "EM/strong sector" (electroweak
  triplet block). I expect at least one block of each.
- Expected status: the weak reading reduces to one named premise, a role label on T(3,5) with no
  weak-sector consumer; W = T(2,4) is the boson. Not Derived.
