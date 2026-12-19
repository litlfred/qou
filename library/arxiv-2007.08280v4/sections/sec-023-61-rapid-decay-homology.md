---
doc_id: arxiv-2007.08280v4
doc_title: "EXPONENTIAL PERIODS AND O-MINIMALITY"
section_id: sec-023-61-rapid-decay-homology
section_title: "Rapid decay homology"
section_number: 6.1
pages: 39-41
source_pdf: 2007.08280v4.pdf
source_sha256: c482d3abac6921cb
toc_source: outline
---
Sr ={z∈ C|ℜ (z)≥r}
for r∈ R.
Deﬁnition 6.1. Let X be a complex algebraic variety, Y ⊂ X a closed
subvariety,f∈O (X). The rapid decay homology of (X,Y,f ) is deﬁned as
H rd
n (X,Y,f ) = lim
r→∞
Hn(X an,Y an∪f −1(Sr); Q).
Forr′≥r, there is a projection map on relative homology, so this real ly
is a projective limit. A direct limit construction using sin gular cohomology
yields rapid decay cohomology Hn
rd(X,Y,f ). It is dual to rapid decay ho-
mology. By [FJ20, 3.1.2], these limits stabilise, so it suﬃc es to work with a
single, big enough r. Indeed:
Theorem 6.2 (Verdier [Ver76, Corollaire 5.1]). There is a ﬁnite set Σ⊂ C
such that f|f −1(C/integerdivideΣ) : f −1(C /integerdivideΣ)→ C /integerdivideΣ is a ﬁbre bundle.
40 JOHAN COMMELIN, PHILIPP HABEGGER, AND ANNETTE HUBER
AsSr is contractible, this implies that allf −1(Sr) withr suﬃciently large
are homotopy equivalent to a ﬁbre of f.
There is an alternative description of H rd
n (X,f ) which is better suited
to the computation of periods. It is originally due to Hien an d Roucairol,
see [HR08]. We follow the presentation of Fres´ an and Jossen in [FJ20, Sec-
tion 3.5].
We ﬁx a smooth variety X and f∈O (X). Let ¯X be a good compactiﬁ-
cation relative to f, i.e., such that ¯X is smooth projective, X∞ = ¯X /integerdivideX
is a divisor with normal crossing and f extends to ¯f : ¯X → P1. We de-
compose X∞ = D0∪D∞ into simple normal crossings divisors such that
¯f(D∞) ={∞} and ¯f : D0→ P1 is dominant on all components, i.e., into
vertical and horizontal components.
Deﬁnition 6.3. We denote byπ : B ¯X(X)→ ¯X an the real oriented blow-up
OBlX∞( ¯X), see Deﬁnition 4.2. Let ˜f : B ¯X(X)→ ˜P1 be the induced map,
see Lemma 4.4. We also deﬁne
B◦¯X(X,f ) =B ¯X(X) /integerdivide
(
π−1(Dan
0 )∪ ˜f −1({s∞∈ ˜P1|ℜ (s)≤ 0})
)
,
∂B ◦¯X(X,f ) =B◦¯X(X,f ) /integerdivideX an =B◦¯X(X,f )∩ ˜f −1({s∞∈ ˜P1|ℜ (s)> 0}).
We are going to omit the subscript ¯X as long as it does not cause confu-
sion.
At this point we only consider them as topological spaces. InfactB◦¯X(X,f )
is a semi-algebraic C ∞-manifold with corners.
Proposition 6.4 ([FJ20, Proposition 3.5.2]) . Let X be a smooth variety
over k. For suﬃciently large r, the inclusion induces natural isomorphisms
Hn(X an,f −1(Sr); Q)∼=Hn(B(X), ˜f −1(Sr); Q)
∼=Hn(B◦(X,f ),∂B ◦(X,f ); Q).
In particular,
H rd
n (X,f )∼=Hn(B◦(X,f ),∂B ◦(X,f ); Q).
Remark 6.5. We will extend this (and more) to relative rapid decay ho-
mology
H rd
n (X,Y,f )∼=Hn(B◦(X,f ),Y an∪∂B ◦(X,f ); Q)
in Section 9.5. This is particularly easy to see if Y is disjoint from ¯X /integerdivideX
by comparing the long exact sequences for relative homology .
Recall from Deﬁnition 1.2 that S∗(M) denotes the complex of Q-linear
combinations of C 1-simplices for a Cp-manifold with corners M or a closed
subset thereof. It computes singular cohomology by Theorem 1.4.
Deﬁnition 6.6. Let X be a smooth variety, f ∈O (X). Choose a good
compactiﬁcation ¯X relative to f. We put
Srd
∗ (X,f ) =S∗(B◦¯X(X,f ))/S∗(∂B ◦¯X(X,f )).
Remark 6.7. Fres´ an and Jossen work with piecewiseC ∞-simplices instead,
see [FJ20, Section 7.2.4]. We opt for the slightly more compl icated notion
ofC 1-simplices as opposed to C ∞-simplices because they are well-suited for
working with our semi-algebraic sets.
EXPONENTIAL PERIODS AND O-MINIMALITY 41
