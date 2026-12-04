---
doc_id: arxiv-math-0305113v3
doc_title: "6j SYMBOLS FOR Uq(sl2) AND NON-EUCLIDEAN TETRAHEDRA"
section_id: sec-003-22-the-6j-symbols
section_title: "The 6j symbols"
section_number: 2.2
pages: 7-10
source_pdf: arxiv-math-0305113v3.pdf
source_sha256: 7b42bc025aa8212e
toc_source: outline
doc_brief: "6j SYMBOLS FOR Uq(sl2) AND NON-EUCLIDEAN TETRAHEDRA — W e relate the semiclassical asymptotics of the 6 j symbols for the quantized enveloping algebra Uq(sl2) at q a root of unity (resp."
---
spectroscopy by Racah [33], and then studied mathematically by Wign er; see [42].
6j symbols for Uq(sl2) were introduced by Kirillov and Reshetikhin [22], who used
them to generalize the Jones knot invariant. The material below can be found in
the book by Carter, Flath, and Saito [10]. If Hom Uq (sl2)(Vj , Vj1 ⊗ Vj2 ) is non-trivial
we ﬁx as a generator the map
j1 j2
j deﬁned in [10, p.96]. (A small diﬀerence is that
in [10] the map is from V ⊗j
1
2
to V ⊗j1
1
2
⊗ V ⊗j2
1
2
.) If Hom Uq (sl2)(Vj , Vj1 ⊗ Vj2 ) is trivial,
8 YUKA U. TAYLOR AND CHRISTOPHER T. WOODW ARD
deﬁne
j1 j2
j = 0. Let jab, 1 ≤ a < b ≤ 4 be non-negative half-integers. Deﬁne
j12 j23 j34
j13
j14
=


j12 j23
j13 ⊗

 ◦
j13 j34
j14
and
j12 j23 j34
j24
j14
=

 ⊗
j23 j34
j24

 ◦
j12 j24
j14
where denotes the identity. By associativity of the tensor product we ha ve a basis
for Hom Uq(sl2)(Vj14 , Vj12 ⊗ Vj23 ⊗ Vj34 ) for each way of parenthesizing:
HomUq(sl2)(Vj14 , (Vj12 ⊗ Vj23 ) ⊗ Vj34 ) =
⨁
j13
C
j12 j23 j34
j13
j14
and
HomUq(sl2)(Vj14, Vj12 ⊗ (Vj23 ⊗ Vj34 )) =
⨁
j24
C
j12 j23 j34
j24
j14
where the sum is over j13 resp. j24 satisfying the quantum Clebsch-Gordan in-
equalities for each vertex. The 6 j symbol
{ j12 j23 j13
j34 j14 j24
}
0
is deﬁned by
j12 j23 j34
j24
j14
=
∑
j13
{ j12 j23 j13
j34 j14 j24
}
0
j12 j23 j34
j13
j14
.
Assume that q is real or |q| = 1, so that the quantum integers are real. One
can modify the deﬁnition slightly so that the symbols have tetrahedr al symmetry:
{
j12 j23 j13
j34 j14 j24
}
= (−1)j12+j23+j34+j14
[2j13 + 1]
√ ⏐⏐⏐⏐
θ(123)θ(134)
θ(234)θ(124)
⏐⏐⏐⏐
{
j12 j23 j13
j34 j14 j24
}
0
where
θ(abc) = [jab + jbc − jac]![jab − jbc + jac]![−jab + jbc + jac]![jab + jbc + jac + 1]!
(−1)jab+jbc+jac [2jab]![2jbc]![2jac]!
6j SYMBOLS FOR Uq(sl2) AND NON-EUCLIDEAN TETRAHEDRA 9
and the quantum factorial is deﬁned by
(4) [ n]! = [ n][n − 1] . . . [1].
That is, {
j12 j23 j13
j34 j14 j24
}
=
{
jσ(1)σ(2) jσ(2)σ(3) jσ(1)σ(3)
jσ(3)σ(4) jσ(1)σ(4) jσ(2)σ(4)
}
for any σ ∈ S4. Equivalently, the 6 j symbol is invariant under the exchange of any
two columns, and any two entries in the ﬁrst row with the correspon ding entries
in the second. A word on sign conventions: In the case q arbitrary one deﬁnes
the 6 j symbols without taking the absolute value of the θ values. This leads to a
diﬀerence of sign ( −1)
∑
a<b jab from our convention, which was chosen because it
agrees with the usual deﬁnition of classical 6 j symbols. For readers familiar with
spin networks, the 6 j symbol is the value of a tetrahedral graph with labels jab,
divided by the square root of the absolute value of the product of t he theta graphs
for the faces. This graph is dual to the edge graph of the geometric tetrahedron,
that is, edges jab, jbc, jac are joined at a vertex, for any 1 ≤ a < b < c ≤ 4.
The 6 j symbols satisfy the pentagon or Biedenharn-Elliot relation
(5)
{ j23 j34 j24
j14 j12 j13
}{ j23 j34 j24
j45 j25 j35
}
=
∑
j15
(−1)z[2j15 + 1]
{
j13 j34 j14
j45 j15 j35
}{
j12 j24 j14
j45 j15 j25
}{
j12 j23 j13
j35 j15 j25
}
where z = j12 + j13 + j14 + j15 + j23 + j24 + j25 + j34 + j35 + j45. This identity is
obtained by applying the deﬁnition of the 6 j symbols to Figure 4.
j12 j23 j34 j45
j12 j23 j34 j45 j12 j23 j34 j45
j12 j23 j34 j45j12 j23 j34 j45
j15
j15
j15 j15
j15
j14
j13
j13 j35
j25
j35
j25
j24
j14
j24
Figure 4. The pentagon identity
Racah gave a hypergeometric formula whose generalization to arbit rary q is
10 YUKA U. TAYLOR AND CHRISTOPHER T. WOODW ARD
(6)
{
j12 j23 j13
j34 j14 j24
}
= ∆(123)∆(134)∆(234)∆(124)
∑
(−1)z[z + 1]!f (z)−1
where
(7) f (z) = [ z − j12 − j23 − j13]![z − j13 − j34 − j14]![z − j23 − j34 − j24]!
[z − j12 − j24 − j14]![j12 + j23 + j34 + j14 − z]![j12 + j13 + j34 + j24 − z]!
[j23 + j13 + j14 + j24 − z]!,
∆( abc) =
([jab + jbc − jac]![jab − jbc + jac]![−jab + jbc + jac]!
[jab + jbc + jac + 1]!
)1/2
and the sum is over integers z such that the factorials in f (z) are deﬁned. Because
a large amount of cancellation occurs, (6) is useful for studying as ymptotics only
in special cases.
