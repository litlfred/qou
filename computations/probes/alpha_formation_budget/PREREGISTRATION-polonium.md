# Preregistration: normalised formation probability of ²¹⁰Po, ²¹²Po and ²¹⁴Po in the equal-level limit

Bean `qou-o6v0`. Committed before the code. **Not blind:** the needed values (0.0091, 0.118, 0.172, flat
interior, nuclear Q) were known, and so was 0.0586 for ²¹²Po from the first budget probe.

## Rule (no free parameter)

`S = share · D_p · D_n · W_n`, with the normalised amplitude (norm operator divided out).

* `share = (2n+1)/((2i+1)(2j+1))` for pair centres with `2i` and `2j` quanta (Lean: `radial_pairs_share`).
* `D` for a species: the pair spread over the open orbits of its oscillator shell with weights
  `(2j+1)/Σ(2j+1)` and coherent signs, squared, divided by `P`, the sum over the full shell.
* Protons: shell 5 without h11/2. Neutrons in ²¹²Po and ²¹⁴Po: shell 6 without i13/2. Neutrons in
  ²¹⁰Po: shell 5 without h11/2, with the pair taken from the full shell (quasi-spin strength 1).
* `W_n = N(Ω − N + 1)/Ω` for `N` neutron pairs: 1 for ²¹²Po, `2(Ω−1)/Ω` for ²¹⁴Po, `Ω` the number of
  pair places in the open orbits.
* The tail is left out: the flat-well half-life already carries the interior wave.

## Predictions

* D1: ²¹²Po and ²¹⁴Po come out within 0.5 dex of the needed value.
* D2: ²¹⁰Po comes out too large by more than 0.5 dex. Expected failure: with equal level energies the
  closed shell at N = 126 does not reduce the pairing.

Other emitters are left out. They hold several α-like groups, and the ceiling of a single α does not
apply to them.
