---
doc_id: arxiv-2007.08280v4
doc_title: "EXPONENTIAL PERIODS AND O-MINIMALITY"
section_id: sec-044-104-real-oriented-blow-up-and-closed-čech-comple
section_title: "Real oriented blow-up and closed Čech complexes"
section_number: 10.4
pages: 61-63
source_pdf: 2007.08280v4.pdf
source_sha256: c482d3abac6921cb
toc_source: outline
---
smooth variety,Y⊂X a simple normal crossings divisor, f∈O (X). Let ¯X
be a good compactiﬁcation of (X,Y ) relative tof, i.e., such that Y +X∞ is
a simple normal crossing divisor and f extends to ¯X. Let ¯Y be the closure
of Y in ¯X. Denote by B ¯X(Y ), B◦¯X(Y,f ) and B♯
¯X(Y,f ) the closure of Y an
in B ¯X(X), B◦¯X(X,f ) and B♯
¯X(X,f ), respectively. As in the last section let
Y•→Y and ¯Y•→ ¯Y be the ˇCech-complexes for the closed covers of Y and
¯Y by their irreducible components.
Applying our oriented blow-ups, we get simplicial k0-semi-algebraic man-
ifolds with corners B ¯Y•(Y•) and B◦¯Ym
(Y•,f •) and k0-semi-algebraic subsets
B♯
¯Y•
(Y•). Note that
B ¯Ym(Ym,fm) =
∐
J∈{1,...,N }n+1
B ¯Y J (YJ,f J),
B◦¯Ym
(Ym,fm) =
∐
J∈{1,...,N }n+1
B◦¯Y J (YJ,f J),
B♯
¯Ym
(Ym,fm) =
∐
J∈{1,...,N }n+1
B♯
¯Y J (YJ,f J).
62 JOHAN COMMELIN, PHILIPP HABEGGER, AND ANNETTE HUBER
Proposition 10.7. The simplicial k0-semi-algebraic sets
B ¯Y•(Y•)→B ¯X(Y ), B ◦¯Y•
(Y•,f •)→B◦¯X(Y,f ), B ♯
¯Y•
(Y•,f •)→B♯
¯X(Y,f )
are the ˇCech-nerves for the corresponding closed covers
B ¯Y0(Y0)→B ¯X(Y ), B ◦¯Y0
(Y0,f 0)→B◦¯X(Y,f ), B ♯
¯Y0
(Y0,f 0)→B♯
¯X(Y,f ).
Proof. Fix m ≥ 0 and J ⊂ {1,...,N }m+1. Let Z = YJ. Then ¯Z is
transverse to X∞. In suitable local coordinates z1,...,z d of ¯X centered
at a point in ¯Z /integerdivideZ, the divisor X∞ is deﬁned by z1··· za = 0 and ¯Z by
za+1 =··· =zb = 0 with 1≤a<b ≤d. The real oriented blow-up of ¯X in
X∞ has local coordinates
(r1,...,r a,ω 1,...,ω a,za+1,...,z d)∈ Ra
≥0× (S1)a× Cd−a.
The real oriented blow-up of ¯Z in Z∞ has local coordinates
(r1,...,r a,ω 1,...,ω a, 0,..., 0,zb+1,...,z d)∈ Ra
≥0× (S1)a× Cd−a.
This gives
B ¯Z(Z) = ¯Z an× ¯X B ¯X(X), B ◦¯Z(Z,f ) = ¯Z an× ¯X anB◦¯X(X,f ),
B♯
¯Z(Z,f ) = ¯Z an× ¯X anB♯
¯X(X,f ).
In total we have
B ¯Y•(Y•) = ¯Y•× ¯XB(X),
B◦¯Y•
(Y•,f •) = ¯Y•× ¯XB◦(X,f ),
B♯
¯Y•
(Y•,f •) = ¯Y•× ¯XB♯(X,f ).
This gives the claim on ˇCech-nerves. □
Corollary 10.8. LetX be a smooth variety, f∈O (X) a regular function,
Y ⊂ X a simple normal crossings divisor. Choose a good compactiﬁca tion
¯X of (X,Y ) relative to f . Let B◦¯X(Y,f ) and B♯
¯X(Y,f ) be the closure of Y an
in B◦¯X(X,f ) and B♯
¯X(X,f ), respectively. Then
H rd
n (Y,f )∼=Hn(B◦¯X(Y,f ),∂B ◦¯X(Y,f ); Q)∼=Hn(B♯
¯X(Y,f ),∂B ♯
¯X(Y,f ); Q)
and
H rd
n (X,Y,f )∼=Hn(B◦¯X(X,f ),B ◦¯X(Y,f )∪∂B ◦¯X(X,f ); Q)
∼=Hn(B♯
¯X(X,f ),B♯
¯X(Y,f )∪∂B♯
¯X(X,f ); Q).
Proof. Recall that the case of rapid decay homology of smooth X (not rela-
tive to Y ) was settled in Proposition 10.4.
We now address the case of Y , which is not smooth but a divisor with
normal crossings. Let Y•→ Y be the ˇCech-nerve of the closed cover of Y
by the disjoint union of its irreducible components. By Lemm a 9.10, the
rapid decay homology H rd
r (Y,f ) is computed via the hypercover Y•, more
precisely by singular homology of B◦¯Y•
(Y•,f •) relative to ∂B ◦¯Y•
(Y•,f •). By
Proposition 10.4 we may replace B◦ byB♯ everywhere.
By Proposition 10.7, the natural map
B◦¯Y•
(Y•,f •)→B◦¯X(Y,f )
EXPONENTIAL PERIODS AND O-MINIMALITY 63
is the ˇCech-nerve of a closed cover, hence it induces isomorphismson singular
homology. The same argument also works for B♯. In all, we have
H rd
n (Y,f )∼=Hn(B◦¯Y•
(Y•,f ),∂B ¯Y•(Y•,f ))∼=Hn(∂B ◦¯X(Y,f )
(and the same with B♯), as claimed.
Finally, the claims for relative rapid decay homology follo w from the ab-
solute case via the comparison of long exact sequences. □
