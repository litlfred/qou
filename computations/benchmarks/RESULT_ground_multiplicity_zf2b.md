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
