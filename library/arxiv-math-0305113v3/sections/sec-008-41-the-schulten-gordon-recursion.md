---
doc_id: arxiv-math-0305113v3
doc_title: "6j SYMBOLS FOR Uq(sl2) AND NON-EUCLIDEAN TETRAHEDRA"
section_id: sec-008-41-the-schulten-gordon-recursion
section_title: "The Schulten-Gordon recursion"
section_number: 4.1
pages: 18-20
source_pdf: arxiv-math-0305113v3.pdf
source_sha256: 7b42bc025aa8212e
toc_source: outline
doc_brief: "6j SYMBOLS FOR Uq(sl2) AND NON-EUCLIDEAN TETRAHEDRA — W e relate the semiclassical asymptotics of the 6 j symbols for the quantized enveloping algebra Uq(sl2) at q a root of unity (resp."
---
Proposition 4.1.1.
(21) P (j23)
{
j12 j23 j13
j34 j14 j24
}
+ [2j23]Q(j23 + 1)
{
j12 j23 + 1 j13
j34 j14 j24
}
+ [2j23 + 2]Q(j23)
{ j12 j23 − 1 j13
j34 j14 j24
}
= 0,
where
P (j23) = [2 j23][2j23 + 1][2j23 + 2][j14 + j13 + j34 + 1][j13 + j34 − j14]
− [2j23][j12 + j13 − j23][j12 + j23 − j13 + 1][j24 + j34 − j23][j24 + j23 − j34 + 1]
− [2j23 + 2][j12 + j23 + j13 + 1][j13 + j23 − j12][j24 + j34 + j23 + 1][j34 + j23 − j24]
and
Q(j23) = ([ j12 + j23 − j13][j12 + j13 − j23 + 1][j24 + j34 − j23 + 1][j24 + j34 − j23]
[j12 + j23 + j13 + 1][j13 + j23 − j12][j24 + j34 + j23 + 1][j34 + j23 − j24])
1
2 .
The proof is a combination of pentagon identities (5), as in [36], and is o mitted.
In the limit r → ∞ the Schulten-Gordon equation (23) simpliﬁes dramati-
cally. Let ∆ ab denote the discrete Laplacian
(∆ abf )(jab) = f (jab + 1) − 2f (jab) + f (jab − 1).
Let τ denote the tetrahedron with lengths lab = ( jab + 1
2 )/r, if it exists, and θab
the exterior dihedral angle around the edge eab. Set
f (jab) =
(
|G+(l)|
1
2
sin(θab)
) 1
2{ j12 j23 j13
j34 j14 j24
}
.
6j SYMBOLS FOR Uq(sl2) AND NON-EUCLIDEAN TETRAHEDRA 19
Let TS ⊂ R6 denote the subset of edge lengths of possibly degenerate tetra-
hedra, with all faces non-degenerate. TS is deﬁned by the inequalities
(22) |G+(τ (d)) > 0|, 1 ≤ a < b < c ≤ 4
|G+(τ )| ≥ 0.
Theorem 4.1.2. Let K be a compact subset of TS and 1 ≤ a < b ≤ 4. There
exists a constant C and a second order diﬀerence operator ǫ(r) with coeﬃcients
bounded by Cr −2 for r suﬃciently large, such that
(23) (∆ ab + 2 − 2 cos θab + ǫ(r))f (jab) = 0
on the relative interior of K.
Remark 4.1.3. One may extend this recursion to the subset of R6 of 6-tuples lab
satisfying only (22) by deﬁning θab to be the imaginary number given by (16).
Proof. Let cd be the opposite edge of ab. A somewhat long computation involving
standard trigonometric identities shows that
(24)
⏐⏐⏐⏐P (jab)
(
sin π
r
)5
− 1
4
d
d cos(lcd) |G+(l)|
⏐⏐⏐⏐ < Cr −2.
Substituting this into the recursion (21) and using the factorizatio n 2.4.1 (g) gives
(25) 1
4 sin(lab) d|G+(l)|
d cos(lcd)
{ jac jab jbc
jbd jcd jad
}
+ 1
4 sin(lab − π
r )·
[|G+(lac, lab + 2π
r , lbc)||G+(lbd, lab + 2π
r , lad)||G+(lac, lab, lbc)||G+(lbd, lab, lad)|]
1
4
{
jac jab + 1 jbc
jbd jcd jad
}
+ 1
4 sin(lab + π
r ) ·
{
jac jab − 1 jbc
jbd jcd jad
}
[|G+(lac, lab− 2π
r , lbc)||G+(lbd, lab− 2π
r , lad)||G+(lac, lab, lbc)||G+(lbd, lab, lad)|]
1
4 = O(r−2)
on the relative interior of K. (Here G+(lac, lab, lbc) etc. refer to Gram matrices of
the faces.) We divide (25) by
(
sin(lab − 2π
r ) sin(lab) sin(lab + 2π
r )
) 1
2
[|G+(lac, lab, lbc)G+(lab, lbd, lad)|]
1
4 .
Using the equality
sin(lab)(sin(lab − 2π/r) sin(lab) sin(lab + 2π/r))
− 1
2 = sin(lab)−1/2(1 + O(r−2))
20 YUKA U. TAYLOR AND CHRISTOPHER T. WOODW ARD
and similar identities one obtains the vanishing of
(26)
− sin(lab)− 1
2 [|G+(lac, lab, lbc)||G+(lab, lbd, lad)|]− 1
4
d|G+(l)|
d cos(lcd)
{ jac jab jbc
jbd jcd jad
}
+sin(lab+ 2π
r )− 1
2 [|G+(lac, lab+ 2π
r , lbc)||G+(lbd, lab+ 2π
r , lad)|]
1
4
{ jac jab + 1 jbc
jbd jcd jad
}
+sin(lab− 2π
r )− 1
2 [G+(lac, lab− 2π
r , lbc)G+(lbd, lab− 2π
r , lad)]
1
4
{ jac jab − 1 jbc
jbd jcd jad
}
up to terms of order r−2. Substituting (16) and (15) into the above gives the
result. □
Remark 4.1.4. An examination of the proof shows that the constant C depends
linearly on a lower bound for ( |G+(lac, lab, lbc)||G+(lab, lbd, lad)|)
1
4 .
