---
doc_id: arxiv-math-0305113v3
doc_title: "6j SYMBOLS FOR Uq(sl2) AND NON-EUCLIDEAN TETRAHEDRA"
section_id: sec-002-21-the-quantum-group-uqsl2
section_title: "The quantum group Uq(sl2)"
section_number: 2.1
pages: 6-7
source_pdf: arxiv-math-0305113v3.pdf
source_sha256: 7b42bc025aa8212e
toc_source: outline
doc_brief: "6j SYMBOLS FOR Uq(sl2) AND NON-EUCLIDEAN TETRAHEDRA — W e relate the semiclassical asymptotics of the 6 j symbols for the quantized enveloping algebra Uq(sl2) at q a root of unity (resp."
---
by Kulish and Reshetikhin in [23]. Let q be a complex number not equal to 0 , 1 or
−1. For any integer n, the quantum integer [n] is deﬁned by
[n] = qn − q−n
q − q−1 .
Note that [ n] → n as q → 1, and also
[n] = sin(nπ/r)
sin(π/r) if q = exp(πi/r).
Let sl2 denote the Lie algebra of 2 × 2 traceless matrices, with basis E, F, H and
relations [H, E] = E, [H, F ] = −F, [E, F ] = 2 H. The irreducible representations
6j SYMBOLS FOR Uq(sl2) AND NON-EUCLIDEAN TETRAHEDRA 7
of sl2 are Vj , j = 0 , 1
2 , 1, . . . , where Vj is the space of degree 2 j homogeneous
polynomials in two variables z, w. A basis for Vj is given by vj,j, vj,j−1, . . . , vj,−j
where the weight vector vj,m is deﬁned by
vj,m = zawb, a − b = 2m, a + b = 2j.
The action of the sl2 in this basis is given by
Evj,m = (j − m)vj,m+1, F v j,m = (j + m)vj,m−1, Hv j,m = mvj,m.
The quantum group Uq(sl2) is the algebra with generators E, F, K, K −1 and rela-
tions
[E, F ] = K 2 − K −2
q − q−1 , KE = qEK, KF = q−1F K.
The action of Uq(sl2) on Vj is deﬁned by
Evj,m = [j − m]vj,m+1, F v j,m = [j + m]vj,m−1, Kv j,m = qmvj,m.
The coproduct on Uq(sl2) deﬁned by
E ↦→E ⊗ K + K −1 ⊗ E, F ↦→F ⊗ K + K −1 ⊗ F, K ±1 ↦→K ±1 ⊗ K ±1
makes the category R(Uq(sl2)) of ﬁnite dimensional Uq(sl2) modules a tensor cat-
egory. R(Uq(sl2)) has a semisimple subquotient F (Uq(sl2)) called the fusion cate-
gory for Uq(sl2) [4, Section 3.3]. Any simple object in F (Uq(sl2)) is isomorphic to
Vj for some j satisfying
j =
{
0, 1/2, 1, . . . if q is not a root of unity ;
0, 1/2, 1, . . . ,(r − 2)/2 if q = exp( πi
r ) .
If q = exp(πi/r) the branching rule for the product is
Vj1 ⊗ Vj2 =
⨁
j
Vj
where j satisﬁes the quantum Clebsch-Gordan rules (1). If q is not a root of unity,
the branching rule is that for representations of sl2.
