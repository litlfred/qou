# Preregistration: mirrored writhe from the Dirac mixed-degree operator (scope a, written before running)
Source (corpus, read): equivariant Dirac operator on SU_q(2), sectors W_j^up (eigenvalue 2j+3/2, dim (2j+1)(2j+2)) and W_j^down
(eigenvalue -(2j+1/2), dim 2j(2j+1)) (docs/audits/2026-12-05-n12-dirac-sector-grading.md; Dabrowski et al. 2005). The mixed-degree operator couples
up and down, whose eigenvalues have opposite signs: read as writhes, up -> +w, down -> -w (mirrored). Reading choice fixed now: w_up = 2j+3/2, w_down = -(2j+1/2).
Candidates: for j in {1/2,...,7/2}: f(w_up)^a * f(w_down)^b, a,b in {0,1,2,3}, not both 0, and dimension-weighted sector average of f.
Targets: Q_beta 0.824947, np unit 2 and 1/2, spin-orbit 1/2 (corpus-recorded). Hit = within 1 %. Null: 400 log-uniform decoys in [0.4,2.5] vs the same candidate set.
Prediction: hit rate within 2 sd of null (no signal). Any hit is reported as selection unless a rule fixes j, a, b. Dirac reading choice not derived.
