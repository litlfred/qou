---
doc_id: arxiv-1601.08181v3
doc_title: "LOCAL MIRROR SYMMETRY AND THE SUNSET FEYNMAN INTEGRAL"
section_id: sec-018-61-elliptic-fibration-and-even-cohomology
section_title: "Elliptic fibration and even cohomology"
section_number: 6.1
pages: 39-41
source_pdf: arxiv-1601.08181v3.pdf
source_sha256: 85aaa63b54897a5c
toc_source: outline
doc_brief: "LOCAL MIRROR SYMMETRY AND THE SUNSET FEYNMAN INTEGRAL — — We study the sunset Feynman integral deﬁned as the scalar two-point self-energy at two-loop order in a two dimensional space-time."
---
lating ∂ ˆ∆ produces a resolution of singularitiesP ˆ∆◦↠ ˇP ˆ∆◦. The desired triangulation
is achieved by:
–inserting the 1
2-planes Hw (w∈ (∂∆)Z) as in Step 1 of §5.2, which subdivides the
2-face ∆× (−1,−1) and each of the facets
f1 = hull{∆× (−1,−1), (0, 0,−1, 1)},
f2 = hull{∆× (−1,−1), (0, 0, 2,−1)}
intor pieces; and
–further subdividing the facet-pieces by inserting 2-planes through the edges of
∆× (−1,−1) and (0, 0, 1,−1), (0, 0, 0,−1), resp. (0, 0,−1, 0).
The ﬁrst step guarantees a morphismP ˆ∆◦
P◦
↠ P∆◦, with generic ﬁberPW. Its restriction
to an anticanonical (Calabi-Yau) hypersurfaceX◦ ı
⊂ P ˆ∆◦, cut out by a generic Laurent
polynomial (with Newton polytope ˆ∆◦), produces a Weierstrass elliptic ﬁbrationρ◦ :
X◦↠ P∆◦. The discriminant locus ofρ◦ (over which the ﬁber isI1) is a higher-genus
curve meeting D∆◦ properly; in particular,(ρ◦)−1 of components ofD∆◦ (and of their
intersections) are smooth.
Let D0 ∼= P∆◦ denote the (zero-)section of ρ◦ given by intersecting X◦ with the
component of D ˆ∆◦ dual to (0, 0,−1,−1)∈ (∂ ˆ∆)Z. Writing D∆◦ =∪r
i=1Ci (with the
counterclockwise ordering), the divisorsDi := (ρ◦)−1(Ci) are the intersections withX◦
40 SPENCER BLOCH, MATT KERR & PIERRE V ANHOVE
of components dual to the{vi× (−1,−1)} (where{vi} are the vertices of∆).
C
C
C
D
DD1 3
2
3
0
2
1
D
(In the sequel,Ci will meanD0∩Di⊂ X◦.) There are ﬁve more components ofD ˆ∆◦:
those dual to(0, 0, 1,−1), (0, 0, 0,−1), and(0, 0,−1, 0) do not meetX◦; and we denote
byD′,D′′ the intersections withX◦ of those dual to(0, 0, 2,−1) resp. (0, 0,−1, 1).
The divisors of the toric coordinates{Xi}4
i=1 restricted to X◦ are then given by
{
(X1) =∑r
i=1v(1)
i Di, (X2) =∑r
i=1v(2)
i Di,
(X3) = 2D′−D′′−∑r
i=0Di, (X4) =D′′−D′−∑r
i=0Di
(6.1)
so that in CH 1(X◦) ∼= H2(X◦, Z) we have D′ ≡ 2∑r
i=0Di, D′′ ≡ 3∑r
i=0Di, and
Dr−1,Dr∈ span⟨{Di}r−2
i=1⟩. NowD′∩D0 andD′′∩D0 are empty (as the corresponding
faces of ˆ∆◦ meet in vertices), and so inCH 2(X◦) (hence H4(X◦, Z))(10)
D0·D0≡−
r∑
i=1
D0·Di =−
r∑
i=1
Ci≡−E◦ (6.2)
where E◦ is a general anticanonical (elliptic) curve in D0 ∼= P∆◦. Writing di for
𝓁(ith edge of∂∆◦), so thatr◦ =∑r
i=1di, we therefore have
(D0·Ci) = (D0·D0·Di) =−(E◦·Di) =−(E◦·Ci)D0 =−di (6.3)
for i = 1,...,r .
From the ﬁrst line of (6.1), we also haveCr−1,Cr∈ span⟨{Ci}r−2
i=1⟩ so that{Ci}r−2
i=1
spanH2(D0), and[(Ci·Cj)D0]r−2
i,j=1 = [(Ci·Dj)X◦]r−2
i,j=1 is nondegenerate. Since a general
ﬁberC0 of ρ◦ satisﬁes(C0·D0) = 1 and (C0·Di) = 0 (i >0), [(Ci·Dj)X◦]r−2
i,j=0 is in
fact nondegenerate. Using thatH1,1(X◦) =h2,1(X) =r− 1, it follows that a basis for
V =Heven(X◦, C) =⊕3
k=0Hk,k(X◦)
is given by{X◦;D0,...,D r−2;C0,...,C r−2;p} where p∈ X◦ is a point. Write
Jj =
r−2∑
k=0
αk
jDk (αk
j∈ Q; j = 0,...,r − 2) (6.4)
(10)We shall use· and often nothing as cup product onH even.
41
for the basis ofH2(X◦, Q) Poincaré-dual to the{Cj}r−2
j=0⊂H4(X◦, Q).
Clearly all theα0
i = 0 for i> 0, so using (6.3) we ﬁnd that
{
J0 =D0 + (π◦)−1E◦ =D0 +D1 +··· +Dr =D0 +∑r−2
i=1αi
0Di
D0 =J0−∑r−2
i=1diJi
(6.5)
hence (by (6.2))
J2
0 =r◦C0 +C1 +··· +Cr =r◦C0 +
r−2∑
i=1
αi
0Ci. (6.6)
For the triple-products, we evidently haveJ3
0 =r◦ (dropping the class of the point“p”),
and JiJjJk = 0 if i,j,k > 0. Forj >0 we ﬁnd (by (6.6)
J2
0Jj =
r−2∑
i=1
αi
0(Ci·Jj) =αj
0, (6.7)
while fori,j > 0
J0JiJj =
r−2∑
k=1
αk
jJ0JiDk =
∑
k
αk
jD0JiDk =
∑
k
αk
j (Ji·Ck) =αi
j. (6.8)
In particular, [αi
j]r−2
i,j=1 is symmetric, which reﬂects the fact that it is the inverse of
[(Ci·Cj)D0]r−2
i,j=1 (which can be computed from the𝓁-vectors of [DK, §5]).
From (6.7) and (6.8) we also have
JiJj =αi
jC0 and J0Jj =
r−2∑
i=0
αj
iCi. (6.9)
Since D0·J0 =−E◦ +E◦ = 0 by (6.2) and (6.5), using (6.3) and (6.9) to evaluate
(0 =)D0·J0·Jj yields the intriguing relations
{
αj
0 =∑r−2
i=1diαi
j (j = 1,...,r − 2)
r◦ =∑r−2
i=1diαi
0. (6.10)
For the sequel we set˜αi
j =J0JiJj, which allows us to rewrite (6.10) as˜α0
j =∑r−2
i=1di ˜αi
j
for j = 0,...,r − 2.
