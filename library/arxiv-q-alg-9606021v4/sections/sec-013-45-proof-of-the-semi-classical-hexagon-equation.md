---
doc_id: arxiv-q-alg-9606021v4
doc_title: "arXiv:q-alg/9606021v4 3 Jun 1999"
section_id: sec-013-45-proof-of-the-semi-classical-hexagon-equation
section_title: "Proof of the semi-classical hexagon equation"
section_number: 4.5
pages: 20-22
source_pdf: 9606021v4.pdf
source_sha256: e87d99469d6e8214
toc_source: inferred
doc_brief: "arXiv:q-alg/9606021v4 3 Jun 1999 — We present a formalism within which the relationship (discovered by Drinfel’d in [Dr1, Dr2]) between associators (for quasi-triangular quasi-Hopf algebras) and (a"
---
Proof of Theorem 5. Assume that for some Γ ∈Apb(m)
3
the pentagon and the classical hexagon
hold, but the semi-classical hexagon doesn’t. By Remark 4.11, we know that the quantum
hexagon (6) has an error proportional to ǫ. Let ǫψ′ be that error:
1 + ǫψ′ = Γ · eǫt23 · (Γ−1)132 · eǫt13 · Γ312 · e−ǫ(t13+t23).
By assumption, ψ′̸ = 0. Let ψ be the lowest degree piece of ψ′, and let k = deg ψ. Clearly,
k ≥2. From this point on, mod out by degrees higher than k.
We claim that
˜d2ψ = 0.
(9)
ASSOCIATORS AND THE GROTHENDIECK-TEICHMULLER GROUP
21
The proof of (9) is essentially contained in Figure 5. How polyhedra correspond to identities
of this kind was explained in [Dr1], and again in [B-N3], where the very same polyhedron
appeared in a very similar context. For completeness, we include the explanation here, in
a very concrete form. In Figure 5 every edge is oriented and is labeled by some invertible
element of Apb(m)
4
(A[ǫ]). There are 12 faces in the ﬁgure (including the face at inﬁnity).
Each one corresponds to a certain product in Apb(m)
4
(A[ǫ]) by starting at the ♣symbol,
going counterclockwise, and multiplying the elements seen on the edges (or their inverses
depending on the edge orientations). These products turn out to all be locality relations, or
pentagons, or quantum hexagons (or a permutation or a cabling/extension operation applied
to a pentagon or a quantum hexagon), as marked within each face.
(d2Γ)4123
(d3Γ)1243
(d1Γ)4123
d3Γ
d0Γ
(d1Γ)1423
d2Γ
(d3Γ)4123
(d2Γ)1243
(d1Γ)1243
d4Γ
d4Γ
d1Γ
loc
loc
(d2Γ)1423
1423
(d3Γ)1423
loc
loc
eǫt14
eǫt14
eǫ(t14+t24+t34)
eǫt34
eǫt24
eǫ(t24+t34)
eǫ(t14+t24)
eǫt24
d1
ǫ
eǫ(t14+t24+t34)
♣
♣
♣
♣
♣
♣
♣
♣
(d2
ǫ)−1
(d0
ǫ)−1
(
1243
)−1
(
4123
)−1
(d4Γ)1423
eǫt34
(d4
ǫ)1243= ˜d3
ǫ
(d4Γ)1243
(d0Γ)1423
(d0Γ)1243
(d4Γ)4123
Figure 5. The proof of equation (9).
22
DROR BAR-NATAN
For example (remember that we are ignoring degrees higher than k),
→
:
1 = d4Γd2Γd0Γ(d3Γ)−1(d1Γ)−1,
→
d1
ǫ :
1+d1ψ = d1Γeǫt34((d1Γ)1243)−1eǫ(t14+t24)(d2Γ)4123e−ǫ(t14+t24+t34),
→d2
−1
ǫ
:
1−d2ψ = (product around shaded area).
Combining these equations along the common edges we get
→1 + d1ψ −d2ψ = (product around shaded area).
Continuing along the same line, we ﬁnd that the product around the whole ﬁgure is 1−d0ψ+
d1ψ −d2ψ. On the other hand, this product is itself a variant of the quantum hexagon —
( ˜d3
ǫ)−1, as marked on the face at inﬁnity. So we learn that 1 −d0ψ + d1ψ −d2ψ = 1 −˜d3ψ.
But this is exactly (9).
By (9) and Proposition 4.13, we see that if k > 2 then ψ must be in ˜d1GkApb
2 . That
is, it must be a multiple of χ = ˜d1(t12)k.
But as Γ is group-like, ψ must be primitive:
✷ψ = ψ ⊗1+1⊗ψ. One easily veriﬁes that χ is not primitive, and hence ψ = 0 as required.
If k = 2, equation (9) and Proposition 4.13 tell us that ψ is of the form c1 ˜d1(t12)2+c2[t13, t23].
A routine veriﬁcation shows that if the semi-classical hexagon relation is pre-multiplied by
d3X and post-multiplied by d0X, then modulo the other relations, it does not change. This
means that ψ213 = ψ (this identity follows more easily from the cabling relation), and thus
c2 = 0. But then the primitivity of ψ implies that c1 vanishes as well, and thus ψ = 0 as
required.
✷
