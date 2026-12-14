---
doc_id: arxiv-hep-th-0002245v3
doc_title: "Local BRST cohomology in gauge theories"
section_id: sec-019-chunks-96-100
section_title: "chunk of 120 liness 96-100"
pages: 96-100
source_file: 0002245v3.pdf.txt
source_sha256: be719287c2bcfc85
toc_source: none (split by chunk of 120 lines, agent manual ingest)
text_source: supplied-text
doc_brief: "Local BRST cohomology in gauge theories — 21 sections: chunk of 120 liness 1-5; chunk of 120 liness 6-10; chunk of 120 liness 11-15"
---
0 ∼ P(θ(C), x)
H
∗,1
(s|d, Ω) : ω
1 ∼ [Q]1 + dxµPµ(θ(C), x)
H
∗,2
(s|d, Ω) : ω
2 ∼ [Q]2 + dxµ
dxνPµν(θ(C), x)
H
∗,3
(s|d, Ω) : ω
3 ∼ [Q]3
(14.9)
131

where one can assume that dxµPµ(θ(C), x) and dxµdxνPµν (θ(C), x) are not dx-closed
because otherwise they are trivial by the arguments given above. For the same
reason every contribution d
3xP(θ(C), x) to ω3
is trivial (it is a volume form and thus
automatically dx-closed) and has therefore not been written in (14.9).
14.3 BRST cohomology in the case of Poincar´e invariant
forms
This case is easy. By Eq. (14.4), all nontrivial bottom forms that can appear in case
II are either 0-forms Q(θ(C)) or volume-forms d
3xP(θ(C)). We know already that
the former can be lifted to the above Poincar´e-invariant solutions [Q]
1
, [Q]
2 and [Q]3
.
Hence, we only need to discuss the volume-forms d
3xP(θ(C)). They are nontrivial in
case II, in contrast to case I, except for the banal case that P(θ) vanishes identically.
Indeed, assume that d
3xP(θ(C)) is trivial, i.e., that d3xP(θ(C)) = sη3 +dη2 for some
Poincar´e-invariant local forms η3 and η2. The latter equation has to hold identically
in all the fields, antifields and their derivatives. In particular, it must therefore be
fulfilled when we set all fields, antifields and their derivatives equal to zero except
for the undifferentiated ghosts. This yields an equation P(θ(C)) = sh(C) since η2
does not involve x
µ
in case II (in contrast to case I). By the Lie algebra cohomology,
P(θ(C)) = sh(C) implies P(θ(C)) = 0, see Section 8. Hence, in the space of Poincar´einvariant local forms, no nonvanishing volume-form d
3xP(θ(C)) is trivial and the
general solution of the consistency condition reads
Case II: H
∗,0
(s|d, Ω) : ω
0 ∼ [Q]0
H
∗,1
(s|d, Ω) : ω
1 ∼ [Q]1
H
∗,2
(s|d, Ω) : ω
2 ∼ [Q]2
H
∗,3
(s|d, Ω) : ω
3 ∼ [Q]3 + d3xP(θ(C)). (14.10)
Antifield dependence. [Q]
2 and [Q]3
contain antifields. This antifield dependence
can actually be removed by the addition of trivial solutions, except when Q(θ(C))
contains abelian ghosts. For instance, consider a θr(C) = −
1
3
eTr(C
3
) with m(r) = 2.
We know that this θr(C) can be completed to qr(C, F ˜ ) = Tr[CF˜ −
1
3
eC˜3], C˜ = C +A,
which satisfies (s+d)qr(C, F ˜ ) = 0 in 3 dimensions, see subsection 10.6. The solutions
arising from qr(C, F ˜ ) do not involve antifields and are indeed equivalent to those
obtained from θr(C) = −
1
3
eTr(C
3
). Namely one has
Tr(CF˜ −
1
3
e C˜3) = −
1
3
e Tr(C
3
) + (s + d)Tr(C ⋆ A ˜ ∗ + C ⋆ C ˜ ∗)
where ⋆A∗ = ⋆A∗ITI , ⋆C∗ = ⋆C∗ITI . Analogous statements apply to all θr(C) with
m(r) > 1 and thus to all polynomials thereof. In particular, when the gauge group is
semisimple, all [Q]
p
can be replaced by antifield independent representatives arising
from polynomials Q(q(C, F ˜ )). It is then obvious that (14.9) and (14.10) reproduce
theorem 11.1 when the gauge group is semisimple: in the notation of theorem 11.1,
one gets solutions B1, B2 and B3 given by the 1-, 2- and 3-forms in Q(q(C, F ˜ )), and
132

solutions I
α
(x, dx)Θα given by P(θ(C), x), dxµPµ(θ(C), x) and dxµdxνPµν (θ(C), x)
in case I, and by [Q]
0 and d3xP(θ(C)) in case II respectively. In particular there
are no solutions V∆α when the gauge group is semisimple case because there are no
nontrivial Noether currents at all in that case. The latter statement follows directly
from the results, because H−1,3(s|d, Ω) is empty when the gauge group is semisimple.
In contrast, the antifield dependence cannot be completely removed when
Q(θr(C)) contains abelian ghosts (recall that the abelian ghosts coincide with those
θr(C) which m(r) = 1). For instance, the abelian C
I
satisfy (s + d)C
I = 0 and provide thus solutions to the descent equations by themselves. The 3-form solution in an
abelian C
I
is d
3xC∗
I
. This is a nontrivial solution because it is also a nontrivial representative of H3
2
(δ|d, Ω), see Section 6. Since it is a nontrivial solution with negative
ghost number, it is impossible to make it antifield independent.
14.4 Examples
Let us finally spell out the results for Hg,3(s|d, Ω), g ≤ 1, when the gauge group is
either simple and compact, or purely abelian. The generalization to a general gauge
group (product of abelian factors times a semi-simple group) is straightforward.
Simple compact gauge group. In this case Hg,3(s|d, Ω) vanishes for g < 0 and
g = 1, while H0,3(s|d, Ω) is one-dimensional and represented by the 3-form ω
0,3
contained in −
1
3
eTr(C
3
) (both in case I and II),
Hg,3(s|d, Ω) = 0 for g < 0 and g = 1, (14.11)
ω
0,3 = −eTr[ 1
3A3 + (CA + AC) ⋆ A∗ + C
2 ⋆ C∗
] . (14.12)
Purely abelian gauge group. In this case we have Q(θ(C)) ≡ fI1...IkC
I1
· · · C
Ik
where fI1...Ikare arbitrary constant antisymmetric coefficients. In case I, this yields
the following nontrivial representatives of Hg,3(s|d, Ω) for g = −2, . . ., 1:
ω
−2,3 = fI ⋆ C∗I
ω
−1,3 = 2fIJ (AI
⋆ AJ + C
I
⋆ C∗J)
ω
0,3 = fIJK(AIAJAK + 6CIAJ
⋆ A∗K + 3C
ICJ
⋆ C∗K)
ω
1,3 = fIJKLCI
(4A
JAKAL + 12CJAK ⋆ A∗L + 4CJCK ⋆ C∗L
). (14.13)
In case II one gets in addition representatives of H0,3(s|d, Ω) and H1,3(s|d, Ω) given
by the volume element d
3x and by d3xaICI
respectively (with aI arbitrary constant
coefficients).
133

15 References for other gauge theories
In this section, we give references to works where the previous algebraic techniques
have been used to find the general solution of the consistency condition with antifields
included (and for the BRST differential associated with gauge symmetries) in other
field theoretical contexts.
Some aspects of local BRST cohomology for the Stueckelberg model are investigated in [95]. The general solution of the Wess-Zumino consistency condition for
gauged non-linear σ-models is discussed in [141, 143].
Cohomological techniques (Poincar´e lemma, BRST cohomology) have been recently analyzed on the lattice in [173, 112, 196].
Algebraic aspects of gravitational anomalies [2] are discussed in [18, 38, 166, 57,
187, 93]. The general solution of the consistency condition without antifields is given
in [64]; this work is extended to include the antifields in spacetime dimensions strictly
greater than two in [25], where again, the cohomology of the Koszul-Tate differential
is found to play a crucial rˆole.
In 2 spacetime dimensions, these groups have been analyzed in the context of the
(bosonic) string world sheet action coupled to backgrounds in [42, 44, 49, 226, 15, 16,
73, 198, 53]. Complete results, with the antifields included, are derived in [67, 68, 70].
Algebraic results on the Weyl anomaly [74, 79, 81] may be found in [56, 58].
Algebraic aspects of the consistency condition for N = 1 supergravity in 4 dimensions have been discussed in [59, 43, 66, 183]. The complete treatment, with antifields
included, is given in [69].
For p-form gauge theories, the local BRST cohomology groups without antifields
have been investigated in [39] and more recently, with antifields, in [139, 138, 213,
140, 113, 142, 160].
134

Acknowledgements
We acknowledge discussions with many colleagues in various stages of development
of this work, especially Jos´e de Azc´arraga, Norbert Dragon, Michel Dubois-Violette,
Jean Fisch, Maximilian Kreuzer, Sergei Kuzenko, Christiane Schomblond, Jim Stasheff, Raymond Stora, Michel Talon, Claudio Teitelboim, Jan-Willem van Holten,
Claude Viallet and Steven Weinberg. G.B. is Scientific Research Worker of the “Fonds
National Belge de la Recherche Scientific”. He also acknowledges the hospitality of
the Department of Theoretical Physics of the University of Valencia. The work of
G.B. and M.H. is supported in part by the “Actions de Recherche Concert´ees” of
the “Direction de la Recherche Scientifique - Communaut´e Fran¸caise de Belgique”,
by IISN - Belgium (convention 4.4505.86) and by Proyectos FONDECYT 1970151
and 7960001 (Chile). The work of F.B. was supported by the Deutsche Forschungsgemeinschaft through a Habilitation grant.
135

References
[1] M. Alexandrov, M. Kontsevich, A. Schwartz and O. Zaboronsky, “The Geometry of the Master equation and Topological Quantum Field Theory,” Int. J.
Mod. Phys. A12 (1997) 1405 hep-th/9502010.
[2] L. Alvarez-Gaum´e and E. Witten, “Gravitational Anomalies,” Nucl. Phys.
B234 (1984) 269.
[3] S.C. Anco, “New spin-one gauge theory in three dimensions,” J. Math. Phys.
36 (1995) 6553.
[4] S.C. Anco, “Novel generalization of three-dimensional Yang-Mills theory,” J.
Math. Phys. 38 (1997) 3399.
[5] I.M. Anderson and T. Duchamp, “On the existence of global variational principles,” Amer. J. Math. 102 (1980) 781.
[6] I.M. Anderson, “Introduction to the Variational Bicomplex,” Cont. Math. 132
(1992) 51.
[7] D. Anselmi, “Removal of divergences with the Batalin-Vilkovisky formalism,”
Class. Quant. Grav. 11 (1994) 2181.
[8] D. Anselmi, “More on the subtraction algorithm,” Class. Quant. Grav. 12
(1995) 319 hep-th/9407023.
[9] R. Arnowitt and S. Deser, “Interaction between Gauge Vector Fields,” Nucl.
Phys. 49 (1963) 133.
[10] J.A. de Azc´arraga and J.M. Izquierdo, “Lie groups, Lie algebras, cohomology
and applications in physics,” Cambridge Monographs on Mathematical Physics
(Cambridge University Press 1995).
[11] G. Bandelloni, A. Blasi, C. Becchi and R. Collina, “Nonsemisimple Gauge
Models: 1. Classical Theory And The Properties Of Ghost States,” Ann. Inst.
Henri Poincar´e Phys. Theor. 28 (1978) 225.
[12] G. Bandelloni, A. Blasi, C. Becchi and R. Collina, “Nonsemisimple Gauge
Models: 2. Renormalization,” Ann. Inst. Henri Poincar´e Phys. Theor. 28 (1978)
255.
[13] G. Bandelloni, “Yang-Mills Cohomology In Four-Dimensions,” J. Math. Phys.
27 (1986) 2551.
[14] G. Bandelloni, “Nonpolynomial Yang-Mills Local Cohomology,” J. Math. Phys.
28 (1987) 2775.
[15] G. Bandelloni and S. Lazzarini, “Diffeomorphism cohomology in Beltrami
parametrization,” J. Math. Phys. 34 (1993) 5413.
[16] G. Bandelloni and S. Lazzarini, “Diffeomorphism cohomology in Beltrami
parametrization. 2: The 1 forms,” J. Math. Phys. 36 (1995) 1 [hep-th/9410190].
[17] W.A. Bardeen, “Anomalous Ward Identities In Spinor Field Theories,” Phys.
Rev. 184 (1969) 1848.
136

[18] W. A. Bardeen and B. Zumino, “Consistent And Covariant Anomalies In Gauge
And Gravitational Theories,” Nucl. Phys. B244 (1984) 421.
[19] G. Barnich and M. Henneaux, “Consistent couplings between fields with a gauge
freedom and deformations of the master equation,” Phys. Lett. B311 (1993)
123 [hep-th/9304057].
[20] G. Barnich, M. Henneaux and R. Tatar, “Consistent interactions between gauge
fields and local BRST cohomology: The Example of Yang-Mills models,” Int.
J. Mod. Phys. D3 (1994) 139 [hep-th/9307155].
[21] G. Barnich and M. Henneaux, “Renormalization of gauge invariant operators
and anomalies in Yang-Mills theory,” Phys. Rev. Lett. 72 (1994) 1588 [hepth/9312206].
[22] G. Barnich, F. Brandt and M. Henneaux, “Conserved currents and gauge invariance in Yang-Mills theory,” Phys. Lett. B346 (1995) 81 hep-th/9411202.
[23] G. Barnich, F. Brandt and M. Henneaux, “Local BRST cohomology in the
antifield formalism. I. General theorems,” Commun. Math. Phys. 174 (1995)
57 [hep-th/9405109].
[24] G. Barnich, F. Brandt and M. Henneaux, “Local BRST cohomology in the antifield formalism. II. Application to Yang-Mills theory,” Commun. Math. Phys.
174 (1995) 93 [hep-th/9405194].
[25] G. Barnich, F. Brandt and M. Henneaux, “Local BRST cohomology in Einstein
Yang-Mills theory,” Nucl. Phys. B455 (1995) 357 [hep-th/9505173].
[26] G. Barnich, M. Henneaux, T. Hurth and K. Skenderis, “Cohomological analysis
of gauged-fixed gauge theories,” hep-th/9910201, to appear in Phys. Lett. B.
[27] I.A. Batalin and G.A. Vilkovisky, “Relativistic S Matrix Of Dynamical Systems
With Boson And Fermion Constraints,” Phys. Lett. 69B (1977) 309.
[28] I.A. Batalin and G.A. Vilkovisky, “Gauge Algebra And Quantization,” Phys.
Lett. 102B (1981) 27.
[29] I.A. Batalin and G. A. Vilkovisky, “Feynman Rules For Reducible Gauge Theories,” Phys. Lett. B120 (1983) 166.
[30] I.A. Batalin and G.A. Vilkovisky, “Quantization Of Gauge Theories With Linearly Dependent Generators,” Phys. Rev. D28 (1983) 2567.
[31] I.A. Batalin and E.S. Fradkin, “A Generalized Canonical Formalism And Quantization Of Reducible Gauge Theories,” Phys. Lett. 122B (1983) 157.
[32] I.A. Batalin and G.A. Vilkovisky, “Closure Of The Gauge Algebra, Generalized
Lie Equations And Feynman Rules,” Nucl. Phys. B234 (1984) 106.
[33] I.A. Batalin and G.A. Vilkovisky, “Existence Theorem For Gauge Algebra,” J.
Math. Phys. 26 (1985) 172.
[34] I.A. Batalin, P.M. Lavrov and I.V. Tyutin, “Remarks on the Sp(2) covariant
Lagrangian quantization of gauge theories,” J. Math. Phys. 32 (1991) 2513.
137

[35] I.A. Batalin, K. Bering and P.H. Damgaard, “Gauge independence of the Lagrangian path integral in a higher-order formalism,” Phys. Lett. B389 (1996)
673 [hep-th/9609037].
[36] I. Batalin and R. Marnelius, “General quantum antibrackets,” hep-th/9905083.
[37] I. Batalin and R. Marnelius, “Open group transformations within the Sp(2)-
formalism,” hep-th/9909223.
[38] L. Baulieu and J. Thierry-Mieg, “Algebraic Structure Of Quantum Gravity And
The Classification Of The Gravitational Anomalies,” Phys. Lett. B145 (1984)
53.
[39] L. Baulieu, “Algebraic Construction Of Gauge Invariant Theories,” PARLPTHE 84/4 Based on lectures given at Carg`ese Summer School: Particles
and Fields, Carg`ese, France, Jul 6-22, 1983.
[40] L. Baulieu, “Anomalies And Gauge Symmetry,” Nucl. Phys. B241 (1984) 557.
[41] L. Baulieu, “Perturbative Gauge Theories,” Phys. Rept. 129 (1985) 1.
[42] L. Baulieu, C. Becchi and R. Stora, “On The Covariant Quantization Of The
Free Bosonic String,” Phys. Lett. B180 (1986) 55.
[43] L. Baulieu, M. Bellon and R. Grimm, “BRS Symmetry Of Supergravity In
Superspace And Its Projection To Component Formalism,” Nucl. Phys. B294
(1987) 279.
[44] L. Baulieu and M. Bellon, “Beltrami Parametrization And String Theory,”
Phys. Lett. B196 (1987) 142.
[45] C. Becchi, A. Rouet and R. Stora, “The Abelian Higgs-Kibble Model. Unitarity
Of The S Operator,” Phys. Lett. B52 (1974) 344.
[46] C. Becchi, A. Rouet and R. Stora, “Renormalization Of The Abelian HiggsKibble Model,” Commun. Math. Phys. 42 (1975) 127.
[47] C. Becchi, A. Rouet and R. Stora, “Renormalization Of Gauge Theories,” Annals Phys. 98 (1976) 287.
[48] C. Becchi, A. Rouet and R. Stora, “Renormalizable Theories With Symmetry Breaking”, in “Field Theory Quantization and Statistical Physics”, E.
Tirapegui ed., Reidel, Dordrecht 1981 (preprint dated 1975).
[49] C. Becchi, “On The Covariant Quantization Of The Free String: The Conformal
Structure,” Nucl. Phys. B304 (1988) 513.
[50] F.A. Berends, G.J. Burgers and H. van Dam, “On The Theoretical Problems
In Constructing Interactions Involving Higher Spin Massless Particles,” Nucl.
Phys. B260 (1985) 295.
[51] K. Bering, P. H. Damgaard and J. Alfaro, “Algebra of Higher Antibrackets,”
Nucl. Phys. B478 (1996) 459 [hep-th/9604027].
[52] R.A. Bertlmann, “Anomalies in quantum field theory,” Oxford, UK: Clarendon
(1996) 566 p. (International series of monographs on physics: 91).
138

[53] P. A. Blaga, L. Tˇataru and I. V. Vancea, “BRST cohomology for 2D gravity,”
Rom. J. Phys. 40 (1995) 773 [hep-th/9504037].
[54] G. Bonneau, “Some Fundamental But Elementary Facts On Renormalization
And Regularization: A Critical Review Of The Eighties,” Int. J. Mod. Phys.
A5 (1990) 3831.
[55] L. Bonora and P. Cotta-Ramusino, “Some Remarks On BRS Transformations,
Anomalies And The Cohomology Of The Lie Algebra Of The Group Of Gauge
Transformations,” Commun. Math. Phys. 87 (1983) 589.
[56] L. Bonora, P. Cotta-Ramusino and C. Reina, “Conformal Anomaly And Cohomology,” Phys. Lett. B126 (1983) 305.
[57] L. Bonora, P. Pasti and M. Tonin, “The Anomaly Structure Of Theories With
External Gravity,” J. Math. Phys. 27 (1986) 2259.
[58] L. Bonora, P. Pasti and M. Bregola, “Weyl Cocycles,” Class. Quant. Grav. 3
(1986) 635.
[59] L. Bonora, P. Pasti and M. Tonin, “The Chiral Anomaly In Supersymmetric
Gauge Theories Coupled To Supergravity,” Phys. Lett. B167 (1986) 191.
[60] N. Bourbaki, “Groupes et alg`ebres de Lie I,” (Hermann, Paris 1960).
[61] F. Brandt, N. Dragon and M. Kreuzer, “All Consistent Yang-Mills Anomalies,”
Phys. Lett. B231 (1989) 263.
[62] F. Brandt, N. Dragon and M. Kreuzer, “Completeness And Nontriviality Of
The Solutions Of The Consistency Conditions,” Nucl. Phys. B332 (1990) 224.
[63] F. Brandt, N. Dragon and M. Kreuzer, “Lie Algebra Cohomology,” Nucl. Phys.
B332 (1990) 250.
[64] F. Brandt, N. Dragon and M. Kreuzer, “The Gravitational Anomalies,” Nucl.
Phys. B340 (1990) 187.
[65] F. Brandt, “Antifield dependence of anomalies,” Phys. Lett. B320 (1994) 57
[hep-th/9310080].
[66] F. Brandt, “Anomaly candidates and invariants of D = 4, N=1 supergravity
theories,” Class. Quant. Grav. 11 (1994) 849 [hep-th/9306054].
[67] F. Brandt, W. Troost and A. Van Proeyen, “The BRST–antibracket cohomology of 2d gravity,” Nucl. Phys. B464 (1996) 353 [hep-th/9509035].
[68] F. Brandt, W. Troost and A. Van Proeyen, “Background charges and consistent
continuous deformations of 2d gravity theories,” Phys. Lett. B374 (1996) 31
[hep-th/9510195].
[69] F. Brandt, “Local BRST cohomology in minimal D = 4, N = 1 supergravity,”
Annals Phys. 259 (1997) 253 [hep-th/9609192].
[70] F. Brandt, J. Gomis and J. Sim´on, “Cohomological analysis of bosonic D-strings
and 2d sigma models coupled to abelian gauge fields,” Nucl. Phys. B523 (1998)
623 [hep-th/9712125].
139

[71] A.D. Browning and D. McMullan, “The Batalin, Fradkin, And Vilkovisky Formalism For Higher Order Theories,” J. Math. Phys. 28 (1987) 438.
[72] R.L. Bryant and P.A. Griffiths, “Characteristic Cohomology Of Differential
Systems I: General Theory,” J. Am. Math. Soc. 8 (1995) 507.
[73] I. L. Buchbinder, B. R. Mistchuk and V. D. Pershin, “BRST - BFV analysis of
anomalies in bosonic string theory interacting with background gravitational
field,” Phys. Lett. B353 (1995) 457 [hep-th/9502087].
[74] D. M. Capper and M. J. Duff, “Trace Anomalies In Dimensional Regularization,” Nuovo Cim. 23A (1974) 173.
[75] M. Carvalho, L. C. Vilar, C. A. Sasaki and S. P. Sorella, “BRS Cohomology
of Zero Curvature Systems I. The Complete Ladder Case,” J. Math. Phys. 37
(1996) 5310 [hep-th/9509047].
[76] C. Chevalley and S. Eilenberg, “Cohomology theory of Lie groups and Lie
algebras,” Trans. Amer. Math. Soc. 63 (1948) 85.
[77] J.C. Collins, “Renormalization. An Introduction To Renormalization, The
Renormalization Group, And The Operator Product Expansion,” Cambridge,
Uk: Univ. Pr. ( 1984) 380p, chapter 12.6.
[78] J.C. Collins and R.J. Scalise, “The Renormalization of Composite Operators in
Yang-Mills Theories using General Covariant Gauge,” Phys. Rev. D50 (1994)
4117 [hep-ph/9403231].
[79] S. Deser, M. J. Duff and C. J. Isham, “Nonlocal Conformal Anomalies,” Nucl.
Phys. B111 (1976) 45.
[80] S. Deser, R. Jackiw and S. Templeton, “Three-Dimensional Massive Gauge
Theories,” Phys. Rev. Lett. 48 (1982) 975.
[81] S. Deser and A. Schwimmer, “Geometric classification of conformal anomalies
in arbitrary dimensions,” Phys. Lett. B309 (1993) 279 [hep-th/9302047].
[82] M. De Wilde, “On the Local Chevalley Cohomology of the Dynamical Lie
algebra of a Symplectic Manifold,” Lett. Math. Phys. 5 (1981) 351.
[83] B. de Wit and J.W. van Holten, “Covariant Quantization Of Gauge Theories
With Open Gauge Algebra,” Phys. Lett. 79B (1978) 389.
[84] B.S. DeWitt, “Quantum Theory of Gravity. II. The Manifestly Covariant Theory,” Phys. Rev. 162 (1967) 1195.
[85] L.A. Dickey, “On Exactness of the Variational Bicomplex”, Cont. Math. 132
(1992) 307.
[86] J.A. Dixon and J.C. Taylor, “Renormalization of Wilson Operators in Gauge
Theories”, Nucl. Phys. B78 (1974) 552.
[87] J.A. Dixon, “Field Redefinition And Renormalization In Gauge Theories,”
Nucl. Phys. B99 (1975) 420.
[88] J.A. Dixon, “Cohomology And Renormalization Of Gauge Theories. 1,” unpublished preprint.
140

[89] J.A. Dixon, “Cohomology And Renormalization Of Gauge Theories. 2,”
HUTMP 78/B64.
[90] W.S. Deans and J.A. Dixon, “Theory Of Gauge Invariant Operators: Their
Renormalization And S Matrix Elements,” Phys. Rev. D18 (1978) 1113.
[91] J. Dixon and M. Ramon Medrano, “Anomalies of higher-dimension composite
fields,” Phys. Rev. D22 (1980) 429.
[92] J.A. Dixon, “Calculation of BRS cohomology with spectral sequences,” Commun. Math. Phys. 139 (1991) 495.
[93] N. Dragon, “Regular gravitational Lagrangians,” Phys. Lett. B276 (1992) 31.
[94] N. Dragon, “BRS Symmetry and Cohomology,” Lectures given at First National
Summer School for Graduate Students, Saalburg 1995, hep-th/9602163.
[95] N. Dragon, T. Hurth and P. van Nieuwenhuizen, “Polynomial form of
the Stueckelberg model,” Nucl. Phys. Proc. Suppl. 56B (1997) 318 [hepth/9703017].
[96] M. Dubois-Violette, M. Talon and C.M. Viallet, “New Results On BRS Cohomology In Gauge Theory,” Phys. Lett. 158B (1985) 231.
[97] M. Dubois-Violette, M. Talon and C.M. Viallet, “BRS Algebras: Analysis Of
The Consistency Equations In Gauge Theory,” Commun. Math. Phys. 102
(1985) 105.
[98] M. Dubois-Violette, M. Talon and C.M. Viallet, “Anomalous Terms In Gauge
Theory: Relevance Of The Structure Group,” Ann. Inst. Henri Poincar´e Phys.
Theor. 44 (1986) 103.
[99] M. Dubois-Violette, “Syst`emes dynamiques contraints: l’approche homologique,” Ann. Inst. Fourier 37 (1987) 45.
[100] M. Dubois-Violette, M. Henneaux, M. Talon and C. Viallet, “Some results on
local cohomologies in field theory,” Phys. Lett. B267 (1991) 81.
[101] M. Dubois-Violette, M. Henneaux, M. Talon and C. Viallet, “General solution
of the consistency equation,” Phys. Lett. B289 (1992) 361 [hep-th/9206106].
[102] L.D. Faddeev and V.N. Popov, “Feynman Diagrams For The Yang-Mills Field,”
Phys. Lett. B25 (1967) 29.
[103] R. Ferrari and P.A. Grassi, “Constructive algebraic renormalization of the
Abelian Higgs-Kibble model,” Phys. Rev. D60 (1999) 065010 [hep-th/9807191].
[104] R.P. Feynman, “Quantum Theory Of Gravitation,” Acta Phys. Polon. 24
(1963) 697.
[105] J. Fisch, M. Henneaux, J. Stasheff and C. Teitelboim, “Existence, Uniqueness
And Cohomology Of The Classical BRST Charge With Ghosts Of Ghosts,”
Commun. Math. Phys. 120 (1989) 379.
[106] J.M.L. Fisch and M. Henneaux, “Homological Perturbation Theory And The
Algebraic Structure Of The Antifield - Antibracket Formalism For Gauge Theories,” Commun. Math. Phys. 128 (1990) 627.
141

[107] E.S. Fradkin and G.A. Vilkovisky, “Quantization Of Relativistic Systems With
Constraints,” Phys. Lett. B55 (1975) 224.
[108] E. S. Fradkin and M. A. Vasilev, “Hamiltonian Formalism, Quantization And
S Matrix For Supergravity,” Phys. Lett. B72 (1977) 70.
[109] E.S. Fradkin and G.A. Vilkovisky, “Quantization Of Relativistic Systems With
Constraints: Equivalence Of Canonical And Covariant Formalisms In Quantum
Theory Of Gravitational Field,” CERN-TH-2332.
[110] E.S. Fradkin and T.E. Fradkina, “Quantization Of Relativistic Systems With
Boson And Fermion First And Second Class Constraints,” Phys. Lett. 72B
(1978) 343.
[111] D.Z. Freedman and P.K. Townsend, “Antisymmetric Tensor Gauge Theories
And Nonlinear Sigma Models,” Nucl. Phys. B177 (1981) 282.
[112] T. Fujiwara, H. Suzuki and K. Wu, “Non-commutative differential calculus and
the axial anomaly in Abelian lattice gauge theories,” hep-lat/9906015.
[113] J.A. Garcia and B. Knaepen, “Couplings between generalized gauge fields,”
Phys. Lett. B441 (1998) 198 [hep-th/9807016].
[114] I.M. Gel’fand and I.Ya. Dorfman, “Hamiltonian operators and associated algebraic structures,” Funct. Anal. Appl. 13 (1979) 174.
[115] H. Georgi, “Thoughts on effective field theory,” Nucl. Phys. Proc. Suppl. 29BC
(1992) 1.
[116] B. Geyer, P. M. Lavrov and D. M¨ulsch, “OSp(1,2)-covariant Lagrangian quantization of reducible massive gauge theories,” J. Math. Phys. 40 (1999) 6189
[hep-th/9806117].
[117] J. Gomis, J. Par´ıs and S. Samuel, “Antibracket, antifields and gauge theory
quantization,” Phys. Rept. 259 (1995) 1 [hep-th/9412228].
[118] J. Gomis and J. Par´ıs, “Perturbation theory and locality in the field - antifield
formalism,” J. Math. Phys. 34 (1993) 2132.
[119] J. Gomis and S. Weinberg, “Are Nonrenormalizable Gauge Theories Renormalizable?,” Nucl. Phys. B469 (1996) 473 [hep-th/9510087].
[120] P.A. Grassi, T. Hurth and M. Steinhauser, “Practical algebraic renormalization,” hep-ph/9907426.
[121] W. Greub, S. Halperin and R. Vanstone, “Connections, Curvature and Cohomology. Volume III: Cohomology of Principal Bundles and Homogeneous
Spaces”, Pure and Applied Mathematics. A Series of Monographs and Textbooks, vol. 47, eds. S. Eilenberg and H. Bass, (Academic Press, New York:
1976).
[122] M.A. Grigorev and P.H. Damgaard, “Superfield BRST charge and the master
action,” hep-th/9911092.
[123] M.A. Grigorev, A. M. Semikhatov and I. Y. Tipunin, “BRST formalism and
zero locus reduction,” hep-th/0001081.
142

[124] V.K.A.M. Gugenheim and J.P. May, “On the theory and applications of torsion
products,” Mem. AMS 142 (1974).
[125] V.K.A.M. Gugenheim, “On a perturbation theory for the homology of a loop
space,” J. Pure Appl. Alg. 25 (1982) 197.
[126] V.K.A.M. Gugenheim and J.D. Stasheff, “On perturbations and A∞-
structures,” Bull. Soc. Math. Belgique 38 (1986) 237.
[127] V.K.A.M. Gugenheim and L. Lambe, “Applications of perturbation theory to
differential homological algebra,” Ill. J. Math. 33 (1989) 556.
[128] V.K.A.M. Gugenheim, L. Lambe and J.D. Stasheff, “Applications of perturbation theory to differential homological algebra II,” Ill. J. Math. 34 (1990)
485.
[129] B.W. Harris and J. Smith, “Anomalous dimension of the gluon operator in pure
Yang-Mills theory,” Phys. Rev. D51 (1995) 4550 [hep-ph/9409405].
[130] M. Henneaux, “Hamiltonian Form Of The Path Integral For Theories With A
Gauge Freedom,” Phys. Rept. 126 (1985) 1.
[131] M. Henneaux and C. Teitelboim, “BRST Cohomology In Classical Mechanics,”
Commun. Math. Phys. 115 (1988) 213.
[132] M. Henneaux, “Lectures On The Antifield - BRST Formalism For Gauge Theories,” Lectures given at 20th GIFT Int. Seminar on Theoretical Physics, Jaca,
Spain, Jun 5-9, 1989, and at CECS, Santiago, Chile, June/July 1989, Nucl.
Phys. B (Proc. Suppl.) A18 (1990) 47.
[133] M. Henneaux, “Space-Time Locality of the BRST Formalism,” Commun. Math.
Phys. 140 (1991) 1.
[134] M. Henneaux and C. Teitelboim, “Quantization of gauge systems,” Princeton,
USA: Univ. Pr. (1992) 520 p.
[135] M. Henneaux, “Remarks on the renormalization of gauge invariant operators
in Yang-Mills theory,” Phys. Lett. B313 (1993) 35 [hep-th/9306101].
[136] M. Henneaux, “On The Gauge-Fixed BRST Cohomology,” Phys. Lett. B367
(1996) 163 [hep-th/9510116].
[137] M. Henneaux, “Consistent interactions between gauge fields: The cohomological approach,” Proceedings of a Conference on Secondary Calculus and Cohomological Physics, Aug 24-31, 1997, Moscow, Russia, Cont. Math. 219 (1998)
93 [hep-th/9712226].
[138] M. Henneaux, B. Knaepen and C. Schomblond, “Characteristic cohomology of p-form gauge theories,” Commun. Math. Phys. 186 (1997) 137 [hepth/9606181].
[139] M. Henneaux, B. Knaepen and C. Schomblond, “BRST cohomology of the
Chapline-Manton model,” Lett. Math. Phys. 42 (1997) 337 [hep-th/9702042].
[140] M. Henneaux and B. Knaepen, “All consistent interactions for exterior form
gauge fields,” Phys. Rev. D56 (1997) 6076 [hep-th/9706119].
143

[141] M. Henneaux and A. Wilch, “Local BRST cohomology of the gauged principal
non-linear sigma model,” Phys. Rev. D58 (1998) 025017 [hep-th/9802118].
[142] M. Henneaux and B. Knaepen, “The Wess-Zumino consistency condition for
p-form gauge theories,” Nucl. Phys. B548 (1999) 491 [hep-th/9812140].
[143] M. Henneaux and A. Wilch, “Semi-invariant terms for gauged non-linear sigmamodels,” Phys. Lett. B471 (2000) 373 [hep-th/9906121].
[144] G. Hirsch, “Sur les groups d’homologie des espaces fibr´es,” Bull. Soc. Math.
Belgique 6 (1953) 79.
[145] G. ’t Hooft, “Renormalization Of Massless Yang-Mills Fields,” Nucl. Phys. B33
(1971) 173.
[146] G. ’t Hooft, “Renormalizable Lagrangians For Massive Yang-Mills Fields,”
Nucl. Phys. B35 (1971) 167.
[147] G. ’t Hooft and M. Veltman, “Regularization And Renormalization Of Gauge
Fields,” Nucl. Phys. B44 (1972) 189.
[148] G. ’t Hooft and M. Veltman, “Combinatorics Of Gauge Fields,” Nucl. Phys.
B50 (1972) 318.
[149] P.S. Howe, U. Lindstr¨om and P. White, “Anomalies And Renormalization In
The BRST-BV Framework,” Phys. Lett. B246 (1990) 430.
[150] T. Hurth and K. Skenderis, “Quantum Noether method,” Nucl. Phys. B541
(1999) 566 hep-th/9803030.
[151] T. Hurth and K. Skenderis, “The quantum Noether condition in terms of interacting fields,” [hep-th/9811231].
[152] S.D. Joglekar and B.W. Lee, “General Theory Of Renormalization Of Gauge
Invariant Operators,” Ann. Phys. 97 (1976) 160.
[153] R.E. Kallosh, “Gauge Invariance In Supergravitation. (In Russian),” Pisma Zh.
Eksp. Teor. Fiz. 26 (1977) 575.
[154] R.E. Kallosh, “Modified Feynman Rules In Supergravity,” Nucl. Phys. B141
(1978) 141.
[155] D.B. Kaplan, “Effective field theories,” Lectures at the Seventh Summer School
in Nuclear Physics: Symmetries, (Seattle, 1995), nucl-th/9506035.
[156] H. Kluberg-Stern and J.B. Zuber, “Ward Identities And Some Clues To The
Renormalization Of Gauge Invariant Operators,” Phys. Rev. D12 (1975) 467.
[157] H. Kluberg-Stern and J.B. Zuber, “Renormalization Of Nonabelian Gauge Theories In A Background Field Gauge: 1. Green Functions,” Phys. Rev. D12
(1975) 482.
[158] H. Kluberg-Stern and J.B. Zuber, “Renormalization Of Nonabelian Gauge Theories In A Background Field Gauge. 2. Gauge Invariant Operators,” Phys. Rev.
D12 (1975) 3159.
144

[159] O.M. Khudaverdian and A.P. Nersessian, “On the geometry of the BatalinVilkovsky formalism,” Mod. Phys. Lett. A8 (1993) 2377 [hep-th/9303136].
[160] B. Knaepen, “Local BRST cohomology for p-form gauge theories,” hepth/9912021.
[161] S. Kobayashi and K. Nomizu, “Foundations of Differential Geometry. Volume
II,” John Wiley and Sons (1996), section 12.
[162] J.-L. Koszul, “Homologie et cohomologie des alg`ebres de Lie,” Bull. Soc. Math.
France 78 (1950) 65-127.
[163] Y.P. Lam, “Perturbation Lagrangian Theory For Scalar Fields: Ward-Takahasi
Identity And Current Algebra,” Phys. Rev. D6 (1972) 2145.
[164] Y.P. Lam, “Equivalence Theorem On Bogoliubov-Parasiuk-Hepp-Zimmermann
Renormalized Lagrangian Field Theories,” Phys. Rev. D7 (1973) 2943.
[165] L. Lambe and J.D. Stasheff, “Applications of perturbation theory to iterated
fibrations,” Manus. Math. 58 (1987) 363.
[166] F. Langouche, T. Sch¨ucker and R. Stora, “Gravitational Anomalies Of The
Adler-Bardeen Type,” Phys. Lett. B145 (1984) 342.
[167] P.M. Lavrov and I. V. Tyutin, “Effective Action In General Gauge Theories,”
Sov. J. Nucl. Phys. 41 (1985) 1049.
[168] B.W. Lee and J. Zinn-Justin, “Spontaneously Broken Gauge Symmetries. I.
Preliminaries,” Phys. Rev. D5 (1972) 3121.
[169] B.W. Lee and J. Zinn-Justin, “Spontaneously Broken Gauge Symmetries. II.
Perturbation Theory And Renormalization,” Phys. Rev. D5 (1972) 3137.
[170] B.W. Lee and J. Zinn-Justin, “Spontaneously Broken Gauge Symmetries. III.
Equivalence,” Phys. Rev. D5 (1972) 3155.
[171] B.W. Lee and J. Zinn-Justin, “Spontaneously Broken Gauge Symmetries. IV.
General Gauge Formulation,” Phys. Rev. D7 (1973) 1049.
[172] J.H. Lowenstein, “Differential Vertex Operations In Lagrangian Field Theory,”
Commun. Math. Phys. 24 (1971) 1.
[173] M. L¨uscher, “Topology and the axial anomaly in abelian lattice gauge theories,”
Nucl. Phys. B538 (1999) 515.
[174] J. Ma˜nes, R. Stora and B. Zumino, “Algebraic Study Of Chiral Anomalies,”
Commun. Math. Phys. 102 (1985) 157.
[175] A.V. Manohar, “Effective field theories,” Lectures at the 1996 Schladming Winter School, hep-ph/9606222.
[176] D. McMullan, “Yang-Mills Theory And The Batalin-Fradkin-Vilkovisky Formalism,” J. Math. Phys. 28 (1987) 428.
[177] C.W. Misner and J.A. Wheeler, “Classical physics as geometry: gravitation,
electromagnetism, unquantized charge and mass as properties of curved empty
space,” Ann. Phys. (N.Y.) 2 (1957) 525.
145

[178] P.J. Olver, Applications of Lie Groups to Differential Equations”, Springer,
New York: 1986.
[179] L. O’Raifeartaigh, “Group structure of gauge theories,” (Cambridge University
Press 1986).
[180] A. Pich, “Effective field theory: Course,” Talk given at Les Houches Summer
School in Theoretical Physics, Session 68: Probing the Standard Model of Particle Interactions, Les Houches, France, 28 Jul - 5 Sep 1997, hep-ph/9806303.
[181] O. Piguet and A. Rouet, “Symmetries In Perturbative Quantum Field Theory,”
Phys. Rept. 76 (1981) 1.
[182] O. Piguet and S.P. Sorella, “Algebraic renormalization: Perturbative renormalization, symmetries and anomalies,” Berlin, Germany: Springer (1995) 134 p.
(Lecture notes in physics: m28).
[183] O. Piguet and S. Wolf, “The supercurrent trace identities of the N = 1, D =
4 super-Yang-Mills theory in the Wess-Zumino gauge,” JHEP 9804 (1998) 001
[hep-th/9802027].
[184] J. Polchinski, “Effective field theory and the Fermi surface,” Lectures presented
at TASI 92, Boulder, CO, Jun 3-28, 1992. Published in Boulder TASI 92:0235-
276 [hep-th/9210046].
[185] M. Postnikov, “Le¸cons de g´eom´etrie: Groupes et alg`ebres de Lie”, (traduction
