# Pre-registration: the pion-cloud part of the photon correction to the axial coupling

Date 2026-12-24. Topic: the inputs of the free-neutron lifetime that are not derived.
Nothing here is scored, and no scored value may change from this probe.

## Disclosure (read first)

Before this file was written, a hand estimate with rounded inputs gave about 0.9 % for the
next-to-leading term with the measured pion splitting. The typed-crossing pion splitting
(16.5 % of the measured one) was also known, from
`docs/audits/2026-12-01-pion-splitting-typed-crossing.md`. This is a partially blind test.

## Question

`conj:inner-gamma-w-radiative-box-beta-shift` keeps only the elastic part of the photon correction to
g_A. The published calculation (Cirigliano et al., PRL 129 (2022) 121801, equations 7, 8, 13 and 27)
finds that pion loops, through the mass difference of the charged and neutral pion, dominate.
Which quantities of that term does the model already have, and which one is missing?

## Rules (fixed)

- R1. Take equation 8 as published, with Z_pi from equation 27.
- R2. c3 and c4 from the Delta resonance alone, with the SU(4) coupling h_A = 3 g_A/(2 sqrt 2):
  c3 = -g_A^2/(2D), c4 = g_A^2/(4D), D = m_Delta - m_p. This is a cited approximation, not a model result.
- R3. Pion decay constant from the corpus relation 4 pi F = m_p g_A.
- R4. m_Delta from the decuplet row of the scorecard; both model values of g_A are shown, none selected.
- R5. The logarithm of equation 7 is evaluated only for mu = 0.5 and 1 GeV, as published, with the unknown
  counterterm set to zero. It is a range and is never added to a central value.

## Gates

- G1. With the published inputs (Z_pi = 0.81, F = 92.4 MeV, g_A = 1.27, m_N = 938.9 MeV) the code reproduces the
  published range 2.4 to 5.7 of equation 7 to rounding. If not, stop.
- G2. The fine-structure constant cancels from the next-to-leading term once R1 and equation 27 are combined.

## What will be reported, whatever the values

The next-to-leading term with (a) the measured splitting, for comparison only, and (b) the typed-crossing splitting;
the lifetime ratio it implies; and the list of inputs that stay underived.
