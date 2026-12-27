# Graphene absorbance: route and target form for the Kubo step (bean qou-zf1g, G2)

Written 2026-12-25, before any new comparison. The coordinator picked this item (not a Carl tap). Branch only.
The G2 comparison of pi*alpha against Nair et al. (2008) already ran on 2026-12-19
(`computations/benchmarks/RESULT_honeycomb_zf1g.md`). This note is therefore **not blind**. Its target is the route,
not a number: it replaces "taken from the literature" with a derivation whose every step is either exact or named.

## Literature (first)

- T. Ando, Y. Zheng, H. Suzuki, J. Phys. Soc. Jpn. 71, 1318 (2002): the universal dynamical conductivity
  sigma_0 = e^2/(4 hbar) of the 2D massless Dirac gas.
- V. P. Gusynin, S. G. Sharapov, J. P. Carbotte, PRL 96, 256802 (2006): the same result, with the Drude and interband parts
  separated.
- R. R. Nair et al., Science 320, 1308 (2008): the opacity 1 - T = pi*alpha, from sigma_0 and the thin-film transmission.
- A. B. Kuzmenko et al., PRL 100, 117401 (2008): the universal value in graphite.
- In the corpus: `QOU/Core/HoneycombGaplessAlgebra.lean` (the K and K' points, main 5627a58014). No Kubo or optical-response
  block exists (grep of folio for "Kubo" and "optical conductivity" finds only unrelated hadron text).

## Route (fixed now)

Interband absorption by the Fermi golden rule for light polarised along x at normal incidence, on each Dirac cone.

1. **Dirac point, exact.** With z1 = w u1 and z2 = w^2 u2, where 1 + w + w^2 = 0, the Bloch entry is
   1 + z1 + z2 = w (u1 - 1) + w^2 (u2 - 1) **exactly** (ring identity). The only approximation is u = e^{i delta} -> 1 + i delta:
   the cone is the first jet of the band. This is the first archimedean step, named.
2. **Interband matrix element, exact.** For H = a sigma_x + b sigma_y with r^2 = a^2 + b^2, the squared current matrix element
   between the two bands is b^2/r^2 = sin^2(theta). Cleared form: r^2 - (a^2 - b^2) = 2 b^2.
3. **Angular average = 1/2, exact.** The average of sin^2 over the N-th roots of unity is exactly 1/2 for every N >= 3:
   sum_{j<N} (2 - z^{2j} - z^{-2j}) = 2N when z is a primitive N-th root of unity (N >= 3). So the continuum angular
   average needs no limit: a discrete rule is already exact for this degree-2 trigonometric polynomial.
4. **The rate, with v_F and omega cancelling.** The golden rule gives
   Gamma = (2 pi/hbar) (e v E0/(2 omega))^2 (1/(2 pi)^2) * pi * omega/(4 hbar v^2) = e^2 E0^2/(32 hbar^2 omega).
   The pi of the angular integral cancels against 2 pi/(2 pi)^2; the Fermi velocity v cancels; omega cancels in sigma.
   The second archimedean step, named: the continuum k-integral on the cone (the delta function's Jacobian k/(2 hbar v)).
5. **Per-cone conductance, rational.** sigma_1 = 2 hbar omega Gamma / E0^2 = e^2/(16 hbar). Four cones (2 spins times the
   valleys K, K') give sigma = e^2/(4 hbar). No pi, no v_F, no frequency.
6. **Absorbance.** For a sheet in vacuum, T = (1 + sigma/(2 eps0 c))^{-2}, and sigma/(eps0 c) = e^2/(4 hbar eps0 c) = pi*alpha,
   where the pi enters **only** through alpha = e^2/(4 pi eps0 hbar c). So 1 - T = pi*alpha + O(alpha^2).

## Target form (fixed now)

- Primary: sigma/(e^2/hbar) = 1/4 exactly (per cone 1/16). This is a pure number with no input.
- Absorbance at leading order in alpha: A = pi*alpha. Secondary, exact thin film: 1 - T = 1 - (1 + pi*alpha/2)^{-2}.
- alpha is the Form C value (Conditional, conj:alpha-em-two-loop-bloch-schwinger). No measured value enters the derivation.

## What goes into Lean (ring level, no Matrix, no Real, no division)

Steps 1, 2, 3 and the algebra of 4 and 5 (the cleared identity 32 hbar^2 omega Gamma = e^2 E0^2, and 16 hbar sigma_1 = e^2),
with the two archimedean steps stated as named hypotheses: the cone as first jet, and the cone integral's value.

## Inputs (taken, not derived)

"Derived" in this note covers only the algebra above. These physics inputs are taken as given:
- the Fermi golden rule / Kubo linear-response formula for the absorption rate, and the minimal coupling e v sigma_x A_x;
- the flavour count 4 = 2 spins x 2 valleys (K, K'); the valleys are the two zeros on main, but spin is an input;
- the thin-film transmission T = (1 + sigma/(2 eps0 c))^{-2} and the SI definition of alpha.

## Corpus correction (found after the route was fixed)

The Lean grep in the literature section was too narrow. Main already has, since 2026-12-21:
`MathlibExt/Electrical/DiracConeGoldenRule.lean` (`per_cone`: the golden-rule algebra to 16 hbar sigma_1 = e^2, premises
explicit), `DiracConeCount.four_cones`, `DiracConeAbsorbance` (class `DiracConeKubo`, `absorbance_eq_pi_alpha`) and
`QOU/Transcendental/Electrical/DiracConeKuboIntegral.lean` (the angular integral). Steps 4-6 of this route are therefore
already on main. The new Lean on this branch keeps only what is not: the exact Dirac-point linearity (step 1), the cleared
matrix element (step 2), and the exact N-point angle average 1/2 (step 3), which is algebraic, not archimedean.
