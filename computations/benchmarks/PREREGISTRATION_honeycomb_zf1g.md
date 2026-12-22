# Preregistration: carbon colour from the honeycomb spectrum (bean qou-zf1g)

Committed 2026-12-19 before any comparison value was read into a script. Milestone qou-zfm0.

## Routes

- G1 (Proved, graph only): the honeycomb adjacency (tight-binding) spectrum is +-|1 + e^{i k1} + e^{i k2}|; it vanishes
  at k = (2pi/3, -2pi/3) because 1 + w + w^2 = 0 for w = e^{2 pi i/3}. So the band has no gap and absorbs at every photon
  energy down to zero: graphite is black. Checked here by exact arithmetic in Q(sqrt(-3)).
- G2 (Conditional): single-layer absorbance A = pi alpha with alpha from Form C (production witness,
  `observables/alpha_em_inv_form_c_bloch_b3`; Conditional on conj:alpha-em-two-loop-bloch-schwinger). **The Kubo step from
  the Dirac-cone spectrum to A = pi alpha is not in the corpus**; it is taken from the literature (Nair et al. 2008) and
  named as the missing derivation. So G2 tests the alpha value, not a QOU optical response.

## Observables

- O1 (G1): gap = 0 (exact).
- O2 (G2): A_pred = pi alpha_FormC vs A_obs.

## Comparison target

O2: Nair et al., Science 320, 1308 (2008), white-light absorbance of suspended single-layer graphene, 2.3 +- 0.1 %.
Comparison only.

## Pass tests (fixed now)

- O1: exact zero at the K point.
- O2: |A_pred - A_obs| <= the quoted experimental uncertainty 0.1 percentage point.

## What a pass does not show

O2 passes for any alpha near 1/137; it does not test a QOU derivation of the optical response, which remains open.
Diamond's gap (ratio to E_h about 0.20) is out of scope.
