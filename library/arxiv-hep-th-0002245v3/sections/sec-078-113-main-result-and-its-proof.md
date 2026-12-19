---
doc_id: arxiv-hep-th-0002245v3
doc_title: "arXiv:hep-th/0002245v3 13 Nov 2000"
section_id: sec-078-113-main-result-and-its-proof
section_title: "Main result and its proof"
section_number: 11.3
pages: 104-111
source_pdf: 0002245v3.pdf
source_sha256: 5ee9e6cfdd557a06
toc_source: inferred
---
According to the discussion in Section 11.2 it may appear nat ural to determine ﬁrst
Hchar(d, I) and afterwards H(s|d, Ω). In fact that strategy was followed in previous
computations [23, 24]. However, it is more eﬃcient to determ ine Hchar(d, I) and
H(s|d, Ω) at a stroke. The reason is that these two cohomologies are s trongly inter-
weaved. In fact, not only does one need Hchar(d, I) to compute H(s|d, Ω); but also,
Hchar(d, I) at form-degree p can be computed by means of H(s|d, Ω) at lower for-
mer degrees using descent equation techniques. That makes i t possible to determine
both cohomologies simultaneously in a recursive manner, st arting at form-degree 0
whereH(s|d, Ω) reduces to H(s, Ω), and then proceeding successively to higher form-
degrees. This strategy streamlines the derivation as compa red to previously used
approaches (but reaches of course identical conclusions!) , and is reﬂected in the for-
mulation and proof of the theorem given below. The theorem is formulated such that
it applies both to case I and to case II; however, the diﬀerent meaning of Ω, I (and
thus also j∆ and V∆ α) in these cases should be kept in mind.
To formulate and prove the theorem, we use the same notation a s in Sec-
tion 11.2. In addition we introduce, similarly to (11.16), t he notation M p, N p
and bp for linear combinations of the [ Mr1...rK |s1...sN ]s, Nr1...rK s1...sN (θ(C),f (F )), and
[Mr1...rK |s1...sN ]s+2m(r1) with form-degree p respectively,
M p ≡
∑
s=p
λr1...rK |s1...sNMr1...rK |s1...sN (θ(C),f (F )), (11.34)
N p ≡
∑
s+2m(r1)=p
λr1...rK s1...sNNr1...rK s1...sN (θ(C),f (F )) (11.35)
bp ≡
∑
s+2m(r1)=p
λr1...rK |s1...sN [Mr1...rK |s1...sN ]s+2m(r1) (11.36)
where we used once again the notation s = ∑ N
i=1 2m(si). Note that we have, for
everyBp as in (11.16),
sBp = −d(Bp−1 +M p−1), dB p = −s(Bp+1 +bp+1) +N p+1 (11.37)
for some Bp−1, M p−1, Bp+1, bp+1 and N p+1 by Eqs. (10.28).
We can now formulate the result as follows.
Theorem 11.1 Letωp ∈ Ω with Ω as in (11.1), I p,I p α ∈ I with I as in (11.6). Let
P p(F ) denote characteristic classes (p indicating the form-degree respectively), and ∼
denoting equivalence inH(s|d, Ω) (i.e. ω′p ∼ωp meansω′p =ωp+sηp+dηp−1 for some
ηp,η p−1 ∈ Ω ). For Yang-Mills type theories without free abelian gauge s ymmetries,
the following statements hold in all spacetime dimensions n> 2:
(i) At all form-degrees p < n, the general solution of the consistency condition
is given, up to trivial solutions, by the sum of a term I αΘ α and a solution in the
small algebra as in Eq. (11.16); at form-degree p =n it contains in addition a linear
combination of the V∆ α and WΓ given in (11.21) and (11.33) respectively,
sωp +dωp−1 = 0 ⇔ ωp ∼I p αΘ α +Bp +δp
n (λ∆ αV∆ α +λΓWΓ ). (11.38)
(ii) I p αΘ α +Bp +δp
n (λ∆ αV∆ α +λΓWΓ ) is trivial in H(s|d, Ω) if and only if Bp
and all coeﬃcients λ∆ α,λΓ vanish and I p αΘ α is weakly equal to N p + (dI p−1 α)Θ α for
some N p and I p−1 α,14
I p αΘ α +Bp +δp
n (λ∆ αV∆ α +λΓWΓ ) ∼ 0
⇔ Bp = 0, λ∆ α = 0 ∀ (∆ ,α ), λΓ = 0 ∀ Γ, Ip αΘ α ≈N p + (dI p−1 α)Θ α.(11.39)
(iii) If I p ∈ I (p> 0) is trivial in H p
char(d, Ω) then it is the sum of a characteristic
class and a piece which is trivial in H p
char(d, I),
p> 0 : I p ≈dωp−1 ⇔ I p ≈P p(F ) +dI p−1. (11.40)
(iv) No nonvanishing characteristic class with form-degre e p < n is trivial in
Hchar(d, I),
p<n : P p(F ) ≈dI p−1 ⇒ P p(F ) = 0. (11.41)
Proof.
Step 1. To prove the theorem, we ﬁrst verify that (i), (ii) and (iv) hold at form-
degree 0. There are no B0 or N 0 since the ranges of values for s in the sums in Eqs.
(11.16) and (11.35) are empty for p = 0. Hence, for p = 0, (i) and (ii) reduce to
14Note that this requires I p α ≈ dI p− 1 α + P p α (F ) with P p α (F ) such that P p α (F )Θ α = N p.
sω0 = 0 ⇔ ω0 = I 0αΘ α +sη0 and I 0αΘ α = sη0 ⇔ I 0α ≈ 0 respectively and hold
by the results on H(s) (corollary 11.2). (iv) reduces for p = 0 to constant ≈ 0 ⇔
constant = 0 which holds for every meaningful Lagrangian (if it would n ot hold then
the equations of motion were inconsistent, see Section 9).
Step 2. In the second (and ﬁnal) step we show that (i) through ( iv) hold for p =m
if they hold for p =m − 1, excluding m =n in the case (iv).
(iv) By corollary 11.3, P m(F ) ≈ dI m−1 implies P m(F ) = dI m−1 +sK m for some
local K m. On the other hand one has P m(F ) = dqm−1 for some Chern-Simons
(m − 1)-formqm−1 which we choose to be the Bm−1 corresponding to P m(F ).15
This gives sK m +d(I m−1 −qm−1) = 0, i.e., K m is a cocycle of H −1,m(s|d, Ω).
One has H −1,m(s|d, Ω) ≃H m
1 (δ|d, Ω) ≃H m−1
0 (d|δ, Ω) = H m−1
char (d, Ω) for m >1
and analogously H −1,1(s|d, Ω) ≃ H 0
char(d, Ω) /R by theorems 7.1 and 6.2. By
corollary 11.1 this gives H −1,m(s|d, Ω) = 0 (since we are assuming 0 <m<n )
and thus K m ∼ 0. This implies I m−1 −qm−1 ∼ 0 by the standard properties of
the descent equations 16. Now, since we assume that (ii) holds for p = m − 1,
we conclude from I m−1 −qm−1 ∼ 0 in particular that qm−1 = 0 (since qm−1 is a
Bm−1) and thus that P m(F ) = dqm−1 = 0 which is (iv) for p =m<n .
(i) sωm +dωm−1 = 0 implies descent equations (Section 9). In particular the re is
some ωm−2 such that sωm−1 +dωm−2 = 0. Since we assume that (i) holds for
p =m − 1, we conclude
ωm−1 =I m−1 αΘ α +Bm−1 (11.42)
for some I m−1 α andBm−1 (without loss of generality, since trivial contributions
to any form in the descent equations can be neglected, see Sec tion 9). By
(11.37) we have
dBm−1 = −s( ˆBm +bm) +N m (11.43)
for some ˆBm, bm, N m. Using in addition (11.13), we get
dωm−1 = (dI m−1 α)Θ α −s(I m−1 α[Θ α]1 + ˆBm +bm) +N m.
Inserting this in sωm +dωm−1 = 0, we obtain
s(ωm −I m−1 α[Θ α]1 − ˆBm −bm) + [dI m−1 α +P m α(F )]Θ α = 0 (11.44)
where we used that
N m =P m α(F )Θ α (11.45)
15Note that there can be an ambiguity in the choice of Chern-Sim ons forms. Indeed, consider
P m(F ) = f1(F )f2(F ). One has P m(F ) = d[αq1(A, F )f2(F ) + (1 − α)q2(A, F )f1(F )] where α is
an arbitrary number. Our prescription in Section 10 selects Bm− 1 = q1(A, F )f2(F ) ( α = 1). This
extends to all characteristic classes P m(F ): our prescription selects precisely one Bm− 1 among all
Chern-Simons forms corresponding to P m(F ).
16If one of the forms in the descent equations is trivial, then a ll its descendants are trivial too,
see Section 9.
for some P m α(F ). Using corollary 11.2, we conclude from (11.44) that
dI m−1 α +P m α(F ) ≈ 0 ∀α. (11.46)
To go on, we must distinguish the cases m<n and m =n.
m<n . We have just proved that (iv) holds for p =m ifm<n . Using this, we
conclude from (11.46) that
m<n : P m α(F ) = 0 ∀α . (11.47)
Hence, N m vanishes, see (11.45). Therefore bm vanishes as well because bm is
present in Eq. (11.43) only if N m is present too [using Eqs. (10.28), one veriﬁes
this by making the linear combinations of the [ Mr1...rK |s1...sN ]p andNr1...rK s1...sN
explicit that enter in (11.37)]. Hence, we have
m<n : N m =bm = 0, dB m−1 = −s ˆBm. (11.48)
Moreover, using (11.47) in (11.46), we get dI m−1 α ≈ 0. Hence, I m−1 α is weakly
d-closed and has form-degree <n − 1 (since we are discussing the cases m<n ).
We conclude, using corollary 11.1, that I m−1 α ≈ dωm−2 α for some ωm−2 α if
m − 1 > 0, or I 0 α = λα for some constants λα ∈ R if m − 1 = 0. Since we
assume that (iii) holds for p =m − 1, we get
m<n : I m−1 α ≈dI m−2 α +P m−1 α(F ) ∀α (11.49)
(withP 0 α(F ) ≡λα ifm−1 = 0). Using corollary 11.3 we conclude from (11.49)
that I m−1 α −dI m−2 α −P m−1 α(F ) is s-exact,
m<n : I m−1 α =sK m−1 α +dI m−2 α +P m−1 α(F ) ∀α . (11.50)
Using (11.50) in (11.42), we get
m<n : ωm−1 = [P m−1 α(F ) +sK m−1 α +dI m−2 α]Θ α +Bm−1. (11.51)
To deal with the ﬁrst term on the right hand side of (11.51), we use
that every P m−1 α(F )Θ α can be written as P m−1 α(F )Θ α = N m−1 +
M m−1 + δm−1
0 ˆλ for some N m−1 and M m−1 and some constant ˆλ
which can only contribute if m − 1 = 0. This is guaranteed be-
cause {1,M r1...rK |s1...sN (θ(C),f (F )),N r1...rK s1...sN (θ(C),f (F ))} is a basis of all
P α(F )Θ α, see Section 10 (note that this is the place where we use the co m-
pleteness property of this basis).
Now,N m−1 is trivial in H(s|d, Ω) since each Nr1...rK s1...sN (θ(C),f (F )) is trivial,
see Eqs. (10.28). Furthermore, ( sK m−1 α +dI m−2 α)Θ α is trivial too, due to
(sK m−1 α +dI m−2 α)Θ α =s(K m−1 αΘ α +I m−2 α[Θ α]1) +d(I m−2 αΘ α)
where we used once again (11.13). Since trivial contributio ns to ωm−1 can be
neglected (see above), we can thus assume, without loss of ge nerality,
m<n : ωm−1 =M m−1 +Bm−1 +δm−1
0 ˆλ. (11.52)
For every M m−1 there is a ˜Bm such that dM m−1 = −s ˜Bm. This holds by Eqs.
(10.28) (more precisely: the equation with q = 1 there). Using in addition Eq.
(11.48), we get
m<n : dωm−1 = −sBm, B m = ˜Bm + ˆBm.
Using this in sωm +dωm−1 = 0, we get
m<n : s(ωm −Bm) = 0.
From this we conclude, using corollary 11.2,
m<n : ωm ∼Bm +I m αΘ α . (11.53)
This proves (11.38) for p =m if m<n .
m =n. In this case we conclude from (11.46), using (11.23) and (11 .24),
P nα =λAαPA , d (I n−1α +λAαI n−1
A ) ≈ 0 (11.54)
for some constant coeﬃcents λAα. Using (11.18), we conclude from (11.54) that
I n−1α +λAαI n−1
A ≈λ∆ αj∆ +dωn−2 for some constant coeﬃcients λ∆ α and some
ωn−2. Hence, I n−1α +λAαI n−1
A −λ∆ αj∆ ∈ I is weakly d-exact. Using (iii) for
p =m − 1 = n − 1 and then once again corollary 11.3, we conclude from (11.54 )
I n−1 α = −λAαI n−1
A +λ∆ αj∆ +P n−1 α(F ) +dI n−2 α +sK n−1 α (11.55)
for some K n−1 α. Furthermore, because of (11.28) and (11.54), we have N n =
λΓNΓ in Eq. (11.45), for some λΓ such that λAα =λΓkAα
Γ . Now consider
ˆωn := ωn −λ∆ αV∆ α −λΓWΓ
ˆωn−1 := ωn−1 −λ∆ αj∆ Θ α −λΓ [Bn−1
Γ −kAα
Γ I n−1
A Θ α]
= [ P n−1 α(F ) +dI n−2 α +sK n−1 α]Θ α + ˆBn−1 (11.56)
where ˆBn−1 = Bn−1 −λΓBn−1
Γ . One has sˆωn +dˆωn−1 = 0, due to (11.22) and
(11.32) (and sωn +dωn−1 = 0). The last line in (11.56) is analogous to (11.51).
By the same arguments that have led from (11.51) to (11.53), w e conclude that
ˆωn ∼Bn +I nαΘ α .
This yields (11.38) for p =m =n due to ωn = ˆωn +λ∆ αV∆ α +λΓWΓ .
(ii) We shall treat the case m = n; the proof for m < nis simpler and obtained
from the one for m = n by setting λ∆ α = λΓ = 0 and substituting m for n in
the following formulae.
Consider the n-form ωn = I n αΘ α +Bn +λ∆ αV∆ α +λΓWΓ . Due to (11.37),
(11.22) and (11.32), one has
s(I n αΘ α) = 0 (11.57)
sBn = −d(Bn−1 +M n−1) (11.58)
sV∆ α = −d [j∆ Θ α] (11.59)
sWΓ = −d[Bn−1
Γ −kAα
Γ I n−1
A Θ α] (11.60)
for some Bn−1 and M n−1. Hence, one has sωn +dωn−1 = 0 where ωn−1 =
ˆBn−1 + ˆI n−1 αΘ α with
ˆBn−1 =Bn−1 +λΓBn−1
Γ (11.61)
ˆI n−1 αΘ α =M n−1 +λ∆ αj∆ Θ α −λΓkAα
Γ I n−1
A Θ α (11.62)
We assume now that ωn is trivial,
I n αΘ α +Bn +λ∆ αV∆ α +λΓWΓ ∼ 0. (11.63)
Then ωn−1 is trivial too (see footnote 16),
ˆBn−1 + ˆI n−1 αΘ α ∼ 0. (11.64)
Since we assume that (ii) holds for p =n − 1, we conclude from Eq. (11.64)
Bn−1 = −λΓBn−1
Γ (⇔ ˆBn−1 = 0) (11.65)
ˆI n−1 αΘ α ≈N n−1 + (dI n−2 α)Θ α . (11.66)
(11.65) implies that both λΓBn−1
Γ and Bn−1 vanish. This is trivial if n is odd
because then no NΓ is present (recall that NΓ is a polynomial in the C I andF I
and has thus even form-degree). If n is even, then no M n−1 can be present in
Eq. (11.58) (as M n−1 is a polynomial in the C I and F I too). By (11.31), we
haved(λΓBn−1
Γ ) = −s(λΓbn
Γ )+λΓNΓ . Using this and (11.65) in Eq. (11.58), for n
even, one gets s(Bn +λΓbn
Γ ) = λΓNΓ , i.e., λΓNΓ iss-exact in the small algebra.
This implies λΓNΓ = 0 because λΓNΓ is a linear combination of nontrivial
representatives ofH(s, B) by construction (recall that it is a linear combination
of theNi in corollary 10.5) and is thus s-exact in B only if it vanishes. λΓNΓ = 0
implies that all coeﬃcients λΓ vanish because the NΓ are linearly independent
by assumption, see Eq. (11.29). Hence, we get indeed
λΓ = 0 ∀ Γ (11.67)
and thus also, by Eq. (11.65),
Bn−1 = 0. (11.68)
Using λΓ = 0, Eqs. (11.62) and (11.66) give
N n−1 −M n−1 ≈λ∆ αj∆ Θ α − (dI n−2 α)Θ α . (11.69)
We have
N n−1 −M n−1 =P n−1 α(F )Θ α(C) (11.70)
for some P n−1 α(F ). By assumption no nonvanishing linear combination of the
j∆ is weakly d-exact, see Eq. (11.19). Since each P n−1 α(F ) is d-exact, (11.69)
implies
λ∆ α = 0 ∀ (∆ ,α ). (11.71)
Since we assume that (iv) holds for p =n−1, we conclude from (11.69) through
(11.71) also that all P n−1 α(F ) vanish and thus that N n−1 −M n−1 = 0. The
latter implies that N n−1 and M n−1 vanish separately because they contain
independent representatives of H(s, B),
N n−1 = 0, M n−1 = 0.
Using this and Eq. (11.68) in (11.58), the latter turns into sBn = 0. By the
very deﬁnition (11.16), Bn is a linear combination of terms with nonvanishing
and linearly independent s-transformations. Hence, sBn = 0 holds if and only
if Bn itself vanishes. We conclude
Bn = 0. (11.72)
(11.67), (11.71) and (11.72) provide already the assertion s for λΓ , λ∆ α and Bn
in part (ii) of the theorem. We still have to prove those for I n αΘ α. Using
λΓ =λ∆ α =Bn = 0, (11.63) reads
I n αΘ α =sηn +dηn−1 (11.73)
where we made the trivial terms explicit. Acting with s on this equation gives
d(sηn−1) = 0 and thus
sηn−1 +dηn−2 = 0 (11.74)
for some ηn−2, thanks to the algebraic Poincar´ e lemma. Since we assume th at
(i) holds for p =n − 1, we conclude from (11.74) that
ηn−1 = ˜Bn−1 + ˜I n−1 αΘ α +s˜ηn−1 +d˜ηn−2. (11.75)
As above, we have
d ˜Bn−1 = −s( ˜Bn + ˜bn) + ˜N n
d( ˜I n−1 αΘ α) = (d ˜I n−1 α)Θ α −s( ˜I n−1 α[Θ α]1).
Using this in (11.73), we get
[I n α −d ˜I n−1 α − ˜P n α]Θ α =s(ηn − ˜Bn − ˜bn −d˜ηn−1 − ˜I n−1 α[Θ α]1), (11.76)
where
˜P n αΘ α = ˜N n . (11.77)
Using corollary 11.2 we conclude from (11.76) that
I n α −d ˜I n−1 α − ˜P n α ≈ 0. (11.78)
(11.77) and (11.78) complete the demonstration of (ii).
(iii) I m ≈dωm−1 impliesI m ∼ 0, i.e. I m is trivial in H(s|d, Ω). Indeed, I m ≈dωm−1
means that I m = δω m +dωm−1 for some ωm with antiﬁeld number 1. Hence,
I m is a cocycle of H(s|d, Ω) (since it is s-closed due to I m ∈ I ) and trivial in
H(δ|d, Ω). It is therefore also trivial in H(s|d, Ω) by theorem 7.1 (cf. proof of
(7.6)). Now, I m ∼ 0 is just a special case of I p αΘ α ∼ 0 (due to 1 ∈ { Θ α}).
Hence, using (ii) for p = m (which we have already proved), we conclude
I m ≈ dI m−1 +P m(F ) for some I m−1 ∈ I and some P m(F ). Conversely, if
m >0, we have P m(F ) = dqm−1 for some Chern-Simons form qm−1 and thus
I m ≈dI m−1 +P m(F ) implies I m ≈dωn−1 with ωn−1 =I m−1 +qm−1.
