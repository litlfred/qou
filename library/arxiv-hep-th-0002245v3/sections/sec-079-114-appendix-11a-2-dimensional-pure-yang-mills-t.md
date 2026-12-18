---
doc_id: arxiv-hep-th-0002245v3
doc_title: "arXiv:hep-th/0002245v3 13 Nov 2000"
section_id: sec-079-114-appendix-11a-2-dimensional-pure-yang-mills-t
section_title: "Appendix 11.A: 2-dimensional pure Yang-Mills theory"
section_number: 11.4
pages: 111-114
source_pdf: 0002245v3.pdf
source_sha256: 5ee9e6cfdd557a06
toc_source: inferred
---
Pure 2-dimensional Yang-Mills theory needs a special treat ment because
H n−2
char(d, Ω) ≡ H 0
char(d, Ω) is not given by the global reducibility identities associ -
ated with the abelian gauge symmetries (theorem 6.8), but is much bigger and in
fact inﬁnite-dimensional (see explicit description at the end of the appendix). This
feature disappears if one couples coloured matter ﬁelds. We discuss the pure Yang-
Mills case for the sake of completeness contenting ourselve s with case I, i.e., with the
solution of the consistency condition sωp +dωp−1 = 0 in the space of all local forms.
We consider the standard Lagrangian
L = − 1
4F I
µνF µν
I
where F µν
I = gIJF µνJ involves an invertible G-invariant symmetric tensor gIJ . The
gauge group may contain abelian factors.
Due to n = 2, we have F I
01 = −F I
10 = (1/2)ǫµνF I
µν = ⋆F I and the equations of
motion set all covariant derivatives of F01I to zero. The result for H(s) (corollary
11.2) implies thus immediately that
ω0 =I α(x,F 01)Θ α +sη0 (11.79)
where the I α(x,F 01) are arbitrary G-invariant local functions of the F01I and the xµ
(the latter can occur because we are discussing case I). (11. 79) is therefore the general
solution of the consistency condition for p = 0.
To ﬁnd the general solutions with p = 1 and p = 2, we use the descent equations
and examine whether an ω0 as in Eq. (11.79) can be lifted to solutions of the con-
sistency condition with form-degree 1 or 2. In order to lift ω0 to form-degree 1, it
is necessary and suﬃcient that the dI α(x,F 01) vanish weakly, for all α (see Section
11.2). Since the I α(x,F 01) are G-invariant, we have
dI α(x,F 01) = dxµ
[ ∂I α(x,F 01)
∂xµ + (DµF01I)∂I α(x,F 01)
∂F01I
]
≈dxµ∂I α(x,F 01)
∂xµ
where we have used DµF01I ≈ 0. No nonvanishing function of the undiﬀerentiated
F01I is weakly zero since the equations of motion contain derivat ives of F01I . Hence,
ω0 can be lifted to form-degree 1 if and only if ∂I α/∂xµ = 0, i.e., the I α must not
depend explicitly on the xµ. It turns out that this also suﬃces to lift ω0 to form-degree
2. To show this, we introduce
⋆ ˜C ∗
I :=⋆C ∗
I +⋆A∗
I +⋆FI
where ⋆C ∗
I =d2xC ∗
I , ⋆A∗
I =dxµǫµνA∗ν
I and ⋆FI = 1
2ǫµνF µν
I . One has
(s +d)⋆ ˜C ∗
I = (C J +AJ )efJ I
K⋆ ˜C ∗
K ,
i.e., the ⋆ ˜C ∗
I transform under (s +d) according to the adjoint representation of G with
“(s +d)-ghosts (C I +AI)”. G-invariant functions of the ⋆ ˜C ∗
I are thus (s +d)-closed,
(s +d)I α(⋆ ˜C ∗) = 0.
Recall that the Θ α are polynomials in the θr(C) and that the latter are related to G-
invariant polynomials fr(F ) via the transgression formula (10.21) which decomposes
into Eqs. (10.23). In two dimensions, all fr(F ) with degree m(r)> 1 in the F I vanish.
The transgression formula gives thus
m(r)> 1 : ( s +d)qr(C +A,F ) = 0, q r(C +A,F ) = [θr]0 + [θr]1 + [θr]2.
Form(r) = 1 one gets ( s +d)(C I +AI) = F I whereC I,AI andF I are abelian. One
has
abelian F I: F I = 1
2dxµdxνF I
µν
= d( 1
2xµdxνF I
µν) + 1
2xµdxνdxρ∂ρF I
µν
= d( 1
2xµdxνF I
µν) −s( 1
2d2xx µǫµνA∗νI )
= ( s +d)( 1
2xµdxνF I
µν − 1
2d2xx µǫµνA∗νI )
where we have used that one has ∂µF I
01 =s(ǫµνA∗νI ) for abelian F I. Hence we have
two diﬀerent quantities whose ( s +d)-transformation equals F I in the abelian case
(C I +AI and the quantity in the previous equation). The diﬀerence of these quantities
is thus an ( s +d)-closed extension of the abelian ghosts. Hence, we can comp lete
everyθr(C), whether nonabelian or abelian, to an ( s +d)-invariant quantity ˜qr,
m(r)> 1 : ˜ qr =qr(C +A,F ) = [θr]0 + [θr]1 + [θr]2
m(r) = 1 : ˜ qr =C I +AI − 1
2 (xµdxνF I
µν −d2xx µǫµνA∗νI ) (abelian I).
Due to (s +d)˜qr = 0 and ( s +d)I α(⋆ ˜C ∗) = 0, we have
(s +d)
[
I α(⋆ ˜C ∗)Θ α(˜q)
]
= 0, (11.80)
where Θ α(˜q) arises from Θ α by substituting the ˜qr for the θr(C). The decomposition
of (11.80) into pieces with deﬁnite form-degree reads
s[I αΘ α]2 +d[I αΘ α]1 = 0,
s[I αΘ α]1 +d[I αΘ α]0 = 0,
s[I αΘ α]0 = 0,
where [I αΘ α]p is the p-form contained in I α(⋆ ˜C ∗)Θ α(˜q),
I α(⋆ ˜C ∗)Θ α(˜q) =
2∑
p=0
[I αΘ α]p.
EveryI α(F01)Θ α = [I αΘ α]0 can thus indeed be lifted to solutions of the consistency
condition with form-degrees 1 and 2.
It is now easy to complete the analysis. sω1+dω0 = 0 yieldss(ω1−[I αΘ α]1−dη0) =
0. By the result on H(s), the general solution of sω1 +dω0 = 0 is accordingly
ω1 = [I αΘ α]1 +dxµI α
µ (x,F 01)Θ α +sη1 +dη0 (11.81)
where the I α
µ (x,F 01) are arbitrary G-invariant local functions of the F01I and the xµ.
We know already that every [I αΘ α]1 can be lifted to [I αΘ α]2. In order to lift an ω1
as in Eq. (11.81), it is therefore necessary that the piece ˆω1 :=dxµI α
µ (x,F 01)Θ α can be
lifted too. By arguments analogous to those used above, this requiresdx ˆω1 = 0 where
dx = dxµ∂/∂x µ. Since H 1(dx) is trivial (ordinary Poincar´ e lemma in R2), this gives
ˆω1 = dxJ α(x,F 01)Θ α for some G-invariant local functions J α(x,F 01). This implies
that ˆω1 is trivial in H(s|d). Indeed, using DµF01I = δ(ǫµνA∗ν
I ), the G-invariance of
I α and J α, and Eq. (11.13), one obtains
dxJ α(x,F 01)Θ α =d[J α(x,F 01)Θ α] − (dxµDµF01I )∂J α(x,F 01)
∂F01I
Θ α −J α(x,F 01)dΘ α
=d[J α(x,F 01)Θ α] +s
[
⋆A∗
I
∂J α(x,F 01)
∂F01I
Θ α +J α(x,F 01)AI ∂Θ α
∂C I
]
.
Hence, those solutions ω1 which can be lifted are of the form [ I αΘ α]1 +sη′1 +dη′0.
Inserting this in sω2 +dω1 = 0 yields s(ω2 − [I αΘ α]2 −dη′1) = 0. Every element of
H(s) with form-degree 2 is dx-closed and thus dx-exact, due to H 2(dx) = 0. Using
arguments as before, one concludes that the general solutio n of sω2 +dω1 = 0 is
ω2 = [I αΘ α]2 +sη′′2 +dη′′1. (11.82)
Remark. Using the isomorphism H 0
char(d, Ω) ≃H 2
2 (δ|d, Ω) ⊕R ≃H −2,2(s|d, Ω) ⊕R
(see theorems 6.2 and 7.1), one deduces from the above result that H 0
char(d, Ω) and
H 0
char(d, I) are represented by arbitrary G-invariant polynomials in the F01I . These
cohomological groups are thus inﬁnite dimensional. This ex plains the diﬀerent results
as compared to higher dimensions where the nontrivial repre sentatives of H n−2
char (d, Ω)
correspond one-to-one to the free abelian gauge symmetries .
