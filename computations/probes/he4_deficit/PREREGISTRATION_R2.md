# Preregistration round 2: the 1.78 MeV left at share 1, and a joint alpha-multiple score (written before any number)

Scope (a), probe only, nothing wired, nothing Derived. mpmath at `set_compute_dps`, corpus `coulomb_energy_mev`, proton pin, production placement. AME2020 only at comparison. Follows round 1 (PR 12335): at share 1 on all six K4 edges B(4He) = 26.519, 1.776 MeV (0.780 b_pair) below AME 28.296.

## Derived input (corpus, not fitted)
A filled [1^4] quartet is an SU(4) spin-isospin singlet; its pair reduced density is the projector onto the six antisymmetric channels divided by 6, the same for every pair and independent of how the nucleons are charge-labelled (`2026-12-06-bridge-contact-singlet-reduction.md` §3, `2026-12-05-nucleon-su4-two-coupling.md`). Charge-labelled production weights (b_pair unlike, b_pair*w_like_ratio like) are therefore a labelling of one singlet pair weight.

## Candidates, one trial each, bars fixed now
U_a (Reading): every intra-quartet edge carries the one singlet weight b_pair (the unlike-pair value, taken as the class average), instead of 4 b_pair + 2 b_pair*w_like_ratio. Prediction: raises the K4 edge sum by 2 b_pair (1 - w_like_ratio) = 0.966 MeV at share 1, leaving about 0.81 MeV. Bar: B(4He) within 1.0 MeV of AME at share 1 (this passes if the prediction holds); within 0.3 MeV counts as closing. Caveat to be reported either way: that b_pair is the class average (and not the pn-state weight, which differs by the 6/16 antisymmetric fraction) is a Reading, not derived.
U_b (null control): every edge at the mean of the six labelled weights. Prediction: identical total to production (exactly 0 change), reported to show U_a's gain is the choice of b_pair as class value and not the uniformisation.
R (residual): after U_a at share 1, report the remainder in units of b_pair, b_pair*rho_q1, b_pair*rho_q1^2 and (1 - w_like_ratio) b_pair. No candidate is taken from a numerical match of the remainder; any coincidence is stated as post hoc.

## Joint score (8Be, 12C, 16O, 20Ne; max-disjoint tetrahedra packings from the production complex, all maximal sets reported as a range)
J0 production. J1: edges inside each chosen tetrahedron at share 1, all other edges 1/2. J2: J1 plus U_a on those edges. Metric: D = B(n alpha) - n B(4He) and the nucleus error against AME; 4He enters with its own J rule. Bar: all four D within max(3 MeV, 25 %) of AME and no nucleus error worse than production. Prediction: fails, because the evaluator's complexes for 8Be..20Ne contain only 1, 1, 2, 3 disjoint tetrahedra (not 2, 3, 4, 5), so a quartet repair applied to nu < n quartets cannot be additive (this reproduces the "not perfect" packing count of PR 12306).

## Not done
No table-wide (2548) score; no new Lean class; s and U choices are not fitted; the 1/2 bulk share and bridges stay production.
