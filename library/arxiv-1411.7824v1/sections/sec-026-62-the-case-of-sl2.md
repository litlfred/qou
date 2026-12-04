---
doc_id: arxiv-1411.7824v1
doc_title: "QUANTIZED COORDINATE RINGS, PBW-TYPE BASES AND q-BOSON ALGEBRAS"
section_id: sec-026-62-the-case-of-sl2
section_title: "The case of sl2"
section_number: 6.2
pages: 20-22
source_pdf: arxiv-1411.7824v1.pdf
source_sha256: 80d75f0092ae4a1a
toc_source: outline
doc_brief: "QUANTIZED COORDINATE RINGS, PBW-TYPE BASES AND q-BOSON ALGEBRAS — In [KOY], Kuniba, Okado and Yamada proved that the transitio n matrix of PBW-type bases of the positive-half of the quantized univ"
---
1 = k±1,
w0 =s1 and q1 =q. In the following, we introduce some terminologies in the ca se of sl2.
Let V (l) = V (l̟1) ( resp. V r(l) = V r(l̟1)) be the ( l + 1)-dimensional irreducible left
(reap. right) Uq(sl2)-module. Fix a highest weight vector u(l)
0 = ul̟1 of V (l) and set
u(l)
k := f (k)u(l)
0 for 1 ≤ k ≤ l. Take a highest weight vector v(l)
0 = vl̟1 of V r(l) so that
⟨v(l)
0 ,u (l)
0 ⟩ = 1 and set v(l)
k :=v(l)
0 e(k) for 1 ≤k ≤l.
Lemma 6.2.1. (1) For 0 ≤k ≤l, we have
S1u(l)
k = (−1)l−kq(l−k)(k+1)u(l)
l−k and S−1
1 u(l)
k = (−1)kq−k(l−k+1)u(l)
l−k.
Especially, we have S1u(l)
l =u(l)
0 and S−1
1 u(l)
0 =u(l)
l .
(2) For 0 ≤k ≤l, we have
v(l)
k S1 = (−1)(l−k)qk(l−k+1)v(l)
l−k and v(l)
k S−1
1 = (−1)kq−(l−k)(k+1)v(l)
l−k.
Especially, we have v(1)
0 S1 =v(l)
l and v(l)
l S−1
1 =v(l)
0 .
Proof. The ﬁrst formula in the assertion (1) is proved in [Sa]. The ot hers follow form this
immediately. □
QUANTIZED COORDINATE RINGS, PBW-TYPE BASES AND q-BOSON ALGEBRAS 21
Recall the generators ti,j (1 ≤i,j ≤ 2) of Aq(sl2) introduced in Subsection 4.1. Under
the convention above, ti,j = Φ
(
v(1)
i−1 ⊗u(1)
j−1
)
. By the deﬁnition of the lowest weight vector
us1̟1 ∈V (̟1) and Lemma 6.2.1, we have us1̟1 =S−1
1 u(1)
0 =u(1)
1 . Hence we obtain
σ1 = Φ
(
v(1)
0 ⊗u(1)
1
)
=t1,2 and σ1e = Φ
(
v(1)
0 e ⊗u(1)
1
)
= Φ
(
v(1)
1 ⊗u(1)
1
)
=t2,2.
Furthermore, we have
b+ :=b+
1 =
t2,2t−1
1,2
1 −q2 and b+(m) :=
(
b+) m = q−m(m−1)/2
(1 −q2)m tm
2,2t−m
1,2 .
Now, we can easily see Theorem 4.3.2 for sl2 by direct computation. Indeed, we have
b+(m)|0⟩ =
(
b+) m|0⟩ = q−m(m−1)/2
(1 −q2)m |m⟩ = |m⟩⟩. (6.2.1)
By Proposition 6.1.2 in the case of sl2, we have
⟨
|m⟩⟩,f n⟩
1 =δm,n
q−m(m−1)/2[m]!
(q −q−1)m . (6.2.2)
In the rest of this subsection, we will prove the next proposi tion.
Proposition 6.2.2. Letϕ ∈Aq(sl2) and assume ϕ|0⟩ = 0. Then we have ⟨S1ϕ,S (Y )⟩ = 0
for every Y ∈U −
q (sl2).
If the proposition above is proved, the next corollary immed iately follows.
Corollary 6.2.3. For every ϕ ∈Aq(sl2) and Y ∈U −
q (sl2), we have
⟨
ϕ|0⟩,Y
⟩
1 = ⟨S1ϕ,S (Y )⟩.
Proof of Proposition 6.2.2. Each element ϕ ∈Aq(sl2) can be written as
ϕ =
∑
a,b,c,d∈Z≥0
κa,b,c,dta
2,2tb
1,2tc
2,1td
1,1 for κa,b,c,d ∈ Q(q).
By the deﬁnition of the action of Aq(sl2) on the Fock space, we have
ta
2,2tb
1,2tc
2,1td
1,1|0⟩ =δd,0(−q)c|a⟩.
Therefore, we have
ϕ|0⟩ =
∑
a,b,c
(−q)cκa,b,c,0|a⟩.
Assumeϕ|0⟩ = 0. Since |a⟩ (a ∈ Z≥0) are linearly independent in the Fock space, we have
∑
b,c
(−q)cκa,b,c,0 = 0 for every a ∈ Z≥0. (6.2.3)
Let us compute ⟨S1ϕ,S (Y )⟩. From now on, we denote vi−1 =v(1)
i−1 anduj−1 =u(1)
j−1 for
simplicity. By Proposition 2.3.4, we have
S1
(
ta
2,2tb
1,2tc
2,1td
1,1
)
= Φ
((
v⊗a
1 ⊗v⊗b
0 ⊗v⊗c
1 ⊗v⊗d
0
)
⊗S1
(
u⊗a
1 ⊗u⊗b
1 ⊗u⊗c
0 ⊗u⊗d
0
) )
= Φ
((
v⊗a
1 ⊗v⊗b
0 ⊗v⊗c
1 ⊗v⊗d
0
)
⊗
(
(S1u1)⊗a ⊗ (S1u1)⊗b ⊗ (S1u0)⊗c ⊗ (S1u0)⊗d
))
.
22 YOSHIHISA SAITO
By Lemma 6.2.1, we have S1u1 =u0 and S1u0 = −qu1. Hence,
the right hand side
= (−q)c+dΦ
((
v⊗a
1 ⊗v⊗b
0 ⊗v⊗c
1 ⊗v⊗d
0
)
⊗
(
u⊗a
0 ⊗u⊗b
0 ⊗u⊗c
1 ⊗u⊗d
1
) )
= (−q)c+dΦ
(
v⊗a
1 ⊗u⊗a
0
)
Φ
(
v⊗b
0 ⊗u⊗b
0
)
Φ
(
v⊗c
1 ⊗u⊗c
1
)
Φ
(
v⊗d
0 ⊗u⊗d
1
)
.
Therefore,
⟨
S1
(
ta
2,2tb
1,2tc
2,1td
1,1
)
,S (Y )
⟩
= (−q)c+d ∑ ⟨
Φ
(
v⊗a
1 ⊗u⊗a
0
)
,S (Y(4))
⟩⟨
Φ
(
v⊗b
0 ⊗u⊗b
0
)
,S (Y(3))
⟩
×
⟨
Φ
(
v⊗c
1 ⊗u⊗c
1
)
,S (Y(2))
⟩⟨
Φ
(
v⊗d
0 ⊗u⊗d
1
)
,S (Y(1))
⟩
= (−q)c+d ∑ ⟨
ta
2,1,S (Y(4))
⟩⟨
v⊗b
0 S(Y(3)),u ⊗a
0
⟩⟨
v⊗c
1 ,S (Y(2))u⊗c
1
⟩⟨
v⊗d
0 ,S (Y(1))u⊗d
1
⟩
.
Since u⊗d
1 is a lowest weight vector of a left module, S(Y(1))u⊗d
1 = 0 unless ε(Y(1)) = 0.
By the same reason, S(Y(2))u⊗c
1 = 0 unless ε(Y(2)) = 0. In addition, since v⊗b
0 is a highest
weight vector of a right module, v⊗b
0 S(Y(3)) = 0 unless ε(Y(3)) = 0. By the deﬁnition of
the coproduct of Uq(sl2), we conclude that
⟨
S1
(
ta
2,2tb
1,2tc
2,1td
1,1
)
,S (Y )
⟩
= (−q)c+d⟨
ta
2,1,S (Y )
⟩⟨
v⊗b
0 ,u ⊗a
0
⟩⟨
v⊗c
1 ,u ⊗c
1
⟩⟨
v⊗d
0 ,u ⊗d
1
⟩
= (−q)c+dδd,0
⟨
ta
2,1,S (Y )
⟩
.
Therefore we have
⟨S1ϕ,S (Y )⟩ =
∑
a,b,c,d
κa,b,c,d(−q)c+dδd,0
⟨
ta
2,1,S (Y )
⟩
=
∑
a
⟨
ta
2,1,S (Y )
⟩(∑
b,c
(−q)c+dκa,b,c,0
)
.
By (6.2.3), the right hand side is equal to zero. Thus, we comp lete the proof. □
