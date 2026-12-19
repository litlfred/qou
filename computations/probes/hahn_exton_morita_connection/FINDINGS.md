# Findings: Hahn-Exton / Morita connection formula (scope (a), 2026-12-12)

Command: `python3 -I computations/probes/hahn_exton_morita_connection/probe.py` (mpmath, 60 dps; output probe.out.txt).
Measured this session. Preregistration: PREREGISTRATION.md (written before the first run; its Q2 prediction used the
theta_p exponents as Morita states them, p^{2nu+2} = b^{mu+2}; the first probe draft mistyped that exponent as mu+1 and
was corrected before any result was recorded as a pass).

- Q1 PASS. Gauge-fixed solutions v1 = x^{mu/2} u1, v2 = x^{-mu/2} u2 satisfy
  U(x) - (b^{mu/2} + b^{-mu/2} - x b^{-mu/2}) U(bx) + U(b^2 x) = 0 (residual <= 1e-53; the equation is derived from the
  c_k recursion by hand, not taken from the paper). The coefficients A x^{-mu/2}, B x^{mu/2} of Thm 1 (theta quotients, Morita's theta_p = sum b^{n(n-1)/2} z^n = (b,-z,-b/z;b)_inf)
  are exactly b-periodic (defect <= 1e-60) at three (b, mu, x) triples, one with b = 1/q0 (q0 = 1.10997858275138, proton pin).
  So the transcription of Thm 1 in mass-theory/hahn-exton-connection-prior-art.md is structurally consistent.
- Q1c PASS (added after correcting the theta convention; the first draft used (z,b/z;b), which differs by z -> -z and a (b;b) factor,
  and Q2 was re-run with Morita's theta). The p-Laplace integral (1/2 pi i) oint g(tau) theta(t/tau) dtau/tau, g = 1/((-b^{mu+2}tau;b)(-b^2 tau;b)),
  computed by direct contour sum, equals the two-term theta-weighted 1phi1 sum of Morita Sec 2.3 to 1e-61 (two parameter points).
  Not tested: the normalising factor E(t) = 1/theta(-b^{nu+2} t) that turns this into z(1/x) as printed; Thm 1 is not re-proved.
- Q2 PASS. At the single-heat-mode point b^mu = -1 (PR 11065, a = -q) the prefactors (b^{+-mu}, b; b)_inf coincide, so
  A/B = theta_b(b^2/x)/theta_b(-b^2/x), independent of nu (two bases b = 0.9, 0.8; real and complex x; agreement 1e-68..1e-80).
  Consequence: at that point the connection data carry no nu information beyond b^mu = -1.
- Q3 (no length): the singular set is the b-spiral {b^{nu+2+k}} in the dimensionless x; connection data depend on (b, b^nu, x)
  only. Reading of Q3 is by inspection of the formula, not a numerical test. No dimensionful datum enters; a length still needs the
  (m, eps) datum of PR 13879. Same verdict as PR 13887 for the zeros.
- Q4. For base q > 1 the 1phi1 series is entire (terms ~ q^{-k^2/2}), so the corpus's c_k generating function exists without
  the Morita regime; Thm 1 is proved only for 0<|p|<1, and the c_2 coefficients at base 1/q and q differ (1783.8 vs 1103.8 at mu = 0.3),
  so q -> 1/q is not a relabelling of the same function. No q > 1 connection formula is established here.

Answer to the lead: the connection formula adds the theta-quotient (elliptic, modulus b) quasi-constants as the only extra structure;
they are dimensionless and reduce to a nu-free function at the single-mode point. No new ratio, no length, no observable. Conditional record only.
Backup status: the Hahn-Exton/Morita route is now TESTED (scope (a)), not untested.


Lean: the state-only statement (QOU/Transcendental/MassTheory/MoritaConnection.lean, one sorry) was retired to the fsh-guts Recycle Bin on the owner's tap 2026-12-19, because it added 2 new coev-routing crossings (theta, phi11 via tprod) and has no downstream use. Bean qou-dhdn stays open with no Lean statement.
Checked with lean-direct (exit 0, only the expected sorry warning) against four narrow Mathlib imports; the full `import Mathlib` was not usable in the restored cache.
