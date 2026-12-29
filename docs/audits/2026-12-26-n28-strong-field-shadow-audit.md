# Strong-field black-hole shadow, ringdown and echo module

Lean: `QOU/StandardModel/N28StrongFieldShadowQnmAndEchoBridge.lean`. Probe:
`computations/standard_model/n28_strong_field_shadow_qnm_and_echo_probe.py`.

## What is proved
1. Schwarzschild: `r = 3M` is critical for the photon potential, the shadow satisfies `d² = 108 M²`, and the
   `l = 2, n = 0` eikonal damping time equals `d`.
2. Kerr: the equatorial photon-sphere cubic, the ordering of its roots with the horizon, and shadow `9M` at extremal spin.
3. For every `q > 1` the unaveraged `K_V` shadow is strictly oblate. The A4* shift of the photon sphere is
   positive and bounded by exact multiples of `(a/r_s)²`.
4. A horizon echo delay `4 L M` exceeds `N` eikonal damping times exactly when `27 N² < 4 L²`.

## What is not proved
- That averaging the frame removes the oblateness.
- That a discrete horizon reflects. The echo criterion takes the delay formula as a hypothesis.
- The input formulas for the critical impact parameter and the eikonal frequencies, which are hypotheses.

## Overlap
`BlackHoleThermoQNMAndN28RingdownBridge.lean` already has the Schwarzschild shadow and the eikonal quality
factor over a commutative ring. Item 1 adds the critical-point equation and the damping-time identity. Items 2 to 4 are new.

## Evaluation (no Lean)
At the input `q₀` the oblateness is 1.087% (double-pivotal). The exact Leaver frequency differs from the
eikonal one by 22.33% (real part). For 30 solar masses the echo delay is 16.5 damping times at the nuclear spacing
and 32.6 at the Planck length. Black-hole masses, the pion mass and the Planck length are external inputs.
None of these numbers gates the probe, and nothing is fitted.

## Literature
- J. M. Bardeen, *Timelike and null geodesics in the Kerr metric*, Les Houches 1972 (1973): Kerr photon orbits.
- E. W. Leaver, Proc. R. Soc. Lond. A 402 (1985) 285: continued fraction for quasinormal modes.
- V. Cardoso, A. S. Miranda, E. Berti, H. Witek, V. T. Zanchin, Phys. Rev. D 79 (2009) 064016, arXiv:0812.1806:
  eikonal modes from the photon orbit.
- V. Cardoso, E. Franzin, P. Pani, Phys. Rev. Lett. 116 (2016) 171101, arXiv:1602.07309: echoes from near-horizon structure.
