---
doc_id: arxiv-1004.1435v1
doc_title: "Lattice Green functions in all dimensions-version 9/4"
section_id: sec-014-4-conclusion
section_title: "Conclusion"
section_number: 4
pages: 23-30
source_pdf: arxiv-1004.1435v1.pdf
source_sha256: 64563939c4b47f4a
toc_source: outline
doc_brief: "Lattice Green functions in all dimensions-version 9/4 — We give a systematic treatment of lattice Green functions (LGF) on the d-dimensional diamond, simple cubic, body-centred cubic and face-centred"
---
We have summarised known results for LGFs in lower dimension, and pr esent less-
well-known results for higher dimensional results. These are then c ombined to give a
cohesive view for some lattices as a function of dimensionality (for th e d-dimensional
diamond, simple-cubic and body-centred cubic lattices). For the fa ce-centred cubic
lattice, the situation is less satisfactory, though results for 2 ≤ d ≤ 5 are given, but we
cannot give an expression that holds for arbitrary dimensionality, e xcept through the
constant-term formulation.
For two dimensional lattices, the LGF can be expressed in terms of t he complete
elliptic integral K(k). For three dimensional lattices, the LGF can be expressed in
terms of products of two complete elliptic integral K(k−)K(k+), or as the square of
a 2F1 hypergeometric function or as the ﬁrst power of a 3F2 hypergeometric function.
We ﬁnd slightly simpler 3F2 representations for the diamond and f.c.c. lattices.
23
Joyce [32] also found a remarkable result in that it is possible to expre ss the LGF
for the four common three-dimensional lattices discussed above in terms of the LGF
for the two-dimensional honeycomb lattice, (7). First, deﬁne
R(ξ) = Phoney(⃗0, 3z).
The series expansion of R(ξ) has integral coeﬃcients giving the number of 2 n step
returns to the origin of a random walker on the honeycomb lattice. T hen
Pf cc(⃗0, z) ≡ ˆPf cc(⃗0, ξ) = (1 − 3ξ2)2[R(ξ)]2
where
z ≡ z(ξ) = − 12ξ2/(1 − 3ξ2)2.
For the simple-cubic lattice Joyce ﬁnds
Psc(⃗0, z) ≡ ˆPsc(⃗0, ξ) = (1 − 9ξ4)[R(ξ)]2
where
z2 ≡ z2(ξ) = 36 ξ2(1 − 9ξ2)(1 − ξ2)/(1 − 9ξ4)2.
For the b.c.c. lattice he ﬁnds
Pbcc(⃗0, z) ≡ ˆPbcc(⃗0, ξ) = (1 − 9ξ2)1/ 2(1 − ξ2)3/ 2[R(ξ)]2
where
z2 ≡ z2(ξ) = − 64ξ6/[(1 − 9ξ2)(1 − ξ2)3].
Finally for the diamond lattice Joyce gives
Pd(⃗0, z) ≡ ˆPd(⃗0, ξ) = (1 − 9ξ2)(1 − ξ2)[R(ξ)]2
where
z2 ≡ z2(ξ) = − 16ξ2/[(1 − 9ξ2)(1 − ξ2)].
For four dimensional lattices, the LGF can be expressed as an integ ral with an
integrand that is a product of an algebraic function and a product o f two complete
elliptic integrals K(k) for the s.c. lattice by combining eqns (12) and (44), giving
P4d s.c. =
∫ 1
0
K(k+)K(k−)dx√
1 − x2 ;
a similar representation can be found for the 4d b.c.c. lattice. It rem ains to be seen
whether this can be achieved for the 4d f.c.c. and diamond lattices. M ore generally,
it still remains to be seen if the results for the 4d LGFs can be presen ted in a uniﬁed
manner, as Joyce has done for the 3d lattices, as described in the p receding paragraph.
What is clear however is that the remarkable results that pertain fo r the 3-d lattices
are due to the fact that the underlying 3rd order ODE has the almos t-magical Appell
reduction property, allowing the solutions to be expressed in terms of the solutions
of an associated second-order ODE. For the 4-d LGFs, we have th e almost equally
remarkable property that the underlying ODEs are all of Calabi-Yau type. For the 5-d
24
LGFs, this beautiful property appears to be broken by the 5-d f.c .c lattice, though it
holds for the other three lattices, all of which have solutions that c an be expressed in
terms of an associated fourth order ODE.
For the d-dimensional s.c. lattice, we can write the result for arbitrary dimen sion-
ality in terms of an integral over the dth power of a modiﬁed Bessel function, given by
(38), with a corresponding result for the d-dimensional diamond lattice, given by (41).
The corresponding result for the d-dimensional b.c.c. lattice is even simpler, being
expressible in terms of a dFd−1 hypergeometric function, or more simply still we can
write the number of 2 n step returns as
( 2n
n
) d
. We have no corresponding result for the
hyper-fcc lattice.
For the two-dimensional triangular lattice, the coeﬃcients can be e xpressed in terms
of those of the honeycomb lattice, as shown in eqn (11). For the th ree-dimensional f.c.c.
lattice, the coeﬃcients can be expressed in terms of those of the d iamond lattice, as
shown in eqn (17). Unfortunately, it seems that for the 4d f.c.c. lat tice, there is no
simple expression in terms of the coeﬃcients of the 4d diamond lattice . More precisely,
we have been unable to ﬁnd one.
The number of returns has been given by a constant-term formula for all lattices,
incidentally augmenting the table in [4], and it is only this formulation that allows us
to generalise the f.c.c. lattice to arbitrary dimension. That is to say, we can write
down an expression for the number of returns of arbitrary length on any regular lattice
of d-dimensions. Unfortunately, this still leaves one with a non-trivial c omputational
problem in seeking the numerical values.
We also ﬁnd that some remarkable Ramanujan-type formulae for 1 /π involve the
coeﬃcients of the 3-dimensional diamond, s.c and b.c.c LGFs.
Acknowledgements
I would like to thank Geoﬀ Joyce for introducing me to Lattice Green F unctions ex-
actly 40 years ago when we shared an oﬃce, and Larry Glasser with w hom I have
corresponded and occasionally collaborated for many years. More recently I have ben-
eﬁted from discussions with Gert Almkvist, Richard Brak, David Broa dhurst, David
Bailey, Jon Borwein, Omar Foda, Ole Warnaar, John Zucker and Wadim Zudilin, and I
would like to thank them all. Iwan Jensen and Gary Iliev kindly helped me m anipulate
some ODEs with Maple. Signiﬁcant corrections to an earlier draft of t he manuscript
were made by Gert Almkvist, Omar Foda, Larry Glasser, Bernie Nicke l and Wadim
Zudilin, for which I am grateful. The information in footnotes 3 and 8 w as kindly
supplied by Mathew rogers and Gert Almkvist respectively. This work is supported by
the ARC through a Discovery Grant, and it is a pleasure to acknowled ge their support.
Appendix A–Yifan Yang pullback
In this appendix we discuss the notion of YY-pullback (a contraction of the eponymous
Yifan Yang pullback). In preparing this appendix we have drawn heav ily on the papers
by Almkvist [2] and by Almkvist, Van Straten and Zudilin [5]. First, reca ll the result
25
of Appell, [7], established 130 years ago, that if a 3rd order ODE can b e written as
f ′′′(x) + 3P (x)f ′′(x) + [2P 2(x) + P ′(x) + 4Q(x)]f ′(x) + [4P (x)Q(x) + 2Q′(x)]f (x) = 0 ,
(52)
then its solution can be expressed in terms of the two linearly indepen dent solutions,
g1(x) and g2(x) of the 2nd order ODE
g′′(x) + P (x)g′(x) + Q(x)g(x) = 0 . (53)
In fact
f (x) = Ag2
1(x) + Bg1(x)g2(x) + Cg 2
2(x).
Equation (52) is called the symmetric square of eqn (53). An example of the utility
of this connection can be found in [29], while another example establish es Clausen’s
formula relating the square of a certain 2F1 hypergeometric function to a 3F2 hyper-
geometric function.
Consider now a 4th order ODE satisfying the C-Y conditions describe d by eqn (32)
and the four other conditions given in Section 2.
h(iv)(x) + P (x)h′′′(x) + Q(x)h′′(x) + R(x)h′(x) + S(x)h(x) = 0 . (54)
The CY condition implies that the four linearly independent solutions h0, h 1, h 2, h 3
of (54) are as in (31). Then the six Wronskian functions
wjk = W (hj, hk) = det
( hj hk
h′
j h′
k
)
, 0 ≤ j < k ≤ 3, (55)
are not linearly independent over C. Indeed,
w03 = w12,
a condition equivalent to eqn (32). The Wronskians xwij satisfy a 5th order ODE:
u(v)(x) + ˆP (x)u(iv)(x) + ˆQ(x)u′′′(x) + ˆR(x)u′′(x) + ˆS(x)u′(x) + ˆT (x)u(x) = 0 . (56)
Let ˆw0 = xw01 and ˆw1 = xw02. Then if we construct the Wronskian of these Wron-
skians, we have
W ( ˆw0, ˆw1) = x2y2
0 exp(− 1
2
∫
P (x)dx).
This allows one to recover the solution h0 from the solutions ˆw0, ˆw1 of the ﬁfth order
equation by using
P (x) = 2
x + 2
5
ˆP (x).
Then multiplying by a suitable factor we get the Yifan-Yang pullback:
˜y(x) = x5/ 2√
W ( ˆw0, ˆw1) exp(− 1
5
∫
ˆP (x)dx).
The motivation for this is given in [2], but the point is that the YY-pullba ck is
usually of lower degree (typically half the degree) of the ordinary pu llback found in the
table [4].
A number of examples are given in [4] and a few are cited in the text abo ve. For
example, the 5th order ODE satisﬁed by the 5-dimensional hypercu bic LGF is of degree
3, as shown in entry number 188 of [4] but its fourth order YY-pullba ck is of degree 6,
though is not yet in the Table 1 [1].
26
Appendix B–Calabi-Yau diﬀerential equations
In this appendix we give an attenuated account of the much richer a nd more detailed
material by Almkvist, van Enckevort, van Straten and Zudilin in [6, 4] and [5]. The
name Calabi-Yau diﬀerential equations comes from a search by the just-cited authors
for “arithmetically nice” diﬀerential operators of order 4 and 5. Be fore discussing what
is meant by the adjective, ﬁrst, following [5], consider the second or der, second degree
linear ODE,
(θ2 − z(aθ2 + aθ + b) + cz2(θ + 1)2)f (z) = 0 (57)
where, as usual, θ = z d
dz . We require it to have a unique analytic solution f0(z) =
1 +∑ anzn where the coeﬃcients an are integers. There will also be a second solution
f1(z) = f0(z) log z +g(z), where g(z) is an analytic function and g(0) = 0 . Furthermore,
we require the function
q(z) = z exp(g(z)/f0(z)) =
∑
n≥1
bnzn
to also have coeﬃcients bn that are integers. In Zagier [44], the result of an exhaustive
search for values of {a, b, c} satisfying these conditions is reported. A necessary condi-
tion is that the values {a, b, c} are integers. However there are only 14 non-degenerate
sets of triples found.
Moving to third order ODEs, if we consider the third order, second d egree linear
ODE,
(θ3 − z(2θ + 1)(ˆaθ2 + ˆaθ + ˆb) + ˆcz2(θ + 1)3)f (z) = 0 , (58)
and if we impose exactly the same conditions as for the second-orde r equation, it was
found by Almkvist et al. [4] that there are again only 14 triples {ˆa, ˆb, ˆc} satisfying
these conditions. As an aside, it is pointed out in [6] that the second -order equation
with the triple {11, 3, − 1} arises in Ap´ ery’s proof of the irrationality of ζ(2), while the
third-order equation with the triple {17, 5, 1} arises in Ap´ ery’s proof of the irrationality
of ζ(3). Furthermore Almkvist et al in [5] prove a natural bijection between the set
of triples {a, b, c} and the set of triples {ˆa, ˆb, ˆc}, and use that observation to link the
solutions by a rational map.
In order to generalise these results to higher order ODEs (speciﬁc ally orders 4 and
5), the approach taken in [6, 4] was to require the diﬀerential oper ator to satisfy simi-
lar conditions to those satisﬁed by the second- and third-order OD Es just considered.
These are:
(i) the ODE must be Fuchsian (all singular points are regular),
(ii) it has the MUM property (all exponents are zero for the singular point at the
origin),
(iii) the unique analytic solution at the origin, f0(z) = 1 +∑ anzn has integral coeﬃ-
cients an,
(iv) the solution f1(z) = f0(z) log z + g(z), g (0) = 0 , gives an expansion with integral
coeﬃcients bn for the function
q(z) = z exp(g(z)/f0(z)) =
∑
n≥1
bnzn.
27
The Calabi-Yau condition (32) was additionally imposed in [6, 4], though in hind-
sight it appears, at least experimentally, to be a consequence of th e four conditions
above. Likewise the integrality of the (possibly scaled) instanton nu mbers8. By a
variety of ingenious constructions and exhaustive searches, the re are now more than
350 known equations of degree 4 catalogued in [4]. They are called Calabi–Yau since
they can often be identiﬁed with Picard–Fuchs diﬀerential equation s for the periods of
1-parameter families of Calabi–Yau manifolds. It is believed that all th ese ODEs are of
geometric origin. Technically, and here we quote [5], this means that t hey correspond
(as subquotients of the local systems) to factors of Picard–Fuc hs equations satisﬁed by
period integrals for some family of varieties over the projective line.
Taking this connection with geometry a little further, Almkvist et al. s how that,
of the 14 solutions in the case of second order ODEs, four are hype rgeometric, four
are Legendrian and six are sporadic. The hypergeometric solutions correspond to the
value c = 0 in (57). In the Legendrian case one has c = a2/4 in (57). In both these
cases the diﬀerential operators are Picard–Fuchs operators of the extremal rational
elliptic surfaces with three singular ﬁbres [38]. Finally, the six sporadic cases are also
of geometric origin, arising as Picard-Fuchs equations of the six fam ilies of elliptic
curves with four reduced singular ﬁbres [9, 38].
References
[1] G Almkvist (2010) Private communication.
[2] G Almkvist (2006) Calabi-Yau diﬀerential equations of degree 2 and 3 and Yifan
Yang’s pullback. math.AG/0612215
[3] G Almkvist (2007) Some binomial identities related to Calabi-Yau diﬀerentia l
equations. math.CO/07032551
[4] G Almkvist, C van Enckevort, D van Straten and W Zudilin (2009) Tables of
Calabi-Yau equations, math.AG/0507430
[5] G Almkvist, D van Straten and W Zudilin (2009) Generalizations of Clausen’s for-
mula and algebraic transformations of Calabi–Yau diﬀerent ial equations Preprint
MPIM 2009-38 ( http://www.mpim-bonn.mpg.de/preprints/send?bid =4023 ).
[6] G Almkvist and W Zudilin (2007), Proceedings of BIRS workshop on C alabi-
Yau varieties and Mirror Symmetry, AMS/IP Stud. Adv. Math. 38 481-515,
math.NT/0402386
[7] M Appell (1880) Comptes Rendus Acad. Sci. 91 211
[8] M N Barber and B W Ninham (1970) Random and restricted walks, Gordon &
Breach N Y
[9] A Beauville (1982) C. R. Acad. Sci. Paris S´ er. I Math. 294:19 657-660.
8We have been informed [1] that in as yet unpublished work, Mic hael Bogner and Stefan Reiter of
Mainz have found a counter-example. That is, a fourth-order ODE in which y0 q and K(q) all have integer
coeﬃcients, but the instanton numbers have denominators of unlimited size
28
[10] J M Borwein and P B Borwein (1987) Pi and the AGM: A study in analytic number
theory and computational complexity. CMS Series of Monographs and Advanced
books in mathematics. John Wiley, Hoboken, NJ
[11] J M Borwein and I J Zucker (1992) IMA Journal of Num Anal 12 519-526
[12] D W Boyd (1998) Exp. Math 7 37-82
[13] D Broadhurst, J Borwein, D Bailey, M L Glasser (2008) J. Phys. A :Math. Gen.
41 205203
[14] D Broadhurst, (2009) Bessel moments, random walks and Calabi-Yau equations
unpublished manuscript.
[15] D Broadhurst, (2008) Elliptic integral evaluation of a Bessel moment by contour
integration of a lattice Green function arXiv:0801.4813v3 [hep-th]
[16] H H Chan, S H Chan and Z Liu, (2004) Adv. Math. 186 no. 2, 396-410
[17] J Cserti (2000) American Journal of Physics, 68 896-906
[18] R T Delves and G S Joyce (2006) J. Phys. A:Math. Gen. 39 4119-4145
[19] C Deninger (1997) J. Amer. Math. Soc 10:2 259-281
[20] C Domb (1960) Advances in Physics, 9 245-361
[21] C van Enckevort and D van Straten (2007), Proceedings of BI RS workshop on
Calabi-Yau varieties and Mirror Symmetry, AMS/IP Stud. Adv. Math . 38 539-
559, math.AG/0412539
[22] M L Glasser (2006) J. Phys. A: Conference Series 42 95-97
[23] M L Glasser and J Boersma (2000) J. Phys. A:Math. Gen. 33 5017-5023
[24] M L Glasser and A J Guttmann (1994) J. Phys. A:Math. Gen. 27 7011-7014
[25] M L Glasser and E Montaldi (1993) Phys Rev E 46 R2339
[26] M L Glasser and I J Zucker (1977) Proc. Natl Acad. Sci USA, 74 1800-1801
[27] A J Guttmann (2009) J. Phys. A:Math. Gen. 42 232001 (6pp)
[28] A J Guttmann (2010) Spanning tree generating functions (In preparation)
[29] A J Guttmann and T Prellberg (1993) Phys Rev E 47 R2233
[30] B D Hughes (1995) Random Walks and Random Environments, Vol. 1: Random
Walks Clarendon Press: Oxford
[31] G S Joyce (1973) Phil. Trans. Royal Soc. London, A273, 583-610.
[32] G S Joyce (1994) Proc. Royal Soc. London A, 445, 463-477
[33] G S Joyce (1998) J. Phys. A:Math. Gen. 31 5105-5115
[34] G S Joyce (2001) J. Phys. A:Math. Gen. 34 3831-3839
[35] G S Joyce (2003) J. Phys. A:Math. Gen. 36 911-921
[36] G S Joyce , R T Delves and I J Zucker (2003) J. Phys. A: Math. Ge n. 36 8661
[37] A A Maradudin, E W Montroll, G H Weiss, R Herman and H W Milnes (1960 )
Acad´ emie Royale de Belgique, Classe des Sciences, M´ emoires (2nd series) 14 No
7.
29
[38] R Miranda and U Perrson (1986) Math. Z 193:4 537-58
[39] D R Morrison, (1992) Picard-Fuchs equations and mirror maps for hypersurfaces ,
in Essays on Mirror Manifolds , S-T Yau, Editor, International Press, Hong Kong
241–264
[40] S Ramanujan (1914) Quart. J. Math. (Oxford) 45 350-372
[41] M D Rogers (2009) Ramanujan J 18 327-40
[42] J Stienstra (2005) Mahler measure variations, Eisenstein series and Instanto n
expansions math.NT/0502193
[43] J Stienstra (2005) Mahler measure, Eisenstein series and dimers
math.NT/0502197
[44] D Zagier (2009) Integral solutions of Ap´ ery-like recurrence equations. Groups and
symmetries, CRM Proc. Lecture Notes, 47, Amer. Math. Soc., Providence, RI,
349–366 Manuscript, to appear.
[45] W Zudilin (2007) Russian Math. Surveys 62:3 634-636
[46] W Zudilin (2008) Ramanujan-type formulae for 1/π: A second wind?
math.NT/0712.1332
30
