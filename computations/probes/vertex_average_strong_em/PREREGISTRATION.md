# Preregistration: vertex-average rule on strong and EM vertices (scope a, exact, written before running)
Rule under test (Conditional reading, never Derived): a vertex carries the symmetric average of its left and right
weights; a handed vertex contributes avg/W_R = 1/(1+o_w), o_w = tanh(w ln q), w = writhe of the vertex word
(letter sigma -> weight q, sigma^-1 -> q^-1; W_R = q^w, W_L = q^-w). Weak vertex = w = 1 (already tested, PR 12419).
Literature first: Gibbs/quantum-trace state on U_q(sl2) (Kassel; Jones 1985), V-A (Feynman-Gell-Mann 1958).
Predictions, fixed now:
 S1 strong vertex V = s0 s1^-1 and Borromean V^3 have w = 0, factor exactly 1 (mirror-even, matches chirality audit).
 S2 chiral closures (trefoil, Hopf, electron s0 s1 s0) have w = 2,3,3 and factor 1/(1+tanh(w ln q)) != 1.
 E1 EM: photon terms s0, s1 are w=1 (handed), s0 s1^-1 is w=0. Applying a handed factor at the two photon vertices of alpha_EM
    would move alpha^-1 by ~18 %, while scored Form B/C agree to < 1 ppb. Prediction: rule CANNOT apply to the EM vertex of alpha.
 M1 composition: n independent vertices give prod f_{w_i}; fused vertex gives one factor with summed writhe (differs unless w=0).
 Q1 q-ILP: weight q^-cost with cost step 2 between adjacent levels equals Gibbs ratio p-/p+ = q^-2 exactly, p+ = (1+o)/2.
 C1 consumers: scan candidate factors f_w^k (w=1..3, k=-4..4, both handedness) against needed multipliers recorded in the corpus
    (Q_beta 0.824947, n-p unit 2 and 1/2, spin-orbit 1/2, sqrt5 family 2.2360116); hit = within 1 %. Null: 40 log-uniform
    decoy targets in [0.4,2.5] with the same candidate set. A hit rate within 2 sd of null counts as no signal.
 Stop rule: any failed S/E/M/Q prediction is reported as stated, not reinterpreted. No Lean instance, no scored row without a Lean class.
