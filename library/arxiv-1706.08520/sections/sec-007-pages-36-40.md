---
doc_id: arxiv-1706.08520
doc_title: "Operator bases, S-matrices, and their partition functions"
section_id: sec-007-pages-36-40
section_title: "pages 36-40"
pages: 36-40
source_file: JHEP102017199.pdf.txt
source_sha256: ac22c2d0e3ec11f1
toc_source: none (split by page, agent manual ingest)
text_source: supplied-text
doc_brief: "Operator bases, S-matrices, and their partition functions — 19 sections: pages 1-5; pages 6-10; pages 11-15"
---
B(k)



 = ck with the ck given in eq. (5.46).
To determine primary and secondary invariants, we go degree-by-degree. Let kmin be
the lowest degree for which B(k)is non-empty. The Hilbert series will indicate how many
elements in B(kmin)should be considered primary invariants and how many secondary, and
one then splits up the elements of B(kmin) accordingly. We then increment the degree and
repeat. At degree k, the Hilbert series may indicate that B(k)contains new primary and/or
secondary invariants: one identifies these by finding the elements of B(k) which are linearly
independent from degree k polynomials built from already identified primary and secondary
invariants (see below for an example). The Hilbert series provides much information on
where to look for primary and secondary invariants. Finally, one needs to make sure that
a candidate set of primary invariants is algebraically independent. This is easily done by
computing the Jacobian determinant, which is non-vanishing if and only if the polynomials
are algebraically independent. This algorithm terminates when the Hilbert series indicates
no further primary or secondary invariants remain.
5.6.1 The n = 5 operator basis
We now use the above algorithm to obtain the operator basis for n = 5 identical scalars
in d ≥ 4 dimensions, i.e. find a set of primary and secondary invariants for M
(S)O(d≥4)×S5
5,K
.
This ring is isomorphic to the invariant ring C[x1, . . . , x5]
S5 where the xi are a basis for
the S5 representation V(3,2), eq. (5.42).31
The Hilbert series is readily calculated as
H
(S)O(d≥4)×S5
5,K =
1 + t
6 + t7 + t8 + t9 + t15
(1 − t
2)(1 − t3)(1 − t4)(1 − t5)(1 − t6)
(deg(sij ) = 1) (5.50a)
= 1 + t
2 + t3 + 2t4 + 2t5 + 5t6 + 4t7 + 8t8 + 9t9 + 13t10 + . . . , (5.50b)
where, for simplicity, we set deg(sij ) = deg(xa) = 1 (send t → t
2
to obtain our conventional grading deg(sij ) = 2). The Hilbert series indicates that a minimal set of generators consists of five primary invariants {θ2, θ3, θ4, θ5, θ6} and six secondary invariants
{η0, η6, η7, η8, η9, η15} where the subscript indicates the degree. The degree-zero secondary
is just the trivial element, η0 = 1. We note in passing the palindromic nature of the
numerator, which indicates the ring is Gorenstein.
31Explicitly, the change of basis is


X1
X2
X3
X4
X5
x1
x2
x3
x4
x5


=


1 1 1 1 −1 −1 −1 −1
1 −1 1 1 1
−1 1 1 1 1
1 1 1 1
1 1 1 1
1 −1 −1 1
1 −1 −1 1
1 −1 −1 1
1 −1 −1 1
1 −1 −1 1




s12
s13
s14
s15
s23
s24
s25
s34
s35
s45


. (5.49)
– 51 –

JHEP10(2017)199
Eq. (5.50b) indicates there are no degree one elements. Indeed, all degree one elements
of C[x1, . . . , x5] vanish under symmetrization, e.g. (x1)
∗ =
1
5!
P
σ∈S5
ρ(3,2)(σ)x1 = 0.
The degree two elements of C[x1, . . . , x5] are spanned by the monomials xaxb; we
symmetrize over these to obtain elements of C[x1, . . . , x5]
S5
. We only need to symmetrize
over x
2
1
and x1x2, so that the set in eq. (5.48) is
A
(2) = {(x2
1
)
∗
,(x1x2)
∗
},
where the symmetrization gives32
(x
2
1
)
∗ = (x1x2)∗ = 3x2
1 − 2x1x2 + 3x
2
2 − 2x1x3 − 2x2x3 + 3x
2
3 − 2x1x4
− 2x2x4 + 2x3x4 + 3x
2
4 + 4x1x5 − 4x3x5 − 4x4x5 + 4x
2
5
. (5.51)
The linear dependence between (x
2
1
)
∗ and (x1x2)∗
is trivial to solve and we may simply take
B(2) = {(x
2
1
)
∗}. The Hilbert series tells us this element is a primary invariant, so we set
θ2 = (x
2
1
)
∗
. (5.52)
We note that θ2, as given in eq. (5.51), is precisely what is obtained by taking
s
2
12 + s
2
13 + · · · + s
2
45 and converting the sij → (Xi
, xa) (using eq. (5.49)) and setting Xi = 0.
At degree three we consider A(3) = {(x
3
1
)
∗
,(x
2
1x2)
∗
,(x1x2x3)
∗}. The first two elements
vanish; the last one does not and we can take it to be the primary invariant θ3,
θ3 = (x1x2x3)
∗ = x3
1 − x
2
1x2 − x1x
2
2 + x
3
2 − x
2
1x3 + 4x1x2x3 − x
2
2x3 − x1x
2
3 − x2x
2
3
+ x
3
3 − x
2
1x4 + 2x1x2x4 − x
2
2x4 − x1x3x4 − x2x3x4 + x
2
3x4 − x1x
2
4
− x2x
2
4 + x3x
2
4 + x
3
4 + 2x
2
1x5 − 3x1x2x5 + 3x2x3x5 − 2x
2
3x5 + 2x1x4x5
+ x2x4x5 − 2x3x4x5 − 2x
2
4x5 − x2x
2
5 + 2x4x
2
5
(5.53)
This is precisely what is obtained by taking s
3
12+· · ·+s
3
45 and using eq. (5.49), setting Xi = 0.
At degree four A(4) = {(x
4
1
)
∗
,(x
3
1x2)
∗
,(x
2
1x
2
2
)
∗
,(x
2
1x2x3)
∗
,(x1x2x3x4)
∗}. By direct
calculation, the first four elements are equal to each other; therefore, we can take
B(4) = {(x
4
1
)
∗
,(x1x2x3x4)
∗}. The Hilbert series indicates there is a new primary invariant at degree four, while the other degree four element comes from θ
2
2
. Therefore there
must be some linear combination such that a1(x
4
1
)
∗ + a2(x1x2x3x4)∗ = θ2
2
.
Let us use the numerical evaluation described above to find the relationship between
θ
2
2
and the elements of B(4) (although the relationship is not hard to find by hand in this
case). Since
