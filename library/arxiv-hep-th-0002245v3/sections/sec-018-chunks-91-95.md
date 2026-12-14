---
doc_id: arxiv-hep-th-0002245v3
doc_title: "Local BRST cohomology in gauge theories"
section_id: sec-018-chunks-91-95
section_title: "chunk of 120 liness 91-95"
pages: 91-95
source_file: 0002245v3.pdf.txt
source_sha256: be719287c2bcfc85
toc_source: none (split by chunk of 120 lines, agent manual ingest)
text_source: supplied-text
doc_brief: "Local BRST cohomology in gauge theories — 21 sections: chunk of 120 liness 1-5; chunk of 120 liness 6-10; chunk of 120 liness 11-15"
---
I
(⋆A∗IΘα + (⋆FI)[Θα]
1
) + B
n−1 + In−1αΘα .
Since we are dealing with a purely abelian case, the Θα are just products of the
undifferentiated ghosts. We can therefore write the result, up to trivial solutions, as
ω
n−1 ∼ ⋆A∗IPI (C) + (⋆FI
)A
J
∂JPI (C) + B
n−1 + In−1 αPα(C) (13.6)
where PI (C) and Pα(C) are arbitrary polynomials in the undifferentiated ghosts, and
∂I ≡
∂
∂CI
.
Furthermore, the descent is particularly simple in the small algebra because a non
trivial bottom can be lifted only once; at the next step, one meets an obstruction.
This implies that the solutions Bn−1can occur in (13.6) only when the spacetime
dimension n is even: Eq. (11.16) gives in the purely abelian case only solutions with
odd form-degrees, which are linear in the one-forms AI,
B
2N+1 =
X
K
i=1
λI1...IKJ1...JN C
I1
· · · C
Ii−1A
IiCIi+1
· · · C
IK FJ1
· · ·F
JN
B
2k = 0 (13.7)
where Ii < Ii+1, Ji ≤ Ji+1, and (if N > 0) I1 ≤ J1. These solutions descend on the
gauge-invariant term λI1...IKJ1...JN C
I1
· · · C
IK FJ1
· · ·F
JN .
Eq. (13.6) gives the general solution of (13.3), both in the space of all local forms
(case I) and in the space of Poincar´e invariant local forms (case II), with I
n−1 α ∈ I
where I is the respective gauge invariant subspace of local forms,
Case I: I = {local functions of F
I
µν , ∂ρF
I
µν, . . . } ⊗ Ω(R
n
) (13.8)
Case II: I = {Lorentz-invariant local functions of dxµ, F
I
µν , ∂ρF
I
µν , . . . }.(13.9)
[As before, Ω(R
n
) denotes the space of ordinary differential forms in R
n
.]
124

13.2.2 Results in form-degree p = n
Let ω
n be a cocycle of H∗,n(s|d, Ω),
sωn + dωn−1 = 0. (13.10)
By the standard arguments of the descent equation technique, ω
n−1
is a cocycle
of H∗,n−1(s|d, Ω) and trivial contributions to ω
n−1
can be neglected without loss of
generality. Hence, ω
n−1
can be assumed to be of the form (13.6) and we have to
analyse the restrictions imposed on it by the fact that it can be lifted once to give
ω
n
through (13.10). To this end we compute dωn−1.
To deal with the first two terms in (13.6), we use once again (13.4) as well as
d ⋆ A∗I = −s ⋆ C∗I(13.11)
where
⋆ C∗I = d
nxC∗
J
δ
JI
. (13.12)
This yields18
d[⋆A∗IPI (C) + (⋆FI)AJ ∂JPI (C)] = (−)
n
(⋆FI)F
J∂JPI (C)
−s[⋆C∗IPI (C) + (⋆A∗I)AJ ∂JPI (C) + 1
2
(⋆FI)AJAK∂K∂JPI (C)]. (13.13)
The remaining terms in (13.6) are dealt with as in the proof of part (i) of theorem
11.1. One gets
d[B
n−1 + In−1 αPα(C)] = −s[b
n + In−1 αAI
∂IPα(C)] + N
n + (dIn−1α
)Pα(C) (13.14)
where Nnis in the small algebra (it is an obstruction to a lift in the small algebra,
see corollary 10.4 and theorem 11.1). Using Eqs. (13.13) and (13.14) in Eq. (13.10),
one obtains
s(ω
n − . . .) = (−)nFJ
⋆ FI∂JPI (C) + N
n + (dIn−1α
)Pα(C). (13.15)
The right hand side of (13.15) has zero antighost number and does not contain the
derivatives of the ghosts. Due to γAI
µ = ∂µC
I and γCI = γA∗µ
I = γC∗
I = 0, γ(ω
n−. . .)
is a sum of field monomials each of which contains derivatives of the ghosts (unless
it vanishes). Hence, (13.15) implies that the term on the right hand side is δ-exact,
i.e., that it vanishes weakly,
(−)
n
(⋆FI)F
J
∂JPI (C) + N
n + (dIn−1 α
)Pα(C) ≈ 0. (13.16)
To analyse this condition, we must distinguish cases I and II.
We treat first case II, i.e. the space of Poincar´e-invariant local forms, for which the
analysis can be pushed to the end. In this case we have I
n−1 α ∈ I with I as in (13.9).
18Eq. (13.13) can be elegantly derived using the quantities ⋆C˜∗I = ⋆C∗I + ⋆A∗I + ⋆FI and
C˜I = C
I + AI
. One has (s + d) ⋆ C˜∗I = 0 and (s + d)C˜I = F
I
. This implies (s + d)[⋆C˜∗IPI (C˜)] =
(−)
n(⋆C˜∗I
)F
J ∂JPI (C) whose n-form part is Eq. (13.13).
125

Hence, dIn−1 α
is a sum of field monomials each of which contains a first or higher order
derivative of at least one of the F
I
µν . Furthermore the equations of motion contain
at least first order derivatives of the F
I
µν . Hence, in case II, the part of Eq. (13.16)
which contains only undifferentiated F
I
µν reads (−)
nFJ
⋆FI∂JPI (C)+Nn = 0.19 This
implies that both F
J ⋆ FI∂JPI (C) and Nn vanish since Nn
contains the F
I
µν only via
wedge products of the F
I
(all wedge products of the F
I are total derivatives while
no F
J ⋆ FI
is a total derivative). Eq. (13.16) yields thus
Case II: F
J
⋆ FI∂JPI (C) = 0, Nn = 0, (dIn−1α)Pα(C) ≈ 0. (13.17)
Since F
J ⋆FI = −
1
2
d
nxFJ
µνF
µνI is symmetric in I and J, the first condition in (13.17)
gives
Case II: ∂IPJ (C) + ∂JPI (C) = 0. (13.18)
The general solution of Eq. (13.18) is obtained from the cohomology H(D, C) of the
differential D = ξ
I∂I in the space C of polynomials in commuting extra variables ξI
and anticommuting variables C
I
. Indeed, by contracting Eq. (13.18) with ξ
I
ξ
J
, it
reads Da = 0 where a = ξ
IPI (C). Using the contracting homotopy ̺ = CI∂/∂ξI
(see appendix 2.7), one easily proves that H(D, C) is represented solely by pure
numbers (“Poincar´e lemma for D”; note that D is similar to dxµ∂/∂xµexcept that the
“differentials” ξ
I
commute while the “coordinates” C
I anticommute). In particular
this implies that Da = 0 ⇒ a = DP(C) for a = ξ
IPI (C), i.e.,
Case II: PI (C) = ∂IP(C) (13.19)
for some polynomial P(C) in the C
I
. The analysis of Eq. (13.10) can now be finished
along the lines of the proof of theorem 11.1. One obtains in case II that the general
solution of Eq. (13.10) is, up to trivial solutions, given by
Case II: ω
n = [⋆C∗I∂I + (⋆A∗I
)AJ ∂J ∂I +
1
2
(⋆FI)AJAK∂K∂J ∂I ]P(C)
+Bn + I
n αPα(C) + [K∆ + j∆AI∂I ]P∆(C) (13.20)
where P(C), Pα(C) and P
∆(C) are arbitrary polynomials in the undifferentiated
ghosts, Bn occurs only in odd dimensional spacetime due to (13.7), j∆ ∈ I are gaugeinvariant and Poincar´e-invariant conserved (n − 1)-forms, see Eqs. (11.17) through
(11.19), and K∆ contains the global symmetry corresponding to j∆ and satisfies
sK∆ + dj∆ = 0. There are no solutions WΓ because all characteristic classes P(F),
including those with form-degree n, are nontrivial in the equivariant characteristic
cohomology Hchar(d, I) with I as in (13.9) (cf. footnote 19).
Let us finally discuss case I, i.e., the space of all local forms (with a possible,
explicit x-dependence). In this case Eq. (13.16) holds for I
n−1 α ∈ I with I as in
(13.8). In contrast to case II, dIn−1α may thus contain field monomials which involve
only undifferentiated F
I
µν because I
n−1 α may depend explicitly on the spacetime
coordinates x
µ
. Therefore the arguments that have led us to Eq. (13.19) do not
apply in case I. In fact one finds in all spacetime dimensions n 6= 4 that Eq. (13.19)
19The same argument yields P(F) ≈ dI, I ∈ I ⇒ P(F) = 0 in case II.
126

need not hold in case I. Rather, if n 6= 4, (13.10) does not impose any restriction
on the PI (C) at all, i.e., the terms in ω
n−1
related to the PI (C) can be lifted to a
solution ω
n
for any set {PI (C)}. This solution is d
nxa where
a = (C
∗I + A∗µIAJ
µ∂J −
1
2
F
µνIAJ
µA
K
ν ∂K∂J )PI (C)
+
2
n−4
F
I
µν(x
µA∗νJ + xµFρνJAK
ρ ∂K +
1
4
F
µνJ xρAK
ρ ∂K)∂(IPJ)(C). (13.21)
d
nxa fulfills (13.19), i.e., s(dnxa)+dan−1 = 0 where an−1
is indeed of the form (13.6),
a
n−1 = [⋆A∗I + (⋆FI
)A
J
∂J ]PI (C) + 1
(n−1)! dxµ1
. . .dxµn−1ǫµ1...µnI
µn
,
I
µ =
2
n−4

1
4
x
µFI
νρF
νρJ + FµνIFJ
νρx
ρ

∂(IPJ)(C).
Note that both a and a
n−1 depend explicitly on xµ
and are therefore present only in
case I but not in case II, except when ∂(IPJ)(C) = 0 (then d
nxa reproduces the first
line of (13.20). When one multiplies a by n−4, one gets solutions for all n. For n = 4,
they become solutions of the form [K∆ +j∆AI∂I ]P
∆(C) with gauge invariant Noether
currents j∆ ∈ I involving explicitly the x
µ
. One may now proceed along the previous
lines. However, two questions remain open in case I: Does (13.10) impose restrictions
on the PI (C) when n = 4 ? Are there characteristic classes P(F) with form-degree
n which are trivial in the equivariant characteristic cohomology Hchar(d, I) with I as
in (13.8) ? (See also footnote 17.)
13.3 Uniqueness of Yang-Mills cubic vertex
We now use the above results to discuss the consistent deformations of the action
(13.1). Requiring that the interactions be Poincar´e invariant, the relevant results are
those of case II.
As shown in [19], the consistent deformations of an action are given, to first order
in the deformation parameter, by the elements of H0,n(s|d), i.e., here, from (13.20),
ω
0,n = [⋆C∗I∂I + (⋆A∗I
)AJ ∂J ∂I +
1
2
(⋆FI)AJAK∂K∂J ∂I ]P(C)
+Bn + I
n + [K∆ + j∆AI∂I ]P∆(C) (13.22)
where P(C) has ghost number 3 and P
∆(C) ghost number one (Pα(C) in (13.20)
has ghost number zero and thus is a constant; this has been taken into account in
(13.22)).
The term Bnis the familiar Chern-Simons term [80], and exists only in odd
dimensions. It belongs to the small algebra and is of the form AF . . . F. The term
I
n
is strictly gauge-invariant and thus involves the abelian field strengths and their
derivatives. Born-Infeld or Euler-Heisenberg deformations are of this type. Since
these terms are well understood and do not affect the gauge symmetry, we shall drop
them from now on and focus on the other two terms, which are,
[⋆C∗I∂I + (⋆A∗I)A
J
∂J ∂I +
1
2
(⋆FI)A
JAK∂K∂J ∂I ]P(C) (13.23)
and
[K∆ + j∆A
I
∂I ]P
∆(C) (13.24)
127

Expression (13.23) involves the antifields conjugate to the ghosts, while (13.24) involves only the antifields conjugate to AI
.
Now, it has also been shown in [19] (see [137] for further details) that deformations involving nontrivially the antifields do deform the gauge symmetries. Those
that involve the antifields conjugate to the ghosts deform not only the gauge transformations but also their algebra; while those that involve only A∗
I modify the gauge
transformations but leave the gauge algebra unchanged (at least to first order in the
deformation parameter).
Writing P(C) = (1/3!)fIJKC
ICJCK (with fIJK completely antisymmetric), one
gets from (13.23) that the deformations of the theory that deform the gauge algebra
are given by
1
2
⋆ C∗IfIJKC
JCK + (⋆A∗I
)AJ fIJKC
K +
1
2
(⋆FI)AJAKfIJK
= −d
nx (
1
2
fIJKC
KCJC∗I + fIJKAJ
µC
KA∗µI +
1
2
fIJKF
µνIAJ
µA
K
ν
). (13.25)
The term independent of the antifields is the first order deformation of the action,
and one recognizes the standard Yang-Mills cubic vertex – except that the fIJK are
not subject to the Jacobi identity at this stage. This condition arises, however,
when one investigates consistency of the deformation to second order: the deformation is obstructed at second order by a non trivial element of H1,n
P
(s|d) unless
K(fIJKfKLM + fJLKfKIM + fLIKfKJM) = 0 [20]. The obstruction is precisely
of the type (13.23), with P(C) = −(1/36)P
K fIJKfKLMC
ICJCLCM. The field
monomials in front of the antifields in (13.25) give the deformations of the BRST
transformations of the ghosts and gauge fields respectively (up to a minus sign) and
provide thus the nonabelian extension of the abelian gauge transformations and their
algebra. Thus, one recovers the known fact that the Yang-Mills construction provides
the only deformation of the action for a set of free abelian gauge fields that deforms
the algebra of the gauge transformations at first order in the deformation parameter. Any consistent interaction which deforms nontrivially the gauge algebra at first
order contains therefore the Yang-Mills vertex. Furthermore, this deformation automatically incorporates the Lie algebra structure underlying the Yang-Mills theory,
without having to postulate it a priori. This result has been derived recently in [220],
along different lines und under stronger assumptions on the form of the new gauge
symmetries. These extra assumptions are in fact not necessary as the cohomological
derivation shows.
Having dealt with the deformations (13.23), we can turn to the deformations
(13.24), which do not deform the (abelian) gauge algebra at first order although they
do deform the gauge transformations. These involve Lorentz covariant and gauge
invariant conserved currents j
µ
∆. An example of a deformation of this type is given
by the Freedman-Townsend vertex in three dimensions [111, 3]. In four dimensions,
however, the results of [203] indicate that there is no (non trivial) candidate for
j
µ
∆. There is an infinite number of conservation laws because the theory is free, but
these do not involve gauge invariant Lorentz vectors. Thus, there is no Poincar´e
invariant deformation of the type (13.24) in four dimensions. This strengthens the
above result on the uniqueness of the Yang-Mills cubic vertex, which is the only
128

vertex deforming the gauge transformations in four dimensions. Accordingly, in four
dimensions, the most general deformation of the action for a set of free abelian gauge
fields is given, at first order, by the Yang-Mills cubic vertex and by strictly gauge
invariant deformations. We do not know whether the results of [203] generalize to
higher dimensions, leaving the (unlikely in our opinion) possibility of the existence of
interactions of the type (13.24) in n > 4 dimensions, which would deform the gauge
transformations without modifying the gauge algebra at first order in the deformation
parameter.
129

14 Three-dimensional Chern-Simons theory
14.1 Introduction – H(s)
We shall now describe the local BRST cohomology in 3-dimensional pure ChernSimons theory with general gauge group G, i.e., G may be abelian, semisimple, or
the direct product of an abelian and a semisimple part. Since pure Chern-Simons
theory is of the Yang-Mills type, theorem 11.1 applies to it when the gauge group
is semisimple. So, the Chern-Simons case is not really special from this point of
view. However, the results are particularly simple in this case because the theory is
topological. As we shall make it explicit below, there is no non-trivial local, gaugeinvariant function and the BRST cohomology reduces to the Lie algebra cohomology
with coefficients in the trivial representation.
It is because of this, and because of the physical interest of the Chern-Simons
theory, that we devote a special section to it.
The Chern-Simons action is [80]
SCS =
Z
gIJ[
1
2 A
I
dAJ +
1
6
e fKL
IA
JAKAL
]. (14.1)
where gIJ = δIJ for the abelian part of G and gIJ = fIK
L
fJL
K for the nonabelian
part. This yields explicitly
s Aµ∗
I =
1
2
gIJǫ
µνρFJ
νρ + e CJ
fJI
KA
µ∗
K ,
s C∗
I = −DµA
µ∗
I + e CJ
fJI
KC
∗
K . (14.2)
Again we shall determine H(s, Ω) both in the space of all local forms (case I) and in
the space of Poincar´e-invariant local forms (case II).
We first specify H(s, Ω) in these cases, using the results of Section 8. Since in
pure Chern-Simons theory the field strengths vanish weakly and do not contribute to
H(s, Ω) at all, we find from this section that in case I H(s, Ω) is represented by polynomials in the θr(C) which can also depend explicitly on the spacetime coordinates
x
µ and the differentials dxµ
,
Case I: sω = 0 ⇔ ω = P(θ(C), x, dx) + sη . (14.3)
In case II, a similar result holds, but now no x
µ
can occur and Lorentz invariance
enforces that the differentials can contribute nontrivially only via the volume form
d
3x,
Case II: sω = 0 ⇔ ω = Q(θ(C)) + d
3xP(θ(C)) + sη . (14.4)
(14.3) and (14.4) provide the solutions of the consistency condition with a trivial
descent. They also yield the bottom forms which can appear in nontrivial descents.
To find all solutions with a nontrivial descent, we investigate how far these bottom
forms can be lifted to solutions with higher form-degree.
130

14.2 BRST cohomology in the case of x-dependent forms
In order to lift a bottom form P(θ(C), x, dx) once, it is necessary and sufficient that dxP(θ(C), x, dx) = 0 where dx = dxµ∂/∂xµ
(this is nothing but Eq.
(11.14), specified to P(θ(C), x, dx) = I
α
(x, dx)Θα). dxP(θ(C), x, dx) = 0 implies
P(θ(C), x, dx) = Q(θ(C)) + dxP
′
(θ(C), x, dx) by the ordinary Poincar´e lemma, and
thus P(θ(C), x, dx) = Q(θ(C)) + dP′(θ(C), x, dx) + s[AI∂IP
′
(θ(C), x, dx)] where we
used once again Eq. (11.13) and the notation
∂I =
∂
∂CI
.
The pieces dP′(. . .)+s[AI∂IP
′
(. . .)] are trivial and can thus be neglected without loss
of generality. Hence, all bottom forms which can be lifted once can be assumed to be
of the form Q(θ(C)). Furthermore there are no obstructions to lift these bottom forms
to higher form-degrees. An elegant way to see this and to construct the corresponding
solutions at higher form-degree is the following. We introduce
C
I = CI + AI + ⋆A∗I + ⋆C∗I
, (14.5)
where
⋆A∗I =
1
2
dxµdxνǫµνρg
IJA
∗ρ
J
, ⋆C∗I = d
3xgIJC∗
J
,
(see also for instance [75]). Using (14.2), one verifies
(s + d) C
I =
1
2
e fJK
I
C
KCJ
. (14.6)
Hence, (s+d) acts on the C
I
exactly as s acts on the C
I
. This implies (s+d)θr(C) = 0
(which is analogous to sθr(C) = 0) and thus
(s + d) Q(θ(C)) = 0. (14.7)
This equation decomposes into the descent equations s[Q]
3+d[Q]2 = 0, s[Q]2+d[Q]1 =
0, s[Q]
1 + d[Q]0 = 0, s[Q]0 = 0 where [Q]p
is the p-form contained in Q(θ(C)),
Q(θ(C)) = X
3
p=0
[Q]
p
[Q]
0 = Q(θ(C))
[Q]
1 = AI
∂I Q(θ(C))
[Q]
2 = [ 1
2 A
IAJ
∂J ∂I + ⋆A∗I∂I ] Q(θ(C))
[Q]
3 = [ 1
6 A
IAJAK∂K∂J ∂I + AI
⋆ A∗J∂J ∂I + ⋆C∗I∂I ] Q(θ(C)). (14.8)
We conclude that the general solution of the consistency condition is at the various
form-degrees given by
Case I: H
∗,0
(s|d, Ω) : ω
