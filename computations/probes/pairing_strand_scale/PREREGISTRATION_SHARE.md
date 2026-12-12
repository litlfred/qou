# Preregistration 14: does the isospin identity give a derived bond-class share? (qou-r6r0; coordinator 2026-12-12 03:15Z, beta-table thread relay 03:17Z)

Committed before running. Zero-fit; comparison column only; nothing wired. Literature: Jimbo 1986 q-Schur-Weyl (comparison only, not verified from text).
Input identity (PR 13730, sw.witness.json): y_(2) = [3]/[2]^2 = 0.752702 (triplet share of V(x)V for the isospin doublet), y_(1,1) = 0.247298 (singlet share).
Beta-table facts from PR 13738 (computations/probes/beta_bond_class_split/beta-bond-class-split.witness.json): shift of the mean d(strong) per Z step is exactly linear in the shares:
 shift(s_u, s_l) = 6.82130*(s_u - 1/2) - 5.37584*(s_l - 1/2) MeV (checked on all five published candidates, exact to the published digits); shortfall 6.07 MeV.
Scope: only the recovered fraction of the shortfall is scored (linear, reproduced exactly from their witness). The composite beta median is nonlinear and needs their probe; it is not scored here.
Mechanism assumed, stated before scoring: the edge energy share is the weight of the isospin channel through which the pair bonds.
Trials (exactly 3):
 E1: s_u = s_l = y_(2)           (every edge bonds through the triplet share)
 E2: s_u = y_(2), s_l = 1/2       (unlike takes the triplet share; like stays at the corpus value)
 E3: s_u = 1/2, s_l = y_(2)       (like takes the triplet share; unlike stays)
Pass = recovered fraction in [0.8, 1.2].
Predictions: E1 about 6 %, E2 about 28 %, E3 about -22 %. None passes. A pass would still be selection-risk (the mechanism above is an assumption, not derived): Reading at most.
