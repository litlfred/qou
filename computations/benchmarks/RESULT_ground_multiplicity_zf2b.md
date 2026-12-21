# Result: zf2b ground-term multiplicity, Z = 1..36 (milestone qou-zfm0)

Preregistration: [`PREREGISTRATION_ground_multiplicity_zf2b.md`](PREREGISTRATION_ground_multiplicity_zf2b.md),
committed before the script. Script: [`ground_multiplicity_zf2b.py`](ground_multiplicity_zf2b.py).
Witness: [`ground-multiplicity-zf2b.witness.json`](ground-multiplicity-zf2b.witness.json).
Target: NIST ASD (SRD 78) ground shells and ground levels of the neutral atoms, accessed 2026-12-19.

## Route and status

Route M+H1: Madelung fill order (Selected input, an open derivation target in
`rem:shell-filling-rule-aufbau-hund`), inner shells first (Conditional on
`conj:shell-filling-cost-separation`), unpaired first in the open subshell
(Conditional on `conj:shell-filling-pairing-gap`, Hund's first rule).

## Numbers

| Count | Value | Misses |
|---|---|---|
| 2S+1 matches | **35/36** | Cr (predicted 5 from 3d4 4s2; NIST 7 from 3d5 4s) |
| configuration matches | **34/36** | Cr, Cu (Cu: predicted 3d9 4s2, NIST 3d10 4s; the multiplicity is 2 either way) |
| L and J (Hund 2, 3) | not counted | no QOU route |

No bar was preregistered (the zf2b row says "reported as a count").

Unscored control, computed after the run and outside the preregistration:
filling paired-first instead of Hund 1 gives 2S+1 = 1 or 2 by parity of Z,
and matches 20/36. So Hund 1 accounts for the gain from 20 to 35.

## What this does and does not show

Almost all of the count comes from the Madelung order, which is an input
here, and from Hund 1, which is a conjecture. The run shows that the two
conjectures plus the input are consistent with NIST on 35 of 36 atoms. It
does not test a derivation of either. The Cr miss is the half-filled-d
exception that the Madelung order alone cannot produce.

## Bean

qou-zf2b stays open. Its remaining parts are the two Phi_1 comparisons of
`rem:shell-filling-rule-aufbau-hund` (deriving the cost separation and the
pairing gap) and the Hund third-rule sign, which has no route.

## Addendum 2026-12-19: what the chromium miss narrows to (unscored, after the run)

**Literature.** The textbook account of Cr 3d5 4s1 is an exchange-energy
argument: in the Slater-Condon energy each pair of same-spin electrons
contributes a stabilising exchange term -K, so a configuration with more
parallel pairs can win when two subshells are nearly degenerate
(J. C. Slater, *Quantum Theory of Atomic Structure*, vol. 1, 1960;
L. G. Vanquickenborne, K. Pierloot and D. Devoghel, "Transition metals and
the aufbau principle", J. Chem. Educ. 71 (1994) 469; M. P. Melrose and
E. R. Scerri, "Why the 4s orbital is occupied before the 3d",
J. Chem. Educ. 73 (1996) 498). Scerri also warns that "half-filled shells
are extra stable" is a slogan, not the mechanism: the comparison is between
total energies of whole configurations
(https://edu.rsc.org/opinion/five-ideas-in-chemical-education-that-must-die-chromiums-anomalous-configuration/2010033.article).

**Count of parallel pairs.** Counting same-spin pairs C(n_up,2) + C(n_down,2)
over all open electrons (exact integers):

| Atom | Madelung config | pairs | NIST config | pairs | gain |
|---|---|---|---|---|---|
| Cr | 3d4 4s2 | C(5,2)+C(1,2) = 10 | 3d5 4s1 | C(6,2) = 15 | **+5** |
| Cu | 3d9 4s2 | C(6,2)+C(5,2) = 25 | 3d10 4s1 | C(6,2)+C(5,2) = 25 | **0** |

**What this narrows to.** The preregistered route applied Hund's first rule
only inside the one open subshell. The Cr miss is a single inequality
between two site costs: the 4s-to-3d promotion cost (the Madelung gap, an
input here) against five extra exchange pairs plus the loss of the 4s pair
repulsion. In corpus terms that is the pairing gap of
`conj:shell-filling-pairing-gap` compared across two nearly degenerate
subshells, which is one of the two Phi_1 comparisons the bean already
lists. Cu is different: its exchange-pair count does not change, so the
same term cannot explain it. Its switch needs the 3d orbital to fall below
4s as Z grows, which is the Z-dependence of the Madelung gap, not an
exchange term. Neither inequality is derived here.
