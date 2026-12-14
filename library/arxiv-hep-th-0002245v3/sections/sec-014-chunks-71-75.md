---
doc_id: arxiv-hep-th-0002245v3
doc_title: "Local BRST cohomology in gauge theories"
section_id: sec-014-chunks-71-75
section_title: "chunk of 120 liness 71-75"
pages: 71-75
source_file: 0002245v3.pdf.txt
source_sha256: be719287c2bcfc85
toc_source: none (split by chunk of 120 lines, agent manual ingest)
text_source: supplied-text
doc_brief: "Local BRST cohomology in gauge theories — 21 sections: chunk of 120 liness 1-5; chunk of 120 liness 6-10; chunk of 120 liness 11-15"
---
In fact, that proof of the algebraic Poincar´e lemma is not just an existence proof but
provides an explicit construction of ω
p−1
for given d-closed ω
p
such that ω
p = dωp−1
,
both in case I and case II.
One distinguishes between solutions with a trivial descent and solutions with a
nontrivial descent.
11.2.1 Solutions with a trivial descent.
These are solutions to (11.7) that can be redefined by the addition of trivial solutions
such that they solve sωp = 0. The result on H(s) (corollary 11.2) implies then that
these solutions have the form
ω
p = Ip αΘα , Ip α ∈ I (11.9)
modulo trivial solutions. We note that (11.9) can be trivial in H(s|d) even if I
p α 6≈ 0.
11.2.2 Lifts and equivariant characteristic cohomology
The solutions with a non trivial descent are those for which it is impossible to make
ω
p−1 vanish in (11.7) through the addition of trivial solutions. Their determination
is more difficult. In particular it calls for the solution of a cohomological problem
that we have not discussed so far. Namely, one has to determine the characteristic
cohomology in the space I defined in (11.6). This cohomology is well defined because
dI ⊂ I. Indeed, for I ∈ I, one has dI = DI, where D = dxµDµ, with Dµ the
covariant derivative on the fields and Dµx
ν = δν
µ
. Furthermore DI is G-invariant. We
call this cohomology the “equivariant characteristic cohomology” and denote it by
Hchar(d, I). It is related to, but different from the ordinary characteristic cohomology
discussed in Section 6.
To understand the difference, assume that I ∈ I is weakly d-exact in Ω, i.e., I ≈
dω for some ω ∈ Ω. The equivariant characteristic cohomology poses the following
question: is it possible to choose ω ∈ I ? We shall answer this question in the
affirmative with the exception when I contains a “characteristic class”. Abusing
slightly standard terminology, a characteristic class is in this context a G-invariant
polynomial in the curvature 2-forms F
I and is thus, in particular, an element of
the small algebra.11 Furthermore, we shall show that no characteristic class with
form-degree < n is trivial in Hchar(d, I) (at form-degree n there may be exceptions).
Hence, Hchar(d, I) is the sum of a subspace of Hchar(d, Ω) (given by Hchar(d, Ω)∩I)
and of the space of characteristic classes. Using corollary 11.1, one thus gets that
11It is a semantic coincidence that the word “characteristic” is used in the literature both in the
context of the polynomials P(F) and to term the weak cohomology of d. The invariant cohomology
of d without antifields and use of the equations of motion has been investigated in [61, 62, 101]. The
fact that it contains only the characteristic classes has been called the “covariant Poincar´e lemma”
in [61, 62].
98

Hchar(d, I) is at all form-degrees < n − 1 solely represented by characteristic classes
(at form-degree n − 2 this is due to assumptions (a) and (b)). In contrast, there
are in general additional nontrivial representatives of Hchar(d, I) at form-degrees n
and n − 1.12 At form-degree n they are present because an n-form is automatically
d-closed but not necessarily weakly d-exact. The additional representatives at formdegree n−1 are gauge-invariant nontrivial Noether currents written as (n−1)-forms.
The result on Hchar(d, I) is interesting in itself and a cornerstone of the local BRST
cohomology in Yang-Mills type theories. The technical assumption of “normality”
assumed throughout the calculation is made in order to be able to characterize completely Hchar(d, I). The properties of Hchar(d, I) are at the origin of the importance
of the small algebra for the cohomology, as we now explain.
The equivariant characteristic cohomology arises as follows when discussing the
descent equations. One has
sωp + dωp−1 = 0 , sωp−1 + dωp−2 = 0 , . . . , sωm = 0.
Without loss of generality, one can assume that the bottom form ω
m is a nontrivial
solution of the consistency condition. It is thus a solution with a trivial descent and
can be taken of the form
ω
m = Im αΘα , Im α ∈ I . (11.10)
In the case of a nontrivial descent, ω
m satisfies additionally
sωm+1 + dωm = 0 (11.11)
which is the last but one descent equation. It turns out that this equation is a very
restrictive condition on the bottom ω
m. Few bottoms can be lifted at least once. In
order to be “liftable”, all I
m α must be representatives of the equivariant characteristic
cohomology.
Indeed, one has
d(I
m αΘα) = (dIm α
)Θα − s(I
m α
[Θα]
1
) (11.12)
where we used sIm α = 0 (which holds due to I
m α ∈ I) and
dΘα + s[Θα]
1 = 0, [Θα]1 = AI
∂Θα
∂CI
. (11.13)
(11.13) is nothing but the equation with q = 1 contained in Eqs. (10.28), for the
particular case Mr1...rK|s1...sN ≡ Mr1...rK.
Now, (11.10) through (11.12) imply (dIm α
)Θα = s(. . .). By corollary 11.2 this
implies that all dIm α vanish weakly,
∀ α : dIm α ≈ 0. (11.14)
12An exception is 3-dimensional pure Chern-Simons theory (with semisimple gauge group) where
Hchar(d, I) vanishes even in form-degrees n = 3 and n − 1 = 2, see Section 14.
99

Furthermore, if I
m α ≈ dIm−1
for some I
m−1 ∈ I and some α, the piece Im αΘα (no
sum over α here) can be removed by subtracting a trivial term from ω
m. Indeed,
I
m α ≈ dIm−1
implies that I
m α = dIm−1 + sKm for some Km by corollary 11.3 and
thus that I
m αΘα is trivial, I
m αΘα = d(Im−1Θα) + s(Im−1
[Θα]
1 + KmΘα) (no sum
over α). Hence, without loss of generality one can assume that
∀ α : I
m α
6≈ dIm−1 α, Im−1 α ∈ I . (11.15)
By Eqs. (11.14) and (11.15), every I
m α
is a nontrivial representative of the equivariant characteristic cohomology. This cohomology qualifies thus to some extent the
bottom forms that appear in nontrivial descents: all those I
m α with m < n − 1
can be assumed to be characteristic classes P(F), while those with m = n − 1 can
additionally contain nontrivial gauge-invariant Noether currents (in the special case
n = 2 or when free gauge symmetries are present, there can be bottom forms of yet
another type with form-degree n − 2).
11.2.3 Solutions with a nontrivial descent
Of course, the previous discussion gives not yet a complete characterization of the
bottom forms because I
m αΘα may be trivial in H(s|d, Ω) even when all Im α
represent nontrivial classes of the equivariant characteristic cohomology (the nontriviality
of I
m α
in Hchar(d, I) is necessary but not sufficient for the nontriviality of I
m αΘα).
Furthermore one still has to investigate how far the nontrivial bottom forms can be
maximally lifted (so far we have only discussed lifting bottom forms once). Nevertheless the above discussion gives already an idea of the result. Namely, one finds
ultimately that the consistency condition has at most three types of solutions with a
nontrivial descent:
1. Solutions which lie in the small algebra B. These solutions are linear combinations of those [Mr1...rK|s1...sN
]
p
in (10.38) with PN
i=1 2m(si) < p (the solutions
with PN
i=1 2m(si) = p are s-closed and have thus a trivial descent). Here and
in the following, such linear combinations are denoted by Bp,
B
p =
X
p−1
s=p−2m(r1)+1
λ
r1...rK|s1...sN [Mr1...rK|s1...sN
]
p
, s =
X
N
i=1
2m(si) (11.16)
where the λ
r1...rK|s1...sN are constant coefficients. We shall prove that no nonvanishing Bp
is trivial in H(s|d, Ω). In other words: Bpis trivial only if all
coefficients λ
r1...rK|s1...sN vanish (because the [Mr1...rK|s1...sN
]
p are linearly independent, see Section 10). The solutions Bp descend to bottom forms involving
characteristic classes P(F).
2. Antifield dependent solutions which involve nontrivial global symmetries corresponding to gauge invariant nontrivial Noether currents. These solutions
cannot be given explicitly in a model independent manner because the set of
100

global symmetries is model dependent. To describe them we introduce the notation {j
µ
∆} for a basis of those Noether currents which can be brought to a
form such that the corresponding (n − 1)-forms are elements of I (possibly by
the addition of trivial currents, see Section 6),
j∆ =
1
(n − 1)! dxµ1
. . .dxµn−1ǫµ1...µnj
µn
∆ ∈ I , dj∆ ≈ 0. (11.17)
“Basis” means here that (a) every Noether current which has a representative
in I is a linear combination of the j
µ
∆ up to a current which is trivial in Ω, and
(b) no nonvanishing linear combination of the j∆ is trivial in Hchar(d, Ω),
dIn−1 ≈ 0, In−1 ∈ I ⇒ I
n−1 ≈ λ∆j∆ + dωn−2
; (11.18)
λ
∆j∆ ≈ dωn−2 ⇒ λ∆ = 0 ∀ ∆ . (11.19)
Note that, in general, {j∆} does not represent a complete basis of H
n−1
char (d, I)
because our definition does not use the coboundary condition in H
n−1
char (d, I)
({j∆} does not contain characteristic classes P(F) while H
n−1
char (d, I) may contain
characteristic classes when n is odd). Note also that, in general, {j
µ
∆} differs in
case I and II. For instance, the various components T0
µ
, . . . , Tn−1
µ
of the energy
momentum tensor Tν
µ
can normally be redefined such that they are gauge
invariant13 and provide then n elements of {j∆} in case I; however, they are
not contravariant Lorentz-vectors and therefore they do not provide elements
of {j∆} in case II. Similarly, in globally supersymmetric Yang-Mills models, the
supersymmetry currents provide normally elements of {j∆} in case I, but not
in case II.
Since j∆ is gauge invariant, one has dj∆ = Dj∆ and therefore dj∆ is gauge
invariant and s-invariant too. By corollary 11.3, dj∆ ≈ 0 implies thus the
existence of a volume form K∆ such that
sK∆ + dj∆ = 0. (11.20)
K∆ encodes the global symmetry corresponding to j∆ (see Section 6 and also
Section 7 for the connection between s and δ). We now define the n-forms
V∆α = K∆Θα + j∆[Θα]
1
(11.21)
with [Θα]
1 as in (11.13). These forms solve the consistency condition. Indeed,
Eqs. (11.13) and (11.20) give immediately
sV∆α + d [j∆Θα] = 0. (11.22)
This also shows that j∆Θα is a bottom form corresponding to V∆α (as one has
s(j∆Θα) = 0 due to j∆ ∈ I).
13An example where T0
µ
cannot be made gauge invariant is example 3 in Section 12.1.3.
101

3. In special cases (i.e., for special Lagrangians), there are additional nontrivial
antifield dependent solutions. They emerge from nontrivial conserved currents
which can not be made gauge invariant by the addition of trivial currents.
These “accidental” solutions complicate the derivation of the general solution
of the consistency condition but, even though exceptional, they must be covered
since we do not make restrictions on the Lagrangian besides the technical ones
explained above.
We shall prove that, if n > 2 and free abelian gauge symmetries are absent,
such currents exist if and only if characteristic classes with maximal formdegree n are trivial in Hchar(d, I) (examples are given in Section 12). Assume
that {PA(F)} is a basis for characteristic classes of this type, i.e., assume that
every characteristic class with form-degree n which is trivial in Hchar(d, I) is a
linear combination of the PA(F) and the PA(F) are linearly independent,
PA(F) ≈ dIn−1
A
, In−1
A ∈ I ; (11.23)
P
n
(F) ≈ dIn−1, In−1 ∈ I ⇒ P
n = λAPA(F) ; (11.24)
λ
APA(F) = 0 ⇒ λA = 0 ∀ A . (11.25)
Note that PA(F) ≈ dIn−1
A
implies d(I
n−1
A − q
n−1
A
) ≈ 0 where q
n−1
A
is a ChernSimons (n−1)-form fulfilling PA(F) = dqn−1
A
. The I
n−1
A −q
n−1
A
are thus conserved
(n − 1)-forms; they are the afore-mentioned Noether currents that cannot be
made gauge invariant. PA(F) − dIn−1
A
is s-invariant (as it is in I) and vanishes
weakly; hence, corollary 11.3 guarantees the existence of a volume form KA
such that
PA(F) = dIn−1
A + sKA . (11.26)
This gives sKA + d(I
n−1
A − q
n−1
A
) = 0, i.e. KA is a cocycle of H−1,n(s|d) (it
contains the global symmetry corresponding to the Noether current I
n−1
A −q
n−1
A
).
Every linear combination of n-forms PA(F)Θα belongs to the cohomology of
s in the small algebra and can therefore be expanded in the Ni and Ma in
(10.20). We now consider only those linear combinations which can be written
solely in terms of Ni (which must have form degree n). A basis for these linear
combinations is denoted by {NΓ}:
NΓ = k
i
ΓNi = k
Aα
Γ PA(F) Θα ; (11.27)
λ
iNi = λAα PA(F) Θα ⇔ λiNi = λΓNΓ ; (11.28)
λ
ΓNΓ = 0 ⇒ λΓ = 0 ∀ Γ . (11.29)
In particular one can choose the basis {NΓ} such that it contains {PA(F)}
(since {Ni} contains a basis of all P(F)).
Now, on the one hand, one gets
NΓ = k
Aα
Γ
(dIn−1
A + sKA) Θα
= k
Aα
Γ

d(I
n−1
A Θα) + s(I
n−1
A
[Θα]
1 + KAΘα)

(11.30)
102

where we used (11.26) and (11.13). On the other hand, NΓ is a linear combination of those Ni with form-degree n and thus of the form
NΓ = sbn
Γ + dBn−1
Γ
, bn
Γ
, Bn−1
Γ ∈ B (11.31)
by the first equation in (10.28) [b
n
Γ
is a linear combination of the [Mr1...rK|s1...sN]
n
with n = 2m(r1) + PN
i=1 2m(si) and is therefore not of the form (11.16), in
contrast to B
n−1
Γ
]. Subtracting (11.30) from (11.31), one gets
sWΓ + d[B
n−1
Γ − k
Aα
Γ
I
n−1
A Θα] = 0 (11.32)
where
WΓ = b
n
Γ − k
Aα
Γ
(KA Θα + I
n−1
A
[Θα]
1
) . (11.33)
WΓ descends to a bottom form in the small algebra which involves characteristic
classes P(F), namely to the same bottom form to which B
n−1
Γ descends. From
the point of view of the descent equations this means the following. In the
small algebra, the bottom-form corresponding to B
n−1
Γ
can only be lifted to
form-degree (n − 1); there is no way to lift it to an n-form in the small algebra
because this lift is obstructed by NΓ. However, there is no such obstruction in
the full algebra because the characteristic classes contained in NΓ are trivial in
Hn
char(d, I) (WΓ is not entirely in the small algebra: in particular it contains
antifields through the KA).
11.3 Main result and its proof
According to the discussion in Section 11.2 it may appear natural to determine first
Hchar(d, I) and afterwards H(s|d, Ω). In fact that strategy was followed in previous
computations [23, 24]. However, it is more efficient to determine Hchar(d, I) and
H(s|d, Ω) at a stroke. The reason is that these two cohomologies are strongly interweaved. In fact, not only does one need Hchar(d, I) to compute H(s|d, Ω); but also,
Hchar(d, I) at form-degree p can be computed by means of H(s|d, Ω) at lower former degrees using descent equation techniques. That makes it possible to determine
both cohomologies simultaneously in a recursive manner, starting at form-degree 0
where H(s|d, Ω) reduces to H(s, Ω), and then proceeding successively to higher formdegrees. This strategy streamlines the derivation as compared to previously used
approaches (but reaches of course identical conclusions!), and is reflected in the formulation and proof of the theorem given below. The theorem is formulated such that
it applies both to case I and to case II; however, the different meaning of Ω, I (and
thus also j∆ and V∆α) in these cases should be kept in mind.
To formulate and prove the theorem, we use the same notation as in Section 11.2. In addition we introduce, similarly to (11.16), the notation Mp
, Np
and b
p
for linear combinations of the [Mr1...rK|s1...sN]
s
, Nr1...rKs1...sN(θ(C), f(F)), and
[Mr1...rK|s1...sN]
s+2m(r1) with form-degree p respectively,
Mp ≡
X
s=p
λ
r1...rK|s1...sN Mr1...rK|s1...sN
(θ(C), f(F)) , (11.34)
103

N
p ≡
X
s+2m(r1)=p
λ
r1...rKs1...sN Nr1...rKs1...sN
(θ(C), f(F)) (11.35)
b
p ≡
X
s+2m(r1)=p
λ
r1...rK|s1...sN [Mr1...rK|s1...sN
]
s+2m(r1)
(11.36)
where we used once again the notation s =
PN
i=1 2m(si). Note that we have, for
every Bp as in (11.16),
sBp = −d(B
p−1 + Mp−1
), dBp = −s(B
p+1 + bp+1) + Np+1 (11.37)
for some Bp−1, Mp−1, Bp+1, b
p+1 and Np+1 by Eqs. (10.28).
We can now formulate the result as follows.
Theorem 11.1 Let ω
p ∈ Ω with Ω as in (11.1), Ip
, Ip α ∈ I with I as in (11.6). Let
P
p
(F) denote characteristic classes (p indicating the form-degree respectively), and ∼
denoting equivalence in H(s|d, Ω) (i.e. ω
′p ∼ ωp means ω′p = ωp+sηp+dηp−1
for some
η
p
, ηp−1 ∈ Ω). For Yang-Mills type theories without free abelian gauge symmetries,
the following statements hold in all spacetime dimensions n > 2:
(i) At all form-degrees p < n, the general solution of the consistency condition
is given, up to trivial solutions, by the sum of a term I
αΘα and a solution in the
small algebra as in Eq. (11.16); at form-degree p = n it contains in addition a linear
combination of the V∆α and WΓ given in (11.21) and (11.33) respectively,
sωp + dωp−1 = 0 ⇔ ω
p ∼ Ip αΘα + Bp + δp
n
(λ
∆αV∆α + λΓWΓ). (11.38)
(ii) I
p αΘα + Bp + δp
n
(λ
∆αV∆α + λΓWΓ) is trivial in H(s|d, Ω) if and only if Bp
and all coefficients λ
∆α
, λ
Γ
vanish and I
p αΘα is weakly equal to Np + (dIp−1α
)Θα for
some Np and I
p−1α
,
14
I
p αΘα + Bp + δp
n
(λ
∆αV∆α + λΓWΓ) ∼ 0
⇔ B
p = 0, λ∆α = 0 ∀ (∆, α), λΓ = 0 ∀ Γ, Ip αΘα ≈ Np + (dIp−1α
)Θα.(11.39)
(iii) If I
p ∈ I (p > 0) is trivial in H
p
char(d, Ω) then it is the sum of a characteristic
class and a piece which is trivial in H
p
char(d, I),
p > 0 : I
p ≈ dωp−1 ⇔ Ip ≈ Pp
(F) + dIp−1. (11.40)
(iv) No nonvanishing characteristic class with form-degree p < n is trivial in
Hchar(d, I),
p < n : P
p
(F) ≈ dIp−1 ⇒ P
p
(F) = 0. (11.41)
Proof.
Step 1. To prove the theorem, we first verify that (i), (ii) and (iv) hold at formdegree 0. There are no B0
or N0since the ranges of values for s in the sums in Eqs.
(11.16) and (11.35) are empty for p = 0. Hence, for p = 0, (i) and (ii) reduce to
14Note that this requires Ip α ≈ dIp−1 α + Pp α(F) with Pp α(F) such that Pp α(F)Θα = Np
.
104

sω0 = 0 ⇔ ω
0 = I0αΘα + sη0
and I
0αΘα = sη0 ⇔ I0α ≈ 0 respectively and hold
by the results on H(s) (corollary 11.2). (iv) reduces for p = 0 to constant ≈ 0 ⇔
constant = 0 which holds for every meaningful Lagrangian (if it would not hold then
the equations of motion were inconsistent, see Section 9).
Step 2. In the second (and final) step we show that (i) through (iv) hold for p = m
if they hold for p = m − 1, excluding m = n in the case (iv).
(iv) By corollary 11.3, P
m(F) ≈ dIm−1
implies P
m(F) = dIm−1 + sKm for some
local Km. On the other hand one has P
m(F) = dqm−1
for some Chern-Simons
(m −1)-form q
m−1 which we choose to be the Bm−1
corresponding to P
m(F).15
This gives sKm + d(I
m−1 − qm−1
) = 0, i.e., Km is a cocycle of H−1,m(s|d, Ω).
One has H−1,m(s|d, Ω) ≃ Hm
1
(δ|d, Ω) ≃ H
m−1
0
(d|δ, Ω) = H
m−1
char (d, Ω) for m > 1
and analogously H−1,1(s|d, Ω) ≃ H0
char(d, Ω)/R by theorems 7.1 and 6.2. By
corollary 11.1 this gives H−1,m(s|d, Ω) = 0 (since we are assuming 0 < m < n)
and thus Km ∼ 0. This implies I
m−1 − qm−1 ∼ 0 by the standard properties of
the descent equations16. Now, since we assume that (ii) holds for p = m − 1,
we conclude from I
m−1 − qm−1 ∼ 0 in particular that qm−1 = 0 (since qm−1
is a
Bm−1) and thus that P
m(F) = dqm−1 = 0 which is (iv) for p = m < n.
(i) sωm + dωm−1 = 0 implies descent equations (Section 9). In particular there is
some ω
m−2
such that sωm−1 + dωm−2 = 0. Since we assume that (i) holds for
p = m − 1, we conclude
ω
m−1 = Im−1 αΘα + Bm−1
(11.42)
for some I
m−1 α and Bm−1
(without loss of generality, since trivial contributions
to any form in the descent equations can be neglected, see Section 9). By
(11.37) we have
dBm−1 = −s(Bˆm + b
m) + Nm (11.43)
for some Bˆm, b
m, Nm. Using in addition (11.13), we get
dωm−1 = (dIm−1 α)Θα − s(I
m−1 α
[Θα]
1 + Bˆm + bm) + Nm.
Inserting this in sωm + dωm−1 = 0, we obtain
s(ω
m − Im−1 α
[Θα]
1 − Bˆm − bm) + [dIm−1 α + Pm α(F)]Θα = 0 (11.44)
where we used that
N
m = Pm α(F)Θα (11.45)
15Note that there can be an ambiguity in the choice of Chern-Simons forms. Indeed, consider
P
m(F) = f1(F)f2(F). One has Pm(F) = d[αq1(A, F)f2(F) + (1 − α)q2(A, F)f1(F)] where α is
an arbitrary number. Our prescription in Section 10 selects Bm−1 = q1(A, F)f2(F) (α = 1). This
extends to all characteristic classes P
m(F): our prescription selects precisely one Bm−1 among all
