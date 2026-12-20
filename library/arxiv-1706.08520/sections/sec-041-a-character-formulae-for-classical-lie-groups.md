---
doc_id: arxiv-1706.08520v1
doc_title: "Typeset in JHEP format IPMU17-0083"
section_id: sec-041-a-character-formulae-for-classical-lie-groups
section_title: "A Character formulae for classical Lie groups"
section_number: null
pages: 78-82
source_pdf: 1706.08520v1.pdf
source_sha256: e54cd4b54826eea8
toc_source: outline
---
The Weyl character formula (WCF) provides an explicit formula to obtain the characters
of irreducible representations. The WCF is covered in most group theory textbooks, for
example [89, 90]; here, we only review the bare bones of the formula and then specify
directly toSO(d) characters.
Let G be a compact, connected Lie group of rankr. We denote the coordinates of
the torus byx = (x1,...,x r). Let l = (l1,...,l r) be the highest weight vector—in the
orthonormal basis—of an irreducible representation. Let ρ be the half-sum of positive
roots,
ρ = 1
2
∑
α∈rt+(G)
α. (A.1)
The WCF then gives the character for the irreducible representation to be
χl(x) = Aρ+l
Aρ
, (A.2)
where Aλ is an antisymmetric sum of the Weyl groupW acting on the vectorλ,
Aλ =
∑
w∈W
(−1)wxw(λ), (A.3)
where (−1)w =sgn(w) is the sign of group elementw∈W.
Aρ in eq. (A.2) can be shown to be equal to a certain product over the positive roots
(this is sometimes referred to as Weyl’s denominator formula):
Aρ =
∏
α∈rt+(G)
(xα/2−x−α/2) =xρ ∏
α∈rt+(G)
(1−x−α), (A.4)
where the second equality follows from the deﬁnition ofρ, eq. (A.1). In particular, the prod-
uct A∗
ρAρ =A−ρAρ is equal to the Jacobian factor that shows up in the Weyl integration
formula,
A∗
ρAρ =
∏
α∈rt+(G)
(1−xα)(1−x−α) =
∏
α∈rt(G)
(1−xα). (A.5)
The WCF for the classical groups can be cast into a more “user-friendly” expression
involving determinants. The basic identity is that the anti-symmetric sum of permutations
gives a determinant, ∑
σ∈Sr
(−1)σxλ1
σ(1)...x λr
σ(r) = det(xλj
i ). (A.6)
Since the the Weyl group contains the permutation group, this allows us to rewrite the sum
overW in eq. (A.3) in terms of various determinants. For further details on how to obtain
these, as well as other useful formulas, see [89].
– 76 –
WCF forSO(d)
For even dimensions,d = 2r, the Weyl group consists of permutations together with an
even number of sign ﬂips:WSO(2r) = Sr ⋉ (Zr
2/Z2) where theZr
2 are ther diﬀerent sign
ﬂips we can perform onλ = (λ1,...,λ r) and the modding out byZ2 is requiring only even
numbers of sign ﬂips. The half-sum on positive roots isρ = (r− 1,r− 2,..., 0).
The numeratorASO(2r)
ρ+l can be computed from eq. (A.3) by ﬁrst summing over the sign
ﬂips and then the permutations in the Weyl group [89]:
ASO(2r)
λ =
∑
σ∈Sr
(−1)σ ∑
even ﬂips
xλ1
σ(1)··· xλr
σ(r)
=
∑
σ∈Sr
(−1)σ 1
2

 ∑
all ﬂips
xλ1
σ(1)··· xλr
σ(r) +

 ∑
even ﬂips
−
∑
odd ﬂips

xλ1
σ(1)··· xλr
σ(r)


= 1
2
∑
σ∈Sr
(−1)σ
[(
xλ1
σ(1) +x−λ1
σ(1)
)
···
(
xλr
σ(r) +x−λr
σ(r)
)
+
(
xλ1
σ(1)−x−λ1
σ(1)
)
···
(
xλr
σ(r)−x−λr
σ(r)
)]
= 1
2
(
det
[
xλj
i +x−λj
i
]
+det
[
xλj
i −x−λj
i
])
, (A.7)
where λ = ρ +l, and we have applied the determinant formula eq. (A.6). Note that the
second determinant above vanishes iflr = 0. Using the special casel = (0,··· , 0) in the
above, we obtain the denominator:
ASO(2r)
ρ = 1
2det
[
xρj
i +x−ρj
i
]
=
⏐⏐⏐⏐⏐⏐⏐⏐
xr−1
1 +x−(r−1)
1 ··· x1 +x−1
1 1
... ... ...
xr−1
r +x−(r−1)
r ··· xr +x−1
r 1
⏐⏐⏐⏐⏐⏐⏐⏐
=
⏐⏐⏐⏐⏐⏐⏐⏐
(
x1 +x−1
1
)r−1
··· x1 +x−1
1 1
... ... ...(
xr +x−1
r
)r−1··· xr +x−1
r 1
⏐⏐⏐⏐⏐⏐⏐⏐
=V (x1 +x−1
1 ,...,x r +x−1
r ), (A.8)
where V (y1,...,y r) is the Vandermonde determinant
V (y1,...,y r) =
∏
1≤i<j≤r
(yi−yj). (A.9)
Using yi−yj =xi
(
1−x−1
i xj
)(
1−x−1
i x−1
j
)
, one gets
ASO(2r)
ρ =xr−1
1 xr−2
2 ...x r−1
∏
1≤i<j≤r
(
1−x−1
i x−1
j
)(
1−x−1
i xj
)
, (A.10)
which manifestly agrees with eq. (A.4). Putting it all together, the character for an irre-
ducible representation ofSO(2r) labeled byl is given by
χ(2r)
l (x) =
1
2
(
det
[
xλj
i +x−λj
i
]
+det
[
xλj
i −x−λj
i
])
V (x1 +x−1
1 ,...,x r +x−1r ) , (A.11)
with λj =ρj +lj =r−j +lj.
– 77 –
For odd dimensions,d = 2r + 1, the Weyl group consists of permutations together
with any number of sign ﬂips:WSO(2r+1) = Sr ⋉Zr
2. The half-sum on positive roots is
ρ = (r− 1
2,r− 3
2,..., 1
2). Following a similar procedure to the above, we get [89]
ASO(2r+1)
ρ+l = det
[
xλj
i −x−λj
i
]
, (A.12)
where λ =ρ +l so thatλj =r−j + 1
2 +lj. When specifying tol = (0,··· , 0), we get
ASO(2r+1)
ρ =V (x1 +x−1
1 ,...,x r +x−1
r )
(
x
1
2
1−x
− 1
2
1
)
...
(
x
1
2
r−x
− 1
2
r
)
(A.13)
Combining it all together, the character is given by
χ(2r+1)
l (x) = det
[
xλj
i −x−λj
i
]
V (x1 +x−1
1 ,...,x r +x−1r )∏r
i=1
(
x
1
2
i −x
− 1
2
i
), (A.14)
with λj =r−j + 1
2 +lj.
Explicit formulas for certain representations
For reference, here we record the speciﬁc characters ofSO(d) irreps that are either utilized
frequently in this work or may be useful for Hilbert series calculations.
The character of the vector representation,l = (1, 0,..., 0), in even and odd dimensions
is
χ(2r)
(1,0,...,0)(x) =
r∑
i=1
(
xi + 1
xi
)
, (A.15a)
χ(2r+1)
(1,0,...,0)(x) = 1 +
r∑
i=1
(
xi + 1
xi
)
. (A.15b)
The properties of spinors depends ond mod 8. In odd dimensions, spinors are either
real or pseudo-real; therefore, the characters of spinors in odd dimensions are always self-
conjugate. Thed = 3, 5, 7, and 9 spin1/2 characters are
d = 3 : χ(3)
( 1
2 ) =√x + c.c.,
d = 5 : χ(5)
( 1
2, 1
2 ) =√x1x2 +
√x1
x2
+ c.c.,
d = 7 : χ(7)
( 1
2, 1
2, 1
2 ) =√x1x2x3 +
√x1x2
x3
+
√x1x3
x2
+
√x2x3
x1
+ c.c.,
d = 9 : χ(9)
( 1
2, 1
2, 1
2, 1
2 ) =√x1x2x3x4 +
√x1x2x3
x4
+
√x1x2x4
x3
+
√x1x3x4
x2
+
√x2x3x4
x1
+
√x1x2
x3x4
+
√x1x3
x2x4
+
√x1x4
x2x3
+ c.c.,
(A.16)
where + c.c. means+ complex conjugate,x∗
i =x−1
i . In even dimensions, spinors are chiral.
These spinors may be real, pseudo-real, or complex. They are complex ind = 2 mod 8
and d = 6 mod 8 (i.e. d = 2 mod 4); in this case the characters for the chiral spinors are
conjugate: χ(4k+2)
(l1,...,−l2k+1) =
(
χ(4k+2)
(l1,...,l2k+1)
)∗. In d = 4 mod 8 spinors are pseudo-real, while
– 78 –
they are real ind = 8 mod 8; in both cases, the characters for the chiral representations
are self-conjugate:χ(4k+4)
(l1,...,±l2k+2) =
(
χ(4k+4)
(l1,...,±l2k+2)
)∗. One readily sees these properties in the
equation below, which gives the characters for spinors ind = 2, 4, 6, and 8:
d = 2 :
χ(2)
( 1
2 ) =√x
χ(2)
(− 1
2 ) = 1√x
d = 4 :
χ(4)
( 1
2, 1
2 ) =√x1x2 + c.c.
χ(4)
( 1
2,− 1
2 ) =
√x1
x2
+ c.c.
d = 6 :
χ(6)
( 1
2, 1
2, 1
2 ) =√x1x2x3 +
√ x1
x2x3
+
√ x2
x1x3
+
√ x3
x1x2
χ(6)
( 1
2, 1
2,− 1
2 ) = 1√x1x2x3
+
√x2x3
x1
+
√x1x3
x2
+
√x1x2
x3
d = 8 :
χ(8)
( 1
2, 1
2, 1
2, 1
2 ) =√x1x2x3x4 +
√x1x2
x3x4
+
√x1x3
x2x4
+
√x1x4
x2x3
+ c.c.
χ(8)
( 1
2, 1
2, 1
2,− 1
2 ) =
√ x1
x2x3x4
+
√ x2
x1x3x4
+
√ x3
x1x2x4
+
√ x4
x1x2x3
+ c.c.
(A.17)
As a side comment we remind the reader that if we include fermions we are actually working
with the covering groupSpin(d) of SO(d). Computations in this paper frequently involve
integrating over the group using contour integrals; as discussed at the end of section 3.3,
we need to make sure to do this properly for the covering group. In practice, this is simply
achieved by sendingxi→x2
i, so that all the square roots in the above characters disappear.
Finally, we mention that the fundamental weights in the orthonormal basis have high-
est weight vectors l = (1 , 0,..., 0), (1, 1, 0,..., 0), (1, 1, 1, 0,..., 0), etc. They corre-
spond to the vector and anti-symmetric representations. For even d, the d
2-forms have
l = (1, 1, 1,..., ±1).
Character formulae forSU (r + 1) and Sp(2r)
We reproduce results found ine.g. [89] for character formulae in the orthogonal basis for
the remaining classical groups.
The character for the representation of SU (r + 1) with highest weight vector l =
(l1,...,l r) can be written as a ratio determinants of(r + 1)× (r + 1) matrices,
χSU (r+1)
l (x) =
det
[
xli+r+1−i
j
]
det
[
xr+1−i
j
] , (A.18)
where l = (l1,...,l r, 0), and xr+1 = ∏r
i=1x−1
i . Leaving xr+1 independent, this is the
character formula forU(r + 1) and is a Schur polynomial.
The character for a representation ofSp(2r) with highest weight vectorl = (l1,...,l r)
can be written as a ratio of determinants ofr×r matrices,
χSp(2r)
l (x) =
det
[
x(li+r+1−i)
j −x−(li+r+1−i)
j
]
det
[
x(r+1−i)
j −x−(r+1−i)
j
] . (A.19)
– 79 –
