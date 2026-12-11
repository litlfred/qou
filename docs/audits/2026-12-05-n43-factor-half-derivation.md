# N43: is the factor 1/2 in the spin-orbit strength derived? Result: no (scope a) (issue #12176)

Preregistration: computations/probes/n43_half_derivation/PREREGISTRATION.md (pushed before the run). Probe: half_candidates.py (mpmath). Nothing wired, no model number changed, no empirical input in any proof.

## Literature first
Held: Pieper-Wiringa tables (the two-body force carries 0.50, 0.38, 0.34, 1.06 of the state splittings, so no universal 1/2 in many-body states); the Nilsson window and Dirac-oscillator algebra from the earlier shell-knot audit (Dirac gives -2 hbar Omega (l.s) independent of q; Moshinsky-Szczepaniak 1989 is bibliography only, not read here). Corpus Lean already proved: PR 12210 (cost-gap sign fixed by sign(h)), PR 12215 ((q-1)/2 = tanh(lambda/2)(q+1)/2, equal iff q = 1), PR 12216 (the orientation projector gives 1/2 only as the average of weights 1 and 0, and nothing in the projector algebra fixes the weight).

## Result, weight w in C = (q0 - 1) w (q0 = 1.1099785827513808)
| candidate | forcing argument | w | C | 5He ratio r (comparison only) |
|---|---|---|---|---|
| W1 | equal average of the two orientation sectors | 0.5 exactly | 0.05499 | 1.194 |
| W2 | Markov-trace weight tau(P+) of one sigma's eigenprojector at z_D | 0.7527 | 0.08278 | 1.798 |
| W3 | premise read as tanh(lambda/2) = (q-1)/(q+1) | 1/(q+1) = 0.4739 | 0.05212 | 1.132 |

Only W1 equals 1/2, and its forcing argument (equal a priori weight of the two sectors) is the very assumption PR 12216 shows the algebra does not supply. W2, the one candidate that is the model's own trace weight, gives 0.7527, not 1/2. W3 is close to 1/2 (5.2 percent below) but is a different object, and PR 12215 proves they differ at second order. By the preregistered rule no derivation of 1/2 exists: scope (a), the factor is not derived, and the 5He agreement stays a comparison. I did not select a candidate by r; the r column is reported for all, and W1, W3 both fall inside the frozen 0.75 to 1.25 window while W2 does not, which is not a reason to adopt either.

## Defect in my own preregistration
Candidate W4 (Dirac oscillator at the nuclear frequency) was specified muddled in the preregistration and the script prints a meaningless row for it (C = 1.0, r = 21.7). It was meant as the unreduced case. Correct statement from the earlier audit: with Omega = omega the Dirac algebra gives |C| = 2, about 36 times the 5He-supported value (q0 - 1)/2 and 18 times (q0 - 1); a reduction factor of order (q0 - 1)/4 is needed and nothing found supplies it. I am recording the slip here rather than re-running with a corrected W4, because the conclusion (no derivation) does not depend on it.

## What would count as a derivation
An argument that forces the sector weight from a stated principle (for example the trace weight of the correct sector in the correct Markov channel, with the channel itself derived) and gives exactly 1/2; or one that gives (q0 - 1)/4 as hbar Omega over hbar omega in the Dirac algebra. Neither was found. Production C = -(q0 - 1) in nuclear_shell_term.py is unchanged; adopting (q0 - 1)/2 would be an owner call and would remain a premise (RadialSpinOrbitReductionHypothesis), not a derived value.
