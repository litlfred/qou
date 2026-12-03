# Pre-registration: can the q-CG proton state (ProtonQCGSpinFlavourState) be derived?

Written 2026-12-03 before any code in this directory was run. Companion to PR #10904
(bean qou-jbnv), which scores g_A = (3[3]_q - 4)/[2]_q^2 = 1.26891 (-0.51 %) on the
conjecture. This file does not change that row; it tests the conjecture's two halves.

Setup (same as #10904): U_q(su2) spin-1/2 with symmetric coproduct, K = diag(q, 1/q),
q real > 0, Euclidean inner product (the *-structure E* = F, K* = K). R-check
Ř = P·R on C^2 (x) C^2 normalised to eigenvalues q (symmetric) and -1/q (antisymmetric).
Ř_i acts on spin^3 at sites (i, i+1) and generates H_3(q) (Jimbo duality).
Isospin is a second copy. The space is (spin^3) (x) (iso^3), dimension 64.

## Test 1. Is the state forced by H_3(q)? (structural, no numbers compared to data)
Classically the spin-flavour proton is the S_3-invariant of P_i (x) P_i. At q != 1 that
condition has two inequivalent lifts:
- same chirality: T'_i = Ř_i^spin (x) Ř_i^iso,
- mirror:         T_i  = Ř_i^spin (x) (Ř_i^iso)^{-1}.
Predictions (from Schur's lemma on the Jimbo decomposition V^3 = V_{3/2}(x)S^(3) + V_{1/2}(x)S^(2,1)):
- 1a. The joint fixed space of T_1, T_2 has dimension 20 (= dim Sym^3 C^4: 16 Δ-like
  states (3/2, 3/2) plus 4 nucleon states (1/2, 1/2)) for every q > 0.
- 1b. The joint fixed space of T'_1, T'_2 has dimension 20 at q = 1 and 0 for q != 1.
- 1c. The #10904 proton vector lies in the mirror fixed space (it is the canonical
  element of Hom_{H_3}(S^(2,1)_iso, S^(2,1)_spin)), and is the unique such vector of
  weight (1/2, 1/2) up to scale.
If 1a-1c hold, the state is derived from one structural postulate (spin-flavour
statistics = invariance under the mirror diagonal braid action), not chosen.

## Test 2. Is the undeformed axial operator consistent with the deformation?
O = sum_i sigma_z^(i) tau_3^(i).
- 2a. q-adjoint test in spin: ad(E)X = E X K^{-1/2} - K^{-1/2} X K^{1/2} E K^{-1/2}
  (from S(E) = -K^{1/2} E K^{-1/2}), with E, K the 3-site coproducts. A rank-1 component
  satisfies ad(E)^2 T_0 = 0. Prediction: ad(E)^2 O != 0 for q != 1 (O is not a pure
  rank-1 q-tensor operator in spin; it is at q = 1).
- 2b. Per-site expectations <p|sigma_z^(i) tau_3^(i)|p> for i = 1, 2, 3. Prediction:
  they are unequal at q != 1, so "one-body" is ambiguous: transporting a single-site
  operator by the mirror braid T (under which p is invariant) gives 3<X_i> for anchor
  site i, and the anchors disagree. Recorded, not selected.
- 2c. Spin/isospin flip: |G| is the same for (m_s, m_t) = (+,+), (-,+), (+,-), (-,-)
  (flip + reversal of quark order maps the symmetric coproduct to its opposite).

## Test 3. No-fit consistency check: magnetic moment ratio
The corpus has no magnetic-moment prediction (grep of folio/ and docs/audits/ for
"magnetic moment": one hit, the muon g-2 experiment). Under the same conjecture, with
quark charges 2/3, -1/3 (classical input), equal quark moments per unit charge, and
sum_i sigma_z^(i) = Delta(H) (undeformed, exactly covariant), the ratio is
  mu_p / mu_n = (1 + 3G) / (1 - 3G),   G = 3 - 4/[3]_q.
Classical G = 5/3 gives -3/2. Prediction written now, at the proton q0:
G(q0) = 1.6858127 (from #10904), so mu_p/mu_n = -1.49293. This number is determined by G
as soon as the formula is written; it is a consistency check of the same conjecture, not
an independent test. Comparison value (CODATA): mu_p = 2.79284734, mu_n = -1.91304276
(in nuclear magnetons), ratio -1.45990. Measured values enter only at that comparison.

## Test 4. What the remaining g_A gap needs
Report G_required = 1.2754 / (1 - [2]_q0^{-2}) and the fraction of (G_required - 5/3)
that G(q0) supplies. No candidate is fitted to it.

## Rules
- Exact sympy for the structural tests; mpmath at the proton q0 = 1.1099785827513808 only
  for the comparisons.
- Every result is recorded whichever way it goes. No second operator or state is tried.
