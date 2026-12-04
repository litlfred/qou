---
doc_id: arxiv-1208.1586v4
doc_title: "TETRAHEDRON AND 3D REFLECTION EQUATIONS FROM QUANTIZED ALGEBRA OF FUNCTIONS"
section_id: sec-003-23-aqsl3-and-intertwiner
section_title: "Aq(SL3) and intertwiner"
section_number: 2.3
pages: 6-9
source_pdf: arxiv-1208.1586v4.pdf
source_sha256: 489a020274ec1316
toc_source: outline
doc_brief: "TETRAHEDRON AND 3D REFLECTION EQUATIONS FROM QUANTIZED ALGEBRA OF FUNCTIONS — Soibelman’s theory of quantized function algebra Aq(SLn) provides a representation theoretical scheme to construct a"
---
be called intertwiner. By Schur’s lemma, it is unique up to an overall normalization. The ﬁrst
nontrivial situation arises in Aq(SL3), where one has the equivalence π121 ≃ π212 reﬂecting the
Coxeter relation s1s2s1 = s2s1s2. Let
Φ : Fq ⊗ Fq ⊗ Fq − → Fq ⊗ Fq ⊗ Fq (2.11)
be the associated intertwiner. It is characterized by the relations :
π212(∆( f )) ◦ Φ = Φ ◦ π121(∆( f )) ( ∀f ∈ Aq(SL3)), (2.12)
Φ( |0⟩ ⊗ |0⟩ ⊗ |0⟩) = |0⟩ ⊗ |0⟩ ⊗ |0⟩, (2.13)
where the latter just ﬁxes a normalization. As in the case of quantu m R matrices, we ﬁnd it
convenient to work with R deﬁned by
R = Φ P13 : Fq ⊗ Fq ⊗ Fq − → Fq ⊗ Fq ⊗ Fq, (2.14)
where P13(x ⊗ y ⊗ z) = z ⊗ y ⊗ x. The intertwining relation for R reads
π212(∆( f )) ◦ R = R ◦ π121( ˜∆( f )) ( ∀f ∈ Aq(SL3)), (2.15)
where ˜∆( f ) = P13(∆( f ))P13, namely,
˜∆( tij) =
∑
l1,l2
tl2j ⊗ tl1l2 ⊗ til1 . (2.16)
For instance, the equation (2.15) with f = t11 gives
µ1(1 ⊗ a− ⊗ 1)R = R
(
µ2
1(a− ⊗ 1 ⊗ a−) − qµ2(k ⊗ a− ⊗ k)
)
. (2.17)
The R is regarded as a matrix R = (Rabc
ijk ) whose elements are speciﬁed by
R(|i⟩ ⊗ |j⟩ ⊗ |k⟩) =
∑
a,b,c
Rabc
ijk |a⟩ ⊗ |b⟩ ⊗ |c⟩. (2.18)
The normalization condition (2.13) becomes R000
000 = 1. Introduce the notations
(q)i =
i∏
j=1
(1 − qj),
{ i1, . . . , ir
j1, . . . , js
}
=
{ ∏ r
k=1(q2)ik∏ s
k=1(q2)jk
∀ik, jk ∈ Z≥0,
0 otherwise .
Except the dependence on the parameters µi, the following is essentially due to [18].
Theorem 2.3. The equation (2.15) with R000
000 = 1 has a unique solution. It has the form
Rabc
ijk = µa−j+k
1 µb−a−k
2 Rabc
ijk , (2.19)
where Rabc
ijk is independent of the parameters and given by
Rabc
ijk = δi+j,a+bδj+k,b+c
∑
λ+µ=b
(−1)λqi(c−j)+(k+1)λ+µ(µ−k)
{ i, j, c + µ
µ, λ, i − µ, j − λ, c
}
, (2.20)
where the sum is over λ, µ ∈ Z≥0 such that λ + µ = b.
TETRAHEDRON AND 3D REFLECTION EQUATIONS 7
Proof. For the choices f = t13 and t31, (2.15) reads
(qb+c − qj+k)Rabc
ijk = 0, (qa+b − qi+j )Rabc
ijk = 0
giving the factor δi+j,a+bδj+k,b+c in (2.20). We call this support property conservation law .
Thanks to it, one readily checks that Rabc
ijk deﬁned in (2.19) obeys the recursion relations inde-
pendent of the parameters. Let us pick the following two among the m:
f = t32 : Rabc
ijk = (1 − q2c+2)qa−jRa,b−1,c+1
i−1,j,k + qc−jRa−1,b,c
i−1,j,k , (2.21)
f = t33 : Rabc
ijk = Ra−1,b,c−1
i,j−1,k − qa+c+1Ra,b−1,c
i,j−1,k . (2.22)
They can be iterated m times to reduce i and j indices as
Rabc
ijk = δi+j,a+bδj+k,b+c
m∑
r=0
q(m−r)(c−j)+r(a−j−m+r)
{ m, c + r
r, m − r, c
}
Ra−m+r,b−r,c+r
i−m,j,k ,
Rabc
ijk = δi+j,a+bδj+k,b+c
m∑
r=0
(−1)rqr(a+c−2m+2r+1)
{ m
r, m − r
}
Ra−m+r,b−r,c−m+r
i,j−m,k .
Combining them, we get (2.20). Since the intertwiner exists, the valid ity of (2.15) for the other
f ’s is guaranteed. □
Proposition 2.4. The matrices R and R = (Rabc
ijk ) have the properties
R−1 = R|µ1↔µ2 , R−1 = R, (2.23)
(q2)a(q2)b(q2)c Rabc
ijk = (q2)i(q2)j(q2)k Rijk
abc. (2.24)
Proof. Take αi = βi in (2.6) without inﬂuencing the relations (2.10), (2.19) and the param eters
µi and νi. Then πℓ(tij) = πℓ(tji) holds for any i, j, ℓ, and therefore π121( ˜∆( tij)) = π121(∆( tji))
by (2.16). Thus the deﬁning equations (2.15) for R are equivalent to those for R−1 with the
interchange µ1 ↔ µ2. This proves the ﬁrst equality in (2.23), which also implies the second o ne
by (2.19). Next to show (2.24) we tune the parameter as µ1 = µ2 = ν1 = ν2 = 1, α 1 = α2 and
β1 = β2 without violating (2.10). Then we have R = R by (2.19), hence (2.24) is the assertion
that DR is symmetric. Here D = D ⊗ D ⊗ D with D ∈ End(Fq) being a diagonal operator
deﬁned by
D|m⟩ = (q2)m|m⟩. (2.25)
From (2.5) we see ( a±)T = Da∓D−1 and ( k)T = DkD−1 for the transposed actions on the
Fock space. Under the above choice of the parameters, this leads to
π1(tij)T = Dπ2(tj′i′ )D−1, π 2(tij)T = Dπ1(tj′i′ )D−1 (i′ = 4 − i)
for the single representations (2.6), therefore
(π212∆( tij))T = D(π121 ˜∆( tj′i′ ))D−1, (π121 ˜∆( tij))T = D(π212∆( tj′i′ ))D−1
for their tensor products. See (2.16). Taking the transpose of ( 2.15) by means of the above
formula, one ﬁnds that D−1RT D again satisﬁes (2.15). Since the intertwiner is unique up to
normalization and R and D−1RT D coincide on |0⟩ ⊗ |0⟩ ⊗ |0⟩, we conclude D−1RT D = R hence
(DR)T = DR. □
Remark 2.5. If σ1 and σ2 are retained in (2.6), the intertwining relation (2.15) has the solution
only if σ1 = σ2. The resulting modiﬁcation of (2.19) is only to multiply an overall power of σ1
on its RHS.
The equation (2.12) or (2.15) have also been considered eﬀectively in several guises and
referred as tetrahedral Zamolodchikov algebra, local Yang-Bax ter equation or quantum Ko-
repanov equation, etc. See for example [32, 24, 25, 20, 7, 6].
The result (2.20) has been obtained by using (2.15) with f = t32 and t33. It is the same route
as those taken in [18] and [22], although the formulas therein conta in misprints unfortunately.
8 ATSUO KUNIBA AND MASATO OKADO
One can derive apparently diﬀerent expressions from other choice s of f . Here we include a
remark on the choice f = t11 given in (2.17). In terms of the matrix elements of R it reads
(1 − q2b)Rabc
ijk = (1 − q2i)(1 − q2k)Ra,b−1,c
i−1,j,k−1 − qi+k+1(1 − q2j)Ra,b−1,c
i,j−1,k . (2.26)
On the other hand, recall the 3D R matrix [7, eq.(30)] whose elements are given by
⟨i, j, k|r|a, b, c⟩ = δi+j,a+bδj+k,b+c
q(a−j)(c−j)
(q2)b
Pb(q2i, q2j, q2k), (2.27)
where Pm is determined by the recursion
Pm(x, y, z) = (1 − x)(1 − z)Pm−1(q−2x, y, q−2z) − q2−2mxz(1 − y)Pm−1(x, q−2y, z) (2.28)
and the initial condition P0(x, y, z) = 1. In (2.27) we have removed the power q−β and the sign
(−1)β in [7, eq.(30)] in view of the fact that the ﬁrst one is absent in [6, eq.(5 9)] and the latter
can be absorbed into ε in [6, eq.(22)]. We point out that
Rabc
ijk = ⟨i, j, k|r|a, b, c⟩. (2.29)
To show this, substitute the RHS of (2.27) into (2.26). Then it agree s with (2.28) due to the
conservation law a + b = i + j and b + c = j + k. It remains to check the initial condition
Ra0c
ijk = δi+j,aδj+k,c q(a−j)(c−j) = δi+j,aδj+k,c qik, (2.30)
which is straightforward by (2.20). Thus (2.29) has been proved. N ote that the formula (2.27)
with (2.19) tells
Rabc
ijk = Rcba
kji , R abc
ijk = Rcba
kji . (2.31)
Remark 2.6. One can show that Rabc
ijk is a polynomial in q with integer coeﬃcients. More
precisely, Rabc
ijk ∈ qξZ[q2] where ξ = 0, 1 is speciﬁed by ξ ≡ (a − j)(c − j) mod 2. The matrix
R = (Rabc
ijk ) := R|q=0
has the elements
Rabc
ijk = Rabc
ijk |q=0 = δi+j,a+bδj+k,b+cδi,b+(a−c)+δj,min(a,c)δk,b+(c−a)+, (2.32)
where ( y)+ = max( y, 0). The proof is far simpler than the analogous result on K in Theorem
3.5 which will be detailed in Appendix C. Moreover, (2.23) implies R = R−1. Thus R deﬁnes a
bijection on each ﬁnite set {(a, b, c) ∈ (Z≥0)3 |a + c = const, b + c = const} characterized by the
values of conserved quantities. We call R combinatorial 3D R. It is analogous to the q = 0 case
of quantum R matrices, which has led to many applications. See for example [27, 13 ]. More
remarks are in order in Section 2.5.
Example 2.7. The following is the list of all the nonzero Rabc
314.
R041
314 = −q2(1 − q4)(1 − q6)(1 − q8),
R132
314 = (1 − q6)(1 − q8)(1 − q4 − q6 − q8 − q10),
R223
314 = q2(1 + q2)(1 + q4)(1 − q6)(1 − q6 − q10),
R314
314 = q6(1 + q2 + q4 − q8 − q10 − q12 − q14),
R405
314 = q12.
Thus Rabc
314 = δa,1δb,3δc,2 in agreement with (2.32).
TETRAHEDRON AND 3D REFLECTION EQUATIONS 9
