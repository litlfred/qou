# Preregistration: Neron-normalised periods of the two 50a factors (bean qou-m117)

Registered 2026-12-13 before the covolume ratio was computed. The two minimal models (50a, isogeny degrees 1, 3, 5, 15; curves with j = -25/2 and j = -121945/32 linked by a 5-isogeny) were located first, via PARI `ellisomat`, without printing periods.

**Literature first.** Cremona's tables and LMFDB label this class 50a (conductor 50); PARI's elldata is not available offline here, so the class is rebuilt from `ellfromj`, quadratic twists, `ellglobalred` and `ellisomat`. For optimal curves the Manin constant is 1 (checked in this class by the covolume ratio below, not assumed). Hodge norm of the Neron differential: ||omega||^2 proportional to the period-lattice covolume. Braden and Disney-Hogg not re-ingested (arxiv.org blocked).

**Test.** Compute the lattice covolumes V_0 (j = -25/2, curve 50a1 model [1,0,1,-1,-2]) and V_2 (j = -121945/32, the 5-isogenous minimal model) at 60 digits, and identify V_2/V_0.

**Predictions.**
1. V_2/V_0 = 5 or 1/5 to 1e-50 (degree-5 isogeny, Manin constant 1).
2. Therefore the Neron Hodge Gram for E_{5tau0}^3 x E_{tau0} has diagonal (V_0, V_0, V_0, V_2) up to the isogeny pullback, ratio exactly 5 or 1/5, so the "unknown pullback degree" freedom is a single factor from {1, 5, 25}, not a continuum.
3. This does not fix the route-C scale c, which still depends on the Gram normalisation of the Bring side; no identification of 1/(8 pi).

Scope-(a), Conditional; nothing wired.

## Result (run 2026-12-13, `computations/alpha_em_b2_neron_period_probe.py`, 100 digits in PARI)

- Minimal models of conductor 50: E0 = [1,0,1,-1,-2] (j = -25/2), E2 = [1,0,1,-76,298] (j = -121945/32), 5-isogenous by `ellisomat`.
- Covolumes: V0 = 4.27250024045696542636433269359448..., V2 = 0.854500048091393085272866538718896...
- **V2/V0 = 1/5 to 2.8e-136.** Prediction 1 holds: Manin constant 1 in this class, pullback of the Neron differentials differs by exactly 5.
- Consequence for prediction 2: the Neron Hodge Gram on E_{5tau0}^3 x E_{tau0} has diagonal ratio exactly 5 between the two factor types (the (1,5,5,5) gate), a single degree-5 factor, not 25. The 5^2 in the route-C near-match does not arise as a Neron ratio. It would need the square, i.e. a norm of a norm, which is a different object.
- Not settled: route C's c depends on the Bring-side Gram normalisation, so c/(1/(8 pi)) = 24.9997 is untouched. This closes the Neron leg of the open item: the discrete freedom is one factor of 5, and the 25 reading is not Neron-natural.
- Caveat: tau of the two minimal models (printed in the first run) differ from the corpus tau0 by an SL2(Z) action; covolumes are SL2(Z)-invariant, so the ratio is unaffected.
- Plain-wrapper trap: calling `ellperiods` through the cypari Python wrapper returns only about 21 correct digits here (ratio 0.2 + 2.7e-21); GP-side arithmetic gives 1e-136. Use the GP strings.
