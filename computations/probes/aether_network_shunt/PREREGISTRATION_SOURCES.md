# Preregistration: particle sources on the aether network (2026-12-07)

Committed before the probe first runs.

**Claim under test (exact, no measured value).** On the sl₂ half-line with shunt m² = [2]_q − 2, let J be any finitely supported source, supported in colours ≤ N, and P = GJ the decaying field-sum pressure, so P_n = C q^{−n} for n ≥ N. Then
  Σ_n [n+1]_q J_n = q·C − P_0.
For J = the TL character content χ_j(x) of x ∈ TL_M, the left side is [2]_q^M · tr_M(x).

**Method.** Exact rational arithmetic (`fractions.Fraction`) at q = 2, 3, 5/2, and symbolic q (sympy). Random integer sources with support up to N = 8. Compute P by the half-line Green function G(m,n) = (q^{−|m−n|} + q^{−(m+n+1)})/(q − q⁻¹), read off C, and compare the two sides exactly. Then check TL_M for M ≤ 6 with x = 1 (χ_j(1) = number of paths, the ballot numbers) against [2]^M = Σ_j [j+1] χ_j(1).

**Pass:** equality holds exactly in every case. **Fail:** any nonzero difference. No tolerance.
