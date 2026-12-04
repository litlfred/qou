---
doc_id: arxiv-1411.7824v1
doc_title: "QUANTIZED COORDINATE RINGS, PBW-TYPE BASES AND q-BOSON ALGEBRAS"
section_id: sec-027-63-a-proof-of-theorem-432
section_title: "A proof of Theorem 4.3.2"
section_number: 6.3
pages: 22-25
source_pdf: arxiv-1411.7824v1.pdf
source_sha256: 80d75f0092ae4a1a
toc_source: outline
doc_brief: "QUANTIZED COORDINATE RINGS, PBW-TYPE BASES AND q-BOSON ALGEBRAS — In [KOY], Kuniba, Okado and Yamada proved that the transitio n matrix of PBW-type bases of the positive-half of the quantized univ"
---
Lemma 6.3.1. Let i = (i1, · · ·,i N ) be a reduced word of w0. For ϕ ∈Aq, we have
⟨
Sw0ϕ,S
(
f ′′
i,−1(n)
)⟩
=
∑ N∏
k=1
⟨
Sikϕ(k),S
(
f nk
ik
)⟩
.
Here, ∆ (N −1)(ϕ) = ∑ ϕ(1) ⊗ · · · ⊗ϕ(N ).
Proof. We may assume ϕ = Φ( v ⊗u) for v ∈ V r(λ) and u ∈ V (λ). Denote Nλ the
dimension of V (λ). For 1 ≤ k ≤ N − 1, ﬁx bases
{
v(k)
l
} Nλ
l=1 of V r(λ) and
{
u(k)
m
} Nλ
m=1 of
V (λ) so that ⟨v(k)
l ,u (k)
m ⟩ =δl,m. By the deﬁnition of the coproduct in Aq, we have
∆ (N −1)(ϕ) =
∑
j1,j2··· ,jN−1
Φ
(
v ⊗u(1)
j1
)
⊗ Φ
(
v(1)
j1 ⊗u(2)
j2
)
⊗ · · · ⊗ Φ
(
v(N −1)
jN−1 ⊗u
)
.
QUANTIZED COORDINATE RINGS, PBW-TYPE BASES AND q-BOSON ALGEBRAS 23
Set yk :=si1 · · ·sik (1 ≤k ≤N − 1). Then,
{
v(k)
l S−1
yk
} Nλ
l=1 and
{
Syku(k)
m
} Nλ
m=1 are bases of
V r(λ) and V (λ), and they are dual to each other. Hence, we have
∆ (N −1)(
Sw0ϕ
)
= ∆ (N −1)(
Φ(v ⊗Sw0u)
)
=
∑
j1,··· ,jN−1
Φ
(
v ⊗Sy1u(1)
j1
)
⊗ Φ
(
v(1)
j1 S−1
y1 ⊗Sy2u(2)
j2
)
⊗ · · · ⊗ Φ
(
v(N −1)
jN−1 S−1
yN−1 ⊗Sw0u
)
.
On the other hand, since S ◦T ′′
i,−1 =T ′′
i,1 ◦S, we have
S
(
f ′′
i,−1(n)
)
=S
((
f ′′
βN ,−1
) nN
· · ·
(
f ′′
β2,−1
) n2(
f ′′
β1,−1
) n1
)
=S
(
f n1
i1
)
S
(
T ′′
i1,−1
(
f n2
i2
))
· · ·S
(
T ′′
i1,−1 · · ·T ′′
iN−1,−1
(
f nN
iN
))
=S
(
f n1
i1
)
T ′′
i1,1
(
S
(
f n2
i2
))
· · ·T ′′
i1,1 · · ·T ′′
iN−1,1
(
S
(
f nN
iN
))
=S
(
f n1
i1
)
T ′′
y1,1
(
S
(
f n2
i2
))
· · ·T ′′
yN−1,1
(
S
(
f nN
iN
))
Combining these computations, we have
⟨
Sw0ϕ,S
(
f ′′
i,−1(n)
)⟩
=
∑
j1,··· ,jN−1
C1C2 · · ·CN,
where
Ck :=
⟨
Φ
(
v(k−1)
jk−1 S−1
yk−1 ⊗Syku(k)
jk
)
,T ′′
yk−1,1
(
S
(
f nk
ik
)) ⟩
for 1 ≤k ≤N.
Here we set v(0)
j0 :=v,S y0 := 1,u (N )
jN :=u andSyN :=Sw0 for convention. Since T ′′
w,1(X) =
SwXS −1
w for every w ∈W , we have
Ck =
⟨
v(k−1)
jk−1 S−1
yk−1Syk−1S
(
f nk
ik
)
,S yku(k)
jk
⟩
=
⟨
v(k−1)
jk−1 S
(
f nk
ik
)
,S iku(k)
jk
⟩
=
⟨
Sik Φ
(
v(k−1)
jk−1 ⊗u(k)
jk
)
,S
(
f nk
ik
) ⟩
.
Therefore we have
⟨
Sw0ϕ,S
(
f ′′
i,−1(n)
)⟩
=
∑
j1,··· ,jN−1
N∏
k=1
⟨
Sik Φ
(
v(k−1)
jk−1 ⊗u(k)
jk
)
,S
(
f nk
ik
) ⟩
as desired. □
Lemma 6.3.2. For each u ∈ F i, there exists ϕ ∈A+
q such that
u =ϕ|0⟩i and ⟨u,Y ⟩i = ⟨η(ϕ),S (Y )⟩.
Proof. Write u = ψ|0⟩i for ψ ∈ B++
q . Since B++
q ⊂ B+
q = (A+
q )S +, ψ is written as∑
jϕjσ−1
λj where ϕj ∈A+
q,λ j ∈P +. Set ϕ := ∑
jϕj ∈A+
q . We have
u =
∑
j
ϕjσ−1
λj
|0⟩i =
∑
j
ϕj|0⟩i =ϕ|0⟩i
24 YOSHIHISA SAITO
and
⟨u,Y ⟩i = ⟨~η(ψ),S (Y )⟩ =
∑
j
⟨η(ϕj )φ−λj,S (Y )⟩
=
∑
j
∑
⟨η(ϕj ),S (Y(2))⟩⟨φ−λj,S (Y(1))⟩ =
∑
j
⟨η(ϕj ),S (Y )⟩
= ⟨η(ϕ),S (Y )⟩.
Thus, the lemma is obtained. □
Under the preparations above, let us prove Theorem 4.3.2.
Proof of Theorem 4.3.2. Since |m⟩⟩i = |m1⟩⟩i1 ⊗ · · · ⊗ |mN ⟩⟩iN ∈ F i, there exists a
uniqueψm ∈B++
q such that |m⟩⟩i =ψm|0⟩i. By Lemma 6.3.2, there exists ϕm ∈A+
q such
that
|m⟩⟩i =ϕm|0⟩i and
⟨
|m⟩⟩i, f ′′
i,−1(n)
⟩
i =
⟨
η(ϕm),S (f ′′
i,−1(n)
)⟩
. (6.3.1)
By the deﬁnition of the action of Aq on Fi and the ﬁrst formula in (6.3.1), we have
|m1⟩⟩i1 ⊗ · · · ⊗ |mN ⟩⟩iN =
∑
(ϕm)⟨i1⟩
(1) |0⟩⟩i1 ⊗ · · · ⊗ (ϕm)⟨iN ⟩
(N ) |0⟩⟩iN. (6.3.2)
Here, ∆( ϕm)(N −1) = ∑ (ϕm)(1) ⊗ · · · ⊗(ϕm)(N ), and (ϕm)⟨ik⟩
(k) is the image of ( ϕm)(k) ∈Aq
through the canonical surjection ( ι⟨ik⟩)∗ :Aq →Aq(sl2,ik ) for 1 ≤k ≤N .
By the deﬁnition of η and Lemma 6.3.1, we have
⟨
η(ϕm),S (f ′′
i,−1(n)
)⟩
=
⟨
Sw0ϕm,S (f ′′
i,−1(n)
)⟩
=
∑ N∏
k=1
⟨
Sik (ϕm)(k),S
(
f nk
ik
)⟩
.
Since S
(
f nk
ik
)
∈Uq(sl2,ik ), we have
⟨
Sik (ϕm)(k),S
(
f nk
ik
)⟩
=
⟨
Sik (ϕm)⟨ik⟩
(k),S
(
f nk
ik
)⟩
=
⟨
(ϕm)⟨ik⟩
(k) |0⟩ik,f ik
⟩
ik
.
Here we use Corollary 6.2.3 for the second equality. Hence, b y the second formula in
(6.3.1), we have
⟨
|m⟩⟩i, f ′′
i,−1(n)
⟩
i =
∑ N∏
k=1
⟨
(ϕm)⟨ik⟩
(k) |0⟩ik,f ik
⟩
ik
.
Furthermore, by (6.3.2) and (6.2.2), we have
the right hand side =
N∏
k=1
⟨
|mk⟩⟩ik,f ik
⟩
ik
=δm,n
N∏
k=1
q−mk(mk−1)
ik [mk]ik !
(qik −q−1
ik ) .
Therefore, by Proposition 6.1.2, the following formula is o btained:
⟨
b+
i (m)|0⟩i, f ′′
i,−1(n)
⟩
i =
⟨
|m⟩⟩i, f ′′
i,−1(n)
⟩
i for every n ∈ ZN
≥0.
By the perfectness of the bilinear form ⟨, ⟩i, we conclude that
b+
i (m)|0⟩i = |m⟩⟩i.
Thus, the theorem is proved. □
QUANTIZED COORDINATE RINGS, PBW-TYPE BASES AND q-BOSON ALGEBRAS 25
