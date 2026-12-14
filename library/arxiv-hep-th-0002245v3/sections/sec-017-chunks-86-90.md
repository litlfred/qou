---
doc_id: arxiv-hep-th-0002245v3
doc_title: "Local BRST cohomology in gauge theories"
section_id: sec-017-chunks-86-90
section_title: "chunk of 120 liness 86-90"
pages: 86-90
source_file: 0002245v3.pdf.txt
source_sha256: be719287c2bcfc85
toc_source: none (split by chunk of 120 lines, agent manual ingest)
text_source: supplied-text
doc_brief: "Local BRST cohomology in gauge theories — 21 sections: chunk of 120 liness 1-5; chunk of 120 liness 6-10; chunk of 120 liness 11-15"
---
3. V
0,n are linear combinations of the solutions V∆α (11.21) related to global symmetries. In order that V∆α has ghost number 0, the Θα which appears in it
must have ghost number 1. There are such Θα only when the gauge group has
abelian factors, in which case the Θα are the abelian ghosts. In the absence of
abelian factors, there are thus no V∆α at ghost number zero. Using Eq. (12.1),
one gets explicitly
V
0,n =
X
I:abelian
λ
∆
I
(K∆C
I + j∆AI
)
= d
n
x
X
I:abelian
λ
∆
I

A
∗µ
J Q
J
∆µC
I + ψ∗
i Q
i
∆C
I − (−)ǫ∆j
µ
∆A
I
µ

(12.3)
where the j
µ
∆ are the nontrivial gauge invariant Noether currents, QJ
∆µ
and Qi
∆
are the corresponding gauge covariant symmetries, and ǫ∆ is the parity of j
µ
∆
(e.g., ǫ∆ = 1 when j
µ
∆ is the conserved current of a global supersymmetry). We
stress again that the sets of Q’s and j’s are different in case I and case II, see
text after Eq. (11.19).
4. W0,n are linear combinations of solutions WΓ (11.33) with ghost number 0; such
solutions exist only for peculiar choices of Lagrangians discussed below - and
again only when there are abelian factors.
Nontriviality of the solutions. A solution I
n + B0,n + V0,n + W0,n is only trivial
when B0,n, V
0,n and W0,n all vanish and In
is weakly d-exact,
I
n + B0,n + V0,n + W0,n ∼ 0 ⇔ B0,n = V0,n = W0,n = 0, In ≈ dωn−1
.
I
n ≈ dωn−1
is equivalent to I
n ≈ dIn−1 + P(F) for some In−1 ∈ I and some characteristic class P(F).
Semisimple gauge group. When the gauge group G is semisimple there are no
solutions V
0,n or W0,n at all because all these solutions require the presence of abelian
gauge symmetries. Hence, when G is semisimple, all representatives of H0,n(s|d) can
be taken to be strictly gauge invariant except for the Chern-Simons forms in odd
spacetime dimensions. In particular, the antifields can then be removed from all
BRST-invariant counterterms and integrated composite operators by adding cohomologically trivial terms, and the gauge transformations are stable, i.e., they cannot
be deformed in a continuous and nontrivial manner. This result implies, in particular,
the structural stability of effective Yang-Mills theories in the sense of [117].
Comment. We add a comment on Chern-Simons forms which should also elucidate
a bit the distinction between case I and case II. Chern-Simons forms B0,n are Lorentzinvariant in n-dimensional spacetime and occur thus among the solutions both in case
I and in case II. However, these are not the only solutions constructible out of ChernSimons forms. For instance, in 4 dimensions there is the solution ω
0,4 = B0,3dx0 where
118

B0,3
is a Chern-Simons 3-form. This solution is not Lorentz-invariant and is thus
present only in case I but not in case II. Have we missed this solution? The answer
is “no” because it is equivalent to the solution I
4 = x0P(F) where P(F) = dB0,3
.
Namely we have B0,3dx0 = d(−x
0B0,3
) +x
0dB0,3
and thus indeed B0,3dx0 ∼ x
0P(F).
Note that in order to establish this equivalence it is essential that we work in the
space of local forms that may depend explicitly on the x
µ
.
The exceptional solutions W0,n. The existence of a solution W0,n requires a relation k
iNi = kAαPA(F)Θα at ghost number 1, cf. Eq. (11.27). The Ni with ghost number number 1 are linear combinations of terms (C
IFJ − CJFI
)P(F) where C
I
, C
J
,
F
I
, F
J are abelian and P(F) is some characteristic class. The Θα with ghost number
1 are the abelian ghosts, and the PA(F) are characteristic classes which are trivial in
the equivariant characteristic cohomology Hn
char(d, I). Hence, in order that a solution
W0,n exists, a nonvanishing linear combination of terms (C
IFJ − CJFI
)P(F) must
be equal to a linear combination of the PA(F)C
I
, where C
I
, C
J
, F
I
, F
J are abelian.
The gauge group must therefore contain at least two abelian factors and, additionally, there must be at least two different PA(F) containing abelian field strengths.
This is really a very special situation not met in practice (to our knowledge), which
must be included in the discussion because we allow here for general Lagrangians.
We illustrate it with a simple example:
n = 4, L =
X
2
I=1

−
1
4
F
I
µνF
µνI −
1
2
(∂µφ
I
)∂
µφI +
1
4
φ
I
ǫ
µνρσFI
µνF
2
ρσ
where F
I
µν = ∂µA
I
ν − ∂νA
I
µ are abelian field strengths and φ
1
and φ
2
are real
scalar fields. In this case we have {PA(F)} = {F
1F2
, F2F
2} with corresponding
{−I
3
A} = {⋆dφ1
, ⋆dφ2} and {KA} = {⋆φ∗
1
, ⋆φ∗
2
}. Furthermore we have one NΓ with
ghost number 1 given by ǫJIC
IFJF2 and corresponding b4
Γ
given by (1/2)ǫIJAIAJF
2
(ǫIJ = −ǫJI ). (11.33) gives now the following solution:
W0,4 = d
4x
X
2
I,J=1
ǫIJ [
1
4
ǫ
µνρσAI
µA
J
νF
2
ρσ + A
I
µ∂
µφJ − φ∗
IC
J
]. (12.4)
12.3 H1,n(s|d): Anomalies
We know turn to H1,n(s|d), i.e., to anomalies. The most general solution of the
consistency condition with ghost number 1 and form-degree n is
ω
1,n ∼
X
I:abelian
C
I
I
n
I + B
1,n + V1,n + W1,n
where:
1. I
n
I ∈ I, i.e., {I
n
I
} is a set of strictly gauge invariant n-forms.
119

2. When n is even, B1,n is a linear combination of the celebrated chiral anomalies
listed in Eq. (10.41), except for those which contain abelian ghosts (the chiral
anomalies with abelian ghosts are already included in P
I:abelian C
I
I
n
I
). When
n is odd, B1,n is a linear combination of the solutions (10.43) which exist only
when the gauge group contains at least two abelian factors.
3. V
1,n are linear combinations of the solutions V∆α (11.21) with ghost number 1
related to global symmetries; in order that V∆α has ghost number 1, the Θα
which appears in it must have ghost number 2 and must thus be a product of
two abelian ghosts. Hence, solutions V
1,n exist only if the gauge group contains
at least two abelian factors. They are given by
V
1,n =
X
I,J:abelian
λ
∆
IJ 
K∆C
ICJ + j∆(AICJ − AJCI
)

. (12.5)
Using (12.1), the antifield dependence of V
1,n can be made explicit, analogously
to (12.3).
4. A discussion of Eq. (11.27) similar to the one performed for W0,n shows that
the solutions W1,n are even more exceptional than their counterparts in ghost
number zero; they exist only in the following situation: the gauge group must
contain at least three abelian factors and, additionally, there must be at least
three different PA(F) containing abelian field strengths. An example is the
following:
n = 4, L =
X
3
I=1

−
1
4
F
I
µνF
µνI −
1
2
(∂µφ
I
)∂
µφI +
1
4
φ
I
ǫ
µνρσFI
µνF
3
ρσ
where F
I
µν = ∂µAIν − ∂νAIµ
are abelian field strengths, and φ
I are real scalar
fields. A solution W1,4is
W1,4 = d
4x
X
3
I,J,K=1
ǫIJK[
1
4
ǫ
µνρσCIAJ
µA
K
ν F
3
ρσ + C
IAJ
µ∂
µφK −
1
2
C
ICJ φ∗
K]. (12.6)
Nontriviality of the solutions. A solution P
I:abelian C
I
I
n
I + B1,n + V
1,n + W1,n
is only trivial when B1,n, V
1,n and W1,n all vanish and, additionally,
X
I:abelian
C
I
I
n
I ≈
X
I:abelian
C
I
dIn−1
I +
X
I,J:abelian
(C
IFJ − CJFI
)PIJ(F)
for some I
n−1
I ∈ I and some characteristic classes PIJ (F).
Semisimple gauge group. Note that all nontrivial solutions ω
1,n involve abelian
ghosts, except for the solutions B1,n in even dimensions. Hence, when the gauge
group is semisimple, the candidate gauge anomalies are exhausted by the well-known
nonabelian chiral anomalies in even dimensions. These live in the small algebra
120

and can be obtained from the characteristic classes living in two dimensions higher
through the Russian formula of section 10.6. Furthermore, these anomalies are in
finite number (independently of power counting arguments) and do not depend on
the specific form of the Lagrangian. For some groups, there may be none (“anomalysafe groups”), in which case the consistency condition implies absence of anomalies,
for any Lagrangian.
In 4 dimensions, B1,4is the non abelian gauge anomaly [17]:
B
1,4 = dIJKCI
d[A
J
dAK +
1
4
efLM
JA
KALAM], (12.7)
where dIJK is the general symmetric G-invariant tensor. Hence, the gauge group is
anomaly safe for any Lagrangian in 4 dimensions if there is no dIJK-tensor.
12.4 The cohomological groups Hg,n(s|d) with g > 1
The results for ghost numbers g > 1 are similiar to those for g = 0 and g = 1; one
gets
ω
g,n ∼ In αgΘαg + Bg,n + Vg,n + Wg,n
where {Θαg } is the subset of {Θα} containing those Θ’s with ghost number g. Of
course, this subset depends on the gauge group G. It depends both on G and on
the spacetime dimension which solutions are present for given g. For instance, for
G = SU(2) and n = 4, one has ω
2,4 ∼ V2,4
. The highest ghost number for which
nontrivial solutions exist is g = dim(G) because this is the ghost number of the
product of all θr(C). Antifield dependent solutions V
g,n exist up to ghost number
g = dim(G) − 1. As we have mentioned already several times, solutions Wg,n exist
only for exceptional Lagrangians.
12.5 Appendix 12.A: Gauge covariance of global symmetries
(12.1) and (12.2) can be achieved because the equations of motion are gauge covariant.
This is seen as follows. Consider an n-form I ∈ I which vanishes weakly, I ≈ 0. This
is equivalent to I = δKˆ for some n-form Kˆ . The equations of motion are gauge
covariant in the sense that one has δA∗µ
I = L
µ
I
(x, [F, ψ]D) and δψ∗
i = Li(x, [F, ψ]D)
where the L
µ
I
(x, [F, ψ]D) are in the adjoint representation of G and the Li(x, [F, ψ]D) in
the representation dual to the representation of the ψ
i
(cf. section 8.1). In particular,
δ is stable in the space of G-invariant functions finv(x, [F, ψ, A∗, ψ∗, C∗]D), i.e., it maps
this space into itself. We can thus choose
Kˆ = d
nx
h
A
∗µ
I QˆI
µ
(x, [F, ψ]D) + ψ
∗
i Qˆi
(x, [F, ψ]D)
+(DνA
∗µ
I
)QˆIν
µ
(x, [F, ψ]D) + (Dνψ
∗
i
)Qˆiν (x, [F, ψ]D) + . . .i
where Kˆ is G-invariant. Note that Kˆ contains in general covariant derivatives of
antifields. To deal with these terms, we write
Kˆ = d
nx [A
∗µ
I Q
I
µ + ψ
∗
i Q
i + DνRν
] ,
121

Q
I
µ = QˆIµ − DνQˆIνµ + . . . ,
Q
i = Qˆi − DνQˆiν + . . . ,
R
ν = A
∗µ
I QˆIν
µ + ψ
∗
i Qˆiν + . . . .
Since Rνis G-invariant, we have DνRν = ∂νRν and thus
Kˆ = K + dR ,
K = d
nx [A
∗µ
I Q
I
µ + ψ
∗
i Q
i
] ,
R = (−)
n 1
(n−1)! dxµ1
. . .dxµn−1ǫµ1...µn R
µn
.
Using this in I = δKˆ , we get
I + dδR = sK
because the G-invariance of K implies δK = sK.
(12.1) follows by setting I = −dj where j ∈ I is a conserved current (we have
dj = Dj ∈ I). Namely the above formula gives in this case d(j − δR) = −sK. Note
that j−δR is equivalent to j and gauge invariant (due to δR ≈ 0 and δR ∈ I). Hence
we can indeed choose the basis {j∆} of the inequivalent gauge invariant currents such
that dj∆ = −sK∆ with K∆ as in (12.1).
Now consider the equation P(F) ≈ dIn−1 with I
n−1 ∈ I. Setting I = P(F) −
dIn−1, the above formula gives P(F) − d(I
n−1 − δR) = sK. Hence, we can choose all
I
n−1
A
such that PA(F) = sKA + dIn−1
A with KA as in (12.2).
122

13 Free abelian gauge fields
13.1 Pecularities of free abelian gauge fields
We now compute the local BRST cohomology for a set of R abelian gauge fields with
a free Lagrangian of the Maxwell type,
L = −
1
4
X
R
I=1
F
I
µνF
µνI , FI
µν = ∂µA
I
ν − ∂νA
I
µ
. (13.1)
This question is relevant for determining the possible consistent interactions that can
be defined among massless vector particles, where both groups H0,n and H1,n play a
rˆole, as we shall discuss in subsection 13.3 below.
As we have already mentioned, theorem 11.1 does not hold for (13.1). The reason is that the characteristic cohomology group H
n−2
char (d, Ω) does not vanish in the
free model. Rather, by theorem 6.8, this cohomological group is represented in all
spacetime dimensions n > 2 by the Hodge-duals of the abelian curvature 2-forms
F
I = dAI
,
⋆ FI =
1
(n − 2)! 2 dxµ1
. . .dxµn−2ǫµ1...µn F
µn−1µnI
. (13.2)
This modifies the results for the form-degrees p = n − 1 and p = n as compared to
theorem 11.1, by allowing solutions of a new type. These solutions are precisely those
that appear in the non Abelian deformation of (13.1).
In contrast, the results for lower form-degrees remain valid as an inspection of the
proof of the theorem shows since one still has H
p
char(d, Ω) = δ
p
0R for p < n − 2.
The discussion of this section applies also to abelian gauge fields with selfcouplings involving the curvature only (like in the Born-Infeld Lagrangian), or in
the case of non-minimal interactions with matter through terms involving only the
field strength (e.g., Fµν ψγ¯ [µγ
ν]ψ, where ψ is a Dirac spinor). In that case, the matter fields do not transform under the abelian gauge symmetry so that the global
reducibility identities behind theorem 6.8 are still present.
13.2 Results
We shall now work out the modifications for form-degrees p = n − 1 and p = n,
assuming the spacetime dimension n to be greater than 2.
13.2.1 Results in form-degree p = n − 1
Let ω
n−1 be a cocycle of H∗,n−1
(s|d, Ω),
sωn−1 + dωn−2 = 0. (13.3)
The same arguments as in the proof of theorem 11.1 until Eq. (11.48) included yield
ω
n−2 = In−2αΘα where (i) In−2 α
is gauge-invariant and fulfills dIn−2 α ≈ 0; and
(ii) the Θα form a basis of polynomials in the undifferentiated ghosts (in the purely
123

abelian case each ghost polynomial is invariant; furthermore, Eq. (11.48) has no
solution Bn−2in the purely abelian case because the B’s cannot be lifted, see below).
The condition dIn−2 α ≈ 0 gives now I
n−2 α ≈ λα
I
⋆ FI + P
n−2α
(F) + dIn−3α where
the linear combination λ
α
I
⋆ FIof the ⋆FIcomes from H
n−2
char (d, Ω). It is here that
the extra characteristic cohomology enters and gives extra terms in I
n−2 α
compared
with Eq. (11.49). These extra terms fulfill
d ⋆ FI = −s ⋆ A∗I(13.4)
where ⋆A∗Iis the antifield dependent (n − 1)-form
⋆ A∗I =
1
(n − 1)! dxµ1
. . . dxµn−1ǫµ1...µn A
∗µn
J
δ
JI
. (13.5)
It is then straightforward to adapt Eqs. (11.50) through (11.53). This gives, instead
of Eq. (11.53),
ω
n−1 ∼ λα
