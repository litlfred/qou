---
doc_id: arxiv-1601.08181v3
doc_title: "LOCAL MIRROR SYMMETRY AND THE SUNSET FEYNMAN INTEGRAL"
section_id: sec-001-1-overview-and-discussion
section_title: "Overview and discussion"
section_number: 1
pages: 3-7
source_pdf: arxiv-1601.08181v3.pdf
source_sha256: 85aaa63b54897a5c
toc_source: outline
doc_brief: "LOCAL MIRROR SYMMETRY AND THE SUNSET FEYNMAN INTEGRAL — — We study the sunset Feynman integral deﬁned as the scalar two-point self-energy at two-loop order in a two dimensional space-time."
---
m1
m2
m3
KK
This work concerns the Feynman integral in two dimensional space-time associated
to the sunset graph in the above ﬁgure, given by
I⊖(s) :=s
ˆ
x≥0
y≥0
dxdy
s(ξ2
1x +ξ2
2y +ξ2
3)(xy +x +y)−xy. (1.1)
Here ξi = mi/µ (i = 1, 2, 3) are positive non vanishing real numbers, given by the
ratios of the internal masses by the arbitrary infrared scaleµ, ands is the inverse of
the norm of the external momentumK2 =µ2/s. (See [BW, BV, Va] for a derivation
of (1.1) from the usual Feynman representation.)
This integral is a multivalued function ofs on C\[(ξ1 +ξ2 +ξ3)−2, +∞[. In general,
the multivalueness of the Feynman integral plays an important role in physics, as
this is imposed by unitarity of quantum ﬁeld theory [EH]. A large class of Feynman
integrals can be easily determined from their diﬀerential equations [AM, RT, Henna,
L, Hennb, T], and more generally are associated to motivic period integrals [B1, B2].
The geometry of the graph hypersurface is a family of elliptic curves
E⊖ :={xyz−s(ξ2
1x +ξ2
2y +ξ2
3z)(xy +xz +yz)|(x,y,z )∈ P2}.
The structure of the motive associated to (1.1), discussed in sections 4 and 7.2, diﬀers
from the one given in the single masses case in [BV], because we now have a family
of open elliptic curves, no longer modular, and the motive has a Kummer extension
quotient.
We show that the sunset Feynman integral is given by (see section 3.3.2)(1)
I⊖(s)≡ iϖr
π
(
ˆE2
(x(P1)
x(P2)
)
+ ˆE2
(x(P2)
x(P3)
)
+ ˆE2
(x(P3)
x(P1)
))
mod periods, (1.2)
(1)It would be interesting to relate this expression to the one using multiple polylogarithm presented
in [ABW2, ABW3, ABW4, ABW5].
4 SPENCER BLOCH, MATT KERR & PIERRE V ANHOVE
where ˆE2(x) is the elliptic dilogarithm
ˆE2(x) =
∑
n≥0
(Li2 (qnx)−Li2 (−qnx))−
∑
n≥1
(Li2 (qn/x)−Li2 (−qn/x)) . (1.3)
In (1.2), ˆE2 is evaluated at the ratios of the images of the pointsP1 := [1 : 0 : 0] ,
P2 := [0 : 1 : 0] and P3 := [0 : 0 : 1] in C×/qZ, where log(q)/(2πi) is the complex
structure given by the period ratio of the elliptic curve; andϖr is the elliptic curve
period which is real on the lines> (ξ1 +ξ2 +ξ3)−2.
The elliptic dilogarithm ˆE2(x) is not invariant underx→xq (see equation (3.70)),
reﬂecting the multivalued nature of the Feynman integral. This was already the case
for elliptic polylogarithm expansions of the Feynman integrals for the two-loop sunset
[BV] and three-loop banana [BKV] with equal masses. The result in (1.2) generalizes
the expression for the all equal masses caseξ1 =ξ2 =ξ3 = 1 given in terms of elliptic
dilogarithm in [BV].
The motivic approach in section 4 shows how the theory of motives can yield in-
formation about Feynman integrals. In general, the motive associated to a Feynman
integral will depend on a family of hypersurfacesXm,q⊂ Pn depending on massesm
and external momentaq. The motive at(m,q ) is associated to the cohomology group
Hn(Pn−Xm,q, ∆) where ∆ is the simplex deﬁned by the vanishing of the product of
the homogeneous coordinates. A general motivic analysis would begin by a study of
Xm,q∩ ∆. In simple cases like the sunset, this intersection is manageable and we are
able to prove a duality
Hn(Pn−Xm,q, ∆)∼=Hn(Pn− ∆,Xm,q)(n)∨.
The motive on the right is related to the Milnor symbol{x1,...,x n} on Xm,q∩ Gn
m,
where thexi are the Laurent coordinates onPn− ∆ = Gn
m. In the sunset case, this
approach identiﬁes the amplitude with an elliptic dilogarithm. A similar attack may
be possible for more general graphs, though the above duality will no longer be perfect.
The challenge will be to understand the role played by the structure at inﬁnityXm,q∩∆.
In part III, we revisit the approach of [CKYZ] to local mirror symmetry, by semi-
stably degenerating a family of elliptically-ﬁbered Calabi-Yau 3-foldsXz0,z (deﬁned by
(5.1)) to a singular compactiﬁcationX0,z of the local Hori-Vafa 3-fold
Yz :={1−s(ξ2
1x +ξ2
2y +ξ2
3)(1 +x−1 +y−1) +uv = 0}⊂ (C∗)2× C2,
and using the work of Iritani [Ir] to compare the asymptotic Hodge theory of this
B-model to that of the mirror (elliptically ﬁbered) A-model Calabi-YauX◦.
The bulk of section 5 is concerned with the proof of the isomorphism
H3
lim(Xz0,z)⊇ ker(T0−I)∼=H3(Yz)(−3)
5
of mixed Hodge structures (Theorem 5.3), and the explicit construction of bases for
H3(Xz0,z) resp. H3(Yz). This allows us to invoke (in section 5.7) results of(2) [DK,
§5] to compute, in thez0→ 0 limit, the invariant periods ofX in terms of “regulator
periods”R(i)
0 ,R 1 associated to a family of algebraicK2-classes on the sunset elliptic
curve familyEz.
In §6, we compute Iritani’s quantumZ-variation of Hodge structure on the even
cohomology of the Batyrev mirrorX◦ of X, writing the periods in terms of its Gromov-
Witten invariants (section 6.2) and the monodromy transformations in terms of its
intersection theory (section 6.3). (The monodromiesTi are computed in greater detail
than we need, as they will be used to provide geometric realizations of certain mon-
odromy cones in the forthcoming work [KPR].) Like X, X◦ is elliptically ﬁbered, over
a toric Fano surfaceP∆◦, which (for the sunset case) is just the del Pezzo of degree
6. Under the mirror mapz↦→ q(z) = e2πiτ(z) (computed in section 6.4), we have the
isomorphism of A- and B-modelZ-variation of Hodge structure
H3(Xz0,z)∼=Heven(X◦
q0,q),
and taking (the invariant part of) limiting mixed Hodge structure on both sides yields
the relation
2πiR1 =R(1)
0 R(2)
0 +R(2)
0 R(3)
0 +R(1)
0 R(3)
0 −
∑
𝓁1+𝓁2+𝓁3=𝓁>0
(𝓁1,𝓁2,𝓁3)∈N3\(0,0,0)
𝓁N𝓁1,𝓁2,𝓁3
3∏
i=1
Q𝓁i
i
between regulator periods and local Gromov-Witten numbers ofP∆◦ (Corollary 6.3).
The expression is done with respect to the local Kähler moduliQi = eR(i)
0 = ξ2
i ˆQ for
i = 1, 2, 3 with ˆQ = exp( ˆR0) and where ˆR0 is the logarithmic Mahler measure
ˆR0 = iπ−
ˆ
|x|=|y|=1
log(s−1− (ξ2
1x +ξ2
2y +ξ2
3)(x−1 +y−1 + 1))d logxd logy
(2πi)2 . (1.4)
That is, we prove thatR1 is the local Gromov-Witten prepotential ofP∆◦, which
is Conjecture 5.1(2) of [DK]; this puts the observations on asymptotics of the local
Gromov-Witten invariants there (Corollary 5.3 of [DK]) on a ﬁrm foundation at last.
All of what has just been described is carried out, in sections 6-5, in a greater level
of generality so that the results described apply to other toric families of elliptic curves
in addition to the sunset family.
The connection of all this to the Feynman integral (1.1) is given in section 7: writing
ωz for a family of holomorphic 1-forms onEz, and R|Ez for the family of 1-currents
associated to the family of algebraicK2-classes, we have the equality
I⊖(s) =−s
ˆ
Ez
R|Ez∧ωz.
(2) The numbers of section, conjecture, theorem and equations refer to the published version of [DK].
6 SPENCER BLOCH, MATT KERR & PIERRE V ANHOVE
Proposition 7.2 shows this leads to the inhomogeneous Picard-Fuchs equation forI⊖
derived explicitly in section 3.3.
Remarkably we show that the sunset Feynman integral is given by the Legendre
transform of the regulator periodˆR1 =R1 (see (7.27) and (7.41))
I⊖(s)≃−s 2πiπ0
(
∂ ˆR1
∂ ˆR0
ˆR0− ˆR1
)
, (1.5)
which implies the expansion of the Feynman integral in terms of Gromov-Witten num-
bers (see sections 7.3 and 7.4)
I⊖(s) =−s2∂ ˆR0
∂s

3 ˆR3
0 +
∑
𝓁1+𝓁2+𝓁3=𝓁>0
(𝓁1,𝓁2,𝓁3)∈N3\(0,0,0)
𝓁(1−𝓁 log ˆQ)N𝓁1,𝓁2,𝓁3
3∏
i=1
ˆQ𝓁i
i

 . (1.6)
The local Gromov-Witten numbersN𝓁1,𝓁2,𝓁3 can be expressed in terms of the virtual
integer number of degree𝓁 rational curves by
N𝓁1,𝓁2,𝓁3 =
∑
d|𝓁1,𝓁2,𝓁3
1
d3n𝓁1
d ,𝓁2
d ,𝓁3
d
.
These numbers are tabulated in sections 7.3 and 7.4. In the particular case of the all
equal masses caseξ1 =ξ2 =ξ3 = 1, the mirror map gives (see section 7.4)
ˆQ =−q
∏
n≥1
(1−qn)nδ(n); δ(n) := (−1)n−1
(−3
n
)
, (1.7)
where
(−3
n
)
= 0, 1,−1 for n≡ 0, 1, 2 mod 3 . The modularity of the family of sun-
set elliptic curves allows us to relates the sum of elliptic dilogarithms inq of [BV]
to the Gromov-Witten expansion in ˆQ, and implies the Legendre transform rela-
tion (1.5). Stienstra has already noticed in [ St1, St2] the similarity between the
mirror symmetry transformation in (1.7) and the ones between A-models of local
Calabi-Yau and dimer models [ORV] for the topological vertex description of the B-
model [AKMV, ADKMV]. Theorem 3.5 of [KOS] shows that the partition function
of the dimer modelis the Mahler measure of the Laurent polynomial deﬁning the local
Calabi-Yau model. In [St2] Stienstra constructed a dimer model associated to the all
equal masses sunset elliptic curveξ1 = ξ2 = ξ3 = 1. In the case of unequal masses
there is no modularity, and it is surprising that an analytic continuation of a sum of
elliptic dilogarithms displays such relation to the local Gromov-Witten prepotential.
Special type of Feynman integrals for topological strings have been used to compute
the local Gromov-Witten prepotential [Hor]. But our analysis leads to a diﬀerent kind
of result, ﬁrstly because the sunset Feynman integral is the Legendre transform (1.5)
of the local Gromov-Witten prepotential, secondly because this Feynman graph is not
obviously associated to world-sheet graphs of a topological string. Our results extend
7
to the three-loop banana graph and the four-loop banana graph, leading to 4-fold and
5-folds Calabi-Yau respectively (cf. section 5 of [DK]). The strong similarity of our
analysiswiththedimermodelssuggeststhatonecouldexpectmoreconnectionbetween
Gromov-Witten prepotential and (massive) quantum ﬁeld theory Feynman integrals.
We expect that this approach to Feynman integrals can shed some new light on the
relation to string theory along the lines of the results of [ABBF].
