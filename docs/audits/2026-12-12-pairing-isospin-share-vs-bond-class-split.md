# Does the isospin identity give a derived bond-class share? (qou-r6r0, #12121)

Preregistration `computations/probes/pairing_strand_scale/PREREGISTRATION_SHARE.md` (3 trials, committed before running); `share_probe.py`, `share.witness.json`. Reading, scope (a); comparison column only; nothing wired. Follows `2026-12-12-pairing-count-markov-weight.md` (exact identity [3]/[2]² = y_(2)).

## Literature
Jimbo 1986 q-Schur–Weyl duality (comparison only, not verified from text here). No source assigns edge-energy shares from isospin weights.

## Setup
The beta-table thread (PR 13738, `beta-bond-class-split.witness.json`) scales unlike and like edges by shares (s_u, s_l), corpus value 1/2 each (`tetrahedral_3d_simplicial_binding.py` line 857, conj `BondShareIsContactCount`, no instance). Their mean d(strong) shift per Z step is exactly linear: 6.8213·(s_u − ½) − 5.3758·(s_l − ½) MeV, reproducing all five published candidates; the shortfall is 6.07 MeV. Only the recovered fraction is scored here; the composite beta median is nonlinear and needs their probe.

## Result (y_(2) = 0.752702)
| trial | (s_u, s_l) | shift MeV | fraction of shortfall |
|---|---|---|---|
| E1 | (y_(2), y_(2)) | +0.365 | 0.060 |
| E2 | (y_(2), ½) | +1.724 | 0.284 |
| E3 | (½, y_(2)) | −1.358 | −0.224 |
Predictions (about 6 %, 28 %, −22 %) held; none enters [0.8, 1.2].

## Reading
The isospin identity does not by itself supply a share that closes the shortfall. The best derived-form candidate (E2) gives 28 % against their M1 (s_u = 1) at 56 %. The same linearity shows that no share in [0, 1] for the unlike class alone reaches 80 % (s_u = 1 gives 56 %), so closing the gap needs a like share below ½ as well (their M4 (½, 0) gives 44 %); that is a statement about their budget, not about the identity. Scope (a): these three assignments, alone, do not recover the shortfall. The unlike share 1 remains a corpus-natural endpoint with no derivation here.
