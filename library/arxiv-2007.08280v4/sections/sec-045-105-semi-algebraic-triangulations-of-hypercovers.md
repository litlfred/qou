---
doc_id: arxiv-2007.08280v4
doc_title: "EXPONENTIAL PERIODS AND O-MINIMALITY"
section_id: sec-045-105-semi-algebraic-triangulations-of-hypercovers
section_title: "Semi-algebraic triangulations of hypercovers"
section_number: 10.5
pages: 63-64
source_pdf: 2007.08280v4.pdf
source_sha256: c482d3abac6921cb
toc_source: outline
---
tion of Section 10.3. In particular, U• andY• are the ˇCech-nerves of certain
open and closed covers introduced there.
Note that the natural map B ¯X(UJ) → B ¯X(X) induces an inclusion
B◦¯X(UJ,f )⊂B◦¯X(X,f ).
Proposition 10.9. There is a ﬁnite dimensional subcomplex
S∆
∗ (X,Y,f )⊂Srd
∗ (X,Y,f )
such that the inclusion is a quasi-isomorphism and every S∆
n (X,Y,f ) has a
ﬁnite basis consisting of k0-semi-algebraicC 1-simplices of the form
σ : ¯∆a→B♯(Ub) a +b =n
or
σ : ¯∆a→B♯(Ub∩Yc) a +b +c =n− 1
such that σ is a homeomorphism onto its image.
Proof. By deﬁnition, Srd
∗ (X,Y,f ) is the total complex of
Cone(S∗(B◦(U•∩Y•,f ),∂B )→S∗(B◦(U•,f ),∂B )
(where ∂B is an abbreviation for ∂B ◦(U•∩Y•,f ) and ∂B ◦(U•,f ), respec-
tively).
In order to unify notation, we write Y−1 =X. The non-sensical term YI
for|I| =−1 is interpreted as X. We now want to choose compatible k0-
semi-algebraic triangulations in the sense of Section 7. We ﬁrst triangulate
the baseB ¯X(X) by applying Proposition 7.6. We obtain a k0-semi-algebraic
triangulation of the compactk0-semi-algebraic manifold with cornersB ¯X(X)
compatible with the ﬁnitely many k0-semi-algebraic subsetsB♯
¯X(UJ∩YI,f )
and their boundaries.
In the next step, we want to triangulate the (bi)simplicialk0-semi-algebraic
sets B♯
¯X(U•∩Y•,f ) and their boundaries such that all structure maps and
the maps between them are simplicial. We obtain this simply b y pull-back
of the triangulation of the base. By loc. cit. the simplices c an be chosen to
be C 1.
We apply Proposition 7.7 to these (bi)simplicial complexes and replace
them by the closed core of their barycentric subdivisons. Th e simplicial
complexes
Kab := cc(β(B♯(Ua∩Yb,f )))
and
Kab∩∂B = cc(β(∂B♯(Ua∩Yb,f ))
are deformation retracts by Lemma 7.7, hence ( |Kab|,|Kab∩∂B|) has the
same homology as (B♯(Ua∩Yb,f ),∂B ). By Proposition 10.4 their homology
64 JOHAN COMMELIN, PHILIPP HABEGGER, AND ANNETTE HUBER
also agrees with the homology of (B◦(Ua∩Yb,f ),∂B ). As closed subsets of
the compact B ¯X(X), all Kab are compact, hence ﬁnite. Recall that their
homology can be computed by simplicial homology, deﬁned by ﬁ nite dimen-
sional complexes with the simplices as a degreewise basis. W e put
S∆
∗ (Ua∩Yb,∂B ) =S∆
∗ (Kab)/S∆
∗ (Kab∩∂B).
The construction is compatible with the diﬀerentials in the a and b-
direction. By taking total complexes, we thus deﬁne the subc omplexes of
S∆
∗ (U•∩Y•,∂B )⊂ S∗(B◦(U•∩Y•,f ),∂B ) and
S∆
∗ (U•,∂B )⊂ S∗(B◦(U•,f ),∂B )
By what we argued above, the inclusion of subcomplexes into t he ambient
complexes are quasi-isomorphisms. Let
S∆
∗ (X,Y,f ) = Cone
(
S∆
∗ (U•∩Y•,∂B )→S∆
∗ (U•,∂B )
)
[−1].
In degree n, it is given by the ﬁnitely many simplices of dimension a in the
chosen triangulation of |cc(βB♯(Ub∩Yc,f ))| with a +b +c = n− 1 where
a,b≥ 0,c≥− 1. □
