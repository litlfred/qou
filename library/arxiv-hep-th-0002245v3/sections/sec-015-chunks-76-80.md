---
doc_id: arxiv-hep-th-0002245v3
doc_title: "Local BRST cohomology in gauge theories"
section_id: sec-015-chunks-76-80
section_title: "chunk of 120 liness 76-80"
pages: 76-80
source_file: 0002245v3.pdf.txt
source_sha256: be719287c2bcfc85
toc_source: none (split by chunk of 120 lines, agent manual ingest)
text_source: supplied-text
doc_brief: "Local BRST cohomology in gauge theories — 21 sections: chunk of 120 liness 1-5; chunk of 120 liness 6-10; chunk of 120 liness 11-15"
---
Chern-Simons forms corresponding to P
m(F).
16If one of the forms in the descent equations is trivial, then all its descendants are trivial too,
see Section 9.
105

for some P
m α(F). Using corollary 11.2, we conclude from (11.44) that
dIm−1 α + P
m α(F) ≈ 0 ∀α. (11.46)
To go on, we must distinguish the cases m < n and m = n.
m < n. We have just proved that (iv) holds for p = m if m < n. Using this, we
conclude from (11.46) that
m < n : P
m α(F) = 0 ∀α . (11.47)
Hence, Nm vanishes, see (11.45). Therefore b
m vanishes as well because bm is
present in Eq. (11.43) only if Nm is present too [using Eqs. (10.28), one verifies
this by making the linear combinations of the [Mr1...rK|s1...sN
]
p and Nr1...rKs1...sN
explicit that enter in (11.37)]. Hence, we have
m < n : N
m = bm = 0, dBm−1 = −sBˆm. (11.48)
Moreover, using (11.47) in (11.46), we get dIm−1 α ≈ 0. Hence, I
m−1 α
is weakly
d-closed and has form-degree < n−1 (since we are discussing the cases m < n).
We conclude, using corollary 11.1, that I
m−1 α ≈ dωm−2 α
for some ω
m−2 α
if
m − 1 > 0, or I
0 α = λα
for some constants λ
α ∈ R if m − 1 = 0. Since we
assume that (iii) holds for p = m − 1, we get
m < n : I
m−1 α ≈ dIm−2 α + Pm−1 α
(F) ∀α (11.49)
(with P
0 α
(F) ≡ λ
α
if m−1 = 0). Using corollary 11.3 we conclude from (11.49)
that I
m−1 α − dIm−2 α − Pm−1 α
(F) is s-exact,
m < n : I
m−1 α = sKm−1 α + dIm−2 α + Pm−1α
(F) ∀α . (11.50)
Using (11.50) in (11.42), we get
m < n : ω
m−1 = [Pm−1α
(F) + sKm−1 α + dIm−2 α]Θα + B
m−1
. (11.51)
To deal with the first term on the right hand side of (11.51), we use
that every P
m−1 α
(F)Θα can be written as P
m−1 α
(F)Θα = Nm−1 +
Mm−1 + δ
m−1
0 λˆ for some Nm−1
and Mm−1and some constant λˆ
which can only contribute if m − 1 = 0. This is guaranteed because {1, Mr1...rK|s1...sN
(θ(C), f(F)), Nr1...rKs1...sN
(θ(C), f(F))} is a basis of all
P
α
(F)Θα, see Section 10 (note that this is the place where we use the completeness property of this basis).
Now, Nm−1is trivial in H(s|d, Ω) since each Nr1...rKs1...sN
(θ(C), f(F)) is trivial,
see Eqs. (10.28). Furthermore, (sKm−1 α + dIm−2 α)Θα is trivial too, due to
(sKm−1 α + dIm−2 α)Θα = s(Km−1 αΘα + I
m−2 α
[Θα]
1
) + d(I
m−2 αΘα)
106

where we used once again (11.13). Since trivial contributions to ω
m−1
can be
neglected (see above), we can thus assume, without loss of generality,
m < n : ω
m−1 = Mm−1 + Bm−1 + δm−1
0 λ. ˆ (11.52)
For every Mm−1there is a B˜m such that dMm−1 = −sB˜m. This holds by Eqs.
(10.28) (more precisely: the equation with q = 1 there). Using in addition Eq.
(11.48), we get
m < n : dωm−1 = −sBm, Bm = B˜m + Bˆm.
Using this in sωm + dωm−1 = 0, we get
m < n : s(ω
m − Bm) = 0.
From this we conclude, using corollary 11.2,
m < n : ω
m ∼ Bm + Im αΘα . (11.53)
This proves (11.38) for p = m if m < n.
m = n. In this case we conclude from (11.46), using (11.23) and (11.24),
P
nα = λAαPA , d(In−1α + λAαIn−1
A
) ≈ 0 (11.54)
for some constant coefficents λ
Aα. Using (11.18), we conclude from (11.54) that
I
n−1α + λAαI
n−1
A ≈ λ
∆α
j∆ + dωn−2for some constant coefficients λ
∆α and some
ω
n−2
. Hence, I
n−1α + λAαI
n−1
A − λ
∆α
j∆ ∈ I is weakly d-exact. Using (iii) for
p = m−1 = n−1 and then once again corollary 11.3, we conclude from (11.54)
I
n−1α = −λAαIn−1
A + λ
∆α
j∆ + P
n−1α
(F) + dIn−2α + sKn−1 α(11.55)
for some Kn−1α. Furthermore, because of (11.28) and (11.54), we have Nn =
λ
ΓNΓ in Eq. (11.45), for some λΓ
such that λ
Aα = λΓkAα
Γ
. Now consider
ωˆ
n
:= ω
n − λ∆αV∆α − λΓWΓ
ωˆ
n−1
:= ω
n−1 − λ∆α
j∆Θα − λ
Γ
[B
n−1
Γ − k
Aα
Γ
I
n−1
A Θα]
= [P
n−1α
(F) + dIn−2α + sKn−1 α]Θα + Bˆn−1(11.56)
where Bˆn−1 = Bn−1 − λ
ΓB
n−1
Γ
. One has sωˆ
n + dωˆn−1 = 0, due to (11.22) and
(11.32) (and sωn + dωn−1 = 0). The last line in (11.56) is analogous to (11.51).
By the same arguments that have led from (11.51) to (11.53), we conclude that
ωˆ
n ∼ Bn + InαΘα .
This yields (11.38) for p = m = n due to ω
n = ˆωn + λ∆αV∆α + λΓWΓ.
107

(ii) We shall treat the case m = n; the proof for m < n is simpler and obtained
from the one for m = n by setting λ
∆α = λΓ = 0 and substituting m for n in
the following formulae.
Consider the n-form ω
n = In αΘα + Bn + λ∆αV∆α + λΓWΓ. Due to (11.37),
(11.22) and (11.32), one has
s(I
n αΘα) = 0 (11.57)
sBn = −d(B
n−1 + Mn−1
) (11.58)
sV∆α = −d [j∆Θα] (11.59)
sWΓ = −d[B
n−1
Γ − k
Aα
Γ
I
n−1
A Θα] (11.60)
for some Bn−1 and Mn−1. Hence, one has sωn + dωn−1 = 0 where ω
n−1 =
Bˆn−1 + ˆI
n−1αΘα with
Bˆn−1 = Bn−1 + λ
ΓB
n−1
Γ
(11.61)
ˆI
n−1 αΘα = Mn−1 + λ∆α
j∆Θα − λ
ΓkAα
Γ
I
n−1
A Θα (11.62)
We assume now that ω
n
is trivial,
I
n αΘα + Bn + λ∆αV∆α + λΓWΓ ∼ 0. (11.63)
Then ω
n−1
is trivial too (see footnote 16),
Bˆn−1 + ˆI
n−1 αΘα ∼ 0. (11.64)
Since we assume that (ii) holds for p = n − 1, we conclude from Eq. (11.64)
Bn−1 = −λ
ΓB
n−1
Γ
(⇔ Bˆn−1 = 0) (11.65)
ˆI
n−1αΘα ≈ Nn−1 + (dIn−2α
)Θα . (11.66)
(11.65) implies that both λ
ΓB
n−1
Γ
and Bn−1 vanish. This is trivial if n is odd
because then no NΓ is present (recall that NΓ is a polynomial in the C
I and FI
and has thus even form-degree). If n is even, then no Mn−1can be present in
Eq. (11.58) (as Mn−1is a polynomial in the C
I and FI
too). By (11.31), we
have d(λ
ΓB
n−1
Γ
) = −s(λ
Γ
b
n
Γ
)+λ
ΓNΓ. Using this and (11.65) in Eq. (11.58), for n
even, one gets s(Bn + λ
Γ
b
n
Γ
) = λ
ΓNΓ, i.e., λΓNΓ is s-exact in the small algebra.
This implies λ
ΓNΓ = 0 because λΓNΓ is a linear combination of nontrivial
representatives of H(s, B) by construction (recall that it is a linear combination
of the Niin corollary 10.5) and is thus s-exact in B only if it vanishes. λ
ΓNΓ = 0
implies that all coefficients λ
Γ vanish because the NΓ are linearly independent
by assumption, see Eq. (11.29). Hence, we get indeed
λ
Γ = 0 ∀ Γ (11.67)
and thus also, by Eq. (11.65),
B
n−1 = 0. (11.68)
108

Using λ
Γ = 0, Eqs. (11.62) and (11.66) give
N
n−1 − Mn−1 ≈ λ∆α
j∆Θα − (dIn−2α)Θα . (11.69)
We have
N
n−1 − Mn−1 = Pn−1α
(F)Θα(C) (11.70)
for some P
n−1 α
(F). By assumption no nonvanishing linear combination of the
j∆ is weakly d-exact, see Eq. (11.19). Since each P
n−1α
(F) is d-exact, (11.69)
implies
λ
∆α = 0 ∀ (∆, α). (11.71)
Since we assume that (iv) holds for p = n−1, we conclude from (11.69) through
(11.71) also that all P
n−1α
(F) vanish and thus that Nn−1 − Mn−1 = 0. The
latter implies that Nn−1 and Mn−1 vanish separately because they contain
independent representatives of H(s, B),
N
n−1 = 0, Mn−1 = 0.
Using this and Eq. (11.68) in (11.58), the latter turns into sBn = 0. By the
very definition (11.16), Bnis a linear combination of terms with nonvanishing
and linearly independent s-transformations. Hence, sBn = 0 holds if and only
if Bnitself vanishes. We conclude
B
n = 0. (11.72)
(11.67), (11.71) and (11.72) provide already the assertions for λ
Γ
, λ
∆α
and Bn
in part (ii) of the theorem. We still have to prove those for I
n αΘα. Using
λ
Γ = λ∆α = Bn = 0, (11.63) reads
I
n αΘα = sηn + dηn−1
(11.73)
where we made the trivial terms explicit. Acting with s on this equation gives
d(sηn−1) = 0 and thus
sηn−1 + dηn−2 = 0 (11.74)
for some η
n−2
, thanks to the algebraic Poincar´e lemma. Since we assume that
(i) holds for p = n − 1, we conclude from (11.74) that
η
n−1 = B˜n−1 + ˜In−1αΘα + sη˜n−1 + dη˜n−2
. (11.75)
As above, we have
dB˜n−1 = −s(B˜n + ˜b
n
) + N˜ n
d(
˜I
n−1αΘα) = (d
˜I
n−1α
)Θα − s(
˜I
n−1α
[Θα]
1
).
Using this in (11.73), we get
[I
n α − d˜In−1α − P˜n α]Θα = s(ηn − B˜n − ˜bn − dη˜n−1 − ˜In−1 α
[Θα]
1
), (11.76)
109

where
P˜n αΘα = N˜ n. (11.77)
Using corollary 11.2 we conclude from (11.76) that
I
n α − d˜In−1α − P˜n α ≈ 0. (11.78)
(11.77) and (11.78) complete the demonstration of (ii).
(iii) I
m ≈ dωm−1
implies I
m ∼ 0, i.e. Im is trivial in H(s|d, Ω). Indeed, Im ≈ dωm−1
means that I
m = δωm + dωm−1
for some ω
m with antifield number 1. Hence,
I
m is a cocycle of H(s|d, Ω) (since it is s-closed due to Im ∈ I) and trivial in
H(δ|d, Ω). It is therefore also trivial in H(s|d, Ω) by theorem 7.1 (cf. proof of
(7.6)). Now, I
m ∼ 0 is just a special case of Ip αΘα ∼ 0 (due to 1 ∈ {Θα}).
Hence, using (ii) for p = m (which we have already proved), we conclude
I
m ≈ dIm−1 + Pm(F) for some Im−1 ∈ I and some Pm(F). Conversely, if
m > 0, we have P
m(F) = dqm−1
for some Chern-Simons form q
m−1 and thus
I
m ≈ dIm−1 + Pm(F) implies Im ≈ dωn−1 with ωn−1 = Im−1 + qm−1
.
11.4 Appendix 11.A: 2-dimensional pure Yang-Mills theory
Pure 2-dimensional Yang-Mills theory needs a special treatment because
H
n−2
char(d, Ω) ≡ H0
char(d, Ω) is not given by the global reducibility identities associated with the abelian gauge symmetries (theorem 6.8), but is much bigger and in
fact infinite-dimensional (see explicit description at the end of the appendix). This
feature disappears if one couples coloured matter fields. We discuss the pure YangMills case for the sake of completeness contenting ourselves with case I, i.e., with the
solution of the consistency condition sωp + dωp−1 = 0 in the space of all local forms.
We consider the standard Lagrangian
L = −
1
4
F
I
µνF
µν
I
where F
µν
I = gIJF
µνJ involves an invertible G-invariant symmetric tensor gIJ. The
gauge group may contain abelian factors.
Due to n = 2, we have F
I
01 = −F
I
10 = (1/2)ǫ
µνFI
µν = ⋆FI and the equations of
motion set all covariant derivatives of F01I to zero. The result for H(s) (corollary
11.2) implies thus immediately that
ω
0 = Iα
(x, F01)Θα + sη0(11.79)
where the I
α
(x, F01) are arbitrary G-invariant local functions of the F01I and the x
µ
(the latter can occur because we are discussing case I). (11.79) is therefore the general
solution of the consistency condition for p = 0.
To find the general solutions with p = 1 and p = 2, we use the descent equations
and examine whether an ω
0 as in Eq. (11.79) can be lifted to solutions of the consistency condition with form-degree 1 or 2. In order to lift ω
0
to form-degree 1, it
110

is necessary and sufficient that the dIα
(x, F01) vanish weakly, for all α (see Section
11.2). Since the I
α
(x, F01) are G-invariant, we have
dIα(x, F01) = dxµ

∂Iα(x, F01)
∂xµ
+ (DµF01I )
∂Iα(x, F01)
∂F01I

≈ dxµ
∂Iα(x, F01)
∂xµ
where we have used DµF01I ≈ 0. No nonvanishing function of the undifferentiated
F01I is weakly zero since the equations of motion contain derivatives of F01I . Hence,
ω
0
can be lifted to form-degree 1 if and only if ∂Iα/∂xµ = 0, i.e., the I
α must not
depend explicitly on the x
µ
. It turns out that this also suffices to lift ω
0
to form-degree
2. To show this, we introduce
⋆C˜∗
I
:= ⋆C∗
I + ⋆A∗I + ⋆FI
where ⋆C∗
I = d
2xC∗
I
, ⋆A∗
I = dxµ
ǫµνA∗ν
I
and ⋆FI =
1
2
ǫµνF
µν
I
. One has
(s + d) ⋆ C˜∗
I = (C
J + AJ
)efJI
K ⋆ C˜∗
K ,
i.e., the ⋆C˜∗
I
transform under (s+d) according to the adjoint representation of G with
“(s + d)-ghosts (C
I + AI
)”. G-invariant functions of the ⋆C˜∗
I
are thus (s + d)-closed,
(s + d)I
α
(⋆C˜∗) = 0.
Recall that the Θα are polynomials in the θr(C) and that the latter are related to Ginvariant polynomials fr(F) via the transgression formula (10.21) which decomposes
into Eqs. (10.23). In two dimensions, all fr(F) with degree m(r) > 1 in the F
I vanish.
The transgression formula gives thus
m(r) > 1 : (s + d)qr(C + A, F) = 0, qr(C + A, F) = [θr]
0 + [θr]1 + [θr]2
.
For m(r) = 1 one gets (s + d)(C
I + AI
) = F
I where CI
, AI and F
I are abelian. One
has
abelian F
I
: F
I =
1
2
dxµdxνF
I
µν
= d(
1
2
x
µ
dxνF
I
µν ) + 1
2
x
µ
dxνdxρ∂ρF
I
µν
= d(
1
2
x
µ
dxνF
I
µν ) − s(
1
2
d
2xxµ
ǫµνA
∗νI )
= (s + d)( 1
2
x
µ
dxνF
I
µν −
1
2
d
2xxµ
ǫµνA
∗νI )
where we have used that one has ∂µF
I
01 = s(ǫµνA∗νI ) for abelian F
I
. Hence we have
two different quantities whose (s + d)-transformation equals F
I
in the abelian case
(C
I+AI and the quantity in the previous equation). The difference of these quantities
is thus an (s + d)-closed extension of the abelian ghosts. Hence, we can complete
every θr(C), whether nonabelian or abelian, to an (s + d)-invariant quantity ˜qr,
m(r) > 1 : ˜qr = qr(C + A, F) = [θr]
0 + [θr]1 + [θr]2
m(r) = 1 : ˜qr = C
I + AI −
1
2
(x
µ
dxνF
I
µν − d
2xxµ
ǫµνA
∗νI ) (abelian I).
111

Due to (s + d)˜qr = 0 and (s + d)I
α
(⋆C˜∗) = 0, we have
(s + d)
h
I
α
(⋆C˜∗)Θα(˜q)
i
= 0, (11.80)
where Θα(˜q) arises from Θα by substituting the ˜qr for the θr(C). The decomposition
of (11.80) into pieces with definite form-degree reads
s[I
αΘα]2 + d[IαΘα]1 = 0,
