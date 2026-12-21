# Preregistration: sign of the spin-orbit constant from the radial Dirac pair (bean qou-zf2b)

Written before the script exists. Follow-on to `computations/probes/hund2_zeta_sign/`
(Q2 narrowed H-zeta to "the one-electron spin-orbit term is the Pauli term"). Coordinated
with the Dirac level-reduction thread (PR 15896, bean qou-zf1b), which provides the radial
pair as a Conditional input. This probe does not touch its ladder.

## Literature first
- Dirac (1928) and Darwin (1928) give the radial pair with κ = ±(j + ½).
- Bethe and Salpeter (1957), §§12–14, and Foldy and Wouthuysen (1950) give the Pauli limit.
  Eliminating the small component yields the spin-orbit term (1/(2m²c²))(1/r)(dV/dr) L·S,
  with L·S = −(κ+1)/2.
- The Sommerfeld–Dirac level formula orders j = l+½ above j = l−½ in hydrogen.
- These are textbook results. This probe asks whether they follow exactly from the radial pair
  that PR 15896 supplies (input H1': `d y = (tN + C) y`, κ from the vacuum pair), with no
  separate Pauli input.

## Questions and pass tests (exact sympy, symbolic V(r); no measured value)
- **Z1 (elimination).** The radial pair, with an arbitrary potential V(r), is:
  - G' = −(κ/r)G + (2c²B/c)F
  - F' = (κ/r)F − ((ε−V)/c)G
  - B = 1 + (ε−V)/(2c²)

  Eliminating F gives the identity
  G'' − κ(κ+1)G/r² + (V'/(2c²B))(G' + κG/r) + 2B(ε−V)G = 0.

  Write G = r g. The term linear in κ that is not absorbed by l(l+1) = κ(κ+1) is
  (V'/(2c²B))(κ+1)G/r.

  Pass: the identity is symbolically 0.
- **Z2 (L·S).** j(j+1) − l(l+1) − 3/4 = −(κ+1) for both signs, κ = −(l+1) (j = l+½) and
  κ = l (j = l−½). Pass: identically 0 in l.
- **Z3 (sign).** At leading order in 1/c², the κ-dependent effective potential is
  V_so = (1/(2c²))(1/r)V' · L·S. So ζ_nl = (1/(2c²))⟨V'/r⟩, which is > 0 whenever V' > 0.
  Gauss's law (hund2_zeta_sign Q2) gives V' > 0.
  Pass: the coefficient of L·S is +V'/(2c²r) exactly at order c⁻².
- **Z4 (hydrogenic cross-check, no expansion).** Use N = n_r + ν and ν² = κ² − α²
  (PR 15896 inputs). Then N(j = l+½) > N(j = l−½) at fixed n and l, which reduces to ν(l) < l.
  Also, E² = N²/(N² + α²) is increasing in N. So j = l+½ lies higher.
  Pass: the reduction is exact, and it is checked at sample rationals.

## Outcomes
- (a) Z1–Z4 pass. H-zeta narrows from "the Pauli term" to "the radial Dirac pair (H1')", the
  same input PR 15896 carries. The sign of ζ is then Conditional on H1' and is no longer a
  separate input.
- (b) Some step fails. Report which step, and leave H-zeta as it stands.

Either way the zf2b scored counts are unchanged, since the predictions were already
made with ζ > 0. Nothing is promoted to the paper without an owner card.
