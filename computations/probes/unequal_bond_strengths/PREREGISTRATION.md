# Preregistration: unequal pp, nn and pn bond strengths (bean qou-6ldx)

Written and committed before `probe.py` exists.

## Question
PR 20743 showed that with equal bond strengths, every lowest-energy bond placement on
production's FCC cluster gives each nucleon exactly three bonds (all six ports
filled). Does that survive when the proton-proton, neutron-neutron and proton-neutron
bonds bind with different strengths?

## Literature checked first
- **Isospin.** Heisenberg (1932) and Wigner (1937): the strong force treats protons and
  neutrons alike, but a pn pair can sit in the isospin-0 channel that the like pairs
  cannot. The deuteron is the only bound two-nucleon state; the diproton and dineutron
  are unbound. So a stronger pn bond than like bond is the physically expected direction
  (pn/like ratio above 1). The Coulomb term makes pp slightly weaker than nn.
- **Weighted b-matchings.** Edmonds (1965) and Schrijver, *Combinatorial Optimization*
  (2003), ch. 31–33. Finding a maximum-weight b-matching is polynomial. A maximum-weight
  b-matching need not have maximum size, even when a perfect one (a 3-factor) exists:
  an alternating path that adds k bonds and removes k−1 bonds gains at least
  k·w_min − (k−1)·w_max. That is positive for every k only when w_max = w_min. For a
  path that adds 2 bonds and removes 1, it is positive whenever w_max/w_min < 2.

## Reading
Weights w_pp, w_nn and w_pn are all positive. A ground state is a set of bonds with at most
three bonds per nucleon and the largest total weight. Production's N = Z placement puts
protons on even-z sites (`face_port_sharing.parity_is_p`).

No strength ratio is fitted or chosen. The run sweeps the ratio r = w_pn / w_like over
the fixed grid {1/4, 1/3, 1/2, 2/3, 3/4, 1, 4/3, 3/2, 2, 3, 4} with w_pp = w_nn = 1. It
also runs a Coulomb-like split with w_pp = 9/10, w_nn = 1 and w_pn in {1, 3/2, 2}. All
arithmetic is integer: weights are scaled to integers, and an exact dynamic programme
over edges reports the maximum weight. Among the maximum-weight sets it also reports
the fewest and the most bonds.

Nuclei: ⁴He, ⁸Be, ¹²C, ¹⁶O, the ones the exact programme can reach.

## Predictions
- **U1.** At r = 1 every ground state saturates. This is a check against PR 20743.
- **U2.** For 1/2 < r < 2, and for the Coulomb split, every ground state saturates in
  every nucleus. This is a guess beyond the k = 2 argument above, not a proof.
- **U3.** At r = 4 or r = 1/4, at least one nucleus has a ground state that does not
  saturate.
- **U4.** For r > 1, the share of pn bonds among a ground state's bonds rises above the
  r = 1 value. Concretely, the most pn bonds any r > 1 ground state has exceeds the most
  in any 3-factor taken at random under r = 1 weighting. It is reported as the max pn
  count among ground states.

A failed prediction is reported as failed. Scope (a): one reading (additive bond
energies, production cluster, production p/n placement). Nothing is wired.
