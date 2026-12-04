---
doc_id: arxiv-1411.7824v1
doc_title: "QUANTIZED COORDINATE RINGS, PBW-TYPE BASES AND q-BOSON ALGEBRAS"
section_id: sec-022-51-definition
section_title: "Definition"
section_number: 5.1
pages: 16-18
source_pdf: arxiv-1411.7824v1.pdf
source_sha256: 80d75f0092ae4a1a
toc_source: outline
doc_brief: "QUANTIZED COORDINATE RINGS, PBW-TYPE BASES AND q-BOSON ALGEBRAS — In [KOY], Kuniba, Okado and Yamada proved that the transitio n matrix of PBW-type bases of the positive-half of the quantized univ"
---
q֒→Uq be the canonical embedding, and
(
ι≤0) ∗ : U ∗
q →(
U ≤0
q
) ∗ its dual. Set Aq(b−) :=
(
ι≤0) ∗(Aq) ⊂
(
U ≤0
q
) ∗. Since U ≤0
q is a Hopf algebra,
Aq(b−) has a Hopf algebra structure induced from one of U ≤0
q . For ϕ ∈ Aq, we set
ϕ≤0 :=
(
ι≤0) ∗(ϕ) ∈Aq(b−). Especially, we denote Φ ≤0(v ⊗u) :=
(
Φ(v ⊗u)
) ≤0.
Forλ ∈P and i ∈I, deﬁne φλ and ψi ∈
(
U ≤0
q
) ∗ as follows. For β ∈Q,Y ∈U −
q , set
φλ(kβY ) := q(λ,β)ε(Y ),
ψi(kβY ) :=
{
κ if β ∈Q, Y =κfi (κ ∈ Q(q)),
0 otherwise .
Lemma 5.1.1. For every λ ∈P and i ∈I, both φλ and ψi belong to Aq(b−).
Proof. First, let us prove φλ ∈ Aq(b−). Write λ = λ+ −λ− with λ± ∈ P + and set
λ′
− := −w0λ− ∈P +. Then, we have
⟨
Φ ≤0(vλ+ ⊗uλ+)Φ ≤0(vw0λ′
−
⊗uw0λ′
−
),k βY
⟩
=
∑ ⟨
Φ ≤0(vλ+ ⊗uλ+) ⊗ Φ ≤0(vw0λ′
−
⊗uw0λ′
−
),k βY(1) ⊗kβY(2)
⟩
=
∑ ⟨
vλ+kβY(1),u λ+
⟩⟨
vw0λ′
−
,k βY(2)uw0λ′
−
⟩
=q(λ+,β)⟨
vλ+,u λ+
⟩⟨
vw0λ′
−
,k βYu w0λ′
−
⟩
=q(λ+,β)⟨
vλ+,u λ+
⟩⟨
vw0λ′
−
,k βuw0λ′
−
⟩
ε(Y )
=q(λ++w0λ′
−,β)⟨
vλ+,u λ+
⟩⟨
vw0λ′
−
,u w0λ′
−
⟩
ε(Y )
=q(λ,β)ε(Y ).
Here, we use (ε ⊗ 1)
(
∆( Y ) − 1 ⊗Y
)
= 0 in the third equality. This shows that Φ ≤0(vλ+ ⊗
uλ+)Φ ≤0(vw0λ′
−
⊗uw0λ′
−
) ∈Aq(b−) coincides with φλ. Therefore we have the assertion (1).
QUANTIZED COORDINATE RINGS, PBW-TYPE BASES AND q-BOSON ALGEBRAS 17
Second, let us proveψi ∈Aq(b−). Consider an element ψ′
i :=φ−̟i+αiΦ ≤0(v̟iei⊗u̟i) ∈
Aq(B−). Our goal is to prove ψ′
i =ψi. By a similar argument as the previous proof, we
have ⟨
ψ′
i,k βY
⟩
=
∑ ⟨
φ−̟i+αi ⊗ Φ ≤0(v̟iei ⊗u̟i),k βY(1) ⊗kµY(2)⟩
=
∑
⟨φ−̟i+αi,k βY(1)⟩⟨v̟ieikβY(2),u ̟i⟩
= ⟨φ−̟i+αi,k β⟩⟨v̟ieikβY,u ̟i⟩
= ⟨v̟ieiY,u ̟i⟩.
Assume Y =κfi (κ ∈ Q(q)). Since ∆( Y ) = κ(1 ⊗fi +fi ⊗k−1
i ), we have
the last term = κ⟨v̟ieifi,u ̟i⟩
=κ.
On the other hand, if Y ⁄= κfi (κ ∈ Q(q)), the last term is equal to zero. Therefore we
have
ψi =ψ′
i =φ−̟i+αiΦ ≤0(v̟iei ⊗u̟i) ∈Aq(b−) (5 .1.1)
as desired. □
Lemma 5.1.2. (1) The element φ0 is the unit of Aq(b−).
(2) Forλ,µ ∈P , we have φλφµ =φλ+µ.
(3) Forλ ∈P , φλ is an invertible element and its inverse φ−1
λ is equal to φ−λ.
Proof. We remark that ε≤0 is the unit of Aq(b−). By the deﬁnition, we have
⟨φ0,k βY ⟩ =ε(Y ) = ε(kβY ) for β ∈Q, Y ∈U −
q .
Thus, we have the assertion (1). The assertion (2) follows fo rm direct computation. Indeed,
we have
⟨φλφµ,k βY ⟩ =
∑
⟨φλ,k βY(1)⟩⟨φµ,k βY(2)⟩ = ⟨φλ,k β⟩⟨φµ,k βY ⟩ =q(λ+µ,β)ε(Y )
= ⟨φλ+µ,k βY ⟩
as desired. Here we use ( ε ⊗ 1)
(
∆( Y ) − 1 ⊗Y
)
= 0 in the second equality. The assertion
(3) is a direct consequence of (1) and (2). □
Lemma 5.1.3. (1) Letϕ = Φ ≤0(v ⊗uλ) with λ ∈P + and v ∈V r(λ)ξ. Then, we have
φµϕ =q(µ,λ−ξ)ϕφµ for µ ∈P.
Especially, for i,j ∈I, we have φαiψj =q⟨hi,αj⟩
i ψjφαj .
(2) The elements ψi (i ∈I) satisfy the q-Serre relations.
Proof. Let us prove (1). We may assume Y ∈
(
U −
q
)
−γ. By the formula ( ε ⊗ 1)
(
∆( Y ) −
1 ⊗Y
)
= 0, we have
⟨φµϕ,k βY ⟩ =
∑
⟨φµ,k βY(1)⟩⟨ϕ,k βY(2)⟩ = ⟨φµ,k β⟩⟨ϕ,k βY ⟩
=q(µ,β)⟨ϕ,k βY ⟩.
On the other hand, by (1 ⊗ε)
(
∆( Y ) −Y ⊗k−γ)
= 0, we have
⟨ϕφµ,k βY ⟩ =
∑
⟨ϕ,k βY(1)⟩⟨φµ,k βY(2)⟩ = ⟨ϕ,k βY ⟩⟨φµ,k β−γ⟩ =q(µ,β−γ)⟨ϕ,k βY ⟩
=q(µ,β−γ)⟨
Φ(v ⊗uλ),k βY
⟩
=q(µ,β−γ)⟨v,k βYu λ⟩δξ,λ−γ
=q(µ,β)−(µ,λ−ξ)⟨ϕ,k βY ⟩.
18 YOSHIHISA SAITO
Hence, we have
φµϕ =q(µ,λ−ξ)ϕφµ,
as desiard. The assertion (2) can be obtained form (5.1.1) an d the assertion (1), by using
a similar technique as above. So we omit to give a proof in deta il. □
Let ζ be a Q(q)-algebra homomorphism from U ≥0
q to Aq(b−) deﬁned by
ζ(kβ) := φβ, ζ (ei) := ψi
qi −q−1
i
for β ∈Q, i ∈I.
Deﬁnition 5.1.4. Deﬁne the bilinear form ( , )D :U ≥0
q ×U ≤0
q → Q(q) by
(X,Y )D := ⟨ζ(X),Y ⟩ for X ∈U ≥0
q ,Y ∈U ≤0
q .
We call it the Drinfeld (or the skew Hopf ) pairing.
Proposition 5.1.5 ([T1]). The Drinfeld pairing ( , )D is a unique bilinear form which
satisﬁes the following conditions:
(1) (X1X2,Y )D = (X1 ⊗X2, ∆( Y ))D for X1,X 2 ∈U ≥0
q ,Y ∈U ≤0
q ,
(2) (X,Y 1Y2)D = (∆( X),Y 2 ⊗Y1)D for X ∈U ≥0
q ,Y 1,Y 2 ∈U ≤0
q ,
(3) (kβ,k γ)D =q(β,γ ) for β,γ ∈Q,
(4) (ei,k β)D = 0 and (kβ,f i)D = 0 for i ∈I,β ∈Q,
(5) (ei,f j)D = δi,j
qi −q−1
i
for i,j ∈I.
It is known that the Drinfeld pairing ( , )D satisﬁes the following properties (see [T1]
in detail):
(S(X),S (Y ))D = (X,Y )D for X ∈U ≥0
q ,Y ∈U ≤0
q , (5.1.2)
(kβX,k γY )D =q(β,γ )(X,Y )D for β,γ ∈Q,X ∈U +
q ,Y ∈U −
q , (5.1.3)
(
(U +
q )β, (U −
q )−γ
)
D = 0 for β,γ ∈Q+ with β ⁄=γ. (5.1.4)
the restriction ( , )D
⏐⏐
(U +
q )β ×(U −
q )−β
is nondegenerate. (5 .1.5)
Moreover the following formula is due to Lusztig.
Proposition 5.1.6 ([L]).
(
e′′
i,−1(m), f ′′
i,−1(n)
)
D =δm,n
N∏
k=1
q−mk(mk−1)/2
ik [mk]ik !
(qik −q−1
ik )mk
.
