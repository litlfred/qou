# Preregistration: signed-channel Gibbs weight W and the period coefficient (issue 13793; beans qou-m6pc, qou-f6am)

Written and committed before the probe `computations/probes/diatomic_w_period_probe.py` is run. Scope (a), Conditional readings only. Nothing wired, no ACCURACY row, no measured value in any proof.

## Literature first
Mayer cluster expansion and the virial equation (McQuarrie ch. 12-13; Mayer 1937): bound state at zero pressure needs a volume factor W(V) with V W' = -N W. Corpus: `BoundKnotGasLaw.lean`, `HeckeGibbsVolumeFactor.lean` (PR 13879: one positive channel has no bound state, a second channel is needed), the signed Springer dimension Delta_lambda = (-1)^n(lambda) dim V_lambda (`dtEuler_eq_deltaLambda_unconditional`), Kauffman/Jones normalised cup-cap loop weight 1/sqrt(d) in a unitary Temperley-Lieb category. Prior negatives (PR 13868, 13879, 13880): positive channel weights, depth-ratio profiles, q-valence shell sums, q-Bessel dispersion.

## Part A: why 1/r in the period factor (bean qou-f6am)
Rule under test: rho = (|Q|/alpha)(1 + c (pbar - 1)), |Q| = (q-1)^2/q, r = sqrt([3]_q), c = 1/r (in-sample 10/10 within 15 percent). The unexplained piece is c. Reading offered: 1/r is the unitary Temperley-Lieb normalisation of one added shell (cap-cup weight 1/sqrt(d), d = [3]_q).
Test: fit c* by least squares on relative error over the 10 molecules in `library/nist-webbook-*`, give the leave-one-out interval and a bootstrap 95 percent interval (10000 resamples, seed 0). A menu of corpus constants is fixed now: 1/r, 1/[3]_q, 1/[2]_q, q-1, 1/q, 1/sqrt([2]_q), ln q / hbar_q-style (ln q)/(q-1)... exactly this list: {1/sqrt([3]), 1/[3], 1/[2], q-1, 1/q, 1/sqrt([2]), 1/2, 1/3}.
- P1: c* lies within 5 percent of 1/sqrt([3]_q) = 0.5764 (the in-sample statement, restated as a fit).
- P2: the bootstrap 95 percent interval of c* contains at least 3 of the 8 menu entries, so the data do not single out 1/sqrt([3]); a derivation would be needed, and none is claimed.

## Part B: signed channel weights (bean qou-m6pc)
W(k) = a q^k + b r^k, r = -1/q, bound condition k (W(k+1) - W(k)) + N W(k) = 0, giving N*(k) = -k (W(k+1)-W(k)) / W(k). Reading: a = +1, b = -1, the Delta_lambda signs of the two H_2 channels (corpus-proved sign rule; the identification of W with this signed trace is the Conditional reading). Comparison: positive weights b/a in {0.1, 0.33, 1, 3, 10}.
- P3: signed weights give N*(k) > 0 for odd k up to 9 (so a bound state exists) with max N* between 1.9 and 2.2 near k = 5.
- P4: no integer k gives an integer N (distance of N* from the nearest integer exceeds 0.05 for every k = 1..15), so the integer-strand condition is not met by the discrete crossing count.
- P5: for every positive-weight ratio in the scan, N*(k) > 0 only at even k, and the maximum N* is below the signed value.
Not claimed: any bond length from k. That needs a volume map V(k) and a calibrated unit (bean qou-4180), neither in the corpus.

## Part C: status only (beans qou-tnur, qou-4180, qou-80vo)
No new test. Tait edge weights: exact only A <= 5, relabelling and cable averages on the network are the untried arm. kappa_1 unit: no corpus source. GS absorption count: needs a per-molecule word beyond crossing count, and the blind set is reserved for the catalogue thread (PR 13854). Recorded as blocked, with what each would need.

Default if nothing is decided: nothing changes.
