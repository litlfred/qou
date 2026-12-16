---
doc_id: arxiv-hep-th-0002245v3
doc_title: "arXiv:hep-th/0002245v3 13 Nov 2000"
section_id: sec-077-1123-solutions-with-a-nontrivial-descent
section_title: "Solutions with a nontrivial descent"
section_number: 11.2.3
pages: 101-104
source_pdf: 0002245v3.pdf
source_sha256: 5ee9e6cfdd557a06
toc_source: inferred
---
Of course, the previous discussion gives not yet a complete c haracterization of the
bottom forms because I m αΘ α may be trivial in H(s|d, Ω) even when all I m α repre-
sent nontrivial classes of the equivariant characteristic cohomology (the nontriviality
of I m α in Hchar(d, I) is necessary but not suﬃcient for the nontriviality of I m αΘ α).
Furthermore one still has to investigate how far the nontriv ial bottom forms can be
maximally lifted (so far we have only discussed lifting bott om forms once). Never-
theless the above discussion gives already an idea of the res ult. Namely, one ﬁnds
ultimately that the consistency condition has at most three types of solutions with a
nontrivial descent:
1. Solutions which lie in the small algebra B. These solutions are linear combi-
nations of those [Mr1...rK |s1...sN ]p in (10.38) with ∑ N
i=1 2m(si)<p (the solutions
with ∑ N
i=1 2m(si) = p are s-closed and have thus a trivial descent). Here and
in the following, such linear combinations are denoted by Bp,
Bp =
p−1∑
s=p−2m(r1)+1
λr1...rK |s1...sN [Mr1...rK |s1...sN ]p, s =
N∑
i=1
2m(si) (11.16)
where the λr1...rK |s1...sN are constant coeﬃcients. We shall prove that no non-
vanishing Bp is trivial in H(s|d, Ω). In other words: Bp is trivial only if all
coeﬃcients λr1...rK |s1...sN vanish (because the [ Mr1...rK |s1...sN ]p are linearly inde-
pendent, see Section 10). The solutions Bp descend to bottom forms involving
characteristic classes P (F ).
2. Antiﬁeld dependent solutions which involve nontrivial g lobal symmetries cor-
responding to gauge invariant nontrivial Noether currents . These solutions
cannot be given explicitly in a model independent manner bec ause the set of
global symmetries is model dependent. To describe them we in troduce the no-
tation {jµ
∆ } for a basis of those Noether currents which can be brought to a
form such that the corresponding ( n − 1)-forms are elements of I (possibly by
the addition of trivial currents, see Section 6),
j∆ = 1
(n − 1)!dxµ1...dx µn−1ǫµ1...µnjµn
∆ ∈ I , dj ∆ ≈ 0. (11.17)
“Basis” means here that (a) every Noether current which has a representative
in I is a linear combination of the jµ
∆ up to a current which is trivial in Ω, and
(b) no nonvanishing linear combination of the j∆ is trivial in Hchar(d, Ω),
dI n−1 ≈ 0, I n−1 ∈ I ⇒ I n−1 ≈λ∆ j∆ +dωn−2 ; (11.18)
λ∆ j∆ ≈dωn−2 ⇒ λ∆ = 0 ∀ ∆ . (11.19)
Note that, in general, {j∆ } does not represent a complete basis of H n−1
char (d, I)
because our deﬁnition does not use the coboundary condition in H n−1
char (d, I)
({j∆ } does not contain characteristic classesP (F ) whileH n−1
char (d, I) may contain
characteristic classes when n is odd). Note also that, in general, {jµ
∆ } diﬀers in
case I and II. For instance, the various components T0
µ, . . . ,Tn−1
µ of the energy
momentum tensor Tν
µ can normally be redeﬁned such that they are gauge
invariant13 and provide then n elements of {j∆ } in case I; however, they are
not contravariant Lorentz-vectors and therefore they do no t provide elements
of {j∆ } in case II. Similarly, in globally supersymmetric Yang-Mil ls models, the
supersymmetry currents provide normally elements of {j∆ } in case I, but not
in case II.
Since j∆ is gauge invariant, one has dj∆ = Dj∆ and therefore dj∆ is gauge
invariant and s-invariant too. By corollary 11.3, dj∆ ≈ 0 implies thus the
existence of a volume form K∆ such that
sK∆ +dj∆ = 0. (11.20)
K∆ encodes the global symmetry corresponding to j∆ (see Section 6 and also
Section 7 for the connection between s and δ). We now deﬁne the n-forms
V∆ α =K∆ Θ α +j∆ [Θ α]1 (11.21)
with [Θ α]1 as in (11.13). These forms solve the consistency condition. Indeed,
Eqs. (11.13) and (11.20) give immediately
sV∆ α +d [j∆ Θ α] = 0. (11.22)
This also shows that j∆ Θ α is a bottom form corresponding to V∆ α (as one has
s(j∆ Θ α) = 0 due to j∆ ∈ I ).
13An example where T0
µ cannot be made gauge invariant is example 3 in Section 12.1.3 .
3. In special cases (i.e., for special Lagrangians), there a re additional nontrivial
antiﬁeld dependent solutions. They emerge from nontrivial conserved currents
which can not be made gauge invariant by the addition of trivial currents.
These “accidental” solutions complicate the derivation of the general solution
of the consistency condition but, even though exceptional, they must be covered
since we do not make restrictions on the Lagrangian besides t he technical ones
explained above.
We shall prove that, if n > 2 and free abelian gauge symmetries are absent,
such currents exist if and only if characteristic classes wi th maximal form-
degree n are trivial in Hchar(d, I) (examples are given in Section 12). Assume
that {PA(F )} is a basis for characteristic classes of this type, i.e., ass ume that
every characteristic class with form-degree n which is trivial in Hchar(d, I) is a
linear combination of the PA(F ) and the PA(F ) are linearly independent,
PA(F ) ≈dI n−1
A , I n−1
A ∈ I ; (11.23)
P n(F ) ≈dI n−1, I n−1 ∈ I ⇒ P n =λAPA(F ) ; (11.24)
λAPA(F ) = 0 ⇒ λA = 0 ∀A . (11.25)
Note that PA(F ) ≈ dI n−1
A implies d(I n−1
A −qn−1
A ) ≈ 0 where qn−1
A is a Chern-
Simons (n−1)-form fulﬁlling PA(F ) = dqn−1
A . The I n−1
A −qn−1
A are thus conserved
(n − 1)-forms; they are the afore-mentioned Noether currents th at cannot be
made gauge invariant. PA(F ) −dI n−1
A iss-invariant (as it is in I) and vanishes
weakly; hence, corollary 11.3 guarantees the existence of a volume form KA
such that
PA(F ) = dI n−1
A +sKA . (11.26)
This gives sKA +d(I n−1
A −qn−1
A ) = 0, i.e. KA is a cocycle of H −1,n(s|d) (it
contains the global symmetry corresponding to the Noether c urrentI n−1
A −qn−1
A ).
Every linear combination of n-forms PA(F )Θ α belongs to the cohomology of
s in the small algebra and can therefore be expanded in the Ni and Ma in
(10.20). We now consider only those linear combinations whi ch can be written
solely in terms of Ni (which must have form degree n). A basis for these linear
combinations is denoted by {NΓ }:
NΓ =ki
ΓNi =kAα
Γ PA(F ) Θ α ; (11.27)
λiNi =λAαPA(F ) Θ α ⇔ λiNi =λΓNΓ ; (11.28)
λΓNΓ = 0 ⇒ λΓ = 0 ∀ Γ . (11.29)
In particular one can choose the basis {NΓ } such that it contains {PA(F )}
(since {Ni} contains a basis of all P (F )).
Now, on the one hand, one gets
NΓ = kAα
Γ (dI n−1
A +sKA) Θ α
= kAα
Γ
[
d(I n−1
A Θ α) +s(I n−1
A [Θ α]1 +KAΘ α)
]
(11.30)
where we used (11.26) and (11.13). On the other hand, NΓ is a linear combi-
nation of those Ni with form-degree n and thus of the form
NΓ =sbn
Γ +dBn−1
Γ , b n
Γ , Bn−1
Γ ∈ B (11.31)
by the ﬁrst equation in (10.28) [ bn
Γ is a linear combination of the [ Mr1...rK |s1...sN ]n
with n = 2m(r1) + ∑ N
i=1 2m(si) and is therefore not of the form (11.16), in
contrast to Bn−1
Γ ]. Subtracting (11.30) from (11.31), one gets
sWΓ +d[Bn−1
Γ −kAα
Γ I n−1
A Θ α] = 0 (11.32)
where
WΓ =bn
Γ −kAα
Γ (KA Θ α +I n−1
A [Θ α]1) . (11.33)
WΓ descends to a bottom form in the small algebra which involves characteristic
classes P (F ), namely to the same bottom form to which Bn−1
Γ descends. From
the point of view of the descent equations this means the foll owing. In the
small algebra, the bottom-form corresponding to Bn−1
Γ can only be lifted to
form-degree (n − 1); there is no way to lift it to an n-form in the small algebra
because this lift is obstructed by NΓ . However, there is no such obstruction in
the full algebra because the characteristic classes contai ned in NΓ are trivial in
H n
char(d, I) (WΓ is not entirely in the small algebra: in particular it contai ns
antiﬁelds through the KA).
