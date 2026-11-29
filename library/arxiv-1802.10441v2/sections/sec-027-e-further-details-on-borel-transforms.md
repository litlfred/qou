---
doc_id: arxiv-1802.10441v2
doc_title: "A Primer on Resurgent Transseries and Their Asymptotics"
section_id: sec-027-e-further-details-on-borel-transforms
section_title: "E Further Details on Borel Transforms"
section_number: null
pages: 178-192
source_pdf: 1802.10441v2.pdf
source_sha256: 09567e3c413cfb2c
toc_source: outline
doc_brief: "A Primer on Resurgent Transseries and Their Asymptotics — The computation of observables in general interacting theories, be them quantum mechanical, ﬁeld, gauge or string theories, is a non-trivial"
---
Further Details on Borel Transforms
This appendix presents a formal derivation of the relation between Borel transforms within the
same resurgence class; equation (4.57) in the main text. Let us consider a family of asymptotic
series in the same resurgence class—with the class speciﬁed by the constants α and β (diﬀerent
sets yielding diﬀerent classes) and the family {Φ[γ]} parameterized by γ—which is given by
Φ[γ](λ) = λγ Φ[0](λ) ≃
+∞
X
k=0
Φk λαk+β+γ,
(E.1)
172This is not an option in the Painlev´e cases, where resonance is not “tunable” as in the present example.
– 177 –
and where we are taking Φ[0] to be the standard representative. This essentially means that the
coeﬃcients Φk have the precise (large-order) factorial growth of
Φk ∼(αk + β −1)!,
(E.2)
and that the Borel transform B[Φ[0]](s) will have the singular structure (4.53). All other Borel
transforms, associated with each other element in this family of functions, will be deﬁned as
B[bΦ[γ]](s) =
+∞
X
k=n0(γ)
Φk
sαk+β+γ−1
Γ (αk + β + γ).
(E.3)
Let us explain the notation. In order to obtain the Borel transform of the generic element Φ[γ](λ),
one ﬁrst needs to remove the ﬁrst k < n0(γ) terms within its asymptotic expansion, in such a
way that α n0(γ) + β + γ > 0 and the Borel transform is thus well-deﬁned. This “truncated”
asymptotic series is then denoted by bΦ[γ](λ).
As to the terms which get removed, they are
handled separately, and can be added back-in at the very end, once we have Borel resummed and
obtained Sθ bΦ[γ] following the standard procedures. In order to simplify our present discussion,
we will not consider these terms as they are always straightforward to add at any stage.
For integer values of γ, the straightforward relation (with n, m ∈N+)
sn
Γ (n + 1) = dm
dsm
sn+m
Γ (n + m + 1)
(E.4)
directly implies the relation between Borel transforms173
B[bΦ[γ′]](s) = Dγ−γ′
s
B[bΦ[γ]](s).
(E.5)
Assuming that γ −γ′ is an integer and that γ > γ′, the operator Dn
s is herein deﬁned as the nth
derivative with respect to s. The relation (E.5) also holds if γ < γ′, in which case one simply
deﬁnes Dn
s as the nth primitive174 with respect to s. If γ = γ′ then D0
s is simply the identity.
The assumption that γ −γ′ is an integer may be lifted, allowing (E.5) to be valid for a
continuous parameter γ ∈R. Let us show how this is done when175 γ > γ′. In this case we have
to deal with a fractional derivative, where Dα
s is deﬁned, when 0 < α < 1, as (see, e.g., [167])
Dα
s f(s) =
1
Γ (1 −α)
d
ds
Z s
0
dt
f(t)
(s −t)α .
(E.6)
This deﬁnition naturally extends to any real order γ by setting γ = α + m, with γ ∈R, m ∈N+,
and α as above, in which case
Dγ
s f(s) = Dα
s Dm
s f(s) = Dα
s
dmf
dsm (s).
(E.7)
173As an historical aside, note that this sort of relations was probably ﬁrst noticed in [24], but, unfortunately, the
role of the standard representative—with its (simple) logarithmic ramiﬁed structure, and where resurgent analysis
becomes most straightforward—was not emphasized enough to spark subsequent further analysis.
174Each primitive yields an integration constant, and upon multiple primitivation one obtains a polynomial in s
with maximum degree γ′ −γ. This polynomial is directly related to the ﬁrst n0(γ) coeﬃcients which were removed
from the original asymptotic series Φ[γ](λ) in order to obtain the “Borel transformable” asymptotic series bΦ[γ](λ).
175The case where γ < γ′ follows in complete analogy by simply inverting (E.5) and having the operator Dγ′−γ
s
,
which is now a derivative, acting on B[bΦ[γ′]](s).
– 178 –
Applying the fractional derivative to each term in the deﬁnition of a Borel transform is straight-
forward; one only needs to know that, for f(s) = sρ, ρ > −1, one has
Dα
s sρ =
Γ (ρ + 1)
Γ (ρ + 1 −α) sρ−α.
(E.8)
The action of the fractional derivative Dγ−γ′
s
on the Borel transform B[bΦ[γ]](s) in (E.5) can then
be easily computed making use of the above expression order-by-order in the series deﬁnition of
B[bΦ[γ]](s). One obtains
Dγ−γ′
s
B[bΦ[γ]](s) =
+∞
X
k=n0(γ)
Φk
sαk+β+γ′−1
Γ (αk + β + γ′) ≈B[bΦ[γ′]](s).
(E.9)
We have used the symbol ≈as a reminder that this equality only holds up to the removal/addition
of γ −γ′ initial terms in the expansions (residual coeﬃcients et al).
This shows how to relate Borel transforms of asymptotic series within the same resurgence
class.
Note that the derivation above was done at the level of the series expansions of the
respective Borel transforms, around s ∼0. One natural question is whether such relation still
holds should we instead expand the Borel transforms around their singularities—and thus if
generic resurgence structures may always be mapped back to those associated to the standard
representative. In the main text we have illustrated how this holds in the example of the quartic
partition-function, where this relation is upheld by a semi-derivative, D1/2
s
. This should be a
generic feature, with the relation (E.5) holding around singularities of Borel transforms.
– 179 –
References
[1] A. Ahmed and G.V. Dunne, Transmutation of a Trans-Series: The Gross–Witten–Wadia Phase
Transition, JHEP 1711 (2017) 054, arXiv:1710.01812[hep-th].
[2] K. Aitken, A. Cherman, E. Poppitz and L.G. Yaﬀe, QCD on a Small Circle, Phys. Rev. D96
(2017) 096022, arXiv:1707.08971[hep-th].
[3] A. Alexandru, G. Ba¸sar and P. Bedaque, Monte Carlo Algorithm for Simulating Fermions on
Lefschetz Thimbles, Phys. Rev. D93 (2016) 014504, arXiv:1510.03258[hep-lat].
[4] A. Alexandru, G. Ba¸sar, P.F. Bedaque, G.W. Ridgway and N.C. Warrington, Sign Problem and
Monte Carlo Calculations Beyond Lefschetz Thimbles, JHEP 1605 (2016) 053,
arXiv:1512.08764[hep-lat].
[5] A. Alexandru, G. Ba¸sar, P.F. Bedaque, G.W. Ridgway and N.C. Warrington, Monte Carlo
Calculations of the Finite Density Thirring Model, Phys. Rev. D95 (2017) 014502,
arXiv:1609.01730[hep-lat].
[6] A. Alexandru, G. Ba¸sar, P.F. Bedaque, S. Vartak and N.C. Warrington, Monte Carlo Study of Real
Time Dynamics on the Lattice, Phys. Rev. Lett. 117 (2016) 081602, arXiv:1605.08040[hep-lat].
[7] G. ´Alvarez, Langer–Cherry Derivation of the Multi-Instanton Expansion for the Symmetric Double
Well, J. Math. Phys. 45 (2004) 3095.
[8] G. ´Alvarez and C. Casares, Uniform Asymptotic and JWKB Expansions for Anharmonic
Oscillators, J. Phys. A: Math. Gen. 33 (2000) 2499.
[9] G. ´Alvarez and C. Casares, Exponentially Small Corrections in the Asymptotic Expansion of the
Eigenvalues of the Cubic Anharmonic Oscillator, J. Phys. A: Math. Gen. 33 (2000) 5171.
[10] G. ´Alvarez, C.J. Howls and H.J. Silverstone, Anharmonic Oscillator Discontinuity Formulae Up To
Second-Exponentially-Small Order, J. Phys. A: Math. Gen. 35 (2002) 4003.
[11] G. ´Alvarez and H.J. Silverstone, A New Method to Sum Divergent Power Series: Educated Match,
J. Phys. Commun. 1 (2017) 025005, arXiv:1706.00329[math-ph].
[12] I. Aniceto, The Resurgence of the Cusp Anomalous Dimension, J. Phys. A49 (2016) 065403,
arXiv:1506.03388[hep-th].
[13] I. Aniceto, F. Fauvet, D. Sauzin and R. Schiappa, Parametric Resurgence, to appear (2019)
(http://online.kitp.ucsb.edu/online/resurgent c17/sauzin).
[14] I. Aniceto, J.G. Russo and R. Schiappa, Resurgent Analysis of Localizable Observables in
Supersymmetric Gauge Theories, JHEP 1503 (2015) 172, arXiv:1410.5834[hep-th].
[15] I. Aniceto and R. Schiappa, Nonperturbative Ambiguities and the Reality of Resurgent Transseries,
Commun. Math. Phys. 335 (2015) 183, arXiv:1308.1115[hep-th].
[16] I. Aniceto, R. Schiappa and M. Vonk, The Resurgence of Instantons in String Theory, Commun.
Number Theor. Phys. 6 (2012) 339, arXiv:1106.5922[hep-th].
[17] I. Aniceto, R. Schiappa and M. Vonk, Painlev´e Resurgent Transseries, to appear (2019)
(http://online.kitp.ucsb.edu/online/resurgent c17/vonk).
[18] I. Aniceto, R. Schiappa and M. Vonk, Large N Anti-Stokes Phases, to appear (2019)
(http://online.kitp.ucsb.edu/online/resurgent c17/aniceto).
[19] I. Aniceto and M. Spali´nski, Resurgence in Extended Hydrodynamics, Phys. Rev. D93 (2016)
085008, arXiv:1511.06358[hep-th].
[20] P.C. Argyres and M. ¨Unsal, A Semiclassical Realization of Infrared Renormalons, Phys. Rev. Lett.
109 (2012) 121601, arXiv:1204.1661[hep-th].
– 180 –
[21] P.C. Argyres and M. ¨Unsal, The Semiclassical Expansion and Resurgence in Gauge Theories: New
Perturbative, Instanton, Bion, and Renormalon Eﬀects, JHEP 1208 (2012) 063,
arXiv:1206.1890[hep-th].
[22] G. Arutyunov, D. Dorigoni and S. Savin, Resurgence of the Dressing Phase for AdS5 × S5, JHEP
1701 (2017) 055, arXiv:1608.03797[hep-th].
[23] R. Balian, G. Parisi and A. Voros, Discrepancies from Asymptotic Series and their Relation to
Complex Classical Trajectories, Phys. Rev. Lett. 41 (1978) 1141.
[24] R. Balian, G. Parisi and A. Voros, Quartic Oscillator, in “Marseille Workshop on Feynman Path
Integrals” (1978).
[25] G. Ba¸sar and G.V. Dunne, Resurgence and the Nekrasov–Shatashvili Limit: Connecting Weak and
Strong Coupling in the Mathieu and Lam´e Systems, JHEP 1502 (2015) 160,
arXiv:1501.05671[hep-th].
[26] G. Ba¸sar and G.V. Dunne, Hydrodynamics, Resurgence and Trans-Asymptotics, Phys. Rev. D92
(2015) 125011, arXiv:1509.05046[hep-th].
[27] G. Ba¸sar, G.V. Dunne and M. ¨Unsal, Resurgence Theory, Ghost-Instantons, and Analytic
Continuation of Path Integrals, JHEP 1310 (2013) 041, arXiv:1308.1108[hep-th].
[28] G. Ba¸sar, G.V. Dunne and M. ¨Unsal, Quantum Geometry of Resurgent
Perturbative/Nonperturbative Relations, JHEP 1705 (2017) 087, arXiv:1701.06572[hep-th].
[29] A. Behtash, G.V. Dunne, T. Sch¨afer, T. Sulejmanpasic and M. ¨Unsal, Complexiﬁed Path Integrals,
Exact Saddles and Supersymmetry, Phys. Rev. Lett. 116 (2016) 011601,
arXiv:1510.00978[hep-th].
[30] A. Behtash, E. Poppitz, T. Sulejmanpasic and M. ¨Unsal, The Curious Incident of Multi-Instantons
and the Necessity of Lefschetz Thimbles, JHEP 1511 (2015) 175, arXiv:1507.04063[hep-th].
[31] A. Behtash, T. Sulejmanpasic, T. Schaefer and M. ¨Unsal, Hidden Topological Angles and Lefschetz
Thimbles, Phys. Rev. Lett. 115 (2015) 041601, arXiv:1502.06624[hep-th].
[32] M.P. Bellon, Alien Calculus and Nonperturbative Eﬀects in Quantum Field Theory, Front. Phys. 11
(2016) 113201, arXiv:1701.02294[hep-th].
[33] M.P. Bellon and P.J. Clavier, A Schwinger–Dyson Equation in the Borel Plane: Singularities of the
Solution, Lett. Math. Phys. 105 (2015) 795, arXiv:1411.7190[math-ph].
[34] M.P. Bellon and P.J. Clavier, Alien Calculus and a Schwinger–Dyson Equation: Two-Point
Function with a Nonperturbative Mass Scale, Lett. Math. Phys. 108 (2018) 391,
arXiv:1612.07813[hep-th].
[35] C.M. Bender and C. Heissenberg, Convergent and Divergent Series in Physics, in “22th Saalburg
Summer School on Foundations and New Methods in Theoretical Physics” (2016),
arXiv:1703.05164[math-ph].
[36] C.M. Bender, K. Olaussen and P.S. Wang, Numerological Analysis of the WKB Approximation in
Large Order, Phys. Rev. D16 (1977) 1740.
[37] C.M. Bender and S.A. Orszag, Advanced Mathematical Methods for Scientists and Engineers,
Mc-Graw Hill (1978), Springer-Verlag (1999).
[38] C.M. Bender and T.T. Wu, Anharmonic Oscillator, Phys. Rev. 184 (1969) 1231.
[39] C.M. Bender and T.T. Wu, Anharmonic Oscillator 2: A Study of Perturbation Theory in Large
Order, Phys. Rev. D7 (1973) 1620.
[40] M. Beneke, Renormalons, Phys. Rept. 317 (1999) 1, arXiv:hep-ph/9807443.
[41] M. Berry, Asymptotics, Superasymptotics, Hyperasymptotics, in “Asymptotics Beyond All Orders”,
NATO ASI Series B284 (1991) 1.
– 181 –
[42] M.V. Berry, Dingle’s Self-Resurgence Formula, Nonlinearity 30 (2017) R25.
[43] M.V. Berry and C.J. Howls, Hyperasymptotics, Proc. R. Soc. Lond. A430 (1990) 653.
[44] M.V. Berry and C.J. Howls, Hyperasymptotics for Integrals with Saddles, Proc. R. Soc. Lond.
A434 (1991) 657.
[45] E.B. Bogomolny, Calculation of Instanton–Anti-Instanton Contributions in Quantum Mechanics,
Phys. Lett. B91 (1980) 431.
[46] G. Bonnet, F. David and B. Eynard, Breakdown of Universality in Multicut Matrix Models, J.
Phys. A33 (2000) 6739, arXiv:cond-mat/0003324.
[47] D. Boito, I. Caprini, M. Golterman, K. Maltman and S. Peris, Hyperasymptotics and Quark-Hadron
Duality Violations in QCD, Phys. Rev. D97 (2018) 054007, arXiv:1711.10316[hep-ph].
[48] M. Borinsky, Generating Asymptotics for Factorially Divergent Sequences, in “Proceedings of the
29th Conference on Formal Power Series and Algebraic Combinatorics” (2017),
arXiv:1603.01236[math.CO].
[49] M. Borinsky, Renormalized Asymptotic Enumeration of Feynman Diagrams, Annals Phys. 385
(2017) 95, arXiv:1703.00840[hep-th].
[50] J.P. Boyd, The Devil’s Invention: Asymptotic, Superasymptotic and Hyperasymptotic Series, Acta
Appl. Math. 56 (1999) 1.
[51] E. Br´ezin, E. Marinari and G. Parisi, A Nonperturbative Ambiguity Free Solution of a String Model,
Phys. Lett. B242 (1990) 35.
[52] J. Brown, A. Cole, W. Cottrell and G. Shiu, Gravitational Decoupling and Picard–Lefschetz, Phys.
Rev. D97 (2018) 025002, arXiv:1710.04737[hep-th].
[53] A. Buchel, M.P. Heller and J. Noronha, Beyond Adiabatic Approximation in Big Bang Cosmology:
Hydrodynamics, Resurgence and Entropy Production in the Universe, Phys. Rev. D94 (2016)
106011, arXiv:1603.05344[hep-th].
[54] E. Caliceti, M. Meyer-Hermann, P. Ribeca, A. Surzhykov and U.D. Jentschura, From Useful
Algorithms for Slowly Convergent Series to Physical Predictions Based on Divergent Perturbative
Expansions, Phys. Rep. 446 (2007) 1, arXiv:0707.1596[physics.comp-ph].
[55] B. Candelpergher, J.C. Nosmas and F. Pham, Premiers Pas en Calcul ´Etranger, Ann. Inst. Fourier
43 (1993) 201.
[56] B. Candelpergher, J.C. Nosmas and F. Pham, Approche de la R´esurgence, Hermann ´Editeurs
(1993).
[57] V. Cardoso, J. Nat´ario and R. Schiappa, Asymptotic Quasinormal Frequencies for Black Holes in
Nonasymptotically Flat Spacetimes, J. Math. Phys. 45 (2004) 4698, arXiv:hep-th/0403132.
[58] J. Casalderrey-Solana, N.I. Gushterov and B. Meiring, Resurgence and Hydrodynamic Attractors in
Gauss–Bonnet Holography, JHEP 1804 (2018) 042, arXiv:1712.02772[hep-th].
[59] S.J. Chapman, C.J. Howls, J.R. King and A.B. Olde Daalhuis, Why is a Shock Not a Caustic? The
Higher-Order Stokes Phenomenon and Smoothed Shock Formation, Nonlinearity 20 (2007) 2425.
[60] A. Cherman, D. Dorigoni, G.V. Dunne and M. ¨Unsal, Resurgence in Quantum Field Theory:
Nonperturbative Eﬀects in the Principal Chiral Model, Phys. Rev. Lett. 112 (2014) 021601,
arXiv:1308.0127[hep-th].
[61] A. Cherman, D. Dorigoni and M. ¨Unsal, Decoding Perturbation Theory using Resurgence: Stokes
Phenomena, New Saddle Points and Lefschetz Thimbles, JHEP 1510 (2015) 056,
arXiv:1403.1277[hep-th].
[62] A. Cherman, P. Koroteev and M. ¨Unsal, Resurgence and Holomorphy: From Weak to Strong
Coupling, J. Math. Phys. 56 (2015) 053505, arXiv:1410.0388[hep-th].
– 182 –
[63] S. Chun, A Resurgence Analysis of the SU(2) Chern–Simons Partition Functions on a Brieskorn
Homology Sphere Σ(2, 5, 7), arXiv:1701.03528[hep-th].
[64] S. Codesido, On the Resummation of the Lee–Yang Edge Singularity Coupled to Gravity,
arXiv:1712.02752[hep-th].
[65] S. Codesido and M. Mari˜no, Holomorphic Anomaly and Quantum Mechanics, J. Phys. A51 (2018)
055402, arXiv:1612.07687[hep-th].
[66] S. Codesido, M. Mari˜no and R. Schiappa, Nonperturbative Quantum Mechanics from
Nonperturbative Strings, Ann. Henri Poincar´e (2018) (in press), arXiv:1712.02603[hep-th].
[67] J.C. Collins and D.E. Soper, Large Order Expansion in Perturbation Theory, Annals Phys. 112
(1978) 209.
[68] C. Cordova, B. Heidenreich, A. Popolitov and S. Shakirov, Orbifolds and Exact Solutions of
Strongly-Coupled Matrix Models, Commun. Math. Phys. 361 (2018) 1235,
arXiv:1611.03142[hep-th].
[69] O. Costin, Exponential Asymptotics, Transseries, and Generalized Borel Summation for Analytic
Rank One Systems of ODE’s, Inter. Math. Res. Notices 8 (1995) 377, arXiv:math/0608414.
[70] O. Costin, On Borel Summation and Stokes Phenomena for Rank-1 Nonlinear Systems of Ordinary
Diﬀerential Equations, Duke Math. J. 93 (1998) 289, arXiv:math/0608408.
[71] O. Costin, Asymptotics and Borel Summability, Mono. Surv. Pure App. Math. 141 (2008).
[72] O. Costin and R. Costin, On the Formation of Singularities of Solutions of Nonlinear Diﬀerential
Systems in Anti-Stokes Directions, Invent. Math. 145 (2001) 425, arXiv:math.CA/0202234.
[73] O. Costin, R.D. Costin and M. Huang, Tronqu´ee Solutions of the Painlev´e Equation PI, Constr.
Approx. 41 (2015) 467, arXiv:1310.5330[math.CA].
[74] O. Costin and G.V. Dunne, Convergence from Divergence, J. Phys. A51 (2018) 04LT01,
arXiv:1705.09687[hep-th].
[75] J.S. Cotler, G. Gur-Ari, M. Hanada, J. Polchinski, P. Saad, S.H. Shenker, D. Stanford, A. Streicher
and M. Tezuka, Black Holes and Random Matrices, JHEP 1705 (2017) 118,
arXiv:1611.04650[hep-th].
[76] R. Couso-Santamar´ıa, Universality of the Topological String at Large Radius and NS-Brane
Resurgence, Lett. Math. Phys. 107 (2017) 343, arXiv:1507.04013[hep-th].
[77] R. Couso-Santamar´ıa, J.D. Edelstein, R. Schiappa and M. Vonk, Resurgent Transseries and the
Holomorphic Anomaly, Ann. Henri Poincar´e 17 (2016) 331, arXiv:1308.1695[hep-th].
[78] R. Couso-Santamar´ıa, J.D. Edelstein, R. Schiappa and M. Vonk, Resurgent Transseries and the
Holomorphic Anomaly: Nonperturbative Closed Strings in Local CP2, Commun. Math. Phys. 338
(2015) 285, arXiv:1407.4821[hep-th].
[79] R. Couso-Santamar´ıa, M. Mari˜no and R. Schiappa, Resurgence Matches Quantization, J. Phys.
A50 (2017) 145402, arXiv:1610.06782[hep-th].
[80] R. Couso-Santamar´ıa, R. Schiappa and R. Vaz, Finite N from Resurgent Large N, Annals Phys.
356 (2015) 1, arXiv:1501.01007[hep-th].
[81] R. Couso-Santamar´ıa, R. Schiappa and R. Vaz, On Asymptotics and Resurgent Structures of
Enumerative Gromov–Witten Invariants, Commun. Number Theor. Phys. 11 (2017) 707,
arXiv:1605.07473[math.AG].
[82] M. Cristoforetti, F. Di Renzo, A. Mukherjee and L. Scorzato, Monte Carlo Simulations on the
Lefschetz Thimble: Taming the Sign Problem, Phys. Rev. D88 (2013) 051501,
arXiv:1303.7204[hep-lat].
– 183 –
[83] E. Delabaere, Eﬀective Resummation Methods for an Implicit Resurgent Function,
arXiv:math-ph/0602026.
[84] E. Delabaere, Resurgent Methods and the First Painlev´e Equation, CIMPA Lecture Notes (2014).
[85] E. Delabaere, Divergent Series, Summability and Resurgence III: Resurgent Methods and the First
Painlev´e Equation, Lec. Notes Math. 2155 (2016).
[86] E. Delabaere, H. Dillinger and F. Pham, D´eveloppements Semi-Classiques Exacts des Niveaux
d’´Energie d’un Oscillateur `a Une Dimension, Compt. Rend. Acad. Sci. 310 (1990) 141.
[87] E. Delabaere, H. Dillinger and F. Pham, R´esurgence de Voros et P´eriodes des Courbes
Hyperelliptiques, Ann. Inst. Fourier 43 (1993) 163.
[88] E. Delabaere, H. Dillinger and F. Pham, Exact Semiclassical Expansions for One-Dimensional
Quantum Oscillators, J. Math. Phys. 38 (1997) 6126.
[89] E. Delabaere and C.J. Howls, Global Asymptotics for Multiple Integrals with Boundaries, Duke
Math. J. 112 (2002) 199.
[90] E. Delabaere and F. Pham, Unfolding the Quartic Oscillator, Annals Phys. 261 (1997) 180.
[91] E. Delabaere and F. Pham, Resurgent Methods in Semi-Classical Asymptotics, Ann. Inst. Henri
Poincar´e 71 (1999) 1.
[92] S. Demulder, D. Dorigoni and D.C. Thompson, Resurgence in η-Deformed Principal Chiral Models,
JHEP 1607 (2016) 088, arXiv:1604.07851[hep-th].
[93] D. Dorigoni, An Introduction to Resurgence, Trans-Series and Alien Calculus,
arXiv:1411.3585[hep-th].
[94] D. Dorigoni and P. Glass, The Grin of Cheshire Cat Resurgence from Supersymmetric Localization,
SciPost Phys. 4 (2018) 012, arXiv:1711.04802[hep-th].
[95] D. Dorigoni and Y. Hatsuda, Resurgence of the Cusp Anomalous Dimension, JHEP 1509 (2015)
138, arXiv:1506.03763[hep-th].
[96] J.D. Dorronsoro, J.J. Halliwell, J.B. Hartle, T. Hertog and O. Janssen, The Real No-Boundary
Wave Function in Lorentzian Quantum Cosmology, Phys. Rev. D96 (2017) 043505,
arXiv:1705.05340[gr-qc].
[97] N. Drukker, M. Mari˜no and P. Putrov, Nonperturbative Aspects of ABJM Theory, JHEP 1111
(2011) 141, arXiv:1103.4844[hep-th].
[98] G.V. Dunne, M. Shifman and M. ¨Unsal, IR Renormalons vs. Operator Product Expansion in
Supersymmetric and Related Gauge Theories, Phys. Rev. Lett. 114 (2015) 191601,
arXiv:1502.06680[hep-th].
[99] G.V. Dunne and M. ¨Unsal, Resurgence and Trans-Series in Quantum Field Theory: The CPN−1
Model, JHEP 1211 (2012) 170, arXiv:1210.2423[hep-th].
[100] G.V. Dunne and M. ¨Unsal, Continuity and Resurgence: Towards a Continuum Deﬁnition of the
CPN−1 Model, Phys. Rev. D87 (2013) 025015, arXiv:1210.3646[hep-th].
[101] G.V. Dunne and M. ¨Unsal, Generating Nonperturbative Physics from Perturbation Theory, Phys.
Rev. D89 (2014) 041701, arXiv:1306.4405[hep-th].
[102] G.V. Dunne and M. ¨Unsal, Uniform WKB, Multi-Instantons, and Resurgent Trans-Series, Phys.
Rev. D89 (2014) 105009, arXiv:1401.5202[hep-th].
[103] G.V. Dunne and M. ¨Unsal, Resurgence and Dynamics of O(N) and Grassmannian Sigma Models,
JHEP 1509 (2015) 199, arXiv:1505.07803[hep-th].
[104] G.V. Dunne and M. ¨Unsal, What is QFT? Resurgent Trans-Series, Lefschetz Thimbles, and New
Exact Saddles, PoS LATTICE2015 (2016) 010, arXiv:1511.05977[hep-lat].
– 184 –
[105] G.V. Dunne and M. ¨Unsal, New Methods in QFT and QCD: From Large-N Orbifold Equivalence
to Bions and Resurgence, Ann. Rev. Nucl. Part. Sci. 66 (2016) 245, arXiv:1601.03414[hep-th].
[106] G.V. Dunne and M. ¨Unsal, WKB and Resurgence in the Mathieu Equation, in “Resurgence,
Physics and Numbers”, CRM Series 20 (2017) 249, arXiv:1603.04924[math-ph].
[107] G.V. Dunne and M. ¨Unsal, Deconstructing Zero: Resurgence, Supersymmetry and Complex
Saddles, JHEP 1612 (2016) 002, arXiv:1609.05770[hep-th].
[108] F.J. Dyson, Divergence of Perturbation Theory in Quantum Electrodynamics, Phys. Rev. 85
(1952) 631.
[109] J. ´Ecalle, Les Fonctions R´esurgentes, Pr´epub. Math. Universit´e Paris-Sud 81-05 (1981), 81-06
(1981), 85-05 (1985).
[110] G.A. Edgar, Transseries for Beginners, Real Anal. Exchange 35 (2009) 253,
arXiv:0801.4877[math.RA].
[111] B. Eynard, Large N Expansion of Convergent Matrix Integrals, Holomorphic Anomalies, and
Background Independence, JHEP 0903 (2009) 003, arXiv:0802.1788[math-ph].
[112] B. Eynard and M. Mari˜no, A Holomorphic and Background Independent Partition Function for
Matrix Models and Topological Strings, J. Geom. Phys. 61 (2011) 1181, arXiv:0810.4273[hep-th].
[113] B. Eynard and J. Zinn-Justin, The O(n) Model on a Random Surface: Critical Points and Large
Order Behaviour, Nucl. Phys. B386 (1992) 558, arXiv:hep-th/9204082.
[114] B. Eynard and J. Zinn-Justin, Large Order Behaviour of 2D Gravity Coupled to d < 1 Matter,
Phys. Lett. B302 (1993) 396, arXiv:hep-th/9301004.
[115] M.V. Fedoryuk, The Saddle-Point Method, Nauka Moscow (1977).
[116] J. Feldbrugge, J.-L. Lehners and N. Turok, Lorentzian Quantum Cosmology, Phys. Rev. D95
(2017) 103508, arXiv:1703.02076[hep-th].
[117] J. Feldbrugge, J.-L. Lehners and N. Turok, No Smooth Beginning for Spacetime, Phys. Rev. Lett.
119 (2017) 171301, arXiv:1705.00192[hep-th].
[118] J. Feldbrugge, J.-L. Lehners and N. Turok, No Rescue for the No Boundary Proposal, Phys. Rev.
D97 (2018) 023509, arXiv:1708.05104[hep-th].
[119] P. Di Francesco, P.H. Ginsparg and J. Zinn-Justin, 2D Gravity and Random Matrices, Phys. Rept.
254 (1995) 1, arXiv:hep-th/9306153.
[120] D. Friedan, Z. Qiu and S. Shenker, Conformal Invariance, Unitarity and Critical Exponents in
Two Dimensions, Phys. Rev. Lett. 52 (1984) 1575.
[121] H. Fujii, D. Honda, M. Kato, Y. Kikukawa, S. Komatsu and T. Sano, Hybrid Monte Carlo on
Lefschetz thimbles — A Study of the Residual Sign Problem, JHEP 1310 (2013) 147,
arXiv:1309.4371[hep-lat].
[122] T. Fujimori, S. Kamata, T. Misumi, M. Nitta and N. Sakai, Non-Perturbative Contributions from
Complexiﬁed Solutions in CPN−1 Models, Phys. Rev. D94 (2016) 105002,
arXiv:1607.04205[hep-th].
[123] T. Fujimori, S. Kamata, T. Misumi, M. Nitta and N. Sakai, Exact Resurgent Trans-Series and
Multi-Bion Contributions to All Orders, Phys. Rev. D95 (2017) 105001,
arXiv:1702.00589[hep-th].
[124] T. Fujimori, S. Kamata, T. Misumi, M. Nitta and N. Sakai, Resurgence Structure to All Orders of
Multi-bions in Deformed SUSY Quantum Mechanics, Prog. Theor. Exp. Phys. 2017 (2017)
083B02, arXiv:1705.10483[hep-th].
[125] K. Fukushima and Y. Tanizaki, Hamilton Dynamics for Lefschetz-Thimble Integration akin to the
Complex Langevin Method, Prog. Theor. Exp. Phys. (2015) 111A01, arXiv:1507.07351[hep-th].
– 185 –
[126] I. Gahramanov and K. Tezgin, Remark on the Dunne– ¨Unsal Relation in Exact Semi-Classics,
Phys. Rev. D93 (2016) 065037, arXiv:1512.08466[hep-th].
[127] I. Gahramanov and K. Tezgin, A Resurgence Analysis for Cubic and Quartic Anharmonic
Potentials, Int. J. Mod. Phys. A32 (2017) 1750033, arXiv:1608.08119[hep-th].
[128] D. Gaiotto, G.W. Moore and A. Neitzke, Wall-Crossing, Hitchin Systems, and the WKB
Approximation, Adv. Math. 234 (2013) 239, arXiv:0907.3987[hep-th].
[129] M. Garay, A. de Goursac, D. van Straten, Resurgent Deformation Quantization, Annals Phys. 342
(2014) 83, arXiv:1309.0437[math-ph].
[130] S. Garoufalidis, A. Its, A. Kapaev and M. Mari˜no, Asymptotics of the Instantons of Painlev´e I,
Int. Math. Res. Notices 2012 (2012) 561, arXiv:1002.3634[math.CA].
[131] S. Garoufalidis, T.T.Q. Le and M. Mari˜no, Analyticity of the Free Energy of a Closed 3-Manifold,
SIGMA 4 (2008) 080, arXiv:0809.2572[math.GT].
[132] S. Garoufalidis and M. Mari˜no, Universality and Asymptotics of Graph Counting Problems in
Nonorientable Surfaces, J. Comb. Theo. A117 (2010) 715, arXiv:0812.1195[math.CO].
[133] P.H. Ginsparg, Applied Conformal Field Theory, in “Les Houches Summer School” (1988),
arXiv:hep-th/9108028.
[134] P.H. Ginsparg and J. Zinn-Justin, Large Order Behaviour of Nonperturbative Gravity, Phys. Lett.
B255 (1991) 189.
[135] A. Grassi, M. Mari˜no, S. Zakany, Resumming the String Perturbation Series, JHEP 1505 (2015)
038, arXiv:1405.4214[hep-th].
[136] D.J. Gross and V. Periwal, String Perturbation Theory Diverges Phys. Rev. Lett. 60 (1988) 2105.
[137] J. Gu and T. Sulejmanpasic, High Order Perturbation Theory for Diﬀerence Equations and Borel
Summability of Quantum Mirror Curves, JHEP 1712 (2017) 014, arXiv:1709.00854[hep-th].
[138] J. Guckenheimer and P. Holmes, Nonlinear Oscillations, Dynamical Systems, and Bifurcations of
Vector Fields, Applied Mathematical Sciences 42 (1983), Springer New York.
[139] S. Gukov, RG Flows and Bifurcations, Nucl. Phys. B919 (2017) 583, arXiv:1608.06638[hep-th].
[140] S. Gukov, M. Mari˜no and P. Putrov, Resurgence in Complex Chern–Simons Theory,
arXiv:1605.07615[hep-th].
[141] G. Guralnik and Z. Guralnik, Complexiﬁed Path Integrals and the Phases of Quantum Field
Theory, Annals Phys. 325 (2010) 2486, arXiv:0710.1256[hep-th].
[142] D. Harlow, J. Maltz and E. Witten, Analytic Continuation of Liouville Theory, JHEP 1112 (2011)
071, arXiv:1108.4417[hep-th].
[143] T. Harmark, J. Nat´ario and R. Schiappa, Greybody Factors for d-Dimensional Black Holes, Adv.
Theor. Math. Phys. 14 (2010) 727, arXiv:0708.0017[hep-th].
[144] Y. Hatsuda, Perturbative/Nonperturbative Aspects of Bloch Electrons in a Honeycomb Lattice,
PTEP 2018 (2018) 093A01, arXiv:1712.04012[hep-th].
[145] Y. Hatsuda and K. Okuyama, Resummations and Non-Perturbative Corrections, JHEP 1509
(2015) 051, arXiv:1505.07460[hep-th].
[146] M.P. Heller and M. Spalinski, Hydrodynamics Beyond the Gradient Expansion: Resurgence and
Resummation, Phys. Rev. Lett. 115 (2015) 072501, arXiv:1503.07514[hep-th].
[147] N. Hoe, B. D’Etat, J. Grumberg, M. Caby, E. Leboucher and G. Coulaud, Stark Eﬀect of
Hydrogenic Ions, Phys. Rev. A25 (1982) 891.
[148] M. Honda, Borel Summability of Perturbative Series in 4d N = 2 and 5d N = 1 Theories, Phys.
Rev. Lett. 116 (2016) 211601, arXiv:1603.06207[hep-th].
– 186 –
[149] M. Honda, How to Resum Perturbative Series in 3d N = 2 Chern–Simons Matter Theories, Phys.
Rev. D94 (2016) 025039, arXiv:1604.08653[hep-th].
[150] M. Honda, Supersymmetric Solutions and Borel Singularities for N = 2 Supersymmetric
Chern–Simons Theories, Phys. Rev. Lett. 121 (2018) 021601, arXiv:1710.05010[hep-th].
[151] M. Honda and D.P. Jatkar, Interpolating Function and Stokes Phenomena, Nucl. Phys. B900
(2015) 533, arXiv:1504.02276[hep-th].
[152] M. Honda and D. Yokoyama, Resumming Perturbative Series in the Presence of Monopole
Bubbling Eﬀects, arXiv:1711.10799[hep-th].
[153] C.J. Howls, Hyperasymptotics for Multidimensional Integrals, Exact Remainders and the Global
Connection Problem, Proc. R. Soc. Lond. A453 (1997) 2271.
[154] C.J. Howls, P.J. Langman and A.B. Olde Daalhuis, On the Higher-Order Stokes Phenomenon,
Proc. R. Soc. Lond. A460 (2004) 2285.
[155] M.R. Jahnke, A Equa¸c˜ao de Euler e a An´alise Assint´otica de Gevrey, arXiv:1404.2416[math.CV].
[156] U.D. Jentschura, A. Surzhykov and J. Zinn-Justin, Multi-Instantons and Exact Results III:
Uniﬁcation of Even and Odd Anharmonic Oscillators, Annals Phys. 325 (2010) 1135.
[157] U.D. Jentschura and J. Zinn-Justin, Instantons in Quantum Mechanics and Resurgent Expansions,
Phys. Lett. B596 (2004) 138, arXiv:hep-ph/0405279.
[158] U.D. Jentschura and J. Zinn-Justin, Multi-Instantons and Exact Results IV: Path Integral
Formalism, Annals Phys. 326 (2011) 2186.
[159] D. Kaminski, Exponentially Improved Stationary Phase Approximations for Double Integrals,
Methods Appl. Anal 1 (1994) 44.
[160] T. Kanazawa and Y. Tanizaki, Structure of Lefschetz Thimbles in Simple Fermionic Systems,
JHEP 1503 (2015) 044, arXiv:1412.2802[hep-th].
[161] A.-K. Kashani-Poor and J. Troost, Pure N = 2 Super Yang–Mills and Exact WKB, JHEP 1508
(2015) 160, arXiv:1504.08324[hep-th].
[162] T. Kawai and Y. Takei, Algebraic Analysis of Singular Perturbation Theory, Transl. Math. Monog.
227, American Mathematical Society (2005).
[163] L. Klaczynski, Resurgent Transseries & Dyson–Schwinger Equations, Annals Phys. 372 (2016)
397, arXiv:1601.04140[hep-th].
[164] A. Klemm, M. Mari˜no and M. Rauch, Direct Integration and Non-Perturbative Eﬀects in Matrix
Models, JHEP 1010 (2010) 004, arXiv:1002.3846[hep-th].
[165] K. Konishi and G. Paﬀuti, Quantum Mechanics: A New Introduction, Oxford University Press
(2009).
[166] C. Koz¸caz, T. Sulejmanpasic, Y. Tanizaki and M. ¨Unsal, Cheshire Cat Resurgence, Self-Resurgence
and Quasi-Exact Solvable Systems, Commun. Math. Phys. 364 (2018) 835,
arXiv:1609.06198[hep-th].
[167] J.L. Lavoie, T.J. Osler and R. Tremblay, Fractional Derivatives and Special Functions, SIAM Rev.
18 (1976) 240.
[168] M. Loday-Richaud, Divergent Series, Summability and Resurgence II: Simple and Multiple
Summability, Lec. Notes Math. 2154 (2016).
[169] C.N. Yang and T.D. Lee, Statistical Theory of Equations of State and Phase Transitions 1: Theory
of Condensation, Phys. Rev. 87 (1952) 404.
[170] T.D. Lee and C.N. Yang, Statistical Theory of Equations of State and Phase Transitions 2: Lattice
Gas and Ising Model, Phys. Rev. 87 (1952) 410.
– 187 –
[171] S. Lefschetz, L’Analysis Situs et la G´eom´etrie Alg´ebrique, Gauthier–Villars (1924).
[172] J.C. Le Guillou and J. Zinn-Justin (eds.), Large Order Behaviour of Perturbation Theory,
North-Holland Publishing (1990).
[173] A. Maiezza and J.C. Vasquez, Resummation and Renormalons in a General Quantum Field
Theory, Annals Phys. 394 (2018) 84, arXiv:1802.06022[hep-th].
[174] B. Malgrange, Int´egrales Asymptotiques et Monodromie, Annales Sci. ´Ecole Norm. Sup. 7 (1974)
405.
[175] M. Mari˜no, Open String Amplitudes and Large-Order Behaviour in Topological String Theory,
JHEP 0803 (2008) 060, arXiv:hep-th/0612127.
[176] M. Mari˜no, Nonperturbative Eﬀects and Nonperturbative Deﬁnitions in Matrix Models and
Topological Strings, JHEP 0812 (2008) 114, arXiv:0805.3033[hep-th].
[177] M. Mari˜no, Lectures on Non-Perturbative Eﬀects in Large N Gauge Theories, Matrix Models and
Strings, Fortsch. Phys. 62 (2014) 455, arXiv:1206.6272[hep-th].
[178] M. Mari˜no, Instantons and Large N: An Introduction to Non-Perturbative Methods in Quantum
Field Theory, Cambridge University Press (2015).
[179] M. Mari˜no, S. Pasquetti and P. Putrov, Large N Duality Beyond the Genus Expansion, JHEP
1007 (2010) 074, arXiv:0911.4692[hep-th].
[180] M. Mari˜no, R. Schiappa and M. Weiss, Nonperturbative Eﬀects and the Large-Order Behaviour of
Matrix Models and Topological Strings, Commun. Number Theor. Phys. 2 (2008) 349,
arXiv:0711.1954[hep-th].
[181] M. Mari˜no, R. Schiappa and M. Weiss, Multi-Instantons and Multi-Cuts, J. Math. Phys. 50 (2009)
052301, arXiv:0809.2619[hep-th].
[182] H. Mera, T.G. Pedersen and B.K. Nikolic, Fast Summation of Divergent Series and Resurgent
Transseries in Quantum Field Theories from Meijer-G Approximants, Phys. Rev. D97 (2018)
105027, arXiv:1802.06034[hep-th].
[183] A. Milekhin, On Lagrangian Description of Borel Resummation, arXiv:1701.00805[hep-th].
[184] T. Misumi, M. Nitta and N. Sakai, Neutral Bions in the CPN−1 Model, JHEP 1406 (2014) 164,
arXiv:1404.7225[hep-th].
[185] T. Misumi, M. Nitta and N. Sakai, Classifying Bions in Grassmann Sigma Models and Non-Abelian
Gauge Theories by D-Branes, PTEP 2015 (2015) 033B02, arXiv:1409.3444[hep-th].
[186] T. Misumi, M. Nitta and N. Sakai, Neutral Bions in the CPN−1 Model for Resurgence, J. Phys.
Conf. Ser. 597 (2015) 012060, arXiv:1412.0861[hep-th].
[187] T. Misumi, M. Nitta and N. Sakai, Resurgence in Sine-Gordon Quantum Mechanics: Exact
Agreement between Multi-Instantons and Uniform WKB, JHEP 1509 (2015) 157,
arXiv:1507.00408[hep-th].
[188] T. Misumi, M. Nitta and N. Sakai, Non-BPS Exact Solutions and their Relation to Bions in
CPN−1 Models, JHEP 1605 (2016) 057, arXiv:1604.00839[hep-th].
[189] C. Mitschi and D. Sauzin, Divergent Series, Summability and Resurgence I: Monodromy and
Resurgence, Lec. Notes Math. 2153 (2016).
[190] L. Motl and A. Neitzke, Asymptotic Black Hole Quasinormal Frequencies, Adv. Theor. Math.
Phys. 7 (2003) 307, arXiv:hep-th/0301173.
[191] A. Mukherjee, M. Cristoforetti and L. Scorzato, Metropolis Monte Carlo Integration on the
Lefschetz Thimble: Application to a One-Plaquette Model, Phys. Rev. D88 (2013) 051502,
arXiv:1308.0233[physics.comp-ph].
– 188 –
[192] J. Nat´ario and R. Schiappa, On the Classiﬁcation of Asymptotic Quasinormal Frequencies for
d-Dimensional Black Holes and Quantum Gravity, Adv. Theor. Math. Phys. 8 (2004) 1001,
arXiv:hep-th/0411267.
[193] A. Neitzke, Greybody Factors at Large Imaginary Frequencies, arXiv:hep-th/0304080.
[194] J. Nishimura and S. Shimasaki, Combining the Complex Langevin Method and the Generalized
Lefschetz-Thimble Method, JHEP 1706 (2017) 023, arXiv:1703.09409[hep-lat].
[195] A.B. Olde Daalhuis, On Higher-Order Stokes Phenomena of an Inhomogeneous Linear Ordinary
Diﬀerential Equation, J. Comp. App. Math. 169 (2004) 235.
[196] A.B. Olde Daalhuis, Hyperasymptotics for Nonlinear ODEs I: A Riccati Equation, Proc. R. Soc.
A461 (2005) 2503.
[197] A.B. Olde Daalhuis, Hyperasymptotics for Nonlinear ODEs II: The First Painlev´e Equation and a
Second-Order Riccati Equation, Proc. R. Soc. A461 (2005) 3005.
[198] F.W.J. Olver, D.W. Lozier, R.F. Boisvert and C.W. Clark, NIST Handbook of Mathematical
Functions, Cambridge University Press (2010).
[199] S. Pasquetti and R. Schiappa, Borel and Stokes Nonperturbative Phenomena in Topological String
Theory and c = 1 Matrix Models, Ann. Henri Poincar´e 11 (2010) 351, arXiv:0907.4082[hep-th].
[200] F. Pham, Vanishing Homologies and the n Variable Saddlepoint Method, Proc. Sympos. Pure
Math. 40 (1983) 319.
[201] F. Pham, La Descente des Cols par les Onglets de Lefschetz, avec Vues sur Gauss–Manin, Syst.
Diﬀ. Singul. 130 (1985) 11.
[202] C. Pisani and E.R. Smith, Lee–Yang Zeros and Stokes Phenomenon in a Model with a Wetting
Transition, J. Stat. Phys. 72 (1993) 51.
[203] J. Polchinski, Dirichlet Branes and Ramond-Ramond Charges, Phys. Rev. Lett. 75 (1995) 4724,
arXiv:hep-th/9510017.
[204] J. P¨oschel, A Lecture on the Classical KAM Theorem, Proc. Symp. Pure Math. 69 (2001) 707,
arXiv:0908.2234[math.DS].
[205] B. Pym, Resurgence in Geometry and Physics, Lecture Notes (2016).
[206] J.G. Russo, A Note on Perturbation Series in Supersymmetric Gauge Theories, JHEP 1206
(2012) 038, arXiv:1203.5061[hep-th].
[207] J.G. Russo and M. Tierz, Quantum Phase transition in Many-Flavor Supersymmetric QED3,
Phys. Rev. D95 (2017) 031901, arXiv:1610.08527[hep-th].
[208] D. Sauzin, Resurgent Functions and Splitting Problems, Res. Inst. Math. Sci. 1493 (2006) 48,
arXiv:0706.0137[math.DS].
[209] D. Sauzin, Introduction to 1-Summability and Resurgence, in “Divergent Series, Summability and
Resurgence I: Monodromy and Resurgence”, Lec. Notes Math. 2153 (2016),
arXiv:1405.0356[math.DS].
[210] R. Schiappa and R. Vaz, The Resurgence of Instantons: Multi-Cut Stokes Phases and the
Painlev´e II Equation, Commun. Math. Phys. 330 (2014) 655, arXiv:1302.5138[hep-th].
[211] R. Schiappa and N. Wyllard, An Ar Threesome: Matrix Models, 2d CFTs and 4d N = 2 Gauge
Theories, J. Math. Phys. 51 (2010) 082304, arXiv:0911.5337[hep-th].
[212] T.M. Seara and D. Sauzin, Resumaci´o de Borel i Teoria de la Ressurg`encia, Butl. Soc. Catalana
Mat. 18 (2003) 131.
[213] M. Serone, G. Spada and G. Villadoro, Instantons from Perturbation Theory, Phys. Rev. D96
(2017) 021701, arXiv:1612.04376[hep-th].
– 189 –
[214] M. Serone, G. Spada and G. Villadoro, The Power of Perturbation Theory, JHEP 1705 (2017)
056, arXiv:1702.04148[hep-th].
[215] S.H. Shenker, The Strength of Nonperturbative Eﬀects in String Theory, in “The Large N
Expansion in Quantum Field Theory and Statistical Physics” (1990) 809.
[216] H.J. Silverstone, JWKB Connection-Formula Problem Revisited via Borel Summation, Phys. Rev.
Lett. 55 (1985) 2523.
[217] H.J. Silverstone, J.G. Harris, J. ˇC´ıˇzek and J. Paldus, Asymptotics of High-Order Perturbation
Theory for the One-Dimensional Anharmonic Oscillator by Quasisemiclassical Methods, Phys. Rev.
A32 (1985) 1965.
[218] M. Stingl, Field Theory Amplitudes as Resurgent Functions, arXiv:hep-ph/0207349.
[219] G.G. Stokes, On the Discontinuity of Arbitrary Constants which Appear in Divergent
Developments, Trans. Camb. Phil. Soc. 10 (1864) 106.
[220] M. Stone and J. Reeve, Late Terms in the Asymptotic Expansion for the Energy Levels of a
Periodic Potential, Phys. Rev. D18 (1978) 4746.
[221] T. Sulejmanpasic and M. ¨Unsal, Aspects of Perturbation Theory in Quantum Mechanics: The
BenderWu Mathematica Package, Comput. Phys. Commun. 228 (2018) 273,
arXiv:1608.08256[hep-th].
[222] Y. Tanizaki, Lefschetz-Thimble Techniques for Path Integral of Zero-Dimensional O(n) Sigma
Models, Phys. Rev. D91 (2015) 036002, arXiv:1412.1891[hep-th].
[223] Y. Tanizaki and T. Koike, Real-Time Feynman Path Integral with Picard–Lefschetz Theory and its
Applications to Quantum Tunneling, Annals Phys. 351 (2014) 250, arXiv:1406.2386[math-ph].
[224] Y. Tanizaki, H. Nishimura and K. Kashiwa, Evading the Sign Problem in the Mean-Field
Approximation through Lefschetz-Thimble Path Integral, Phys. Rev. D91 (2015) 101701,
arXiv:1504.02979[hep-th].
[225] Y. Tanizaki, H. Nishimura and J.J.M. Verbaarschot, Gradient Flows without Blow-Up for
Lefschetz Thimbles, JHEP 1710 (2017) 100, arXiv:1706.03822[hep-lat].
[226] M. Vonk, Resurgence and Topological Strings, Proc. Symp. Pure Math. 93 (2015) 221,
arXiv:1502.05711[hep-th].
[227] A. Voros, The Zeta Function of the Quartic Oscillator, Nucl. Phys. B165 (1980) 209.
[228] A. Voros, The Return of the Quartic Oscillator: The Complex WKB Method, Ann. Inst. Henri
Poincar´e 39 (1983) 211.
[229] A. Voros, R´esurgence Quantique, Ann. Inst. Fourier 43 (1993) 1509.
[230] A. Voros, Exact Quantization Condition for Anharmonic Oscillators (in One Dimension), J. Phys.
A: Math. Gen. 27 (1994) 4653.
[231] A. Voros, Aspects of Semiclassical Theory in the Presence of Classical Chaos, Prog. Theo. Phys.
Supp. 116 (1994) 17.
[232] A. Voros, Exact Resolution Method for General 1D Polynomial Schr¨odinger Equation, J. Phys. A:
Math. Gen. 32 (1999) 5993.
[233] A. Voros, Exercises in Exact Quantization, J. Phys. A: Math. Gen. 33 (2000) 7423.
[234] E. Witten, Analytic Continuation of Chern–Simons Theory, AMS/IP Stud. Adv. Math. 50 (2011)
347, arXiv:1001.2933[hep-th].
[235] E. Witten, A New Look at the Path Integral of Quantum Mechanics, Surv. Diﬀ. Geo. XV (2011)
345, arXiv:1009.6032[hep-th].
– 190 –
[236] M. Yamazaki and K. Yonekura, From 4d Yang–Mills to 2d CPN−1 Model: IR Problem and
Conﬁnement at Weak Coupling, JHEP 1707 (2017) 088, arXiv:1704.05852[hep-th].
[237] J. Zinn-Justin, Expansion Around Instantons in Quantum Mechanics, J. Math. Phys. 22 (1981)
511.
[238] J. Zinn-Justin, Perturbation Series at Large Orders in Quantum Mechanics and Field Theories:
Application to the Problem of Resummation, Phys. Rept. 70 (1981) 109.
[239] J. Zinn-Justin, Multi-Instanton Contributions in Quantum Mechanics, Nucl. Phys. B192 (1981)
125.
[240] J. Zinn-Justin, Multi-Instanton Contributions in Quantum Mechanics 2, Nucl. Phys. B218 (1983)
333.
[241] J. Zinn-Justin, Instantons in Quantum Mechanics: Numerical Evidence for a Conjecture, J. Math.
Phys. 25 (1984) 549.
[242] J. Zinn-Justin, From Multi-Instantons to Exact Results, Ann. Inst. Fourier 53 (2003) 1259.
[243] J. Zinn-Justin and U.D. Jentschura, Multi-Instantons and Exact Results I: Conjectures, WKB
Expansions, and Instanton Interactions, Annals Phys. 313 (2004) 197, arXiv:quant-ph/0501136.
[244] J. Zinn-Justin and U.D. Jentschura, Multi-Instantons and Exact Results II: Speciﬁc Cases,
Higher-Order Eﬀects, and Numerical Calculations, Annals Phys. 313 (2004) 269,
arXiv:quant-ph/0501137.
– 191 –
