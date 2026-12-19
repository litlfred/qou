# Depth-ratio route (no length unit): preregistration (2026-12-12)

Scope (a). Follows the length-dimensional findings (PR 13879): a ratio of two bond lengths is unit-free, so it is the only length statement the dimensional analysis leaves open. The unit-fixing equilibrium V W' = -N W (BoundKnotGasLaw) and the `depth_ratio` theorem of `BondLengthFromPressure.lean` say the ratio of two bonds of the same order at depths p, p' is s(p)/s(p'). The Gibbs volume factor W(V) is not constructed in the corpus, so no s(p) is derived; this probe tests listed candidate profiles and says which, if any, survive. Not duplicating the q-Bessel dispersion thread. Committed before the run.

Data (measured r_e in Angstrom, comparison boundary only): X2: F2 1.412, Cl2 1.988, Br2 2.281, I2 2.666 (periods 2..5, Z 9, 17, 35, 53). M2 (alkali, held out): Li2 2.673, Na2 3.079, K2 3.905, Rb2 4.17, Cs2 4.648 (periods 2..6, Z 3, 11, 19, 37, 55). HX (second held out): HF 0.917, HCl 1.275, HBr 1.414, HI 1.609 (mean period (1+p)/2, mean Z (1+Z)/2 for the halogen).
Ratio of each member to the first of its series. Bond order 1 throughout.

Candidates for the profile s of the mean period m or mean Z (all unit-free, q at the proton pin): m; m^(1/2); m^(1/3); [m]_q; [m]_q^(1/3); q^(m-1); q^((m-1)/2); Z^(1/3) (gas law at fixed pressure, N = electron count); Z^(1/2); Z^(1/4). That is 10 candidates. Pass criterion: mean absolute ratio error under 10 % on a series. Null: random single exponents gamma in [0.2, 1.5] applied to m, same criterion, 2000 draws, giving the chance pass rate per series.

Predictions: P1 no candidate passes on all three series. P2 any candidate passing X2 fails at least one held-out series. P3 the best single power law of m differs between series (exponents X2 about 0.7 to 0.85), so no one s(p) exists. P4 the pass rate of the 10 candidates is within chance.
Rules: a pass on X2 alone is a Conditional reading and a selection hazard. Nothing is wired.
