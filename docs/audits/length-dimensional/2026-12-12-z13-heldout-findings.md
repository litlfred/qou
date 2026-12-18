# Z^(1/3) held-out test and the Gibbs volume factor from the Hecke trace (2026-12-12)

Scope (a) negatives plus one proved structural negative. Preregistration for part 1 committed first: `2026-12-12-z13-heldout-preregistration.md`; output `2026-12-12-z13-heldout-output.json`.

## 1. Z^(1/3) on held-out series (post-selection exploration)
Mean absolute ratio error (pass under 10 %): Z^(1/3) chalcogen dimers O2..Te2 13.6 % (errors -19.4, -9.7, -11.8), pnictogen dimers N2..As2 18.8 % (-25.2, -12.5). Valence-count N_v^(1/3) predicts ratio 1: 44.3 % and 44.9 %. P1 held (Z^(1/3) fails both held-out series), P2 held (valence count fails both; the preregistration's "60 to 130 %" was a sign-convention slip in the preregistration text, the true errors are -36 to -53 %). So the halogen pass was the selection artifact the preregistration said it probably was: the profile is systematically too small (all errors negative) once the bond order or the group changes. Result: Z^(1/3) is retired as a candidate. Nothing wired.

## 2. Gibbs volume factor from the Hecke trace: `HeckeGibbsVolumeFactor.lean`
Lean-first, lean-direct exit 0, no sorry, axioms propext, Classical.choice, Quot.sound. Reading: volume proxy k = crossing number; W k = trace of sigma^k in the two-row Hecke algebra = a q^k + b r^k, r = -q^-1, weights a + b = 1 from the Frobenius pairing. The discrete bound-state condition k (W(k+1) - W k) + N W k = 0 becomes a q^k (k(q-1) + N) + b r^k (k(r-1) + N) = 0 (`bound_condition_channels`).
- Proved negative (`single_channel_no_bound_state`): one positive channel with q > 1 and N > 0 never satisfies it, for any k.
- Derived from the class (`second_channel_needed`): any instance of the conditional class `TwoChannelGibbsFactor` (no instance given) has b > 0. A bound state therefore needs the antisymmetric channel, whose alternating sign (-q^-1)^k means the factor W is not monotone in the crossing number.
- Consequence for the open gap: W(V) cannot be a single Gibbs fugacity q^-cost with positive weight; the construction has to carry both channels and an alternating sign. Which k the equilibrium sits at depends on a and b, which the Frobenius pairing supplies per strand system, not yet computed here. Not constructed: the map from crossing number k to a physical volume, and the weights a, b of an actual bound system. Bean qou-m6pc stays open.

Options: (1) the diatomic thread reviews the Lean and the reading (recommended: one review, no cost); (2) compute a, b for the 3A-strand network from the Frobenius pairing and look for the k with the bound condition (cost: one probe, risk: k to volume map is an assumption). Default: nothing changes.
