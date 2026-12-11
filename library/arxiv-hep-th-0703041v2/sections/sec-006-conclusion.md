---
doc_id: arxiv-hep-th-0703041v2
doc_title: "Faddeev-Volkov solution of the Yang-Baxter Equation and Discrete Conformal Symmetry"
section_id: sec-006-conclusion
section_title: "Conclusion"
section_number: null
pages: 19-26
source_pdf: arxiv-hep-th-0703041v2.pdf
source_sha256: 6afbc1890e524f7c
toc_source: outline
---
In this paper we displayed some remarkable connections of th e theory of integrable quantum
systems to discrete geometry. We have shown that the Faddeev -Volkov model provides a quanti-
zation of the circle patterns and discrete conformal transf ormations associated with the discrete
Riemann mapping theorem.
The partition function of the model in the thermodynamic lim it is calculated here via the
inversion relation method. It would be interesting to verif y this result by other means (par-
ticularly, by numerical calculation) since the inversion r elation method is based on unproved
analyticity assumptions of the “minimal solution” (8). At t he moment not much else is known
about the Faddeev-Volkov model. In particular, the problem of the diagonalization of the trans-
fer matrix is not yet solved, though some important advances in the related problems in the
continuum sinh-Gordon were made in [46, 47].
Finally mention the intriguing relation of the Faddeev-Vol kov model with the hyperbolic
geometry discussed in the Appendix A. The solution (6) is con structed from the non-compact
quantum dilogarithm (4). Note, that there exist another sol ution of Yang-Baxter equation
connected to this dilogarithm [48]. The latter is related to the link invariants [49] which are
also connected with hyperbolic geometry, particularly, to the volumes of hyperbolic 3-manifolds
[50, 51]. It would be interesting to understand these connec tions further.
Acknowledgements The authors would like to thank L.D.Faddeev, A.Yu.Volkov,
M.T.Batchelor, M.Bortz and X.-W.Guan, R.M.Kashaev, E.K.S klyanin and A.B.Zamolodchikov
for interesting discussions. Special thanks to A.Bobenko a nd B.Springborn for introducing us
to a beautiful world of circle patterns.
Appendix A. Star-triangle relation and hyperbolic geometr y
An excellent introduction into the volume calculation in hy perbolic geometry can be found
in [52, 53]. As shown in [54, 55] the action (33) has a geometri c interpretation as the volume
of a certain polyhedron in the Lobachevskii 3-space. Consid er the Poincar´ e half-space model
{x,y,z ∈ R|z > 0} of the hyperbolic 3-space with the metric ds2 = (dx2 +dy2 +dz2)/z2. In
this model hyperbolic planes are represented by hemisphere s and half-planes which intersect the
inﬁnite boundary orthogonally in circles and straight line s. Take a circle pattern (for instance,
19
the one shown in Fig. 14) and imagine it as lying in the inﬁnite boundary (the xy-plane). If we
erect hemispheres over the circles and orthogonal half-pla nes over the prolonged boundary edges
(these edges are shown by heavy solid lines in Fig. 14), we obt ain a set of hyperbolic planes which
bound a polyhedron. Most of its vertices are at inﬁnity; thes e include the circle intersection
points (in the xy-plane) and one extra point at the inﬁnite boundary — the inte rsection point
of the planes raised from the boundary edges. Obviously, thi s polyhedron can be glued from
similar shaped hyperbolic hexahedrons, shown in Fig. 17, wh ich are associated with every pair of
intersecting circles. Every such hexahedron can be split in to two tetrahedra with three vertices
at inﬁnity.
Figure 17: A hexahedron in the hyperbolic 3-space bounded by four inﬁnite ver tical planes and
two hemispheres.
In what follows we will refer to Fig. 16, which corresponds to the projection of the hexahedron
to the ideal, but simplify the notations there taking j = 1, k = 2 and denoting ϕjk,ϕkj,θjk,θ ∗
jk
byφ1,φ 2,θ,θ ∗, respectively. Note that φ1 +φ2 =θ. From (49) one has
eiφ1 = eρ1 + eρ2+iθ
eρ1 + eρ2−iθ . (A.1)
where ρi = logri. Introduce the Milnor’s Lobachevskii function
L(x) = −
∫ x
0
log |2 sinξ|dξ . (A.2)
The volume of the hexahedron in Fig. 17 is given by [54] 6
Vhexahedron(φ1,φ 2) = L(φ1
2 ) +L(φ2
2 ) = 2 L(θ
2 ) + 1
2A(θ|ρ1 −ρ2) + 1
4 (φ1 −φ2)(ρ1 −ρ2), (A.3)
6Note, that our variables φ 1, φ 2, θ correspond to 2 φ 1, 2φ 2, θ ∗ in [54].
20
where the function A(θ|ρ) is deﬁned in (29). Then, the quasi-classical action A[ρ(cl)] in (32)
(remind that it corresponds to the ﬁxed (Dirichlet) boundar y conditions) is given by
A[ρ(cl)] = 2 V (P ) − 2V (P0) −
∑
i∈Vext(G)
∑
(ij)∈star(i)
(2φij −θij) (A.4)
where V (P ) is the volume of the hyperbolic polyhedron P whose projection to the ideal is a
circle pattern with a given set of intersection angles θij and boundary radii ri = eρi. Further,
V (P0) denotes the value of this volume for the isoradial case (whe n all circles have the same
radius)
V (P0) =
∑
(ij)∈E(G)
L(θij
2 ). (A.5)
Thus, up to boundary terms the action (A.4) coincides with an “excess volume” ofP with respect
to P0. The result (23) and (24) implies that if the polyhedron P is glued from a very large
number of hexahedrons, N , this excess volume grows only as
√
N . This is not very surprising:
an arbitrary integrable circle pattern is signiﬁcantly diﬀe rent from its isoradial counterpart only
at the boundary (indeed, compare Fig. 14 and Fig. 15).
/EΘual
Figure 18: Circle patterns corresponding the star (left) and triangular sides of the Yang-Baxter
equation (42).
The star-triangle equation has the following interpretati on. The volume of the polyhedron
erected over circle pattern corresponding to the star side o f (42), shown in Fig. 18, is equal to
V⋆ = 2 L(θ1
2 ) + 2 L(θ2
2 ) + 2 L(θ3
2 ) + 1
2 A⋆[ρ(cl)
0 ,ρ 1,ρ 2,ρ 3] + boundary term (A.6)
where the action A⋆ andρ(cl)
0 are deﬁned in (43) and (46). Similarly, the volume of the poly he-
dron corresponding to the triangle side of the star-triangl e relation in Fig. 18 is given by
V△ = 2 L(π −θ1
2 ) + 2 L(π −θ2
2 ) + 2 L(π −θ3
2 ) + 1
2 A△[ρ1,ρ 2,ρ 3] + boundary term (A.7)
where A△ is deﬁned in (44). Clearly, the diﬀerence between these two vo lumes is the volume of
an ideal tetrahedron with its vertices located at the circle intersection points in Fig. 18. Indeed,
21
taking into account (45) and the fact that the boundary terms in (A.6) and (A.7) coincide, one
obtains
Vtetrahedron =V⋆ −V△ = 2 L(θ1
2 ) + 2 L(θ2
2 ) + L(θ3
2 ) − 2 L(π −θ1
2 ) − 2 L(π −θ2
2 ) − L(π −θ3
2 ).
(A.8)
Using the identity
2 L(θ
2 ) − 2 L(π −θ
2 ) = L(θ). (A.9)
one obtains
Vtetrahedron = L(θ1) + L(θ2) + L(θ3), (A.10)
which is precisely the Milnor’s formula [52] for the volume of the ideal tetrahedron. We would like
to stress that whereas the volumes V⋆ andV△ depend on the radii of the circles, their diﬀerence
does not. It depends only on the angles θ1, θ2 and θ3. In (45) this diﬀerence is absorbed into
the normalization of the edge weights. Correspondingly, th e RHS of (A.8) contains six terms,
one for each edge of the tetrahedron. Clearly, the action (A. 4) is invariant under any star-
triangle transformation since volumes of ideal tetrahedro ns will cancel out from the diﬀerence
V (P ) −V (P0).
Appendix B. Properties of the functions ϕ (z) and Φ( z).
Below we use the following notations
η = 1
2 (b +b−1), q = eiπb2
, ˜q = e−iπb− 2
, q = i exp
( iπ(b −b−1)
2(b +b−1)
)
, (B.1)
(x,q )∞
def=
∞∏
k=0
(1 −qkx) . (B.2)
The function ϕ(z). This function is deﬁned by the integral (4). It has the follow ing properties.
(a) Simple poles and zeros
poles of ϕ(z) =
{
iη + imb + inb−1, m,n ∈ Z≥0
}
,
zeros of ϕ(z) =
{
−(iη + imb + inb−1), m,n ∈ Z≥0
}
. (B.3)
(b) Functional relations
ϕ(z)ϕ(−z) = eiπz 2−iπ(1−2η2)/6 , ϕ(z − ib±1/2)
ϕ(z + ib±1/2) =
(
1 + e2πzb ± 1
)
. (B.4)
(c) Asymptotics
ϕ(z) ≃ 1, Re(z) → −∞; ϕ(z) ≃ eiπz 2−iπ(1−2η2)/6 Re(z) → +∞. (B.5)
where Im(z) is kept ﬁnite.
(d) Product representation
ϕ(z) = (−qe 2πzb ; q2)∞
(−˜qe 2πzb − 1
; ˜q 2)∞
, Imb2> 0 (B.6)
22
(e) Pentagon relation. The function ϕ(z) satisfy the following operator identity [3]
ϕ(P)ϕ(X) = ϕ(X)ϕ(P + X)ϕ(P), [P, X] = 1
2πi . (B.7)
where [ , ] denotes the commutator. It can be re-written in the matrix f orm [56, 57]
∫
R
ϕ(x +u)
ϕ(x +v) e2πiwx dx = eiπ(1+4η2)/12 −2πiw(v+iη) ϕ(u −v − iη)ϕ(w + iη)
ϕ(u −v +w − iη) , (B.8)
where the wedge of poles of ϕ(x +u) must lie in the upper half-plane, the wedge of zeros of
ϕ(x +v) must lie in the down half-plane, and the integrand must deca y when x → ±∞.
The function Φ(z). This function is deﬁned by the integral (5). It has the follow ing properties.
(i) Simple poles and zeros
poles of Φ( z) =
{
2iη + imb + inb−1, m,n ∈ Z≥0, m +n − |m −n| = 0 mod 4
}
,
zeros of Φ( z) =
{
−(2iη + imb + inb−1), m,n ∈ Z≥0, m +n − |m −n| = 0 mod 4
}
.
(B.9)
(ii) Functional relations
Φ(z) Φ( −z) = eiπz 2/2−iπ(1−8η2)/12 , Φ(z + iη)Φ(z − iη) = ϕ(z). (B.10)
(iii) Asymptotics
Φ(z) ≃ 1, z → −∞; Φ( z) ≃ eiπz 2/2−iπ(1−8η2)/12, z → +∞ . (B.11)
where Im(z) is kept ﬁnite.
(iv) Product representation
Φ(z) = (q2e2πzb ;q4)∞
(˜q 2e2πzb − 1
; ˜q 4)∞
(−qeπz/(2η);q 2)∞
(qeπz/(2η);q 2)∞
, Imb2 > 0. (B.12)
References
[1] Volkov, A. Y. Quantum Volterra model. Phys. Lett. A 167 (1992) 345–355.
[2] Faddeev, L. and Volkov, A. Y. Abelian current algebra and the Virasoro algebra on the
lattice. Phys. Lett. B 315 (1993) 311–318.
[3] Faddeev, L. Currentlike variables in massive and massle ss integrable models. In Quantum
groups and their applications in physics (Varenna, 1994) , volume 127 of Proc. Internat.
School Phys. Enrico Fermi , pages 117–135, Amsterdam, 1996. IOS.
[4] Jimbo, M., editor. Yang-Baxter equation in integrable systems , volume 10 of Advanced
Series in Mathematical Physics . World Scientiﬁc Publishing Co. Inc., Teaneck, NJ, 1989.
[5] Faddeev, L. Modular double of a quantum group. In Conf´ erence Mosh´ e Flato 1999, Vol.
I (Dijon) , volume 21 of Math. Phys. Stud , pages 149–156, Dordrecht, 2000. Kluwer Acad.
Publ.
23
[6] Faddeev, L. D., Kashaev, R. M., and Volkov, A. Y. Strongly coupled quantum discrete
Liouville theory. I. Algebraic approach and duality. Commu n. Math. Phys. 219 (2001)
199–219.
[7] Kharchev, S., Lebedev, D., and Semenov-Tian-Shansky, M . Unitary representations of
Uq(sl(2, R)), the modular double, and the multiparticle q-deformed To da chains. Commun.
Math. Phys. 225 (2002) 573–609.
[8] Volkov, A. Y. Noncommutative hypergeometry. Comm. Math . Phys. 258 (2005) 257–273.
[9] Bytsko, A. G. and Teschner, J. Quantization of models wit h non-compact quantum group
symmetry: Modular XXZ magnet and lattice sinh-Gordon model . J. Phys. A39 (2006)
12927–12981.
[10] Stephenson, K. Circle packing: a mathematical tale. No tices Amer. Math. Soc. 50 (2003)
13761388.
[11] Stephenson, K. Introduction to circle packing. The theory of discrete analyt ic functions .
Cambridge University Press, Cambridge, 2005.
[12] Thurston, W. P. Invited talk at the international symposium on the occasion o f the proof
of the Bieberbach conjecture . Purdue University, 1985.
[13] Rodin, B. and Sullivan, D. The convergence of circle pac kings to Riemann mapping. J.
Diﬀ. Geom. 26 (1987) 349360.
[14] He, Z.-X. and Schramm, O. The C ∞ convergence of hexagonal disc packings to Riemann
map. Acta Math. 180 (1998) 219245.
[15] Schramm, O. Circle patterns with the combinatorics of t he square grid. Duke Math. J. 86
(1997) 347389.
[16] Thurston, W. P. Three-dimensional geometry and topology, Vol.1 . Princeton Univ. Press,
1997.
[17] Marden, A. and Rodin, B. On Thurstons formulation and pr oof of Andreevs theorem. Lect.
Notes Math. 1435 (1990) 103115.
[18] Beardon, A. F. and Stephenson, K. The uniformization th eorem for circle packings. Indiana
Univ. Math. J. 39 (1990) 13831425.
[19] He, Z.-X. Rigidity of inﬁnite disk patterns. Ann. of Mat h. 149 (1999) 1–33.
[20] Bobenko, A. and Pinkall, U. Discrete isothermic surfac es. J. Reine Angew. Math. 475
(1996) 187–208.
[21] Nijhoﬀ, F. and Capel, H. The discrete Korteweg-de Vries e quation. Acta Appl. Math. 39
(1995) 133–158. KdV ’95 (Amsterdam, 1995).
[22] Bobenko, A. I. and Suris, Y. B. Integrable systems on qua d-graphs. Int. Math. Res. Not.
(2002) 573–611.
[23] Hirota, R. Nonlinear partial diﬀerence equations. III. Discrete sine-Gordon equation. J.
Phys. Soc. Japan 43 (1977) 2079–2086.
24
[24] Faddeev, L. and Volkov, A. Y. Hirota equation as an examp le of an integrable symplectic
map. Lett. Math. Phys. 32 (1994) 125–135.
[25] Wiegmann, P. B. and Zabrodin, A. Conformal maps and inte grable hierarchies. Comm.
Math. Phys. 213 (2000) 523–538.
[26] Hirota, R. Nonlinear partial diﬀerence equations. II. D iscrete-time Toda equation. J. Phys.
Soc. Japan 43 (1977) 2074–2078.
[27] Bobenko, A. I. and Springborn, B. A. Variational princi ples for circle patterns and Koebe’s
theorem. Trans. Amer. Math. Soc. 365 (2004) 659689.
[28] Belavin, A. A., Polyakov, A. M., and Zamolodchikov, A. B . Inﬁnite conformal symmetry
in two-dimensional quantum ﬁeld theory. Nuclear Phys. B 241 (1984) 333–380.
[29] Itzykson, C., Saleur, H., and Zuber, J.-B., editors. Conformal invariance and applications
to statistical mechanics . World Scientiﬁc Publishing Co. Inc., Teaneck, NJ, 1988.
[30] Barnes, E. W. Theory of the double gamma function. Phil. Trans. Roy. Soc. A 196 (1901)
265–388.
[31] Faddeev, L. D. and Kashaev, R. M. Quantum Dilogarithm. M od. Phys. Lett. A9 (1994)
427–434.
[32] Lukyanov, S. and Zamolodchikov, A. Exact expectation v alues of local ﬁelds in the quantum
sine-Gordon model. Nuclear Phys. B 493 (1997) 571–587.
[33] Stroganov, Y. G. A new calculation method for partition functions in some lattice models.
Phys. Lett. A 74 (1979) 116–118.
[34] Zamolodchikov, A. B. Z4-symmetric factorized S-matrix in two space-time dimensions.
Comm. Math. Phys. 69 (1979) 165–178.
[35] Baxter, R. J. The inversion relation method for some two -dimensional exactly solved models
in lattice statistics. J. Statist. Phys. 28 (1982) 1–41.
[36] Bazhanov, V. V., Mangazeev, V. V., and Sergeev, S. M. On s tar-triangle relation in the
Faddeev-Volkov model. in preparation, 2007.
[37] Baxter, R. J. Solvable eight-vertex model on an arbitra ry planar lattice. Philos. Trans.
Roy. Soc. London Ser. A 289 (1978) 315–346.
[38] Baxter, R. J. Functional relations for the order parame ters of the chiral Potts model. J.
Statist. Phys. 91 (1998) 499–524.
[39] Jones, V. On knot invariants related to some statistica l mechanical models. Paciﬁc Journal
of Mathematics 137 (1989) 311388.
[40] Tsuchiya, A. and Kanie, Y. Vertex operators in the confo rmal ﬁeld theory on P1 and
monodromy representations of the braid group. Lett. Math. P hys. 13 (1987) 303–312.
[41] Baxter, R. J. Exactly Solved Models in Statistical Mechanics . Academic Press Inc., London,
1982.
25
[42] Kenyon, R. and Schlenker, J.-M. Rhombic embeddings of p lanar quad-graphs. Trans. Amer.
Math. Soc. 357 (2005) 3443–3458 (electronic).
[43] Bazhanov, V. V. On star-triangle relation in the chiral Potts model. in preparation, 2007.
[44] Matthes, D. Convergence in discrete cauchy problems an d applications to circle patterns.
Conformal Geometry and Dynamics 9 (2005) 1–23.
[45] Bobenko, A. I., Mercat, C., and Suris, Y. B. Linear and no nlinear theories of discrete
analytic functions. Integrable structure and isomonodrom ic Green’s function. J. Reine
Angew. Math. 583 (2005) 117–161.
[46] Lukyanov, S. Finite temperature expectation values of local ﬁelds in the sinh-Gordon model.
Nuclear Phys. B 612 (2001) 391–412.
[47] Zamolodchikov, A. On the thermodynamic Bethe ansatz eq uation in the sinh-Gordon
model. J. Phys. A 39 (2006) 12863–12887.
[48] Kashaev, R. M. On the spectrum of Dehn twists in quantum T eichmueller theory. (2000).
math.qa/0008148.
[49] Hikami, K. Generalized Volume Conjecture and the A-Pol ynomials – the Neumann-Zagier
Potential Function as a Classical Limit of Quantum Invariant. arXiv.org:math.QA/0604094,
2006.
[50] Kashaev, R. M. The hyperbolic volume of knots from the qu antum dilogarithm. Lett.
Math. Phys. 39 (1997) 269.
[51] Murakami, H. and Murakami, J. The colored Jones polynom ials and the simplicial volume
of a knot. Acta Mathematica 186 (2001) 85–104.
[52] Milnor, J. Hyperbolic geometry: the ﬁrst 150 years. Bul l. Amer. Math. Soc. (N.S.) 6 (1982)
9–24.
[53] Vinberg, `E. B. Volumes of non-Euclidean polyhedra. Uspekhi Mat. Nauk 48 (1993) 17–46.
[54] Springborn, B. A. Variational principles for circle pa tterns. arXiv:math.GT/0312363, 2003.
[55] Springborn, B. A. A variational principle for weighted Delaunay triangulations and hyper-
ideal polyhedra. arXiv:math.GT/0603097, 2006.
[56] Ponsot, B. and Teschner, J. Clebsch-Gordan and Racah-W igner coeﬃcients for a continuous
series of representations of Uq(sl(2,R )). Commun. Math. Phys. 224 (2001) 613–655.
[57] Kashaev, R. M. The non-compact quantum dilogarithm and the Baxter equations.
J.Statist.Phys. 102 (2001) 923–936.
26
