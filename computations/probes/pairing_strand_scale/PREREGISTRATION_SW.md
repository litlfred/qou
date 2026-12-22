# Preregistration 13: Schur-Weyl map between H_2(q) shapes and sl_N channels (qou-r6r0; coordinator 2026-12-12 03:04Z)

Committed before running. Literature (comparison only, not verified from text): Jimbo 1986 (q-Schur-Weyl duality: H_n(q) commutes with U_q(gl_N) on the N-dim fundamental V^{(x)n});
Ocneanu/Jones Markov weights; Wenzl 1988. For the fundamental V of U_q(sl_N): shape (2) <-> S^2 V, shape (1,1) <-> Lambda^2 V.
Why the 27 does not enter: the nucleon pair sits in the adjoint 8, which is not the fundamental, so H_2(q) does not act on 8(x)8 through Schur-Weyl; the test is therefore on the fundamental, where the map exists.
Question: does the normalised quantum-dimension share of the channel equal the corpus Markov weight at z_D (y_(1,1) = q^2/(q^2+1)^2 = 0.24730, y_(2) = 0.75270)?
Trials (exactly 3; q0 = 1.1099785827513808; match = relative difference <= 2 %):
 S1: N = 3: dim_q(S^2 V)/dim_q(V)^2 vs y_(2)   (dim_q S^2 = [3][4]/[2], V: [3])
 S2: N = 3: dim_q(Lambda^2 V)/dim_q(V)^2 vs y_(1,1)   (dim_q Lambda^2 = [3])
 S3: N = 2: dim_q(S^2 V)/dim_q(V)^2 vs y_(2)   (dim_q S^2 = [3], V: [2])
Predictions: all fail. y_(1,1) = q^2/(q^2+1)^2 is the weight of the Jones (N = 2 TL) trace at z_D, and 1/dim_q(V)^2 shares are the Plancherel-type weights, which differ from Ocneanu weights at z != the dim point. So a Schur-Weyl share is not expected to reproduce the corpus weight.

Disclosure (added with the results, same session): the preregistration file was written and the three ratios were evaluated in the same shell command, before the file was committed, so the results were seen before commit; the stated prediction (all fail) was written before evaluating and was wrong for S3.
