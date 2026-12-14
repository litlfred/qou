---
doc_id: arxiv-hep-th-0002245v3
doc_title: "Local BRST cohomology in gauge theories"
section_id: sec-013-chunks-66-70
section_title: "chunk of 120 liness 66-70"
pages: 66-70
source_file: 0002245v3.pdf.txt
source_sha256: be719287c2bcfc85
toc_source: none (split by chunk of 120 lines, agent manual ingest)
text_source: supplied-text
doc_brief: "Local BRST cohomology in gauge theories — 21 sections: chunk of 120 liness 1-5; chunk of 120 liness 6-10; chunk of 120 liness 11-15"
---
A = F
I
A −
1
2
e fJK
IA
J
AA
K
A ,
dA F
I
A = −e fJK
IA
J
AF
K
A . (10.30)
For a dA-cocycle f(AI
A, FIA) with f(0, 0) = 0, the homotopy formula (10.29) gives
f(A
I
A, FIA) = dA
h
A
L
A
Z 1
0
dt [
∂f(AI
A, FIA)
∂F L
A
](tAI
A, tFIA+
1
2
e (t
2−t)fJK
IA
J
AA
K
A )
i
. (10.31)
This formula generalizes straightforwardly to an analogous one for the differential
s˜A = sA + dA. (10.32)
Indeed, with C˜I
A = C
I
A + AIA, one gets
s˜A C˜I
A =
1
2
e fJK
IC˜K
A C˜JA + F
I
A,
s˜A F
I
A = −e fJK
IC˜J
AF
K
A . (10.33)
89

Comparing (10.30) and (10.33), we see that the differential algebras (dA,Λ(A
I
A, FIA))
and (˜sA,Λ(C˜I
A, FIA)) are isomorphic. It follows that
f(C˜I
A, FIA) = ˜sA
h
C˜L
A
Z 1
0
dt [
∂f(C˜I
A, FIA)
∂F L
A
](tC˜I
A, tFIA +
1
2
e (t
2−t)fJK
IC˜J
AC˜KA )
i
, (10.34)
for an ˜sA-cocycle f(C˜I
A, FIA) with f(0, 0) = 0. Taking f = TrF
m(r)
A , this yields (10.21)
and (10.22) through the mappings (10.2).
10.7 H(s|d) in the small algebra
We are now in the position to determine H(s|d, B). Namely, Eqs. (10.28) imply that
the basis of H(s, B) given in corollary 10.5 has the properties described in theorems
9.1 and 9.2 of section 9. To verify this, consider Eqs. (10.28) first in the cases
s + 2m(r1) ≤ n. In these cases, Eqs. (10.28) reproduce Eqs. (9.10) in theorem 9.1,
with the identifications
s + 2m(r1) ≤ n :
hˆ
ir ≡ Nr1...rKs1...sN
(θ(C), f(F))
h
q
ir ≡ [Mr1...rK|s1...sN
]
s+q
, q = 0, . . ., r
r = 2m(r1) − 1.
In particular this yields h
0
ir ≡ Mr1...rK|s1...sN
(θ(C), f(F)) for s + 2m(r1) ≤ n by Eq.
(10.27).
Next consider Eqs. (10.28) in the cases n−2m(r1) < s ≤ n. This reproduces Eqs.
(9.11) in theorem 9.1, with the identifications
n − 2m(r1) < s ≤ n :
e
q
αs ≡ [Mr1...rK|s1...sN
]
s+q
, q = 0, . . ., s
s = n − s.
In particular this yields e
0
αs ≡ Mr1...rK|s1...sN
(θ(C), f(F)) for n − 2m(r1) < s ≤ n.
Hence, the basis of H(s, B) given in corollary 10.5 has indeed the properties
described in theorem 9.1. By theorem 9.2, a basis of H(s|d, B) is thus given by
the [Mr1...rK|s1...sN]
p
specified in the above equations. The whole set of these representatives can be described more compactly through p = s, . . ., m where m =
min{s + 2m(r1) − 1, n}.
We can summarize the result in the form of a receipe. Given the gauge group G
and the spacetime dimension n, one obtains H(s|d, B) as follows:
1. Specify the independent Casimir operators of G and label them such that
r < r′ ⇒ m(r) ≤ m(r
′
) (10.35)
where m(r) is the order of the rth Casimir operator.
90

2. Specify the following monomials:
Mr1...rK|s1...sN(θ, f) = θr1· · · θrKfs1· · · fsN:
K ≥ 1 , N ≥ 0 , ri < ri+1 , si ≤ si+1 ,
r1 = min{ri, si} ,
PN
i=1 2m(si) ≤ n . (10.36)
3. Replace in (10.36) the θr and fr by the corresponding qr(C + A, F) and fr(F)
given in (10.22) and (10.21) and decompose the resulting polynomials in the
qr(C + A, F) and fr(F) into pieces of definite form-degree,
Mr1...rK|s1...sN(q(C + A, F), f(F)) = X
p
[Mr1...rK|s1...sN]
p
. (10.37)
4. A basis of H(s|d, B) is then given by the number 1 and the following
[Mr1...rK|s1...sN]
p
:
[Mr1...rK|s1...sN]
p
: p = s, . . ., m ,
s = ΣN
i=12m(si),
m = min{s + 2m(r1) − 1, n}. (10.38)
A similar results hold in the universal algebra A, but in this case, there is no
e
0
αs
but only h
0
ir
: all lifts are obstructed at some point. This implies, in particular,
that any solution of the consistency condition in A can be seen as coming from
an obstruction living above. For instance, the Adler-Bardeen-Bell-Jackiw anomaly
in four dimensions, which is a four-form, comes from the six-form TrF
3
A through
the Russian formula. This makes sense only in the universal algebra, although the
anomaly itself is meaningful both in A and B.
10.8 H0,n(s|d) and H1,n(s|d) in the small algebra
Physically important representatives of H(s|d, B) are those with form-degree n and
ghost numbers 0 or 1 as they provide possible counterterms and gauge anomalies
respectively. To extract these representatives from Eqs. (10.35) through (10.38),
one uses that qr(C + A, F) and fr(F) have total degree (= form-degree + ghost
number) 2m(r) − 1 and 2m(r) respectively. The total degree of [Mr1...rK|s1...sN]
p
is
thus PK
i=1(2m(ri)−1)+PN
i=1 2m(si) = s+
PK
i=1(2m(ri)−1). Hence, representatives
with form-degree n and ghost number g fulfill
n + g = s +
X
K
i=1
(2m(ri) − 1).
Furthermore, representatives with form-degree n fulfill
n ≤ s + 2m(r1) − 1
91

because of the requirement m = min{s + 2m(r1) − 1, n} in Eq. (10.38). Combining
these two conditions, one gets
X
K
i=2
(2m(ri) − 1) ≤ g . (10.39)
Note that here the sum runs from 2 to K, and that we have K ≥ 1 by (10.36).
Hence, for g = 0, (10.39) selects the value K = 1. The representatives of H0,n(s|d, B)
arise thus from (10.37) by setting K = 1 and selecting the ghost number 0 part.
These representatives are
[Mr|s1...sN]
s+2m(r)−1 = [θr]
2m(r)−1
fs1(F)· · · fsN(F) . (10.40)
Note that (10.36) imposes r ≤ s1 ≤ s2 ≤ . . . ≤ sN if N 6= 0. [θr]
2m(r)−1
is nothing but
the Chern-Simons form corresponding to fr(F), see equation (10.23). (10.40) is thus a
Chern-Simons form too, corresponding to fr(F)fs1(F)· · · fsN(F). All representatives
(10.40) have odd form-degree and occur thus only in odd spacetime dimensions.
For g = 1, (10.39) leaves two possibilities: K = 1, or K = 2 where the latter case
requires in addition m(r2) = 1. For K = 1, this yields the following representatives
of H1,n(s|d, B),
[Mr|s1...sN]
s+2m(r)−2 = [θr]
2m(r)−2
fs1(F)· · · fsN(F) . (10.41)
Again, (10.36) imposes r ≤ s1 ≤ s2 ≤ . . . ≤ sN if N 6= 0. By (10.22) one has
[θr]
2m(r)−2 = Tr(CF m(r)−1 + . . .).
All representatives (10.41) have even form-degree. They represent the consistent
chiral gauge anomalies in even spacetime dimensions.
The remaining representatives of H1,n(s|d, B) have K = 2 and m(r2) = 1. m(r2) =
1 requires m(r1) = 1 by (10.35) and (10.36). The Casimir operators of order 1 are
the abelian generators (see Section 8.5). The corresponding qr(C + A, F) coincide
with the abelian C + A,
{qr(C + A, F) : m(r) = 1} = {abelian C
I + AI
}. (10.42)
The representatives of H1,n(s|d, B) with K = 2 read
[MIJ|s1...sN]
s+1 = (C
IAJ − CJAI
)fs1(F)· · · fsN(F) (abelian I, J). (10.43)
(10.36) imposes I < J, si ≤ si+1 and that fs1(F) is not an abelian F
K with K < I.
Note that the representatives (10.43) have odd form-degree and are only present if
the gauge group contains at least two abelian factors. They yield candidate gauge
anomalies in odd spacetime dimensions.
92

10.9 Examples
To illustrate the results, we shall now spell out H0,n(s|d, B) and H1,n(s|d, B) for
specific choices of n and G. We list those θr(C) (up to the normalization factor)
and fr(F) needed to construct H0,n(s|d, B) and H1,n(s|d, B) and give a complete set
of the inequivalent representatives (“Reps.”) of these cohomological groups and the
corresponding obstructions (“Obs.”) in the universal algebra A (except that in the
last example we leave it to the reader to spell out the obstructions as it is similar
to the second example). The inclusion of SO(1, 9) and SO(1, 10) in the last two
examples is relevant in the gravitational context because the Lorentz group plays a
rˆole similar to the Yang-Mills gauge group when one includes gravity in the analysis.
n = 4, G = U(1) × SU(2) × SU(3)
r 1 2 3 4
m(r) 1 2 2 3
θr(C) C
u(1) Trsu(2)C3 Trsu(3)C3 Trsu(3)C5
fr(F) F
u(1) Trsu(2)F2 Trsu(3)F2 0
H
0,4
(s|d, B) : empty
H
1,4
(s|d, B) : Reps. C
u(1)(Fu(1))2 Cu(1)f2(F) Cu(1)f3(F) [θ3]4
Obs. (F
u(1)
A )
3 F
u(1)
A f2(FA) F
u(1)
A f3(FA) f4(FA)
where [θ3]
4 = Trsu(3)[Cd(AdA +
1
2
esu(3)A
3
)], f4(FA) = Trsu(3)(FA)
3
n = 10, G = SO(32)
r 1 2 3
m(r) 2 4 6
θr(C) TrC
3 TrC7 TrC11
fr(F) TrF
2 TrF4 0
H
0,10(s|d, B) : empty
H
1,10(s|d, B) : Reps. [θ1]
2
(f1(F))2[θ1]
2f2(F) [θ3]10
Obs. (f1(FA))3f1(FA)f2(FA) f3(FA)
where [θ1]
2 = Tr(CdA), [θ3]10 = Tr[C(dA)5 + . . .],
f3(FA) = Tr(FA)
6
93

n = 11, G = SO(1, 10)
r 1 2 3
m(r) 2 4 6
θr(C) TrC
3 TrC7 TrC11
fr(F) TrF
2 TrF4 0
H
0,11(s|d, B) : Reps. [θ1]
3
(f1(F))2[θ1]
3f2(F) [θ3]11
Obs. (f1(FA))3 f1(FA)f2(FA) f3(FA)
where [θ1]
3 = Tr(AdA +
1
3
eA3), [θ3]
11 = Tr[A(dA)5 + . . .],
f3(FA) = Tr(FA)
6
H
1,11(s|d, B) : empty
n = 10, G = SO(1, 9) × SO(32)
r 1 2 3 4 6 7
m(r) 2 2 4 4 6 6
θr(C) Trso(1,9)C
3 Trso(32)C3 Trso(1,9)C7 Trso(32)C7 Trso(1,9)C11 Trso(32)C11
fr(F) Trso(1,9)F
2 Trso(32)F2 Trso(1,9)F4 Trso(32)F4 0 0
H
0,10(s|d, B) : empty
H
1,10(s|d, B) (Reps.) : [θ1]2
(f1(F))2, [θ1]
2
f1(F)f2(F), [θ1]
2
(f2(F))2,
[θ1]
2
f3(F), [θ1]
2
f4(F),
[θ2]
2
(f2(F))2, [θ2]
2
f3(F), [θ2]
2
f4(F),
[θ6]
10
, [θ7]
10
Remark: the Pfaffian of SO(1, 9) yields f5(F) with m(5) = 5; however it does not
contribute to H1,10(s|d, B) in this case (it would contribute through C
u(1)f5(F) if G
contained in addition a U(1)).
94

11 General solution of the consistency condition
in Yang-Mills type theories
11.1 Assumptions
We shall now put the pieces together and determine H(s|d, Ω) completely in YangMills type theories for two cases:
Case I: Ω = {all local forms},
Case II: Ω = {Poincar´e-invariant local forms}, (11.1)
on the following assumptions:
(a) the gauge group does not contain abelian gauge symmetries under which all
matter fields are uncharged – we shall call such special abelian symmetries “free
abelian gauge symmetries” in the following;
(b) the spacetime dimension (denoted by n) is larger than 2;
(c) the theory is normal and the regularity conditions hold;
(d) in case II it is assumed that the Lagrangian itself is Poincar´e-invariant (in
case I it need not be Poincar´e-invariant).
Assumption (c) is a technical one and has been explained in Sections 5 and 6.
Assumptions (a) and (b) reflect special properties of free abelian gauge symmetries
and 2-dimensional (pure) Yang-Mills theory which complicate somewhat the general
analysis. These special properties of free abelian gauge symmetries are illustrated
and dealt with in Section 13 where we compute the cohomology for a set of free
abelian gauge fields. Two-dimensional pure Yang-Mills theory is treated separately
in the appendix to this Section. Note that assumption (a) does not exclude abelian
gauge symmetries. It excludes only the presence of free abelian gauge fields, or of
abelian gauge fields that couple exclusively non-minimally to matter or gauge fields
(i.e., through the field strengths and their derivatives only).
The space of all local forms is the direct product P ⊗ Ω(R
n
) where P is the space
of local functions of the fields, antifields, and all their derivatives, while Ω(R
n
) is the
space of ordinary differential forms ω(x, dx) in R
n
. Depending on the context and
Lagrangian, P can be, for instance, the space of polynomials in the fields, antifields,
and all their derivatives (when the Lagrangian is polynomial too), or it can be the
space of local forms that depend polynomially on the derivatives of the fields and
antifields but may depend smoothly on (some of) the undifferentiated fields (when
the Lagrangian has the same property). The latter would be the case for instance for
Yang-Mills theory coupled to a dilaton. It can also be the space of formal power series
in the fields, antifields, and all their derivatives, with coefficients that depend on the
coupling constants (in the case of effective theories). More generally speaking, the
results and their derivation apply whenever the various cohomological results derived
and discussed in the previous sections (especially those on H(s) and Hchar(d)) hold,
since these will be used within the computation below.
The space of Poincar´e-invariant local forms is a subspace of P ⊗Ω(R
n
). It contains
only those local forms which do not depend explicitly on the spacetime coordinates x
µ
95

and are Lorentz-invariant. Lorentz-invariance requires here simply that all Lorentz
indices (including the indices of derivatives and differentials, and the spinor indices
of spacetime fermions) are contracted in an SO(1, n − 1)-invariant manner.
Two central ingredients in our computation of H(s|d) are the results on the characteristic cohomology of d in Section 6 and on the cohomology of s in Section 8. We
shall repeat them here, for case I and case II, and reformulate the result on H(s) since
we shall frequently use it in that formulation. For the characteristic cohomology of d
we have:
Corollary 11.1 H
p
char(d, Ω) vanishes at all form-degrees 0 < p < n − 1 and is at
form-degree 0 represented by the constants,
0 < p < n − 1 : dωp ≈ 0, ωp ∈ Ω ⇔ ω
p ≈ dωp−1
, ωp−1 ∈ Ω ;
p = 0 : dω0 ≈ 0, ω0 ∈ Ω ⇔ ω
0 ≈ constant. (11.2)
In case I this follows directly from the results of Section 6 thanks to assumptions
(a), (b) and (c), where assumptions (a) and (b) are only needed for the vanishing
of H
n−2
char (d, Ω) (H
n−2
char (d, Ω) does not vanish when free abelian gauge symmetries are
present, and is not exhausted by the constants in 2-dimensional pure Yang-Mills
theory; this makes these two cases special). The analysis and results of Section 6
extend to case II because both d and δ are Lorentz invariant according to the definition
of Lorentz invariance used here (i.e., d and δ commute in Ω with SO(1, n−1)-rotations
of all Lorentz indices). This is obvious for d and holds for δ thanks to assumption
(d) because that assumption guarantees the Lorentz-covariance of the equations of
motion.
The results on H(s) in section 8 can be reformulated as follows:
Corollary 11.2 Description of H(s, Ω):
sω = 0, ω ∈ Ω ⇔ ω = I
αΘα + sη, Iα ∈ I, η ∈ Ω ; (11.3)
I
αΘα = sω, Iα ∈ I, ω ∈ Ω ⇔ Iα ≈ 0 ∀α. (11.4)
Here, {Θα} is a basis of all polynomials in the θr(C),
{Θα} = {1,
Y
i=1,...,K
ri<ri+1
θri(C) : K = 1, . . ., rank(G)}, (11.5)
and I is the antifield independent gauge invariant subspace of Ω given in the two
cases under study respectively by
Case I: I = {G-invariant local functions of F
I
µν , ψ
i
, DρF
I
µν , Dρψ
i
, . . . } ⊗ Ω(R
n
)
Case II: I = {G-invariant and Lorentz-invariant local functions of
dxµ, F
I
µν , ψ
i
, DρF
I
µν , Dρψ
i
, . . . }. (11.6)
Again, the precise definition of “local functions” depends on the context and Lagrangian.
96

Let us now briefly explain how and why corollary 11.2 reformulates the results in
Section 8. We first treat case I. The results in Section 8 give (using a notation as
in that section) H(s, Ω) = Ω(R
n
) ⊗ V
X
ρ=0 ⊗ Λ(C)ρC=0 where V
X
ρ=0 is the space of Ginvariant local functions of the Xu
A specified in Section 8.3, and Λ(C)ρC =0 is the space
of polynomials in the θr(C). Now, one has Ω(R
n
)⊗V
X
ρ=0 ⊂ I and thus Ω(R
n
)⊗V
X
ρ=0⊗
Λ(C)ρC=0 ⊂ I ⊗ Λ(C)ρC =0. This yields the implication ⇒ in (11.3). The implication
⇐ holds because all elements of I ⊗ Λ(C)ρC=0 are s-closed. Furthermore, since
Ω(R
n
)⊗V
X
ρ=0 is only a subspace of I, one has I = (Ω(R
n
)⊗V
X
ρ=0)⊕(Ω(R
n
)⊗V
X
ρ=0)
⊤.
By the results in Section 8, all nonvanishing elements of Ω(R
n
)⊗V
X
ρ=0 ⊗Λ(C)ρC =0 are
nontrivial in H(s, Ω) whereas all elements of (Ω(R
n
) ⊗ V
X
ρ=0)
⊤ ⊗ Λ(C)ρC =0 are trivial
in H(s, Ω) and vanish on-shell. This gives (11.4).
We now turn to case II. Thanks to assumption (d), both δ and γ commute with
Lorentz transformations. Therefore the results of Section 8 hold analogously in the
Lorentz-invariant subspace of P ⊗ Ω(R
n
). This gives in case II H(s, Ω) = V
X,dx
ρ=0 ⊗
Λ(C)ρC=0 where V
X,dx
ρ=0 is the space of Lorentz-invariant and G-invariant local functions
of the Xu
A and dxµ
. Corollary 11.2 holds now by reasons analogous to case I.
Finally we shall often use the following immediate consequence of the isomorphism
(7.5) (cf. proof of that isomorphism):
Corollary 11.3 An s-cocycle with nonnegative ghost number is s-exact whenever its
antifield independent part vanishes on-shell,
sω = 0, ω ∈ Ω, gh(ω) ≥ 0, ω0 ≈ 0 ⇒ ω = sK, K ∈ Ω
where ω0 is the antifield independent part of ω.
11.2 Outline of the derivation and result
We shall determine the general solution of the consistency condition
sωp + dωp−1 = 0, ωp, ωp−1 ∈ Ω (11.7)
for all values of the form-degree p and of the ghost number (the ghost number will
not be made explicit throughout this section, contrary to the form-degree). Since the
precise formulation and derivation of the result are involved, we shall first outline the
crucial steps of the computation and describe the various nontrivial solutions. The
precise formulation of the result and its proof will be given in the following Section
11.3.
The computation relies on the descent equation technique described in Section 9,
which can be used because d has trivial cohomology at all form-degrees different from
0 and n,
H
p
(d, Ω) = δ
p
0 R for p < n. (11.8)
This holds in the space of all local forms (case I) by the algebraic Poincar´e lemma
(theorem 4.2). It also holds in the space of Poincar´e invariant local forms because d
is Lorentz-invariant (cf. text after corollary 11.1). In fact, one may even deduce this
97

directly from the proof of the algebraic Poincar´e lemma given in Section 4 because the
operators ρ and Pm used there are manifestly Lorentz-invariant, and because there are
no Lorentz-invariant constant forms cµ1...µp dxµ1. . .dxµp with form degree 0 < p < n.
