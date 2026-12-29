# Spin 1/2 at bare mass zero or negative: rules written before the runs (2026-12-29)

Wilson fermions, `r = 1`, one strand unless stated. `P = -E[d_b^2 det M]/E[det M]`, `E` over the free photon of strength `t`, `|b|` = field strength.

- N1 (are bad fields rare?). Two dimensions, open and periodic squares of growing side, `m` from -0.05 to -0.5, `t` = 0.03, 0.1, 0.3. Count fields with `det M < 0`. "Rare in every volume" would need the fraction to stay bounded away from 1/2 as the side grows.
- N2 (electric response). Two dimensions, time periodic (fermions antiperiodic), space open, exact many-body matrices. Claims for `m > -1`: `P(k) >= 0`, `P(k)` falls with `|k|`, `P(k)(2-2cos k)` rises with `|k|`. One failure beyond rounding refutes the claim. `m < -1` is run as a control, no claim.
- N3 (formula check). The many-body partition function against a direct photon average of `det M` on a tiny box.
- N4 (ceiling `P <= 1/t`). Three dimensions, two periodic directions, sampled. Claim for `m > -1`: `0 <= P <= 1/t`. Refuted by a violation of more than five standard errors.
- N5. N2 with two equal strands (weight `det^2`), same claims.

No measured value enters. Passing proves nothing in general.
- N6 (added after N1 to N5, before its run). Four dimensions, open boxes of side 3 to 5, `m` from -0.3 to -0.95, fields `F_12 = F_34 = B` constant: is there one with `det M < 0`? A search for an example, not a test of a claim.
- N7 (added last). Cylinder of N2 with 5 sites and 24 steps: how many sampled fields have `det M < 0`, and does the sampled average agree with the exact `Z`? Checks that N2 covers signed weights.

After an independent check (2026-12-29): the first version of N2, N3, N5 and N7 held the photon's angle along time at zero instead of integrating it. Outputs were replaced by runs with the integral (total charge zero), same rules. The spinors of N4 make `det M` a square, so N4 cannot see a signed weight; hence:

- N8 (ceiling with a weight that is not positive). Three dimensions, two-component spinors, where `det M` is complex; axis `a` periodic, the others open; backgrounds at rest along `a`. Claim `t P <= 1`, refuted by more than five standard errors. The checker had run a test of this kind, with no violation, before this rule was written.
- N6, record of the search: sides 3 and 4 with `B` = 0.2, 0.4, ..., 3 and `m` = -0.95, -0.6, -0.3 gave no negative determinant (sign computed in floating point); side 5 with `B` = 0.6, 1, 1.4 and `m` = -0.95, -0.6 gave one, at `B = 0.6`, `m = -0.95`. The script keeps that example and its neighbours.
- N3 now averages the fluxes exactly through the Fourier coefficients of `det M` in place of a quadrature.
- N9 (added after a second reader reported the effect, to reproduce it). Periodic squares as in N1, now in each sector of total flux `2 pi n`, `n` = 0 to 4, and all sectors together with the weight of the photon, `exp(-(2 pi n)^2/(2 t L^2))`. Count fields with `det M < 0`. (N1 on periodic squares keeps `n = 0` only.)
