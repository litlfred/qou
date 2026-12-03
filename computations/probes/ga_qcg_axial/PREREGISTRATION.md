# Pre-registration: q-Clebsch–Gordan proton state for g_A (bean qou-jbnv)

Written 2026-12-03, before any number below was computed.

## Fact checked first (not a candidate)
The depletion weight [2]_q^{-2} in g_A^(0) = (5/3)(1 - [2]_q^{-2}) is the normalised
convention-D (Temperley–Lieb / Jones) Markov trace of a minimal idempotent of the (2,1)
block of H_3(q): tr(p_k) = [k+1]_q/[2]_q^n with k = 1 through-line, n = 3, giving
[2]_q/[2]_q^3. Check: [4]_q + 2[2]_q = [2]_q^3. So the depletion is already canonical and
offers no freedom. The only remaining classical input is the 5/3.

## The one candidate
Replace the classical spin–flavour proton state by its U_q(su(2)) x U_q(su(2)) analogue:
- three spin-1/2 quarks coupled with the symmetric coproduct
  Delta(E) = E (x) K^{1/2} + K^{-1/2} (x) E, Delta(F) likewise, Delta(K) = K (x) K;
- the mixed-symmetric (MS) / mixed-antisymmetric (MA) states are the spin-1/2
  highest-weight vectors whose quarks 1,2 are first coupled to q-spin 1 / q-spin 0;
- isospin built the same way;
- proton = (chi_MS phi_MS + chi_MA phi_MA)/sqrt(2), the classical weights unchanged;
- G(q) = <p| sum_i sigma_z^(i) tau_3^(i) |p> / <p|p>, sigma_z and tau_3 undeformed.
Candidate: g_A(q) = G(q) (1 - [2]_q^{-2}), evaluated at the proton q0.

## Rules
- G(1) must equal 5/3; otherwise the construction is wrong and no comparison is made.
- The result is recorded whichever way it goes. No second candidate is tried in this file.
- PDG g_A = 1.2754(13) enters only as the comparison at the end, never inside the definition.
