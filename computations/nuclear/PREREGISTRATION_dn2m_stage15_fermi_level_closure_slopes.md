# Preregistration: dn2m stage 15, exact closure slopes from the smooth Fermi level λ̃ (`qou-dn2m`)

- **Date (UTC):** 2026-12-18 ~20:45Z, committed before any run.
- **Requested by:** Carl's own tap "Yes: exact slopes from λ̃" (card cmsg_01CLiYvjTLE97k3bqmy2GDQMVKNMBRepnFHqAvZQ48QPe2, 20:37:55Z) and Carl's follow-up "Compute λ̃(m_c) from the smoothed spherical density --> q-spherical?" (msg cmsg_01CLiYvjTLE97k3bqmy2GDQM9S8nRAmKWmtHY2Zba24den, 20:38:30Z).
- **Production is not changed.** The run uses the stage-11 probe copy of main's producer with two new modes.

## The exact problem

Shell binding S(M) = −[Σ_{i≤M} e_i − Ẽ(M)], so dS/dM = −(e_M − λ̃(M)), with λ̃(M) = dẼ/dM fixed by Ñ(λ̃) = M. At a closure m_c the one-sided slopes are

- S′(m_c⁺) = −(e_{m_c+1} − λ̃(m_c)) · ħω(A),
- S′(m_c⁻) = +(λ̃(m_c) − e_{m_c}) · ħω(A),

with e_{m_c} the highest centroid below the gap and e_{m_c+1} the lowest above it. Stage 14 set λ̃ at mid-gap (both slopes ½Δ). Stage 15 computes λ̃.

## Smoothing (fixed, as in stages 1′–3′)

Strutinsky smoothed occupation with Gaussian width γ = 1.2 ħω and curvature order 6 (Hermite corrections m = 1, 2, 3, coefficients (−1)^m/(4^m m!)), over all spherical subshells N = 0..16 (each subshell of degeneracy 2j+1 enters as its own level). Ñ(λ̃) = m_c is solved by bisection then Newton, in mpmath at the producer's working precision. No float64.

## Two spectra (both reported, neither selected by its miss)

- **Arm lamA (first order, the tapped option):** centroids e = N − C_K·(2 l·s) − D_Thomas·(l(l+1) − N(N+3)/2), the production formula `twice_nilsson_centroid(1, C_K, D_Thomas)/2`.
- **Arm lamQ (q-spherical):** the same with l(l+1) replaced by the so_q(3) Casimir [l]_q[l+1]_q at real q = q₀ (hyperbolic branch, [x]_q = (q^x − q^{−x})/(q − q^{−1})), and N(N+3)/2 replaced by the (2l+1)-weighted mean of [l]_q[l+1]_q over the l in shell N, so each N shell stays trace-free in the orbit-orbit term (classically this mean is N(N+3)/2). This is the u_q(3) ⊃ so_q(3) oscillator (Raychev et al.) whose first order is arm lamA; D_Thomas multiplies the Casimir unchanged. Gaps and e_{m_c}, e_{m_c+1} come from this spectrum. **Chamber check first:** the q-ordered spectrum must close at 28, 50, 82, 126 (positive gap there); a closure that fails is reported and that end keeps the uHO slope.

In both arms only the shell table's closure slopes change (profile P = uHO from stage 12, cusp form a·g₀ + b·g₁ from stage 14). Pairing, Pauli, deformation and the 30-subshell production centroids used elsewhere in arm_4 are unchanged.

## Reported

The stage-11 table (binding 2548, Q_α 1051, A≥150, 150–209, Q_β 1013, WKB 6, ²¹⁰Po); per closure and arm: e_{m_c}, e_{m_c+1}, λ̃(m_c), the two slopes in ħω, and the position (λ̃ − e_{m_c})/Δ (0.5 = stage 14).

## Readings stated before the run

- **(a)** Q_α ≤ 1.25 × 17.93 % and WKB ≤ 2 × 1.35 dex, binding on scale: the λ̃ slopes supply what k = 4 carries.
- **(b)** Otherwise record what each arm supplies. k_skew = 4 stays selected; nothing is wired.
