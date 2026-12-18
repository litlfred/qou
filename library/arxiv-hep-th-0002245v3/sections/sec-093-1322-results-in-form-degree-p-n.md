---
doc_id: arxiv-hep-th-0002245v3
doc_title: "arXiv:hep-th/0002245v3 13 Nov 2000"
section_id: sec-093-1322-results-in-form-degree-p-n
section_title: "Results in form-degree p = n"
section_number: 13.2.2
pages: 126-128
source_pdf: 0002245v3.pdf
source_sha256: 5ee9e6cfdd557a06
toc_source: inferred
---
Let ωn be a cocycle of H ∗,n(s|d, Ω),
sωn +dωn−1 = 0. (13.10)
By the standard arguments of the descent equation technique , ωn−1 is a cocycle
of H ∗,n−1(s|d, Ω) and trivial contributions to ωn−1 can be neglected without loss of
generality. Hence, ωn−1 can be assumed to be of the form (13.6) and we have to
analyse the restrictions imposed on it by the fact that it can be lifted once to give
ωn through (13.10). To this end we compute dωn−1.
To deal with the ﬁrst two terms in (13.6), we use once again (13 .4) as well as
d⋆A ∗I = −s⋆C ∗I (13.11)
where
⋆C ∗I =dnxC ∗
JδJ I. (13.12)
This yields 18
d[⋆A∗IPI(C) + (⋆F I)AJ∂JPI(C)] = ( −)n(⋆F I)F J∂JPI(C)
−s[⋆C ∗IPI(C) + (⋆A∗I)AJ∂JPI(C) + 1
2(⋆F I)AJAK∂K∂JPI(C)]. (13.13)
The remaining terms in (13.6) are dealt with as in the proof of part (i) of theorem
11.1. One gets
d[Bn−1 +I n−1 αPα(C)] = −s[bn +I n−1 αAI∂IPα(C)] +N n + (dI n−1 α)Pα(C) (13.14)
where N n is in the small algebra (it is an obstruction to a lift in the sm all algebra,
see corollary 10.4 and theorem 11.1). Using Eqs. (13.13) and (13.14) in Eq. (13.10),
one obtains
s(ωn −... ) = ( −)nF J⋆F I∂JPI(C) +N n + (dI n−1 α)Pα(C). (13.15)
The right hand side of (13.15) has zero antighost number and d oes not contain the
derivatives of the ghosts. Due to γAI
µ =∂µC I andγC I =γA∗µ
I =γC ∗
I = 0, γ(ωn−... )
is a sum of ﬁeld monomials each of which contains derivatives of the ghosts (unless
it vanishes). Hence, (13.15) implies that the term on the rig ht hand side is δ-exact,
i.e., that it vanishes weakly,
(−)n(⋆F I)F J∂JPI(C) +N n + (dI n−1 α)Pα(C) ≈ 0. (13.16)
To analyse this condition, we must distinguish cases I and II .
We treat ﬁrst case II, i.e. the space of Poincar´ e-invariant local forms, for which the
analysis can be pushed to the end. In this case we have I n−1 α ∈ I with I as in (13.9).
18Eq. (13.13) can be elegantly derived using the quantities ⋆ ˜C∗I = ⋆C ∗I + ⋆A∗I + ⋆F I and
˜CI = CI + AI . One has ( s + d) ⋆ ˜C∗I = 0 and ( s + d) ˜CI = F I . This implies ( s + d)[⋆ ˜C∗I PI ( ˜C)] =
(−)n(⋆ ˜C∗I )F J ∂J PI (C) whose n-form part is Eq. (13.13).
Hence,dI n−1 α is a sum of ﬁeld monomials each of which contains a ﬁrst or high er order
derivative of at least one of the F I
µν. Furthermore the equations of motion contain
at least ﬁrst order derivatives of the F I
µν. Hence, in case II, the part of Eq. (13.16)
which contains only undiﬀerentiated F I
µν reads (−)nF J⋆F I∂JPI(C) +N n = 0. 19 This
implies that both F J⋆F I∂JPI(C) and N n vanish since N n contains the F I
µν only via
wedge products of the F I (all wedge products of the F I are total derivatives while
no F J ⋆F I is a total derivative). Eq. (13.16) yields thus
Case II: F J ⋆F I∂JPI(C) = 0, N n = 0, (dI n−1 α)Pα(C) ≈ 0. (13.17)
SinceF J⋆F I = − 1
2dnxF J
µνF µνI is symmetric in I andJ, the ﬁrst condition in (13.17)
gives
Case II: ∂IPJ (C) +∂JPI(C) = 0. (13.18)
The general solution of Eq. (13.18) is obtained from the coho mology H(D, C) of the
diﬀerential D =ξI∂I in the space C of polynomials in commuting extra variables ξI
and anticommuting variables C I. Indeed, by contracting Eq. (13.18) with ξIξJ, it
reads Da = 0 where a = ξIPI(C). Using the contracting homotopy ̺ = C I∂/∂ξ I
(see appendix 2.7), one easily proves that H(D, C) is represented solely by pure
numbers (“Poincar´ e lemma forD”; note that D is similar todxµ∂/∂x µ except that the
“diﬀerentials” ξI commute while the “coordinates” C I anticommute). In particular
this implies that Da = 0 ⇒a =DP (C) for a =ξIPI(C), i.e.,
Case II: PI(C) = ∂IP (C) (13.19)
for some polynomial P (C) in the C I. The analysis of Eq. (13.10) can now be ﬁnished
along the lines of the proof of theorem 11.1. One obtains in ca se II that the general
solution of Eq. (13.10) is, up to trivial solutions, given by
Case II: ωn = [⋆C ∗I∂I + (⋆A∗I)AJ∂J∂I + 1
2(⋆F I)AJAK∂K∂J∂I ]P (C)
+Bn +I n αPα(C) + [K∆ +j∆ AI∂I ]P ∆ (C) (13.20)
where P (C), Pα(C) and P ∆ (C) are arbitrary polynomials in the undiﬀerentiated
ghosts,Bn occurs only in odd dimensional spacetime due to (13.7), j∆ ∈ I are gauge-
invariant and Poincar´ e-invariant conserved (n − 1)-forms, see Eqs. (11.17) through
(11.19), and K∆ contains the global symmetry corresponding to j∆ and satisﬁes
sK∆ +dj∆ = 0. There are no solutions WΓ because all characteristic classes P (F ),
including those with form-degree n, are nontrivial in the equivariant characteristic
cohomologyHchar(d, I) with I as in (13.9) (cf. footnote 19).
Let us ﬁnally discuss case I, i.e., the space of all local form s (with a possible,
explicit x-dependence). In this case Eq. (13.16) holds for I n−1 α ∈ I with I as in
(13.8). In contrast to case II, dI n−1 α may thus contain ﬁeld monomials which involve
only undiﬀerentiated F I
µν because I n−1 α may depend explicitly on the spacetime
coordinates xµ. Therefore the arguments that have led us to Eq. (13.19) do no t
apply in case I. In fact one ﬁnds in all spacetime dimensions n ⁄= 4 that Eq. (13.19)
19The same argument yields P (F ) ≈ dI, I ∈ I ⇒ P (F ) = 0 in case II.
need not hold in case I. Rather, if n ⁄= 4, (13.10) does not impose any restriction
on the PI(C) at all, i.e., the terms in ωn−1 related to the PI(C) can be lifted to a
solution ωn for any set {PI(C)}. This solution is dnxa where
a = ( C ∗I +A∗µIAJ
µ∂J − 1
2F µνIAJ
µAK
ν ∂K∂J )PI(C)
+ 2
n−4F I
µν(xµA∗νJ +xµF ρνJAK
ρ ∂K + 1
4F µνJxρAK
ρ ∂K)∂(IPJ)(C). (13.21)
dnxa fulﬁlls (13.19), i.e., s(dnxa )+dan−1 = 0 where an−1 is indeed of the form (13.6),
an−1 = [ ⋆A∗I + (⋆F I)AJ∂J ]PI(C) + 1
(n−1)!dxµ1...dx µn−1ǫµ1...µnI µn,
I µ = 2
n−4
(1
4xµF I
νρF νρJ +F µνIF J
νρxρ)
∂(IPJ)(C).
Note that both a and an−1 depend explicitly on xµ and are therefore present only in
case I but not in case II, except when ∂(IPJ)(C) = 0 (then dnxa reproduces the ﬁrst
line of (13.20). When one multiplies a byn−4, one gets solutions for all n. For n = 4,
they become solutions of the form [ K∆ +j∆ AI∂I]P ∆ (C) with gauge invariant Noether
currentsj∆ ∈ I involving explicitly the xµ. One may now proceed along the previous
lines. However, two questions remain open in case I: Does (13 .10) impose restrictions
on the PI(C) when n = 4 ? Are there characteristic classes P (F ) with form-degree
n which are trivial in the equivariant characteristic cohomo logyHchar(d, I) with I as
in (13.8) ? (See also footnote 17.)
