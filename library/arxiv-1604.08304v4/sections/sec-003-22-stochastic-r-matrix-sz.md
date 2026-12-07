---
doc_id: arxiv-1604.08304v4
doc_title: "STOCHASTIC R MATRIX FOR Uq(A(1) n )"
section_id: sec-003-22-stochastic-r-matrix-sz
section_title: "Stochastic R matrix S(z)"
section_number: 2.2
pages: 5-8
source_pdf: arxiv-1604.08304v4.pdf
source_sha256: cd1ce8a4348f752c
toc_source: outline
---
End(Vl ⊗Vm) of the R matrix by
S(z)(|α⟩ ⊗ |β⟩) =
∑
γ,δ
S(z)γ,δ
α,β|γ⟩ ⊗ |δ⟩, S (z)γ,δ
α,β =qηR(z)γ,δ
α,β, (15)
η =ηγ,δ
α,β =
∑
1≤i<j≤n+1
(βi −γi)γj −
∑
1≤i<j≤n+1
αi(βj −γj) =
∑
1≤i<j≤n+1
(δiγj −αiβj), (16)
where the sum ∑
γ,δ is taken over γ ∈Bl,δ ∈Bm as in (6). The last equality in (16) is derived by using
αi +βi =γi +δi. We also introduce ˇS(z) = PS (z). The both S(z) and ˇS(z) will be called the stochastic
R matrix or just S matrix for short.
Proposition 4. TheS matrix satisﬁes the inversion relation ˇSl,m(z) ˇSm,l(z−1) = idVm⊗Vl and the Yang-
Baxter equation Sl,m
2,3 (y)Sk,m
1,3 (xy)Sk,l
1,2(x) = Sk,l
1,2(x)Sk,m
1,3 (xy)Sl,m
2,3 (y).
Proof. The inversion relation is obvious. Consider the Yang-Baxter equatio n depicted in (10). In view of
the last expression in (16) we concern the sum of the three η’s on each side:
X =β′
iα′
j −αiβj +γ′′
iβ′′
j −β′
iγ′
j +γ′
iα′′
j −α′
iγj,
Y =γ′
iβ′
j −βiγj +γ′′
iα′
j −αiγ′
j +β′′
iα′′
j −α′
iβ′
j.
It suﬃces to check (i) X and Y are independent of α′,β ′,γ ′, (ii) X =Y . The both are easy to verify by
using the weight conservation condition. □
Lemma 5. ForUq(A(1)
1 ), the following relation is valid:
(∆ f1)s(|0,A ⟩ ⊗ |0,B ⟩) = F (s,A +B)
∑
a1+b1=s
qa1b2
(A
a1
)
q2
(B
b1
)
q2
|a1,a 2⟩ ⊗ |b1,b 2⟩,
whereF is a known function and a2,b 2 are determined from a1,b 1 by a1 +a2 =A,b 1 +b2 =B.
Proof. Fromk1f1 =q−2f1k1, we get
(∆ f1)s(|0,A ⟩ ⊗ |0,B ⟩) =
∑
a1+b1=s
(s
a1
)
q2
fa1
1 k−b1
1 |0,A ⟩ ⊗fb1
1 |0,B ⟩
=
∑
a1+b1=s
(s
a1
)
q2
[A]![B]!
[a2]![b2]!q−(a1+a2)b1|a1,a 2⟩ ⊗ |b1,b 2⟩,
6 A. KUNIBA, V. V. MANGAZEEV, S. MARUYAMA, AND M. OKADO
where [m]! = [ m][m − 1] · · ·[1] = q−m(m−1)/ 2(q2)m
(1−q2)m . The last coeﬃcient equals qω(s
a1
)
q2
(q2)A(q2)B
(q2)a2 (q2)b2
1
(1−q2)s
with the power ω given by
ω = − (a1 +a2)(a1 +a2 − 1)
2 + a2(a2 − 1)
2 − (b1 +b2)(b1 +b2 − 1)
2 + b2(b2 − 1)
2 − (a1 +a2)b1
= − (a1 +b1)(a1 +b1 − 1)
2 − (a1 +b1)(a2 +b2) +a1b2.
Since a2 +b2 =A +B −s,ω is a function of s and A +B except the last term a1b2. □
The most notable feature of the S matrix is the following.
Theorem 6. For any l,m ∈ Z≥1, the S matrix S(z) = Sl,m(z) enjoys the sum-to-unity property:
∑
γ∈Bl,δ∈Bm
S(z)γ,δ
α,β = 1, ∀(α,β ) ∈Bl ×Bm. (17)
Note that there is no constraint l ≤m for this assertion.
Proof. We are to show ∑
γ,δq
∑
i<j (δiγj −αiβj )R(z)γ,δ
α,β = 1. By means of (12), the relation (17) is rewritten
as
∑
γ,δ
q
∑
i<jγiδj
∏
i(q2)γi (q2)δi
R(z)α,β
γ,δ = q
∑
i>jαiβj
∏
i(q2)αi (q2)βi
, (18)
where ∑
i<j = ∑
1≤i<j≤n+1, ∑
i>j = ∑
1≤j<i≤n+1, ∏
i = ∏
1≤i≤n+1 and ∑
γ,δ is taken over ( γ,δ ) ∈
Bl ×Bm. Summing (18) × (|β⟩ ⊗ |α⟩) over α ∈ Bl,β ∈ Bm satisfying α +β = r for a ﬁxed r =
(r1,...,r n+1) ∈ Zn+1
≥0 , we get
∑
α+β=r
∑
γ,δ
q
∑
i<jγiδj
∏
i(q2)γi (q2)δi
R(z)α,β
γ,δ |β⟩ ⊗ |α⟩ =
∑
α+β=r
q
∑
i>jαiβj
∏
i(q2)αi (q2)βi
|β⟩ ⊗ |α⟩.
This is neatly expressed as
ˇR(z)w(r)
l,m =w(r)
m,l, where w(r)
l,m =
∑
λ∈Bl,κ∈Bm,λ+κ=r
q
∑
i<jλiκj
∏
i(q2)λi (q2)κi
|λ⟩ ⊗ |κ⟩ ∈Vl ⊗Vm.
It follows from (5) by applying (∆ f1)r1(∆ f2)r1+r2 · · · (∆ fn)r1+···+rn successively using the commutativity
πm,l
y,x (fi) ˇR(z) = ˇR(z)πl,m
x,y (fi) and Lemma 5. □
The above proof elucidates that the sum-to-unity relations are no thing but the Uq(An)-orbit of the
unit normalization condition (5).
Forβ = (β1,...,β n),γ = (γ1,...,γ n) ∈ Zn
≥0, we deﬁne 4
Φq(γ|β;λ,µ ) = qξ
(µ
λ
) |γ| (λ;q)|γ|(µ
λ ;q)|β|−|γ|
(µ;q)|β|
n∏
i=1
(βi
γi
)
q
, (19)
ξ =ξβ,γ =
∑
1≤i<j≤n
(βi −γi)γj, (20)
where λ,µ are generic parameters. By the deﬁnition Φ q(γ|β;λ,µ ) = 0 unless γ ≤β. Note that β and γ
here are n-component arrays rather than n + 1 as opposed to the indices in S(z)α,β
γ,δ . In the case n = 1,
the power ξ vanishes and the function (19) reproduces [27, eq.(8)] as
ϕ(m|m′) = Φ q(m|m′; ν
µ,ν )|n=1, (21)
which is known as the weight function associated with q-Hahn polynomials. As it turns out, our Uq(A(1)
n )
generalization (19) arises as the special value of the S matrix.
Proposition 7. Suppose l ≤ m. Given β = (β1,...,β n+1) ∈ Bm and γ = (γ1,...,γ n+1) ∈ Bl, set
¯β = (β1,...,β n) and ¯γ = (γ1,...,γ n). Then elements of the S matrix S(z) = Sl,m(z) at z = ql−m are
given by
S(z =ql−m)γ,δ
α,β =δγ+δ
α+β Φq2 (¯γ| ¯β;q−2l,q −2m). (22)
4 W e will adequately mention Zn or Zn+1 to avoid confusion and prefer to use the simpler notation β etc. than bothering
by writing ¯β etc. except the inevitable coexistence within a formula lik e (22).
STOCHASTIC R MATRIX 7
Proof. Theorem 2 and (15) lead to
S(z =ql−m)γ,δ
α,β =δγ+δ
α+βqη+ψ
(m
l
) −1
q2
n+1∏
i=1
(βi
γi
)
q2
. (23)
Using (14), (16), (20), l = |α| = |¯α| +αn+1 = |¯γ| +γn+1 and m = |β| = | ¯β| +βn+1 we ﬁnd
η +ψ = 2
∑
1≤i<j≤n+1
(βi −γi)γj = 2(| ¯β| − |¯γ|)(l − |¯γ|) + 2ξ.
On the other hand the two of the q-binomial factors in (23) are combined as
(m
l
) −1
q2
(βn+1
γn+1
)
q2
=
(m
l
) −1
q2
(m − | ¯β|
l − |¯γ|
)
q2
=qφ (q2l−2m;q2)| ¯β|−|¯γ|(q−2l;q2)|¯γ|
(q−2m;q2)| ¯β|
,
φ = |¯γ|(2l − |¯γ| + 1) + (| ¯β| − |¯γ|)(2m − 2l − | ¯β| + |¯γ| + 1) − | ¯β|(2m − | ¯β| + 1).
Thus the proof is ﬁnished by checking η +ψ +φ = 2ξ + 2(l −m)|¯γ|, which is straightforward. □
In view of Proposition 7, Theorem 6 is rephrased in terms of an n-component array β as the identity
∑
γ∈Zn
≥0,|γ|≤l
Φq(γ|β;q−l,q −m) = 1 for any β ∈ Zn
≥0 satisfying |β| ≤ m (24)
for any positive integers l,m such that l ≤ m. One may remove the constraint |γ| ≤ l in the sum since
the summand vanishes otherwise.
2.3. Regarding λ = q− l, µ = q− m as parameters. Proposition 4, Theorem 6 and Proposition 7
remain valid even when we replace q−l and q−m with parameters λ and µ as we shall explain below. In
this subsection, we ﬁx q,z , set λ = q−l,µ = q−m and regard λ,µ as variables. Note that the action of
ei,fi,k ±1
i ∈ Uq(A(1)
n ) on Vl ⊗Vm gives rise to Laurent polynomials in λ,µ . We wish to show that the
matrix elements R(z)γ,δ
α,β are rational functions in λ,µ . Since l varies, we utilize α = (α1,...,α n) ∈ Zn
as a labeling of basis vectors |α1,...,α n⟩ of Vl. So is β for Vm. Thus the symbol |0⟩ which is the
abbreviation of |0,..., 0⟩ is to be understood as an appropriate highest weight vector appea ring in (5).
Due to the weight conservation property R(z)γ,δ
α,β = 0 unless α +β =γ +δ, we concentrate on the case
when α +β = γ +δ = ̟ for some ﬁxed weight ̟ ∈ Zn
≥0. Take N such that |̟| < N and then take
l,m such that N < l,m. Since Vl ⊗Vm is known to be irreducible over Uq(A(1)
n ), there exist elements
gj ∈ Uq(A(1)
n ) (j = 1,...,t ;t = ∏ n
i=1(̟i + 1)) such that {πl,m
x,y (gj)(|0⟩ ⊗ |0⟩) | j = 1,...,t } spans the
vector subspace C⟨|α⟩ ⊗ |β⟩ | α +β = ̟⟩ of Vl ⊗Vm of weight ̟. From the intertwining property (4),
we have
ˇR(z)πl,m
x,y (gj)(|0⟩ ⊗ |0⟩) = πm,l
y,x (gj)(|0⟩ ⊗ |0⟩) for j = 1,...,t.
Here we have used the normalization (5). Solving the above linear equ ation for { ˇR(z)(|α⟩ ⊗ |β⟩) |α +β =
̟}, one ﬁnds that the matrix coeﬃcients R(z)γ,δ
α,β with the standard bases {|α⟩ ⊗ |β⟩ | α +β = ̟} are
expressed by rational functions in λ,µ .
Once we understand that R(z)γ,δ
α,β is a rational function in λ = q−l,µ = q−m, we can show that
the Yang-Baxter equation (8) or (9) is satisﬁed as an identity of ma trix-valued rational functions in
κ = q−k,λ = q−l,µ = q−m. To see this, ﬁx a weight ̟ = α +β +γ and take an integer N such that
|̟| < N. Consider a particular coeﬃcient of both sides of (9) applied to a vec tor |α⟩ ⊗ |β⟩ ⊗ |γ⟩ such
thatα +β +γ =̟. Eliminating the denominators, both sides are polynomials in κ,λ,µ . We know that
substituting κ = q−k,λ = q−l,µ = q−m where k,l,m are integers such that N < k,l,m, both sides are
equal to each other. Since we can choose inﬁnitely many independen t integers for k,l,m , this identity
must be the one as polynomials in κ,λ,µ .
2.4. Specialized S matrix S(λ, µ ). Based on the argument in Section 2.3, we move onto the situation
where the positive integers l,m are eﬀectively replaced by continuous parameters λ,µ . We will work with
the n-component arrays α = (α1,...,α n) rather than the ( n + 1)-component ones in (2). Set
W =
⨁
(α1,...,αn)∈Zn
≥0
C|α1,...,α n⟩.
8 A. KUNIBA, V. V. MANGAZEEV, S. MARUYAMA, AND M. OKADO
The vector |α1,...,α n⟩ will simply be denoted by |α⟩5. Deﬁne the operator S(λ,µ ) ∈ End(W ⊗W ) by
S(λ,µ )(|α⟩ ⊗ |β⟩) =
∑
γ,δ ∈Zn
≥0
S(λ,µ )γ,δ
α,β|γ⟩ ⊗ |δ⟩, (25)
S(λ,µ )γ,δ
α,β =δγ+δ
α+βΦq(γ|β;λ,µ ), (26)
where Φ q(γ|β;λ,µ ) is speciﬁed by (19) and (20). The sum (25) is ﬁnite by the weight con servation. In
fact, the direct sum decomposition W ⊗W =⨁
κ∈Zn
≥0
(⨁
α+β=κ C|α⟩ ⊗ |β⟩
)
holds and S(λ,µ ) splits into
the corresponding submatrices. We set ˇS(λ,µ ) = P S(λ,µ ) ∈ End(W ⊗W ) and call S(λ,µ ) and ˇS(λ,µ )
the specialized S matrix. From (15) and (22), the relation
S(λ =q−l,µ =q−m) = Sl,m(z =ql−m)|q→q1/ 2 (27)
holds for l,m ∈ Z≥1 such that l ≤ m. The specialized S matrix S(λ,µ ) is an extrapolation of it into
generic l,m .
It satisﬁes the Yang-Baxter equation, the inversion relation and t he sum-to-unity condition:
S1,2(ν1,ν 2)S1,3(ν1,ν 3)S2,3(ν2,ν 3) = S2,3(ν2,ν 3)S1,3(ν1,ν 3)S1,2(ν1,ν 2), (28)
ˇS(λ,µ )ˇS(µ,λ ) = idW ⊗2, (29)
∑
γ,δ ∈Zn
≥0
S(λ,µ )γ,δ
α,β = 1 ( ∀α,β ∈ Zn
≥0). (30)
They are consequences of Proposition 4, Theorem 6 and the argum ent in Section 2.3.
Remark 8. As seen from (19) and (26), the specialized S matrix S(λ,µ ) is a solution of the Yang-Baxter
equation without “diﬀerence property”, meaning that its dependence on λ and µ is not only through the
combinationλ/µ.
As a supplement we include a direct proof of (30), namely the identity
∑
γ∈Zn
≥0,γ≤β
Φq(γ|β;λ,µ ) = 1 ( ∀β ∈ Zn
≥0), (31)
where the condition γ ≤β may be dropped but is exhibited for clarity in the argument below. In t erms
of ˜Φ (n)
q (γ|β;λ,µ ) := qξ(µ/λ)|γ|(λ;q)|γ|(µ/λ;q)|β|−|γ|
∏ n
i=1
(βi
γi
)
q, the relation (31) reads
∑
γ∈Zn
≥0,γ≤β
˜Φ (n)
q (γ|β;λ,µ ) = (µ;q)|β|.
We set ν =µ/λ. The case n = 1 is equivalent to ∑ k
j=0νk−j (ν;q)j
(k
j
)
q = 1 for ∀k ∈ Z≥0, which is easily
veriﬁed. We invoke the induction on n. Deﬁne ˆβ = (β2,...,β n) and similarly ˆγ. From (20) one has
ξ = (β1 −γ1)|ˆγ| +∑
2≤i<j≤n(βi −γi)γi, therefore the LHS is expressed as
∑
γ1≤β1
νγ1 (λ;q)γ1 (ν;q)β1−γ1
(β1
γ1
)
q
×
∑
ˆγ≤ ˆβ
˜Φ (n−1)
q (ˆγ| ˆβ;λqγ1,µqβ1)
=
∑
γ1≤β1
νγ1 (λ;q)γ1 (ν;q)β1−γ1
(β1
γ1
)
q
(µqβ1 ;q)| ˆβ|
= (µ;q)β1 (µqβ1;q)| ˆβ| = (µ;q)|β|,
where the ﬁrst and the second equalities are due to the induction as sumption at n = n − 1 and n = 1,
respectively.
