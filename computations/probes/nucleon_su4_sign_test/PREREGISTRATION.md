# Preregistration: sign of D = w10 - w01 against the N-14 ordering (comparison, not derivation)

Written before evaluation. Inputs: w0 = 0.0034676, w1 = 0.0079585 (n14 result JSON), attractive energy -g*w per pair channel.
Two readings of which stored weight belongs to which channel:
- R-S (arm S, wigner_ordering_probe): w1 = (S=1,T=0) weight, w0 = (S=0,T=1) weight.
- R-T (n14 audit wording): w1 = T=1 channel weight, w0 = T=0 channel weight.
Observed (comparison column only): N-14 ground state T=0, T=1 state 2.313 MeV above.
Predictions: P1 under R-S the T=0 two-hole state is lower (gap sign agrees). P2 under R-T the T=1 state is lower
(sign disagrees; matches the ferro T-max result of isobar_ground_state_chain). P3 the magnitude E0*(w1-w0) = 0.018985 MeV
is unchanged by the choice. Result is a sign comparison only: it selects a reading against data, so it is NOT a derivation
and cannot wire anything. The reading must be fixed by a derivation of the channel assignment (#11199).
