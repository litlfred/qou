# Preregistration: isogeny-degree set for the B2 tau-scale (bean qou-m117)

Registered 2026-12-13, before the probe was run. Scope-(a), Conditional; nothing wired.

**Literature first.** In-repo: `docs/audits/2026-07-25-alpha-em-b2-cm-weierstrass-scale.md` (sections 4 and 5) and `computations/alpha-em-b2-invariant-c.witness.json`. Standard fact used: an isogeny pullback scales a Neron-normalised invariant form by its degree. External literature (Braden and Disney-Hogg on the Bring curve) not re-ingested this session; arxiv.org is blocked.

**Question.** The open item says the remaining tau-scale freedom is a discrete set of isogeny degrees, support powers of 5, and that the route-C ratio 24.9997244717 is within 1.1e-5 of 25. Is that near-match specific to the entry-[0,0]=1 normalisation, or does the discrete set explain the ratio under other natural normalisations?

**Test.** Take the four generalized eigenvalues r_i = m_i/w_i from route C (rank-4 contravariant diagonals at the proton q0, 70 dps). The geometric-mean representative under the normalisation "entry [j,j]=1" is c_j = gm / r_j (route C used j = 0, where r_0 = 1). Report c_j/(1/(8 pi)) for j = 0..3, its nearest power of 5 (5^m, m = -3..3), and the relative distance.

**Pre-stated readings.**
1. If only j = 0 lands within 1e-4 of a power of 5 and j = 1..3 do not, the near-match is a property of the chosen normalisation, with a look-elsewhere factor of 4 (plus the 7-point support). It is not evidence for a degree-25 pullback.
2. If several j land near powers of 5, the discrete-set reading gains weight, but the residual (nonzero at 70 dps) still blocks an identification.
3. A residual of ~1e-5 against a 70-dps quantity means exact equality is false in this convention either way.
Null probability for one value to land within 1.1e-5 of any of 7 powers of 5, if log-uniform over [1/125, 125]: 7 * 2.2e-5 / ln(15625) ~ 1.6e-5 per draw; 4 draws ~ 6e-5. Reported as arithmetic, not as a significance claim, because the normalisation choice is not a random draw.

## Result (run 2026-12-13, `computations/alpha_em_b2_isogeny_degree_set_probe.py`, proton q0, 70 dps)

r_i = 1, 0.996501266136, 0.992962240045, 0.989397620815.

| normalisation j | c_j/(1/(8 pi)) | nearest 5^m | relative distance |
|---|---|---|---|
| 0 (route C) | 24.9997244717 | 25 | 1.1e-5 |
| 1 | 25.0874989539 | 25 | 3.5e-3 |
| 2 | 25.1769135457 | 25 | 7.1e-3 |
| 3 | 25.2676213746 | 25 | 1.07e-2 |

Reading 1 applies: only the route-C normalisation lands within 1e-4 of 25. Why all four sit near 25 at all: the r_i spread is about 1 percent, so every c_j is close to 1, and c/(1/(8 pi)) is then close to 8 pi = 25.13, which is 0.5 percent from 25. The 1.1e-5 agreement in the j = 0 row is that 0.5 percent offset being matched by the geometric-mean shift, with a look-elsewhere factor of 4 normalisations. The discrete-set reading is not supported over the null; it is not refuted either, because a true Neron normalisation is not any of these four. Nothing wired, no identification. The isogeny-degree set stays {5^m} as support only.
