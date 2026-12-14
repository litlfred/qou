---
doc_id: arxiv-hep-th-0002245v3
doc_title: "Local BRST cohomology in gauge theories"
section_id: sec-005-chunks-26-30
section_title: "chunk of 120 liness 26-30"
pages: 26-30
source_file: 0002245v3.pdf.txt
source_sha256: be719287c2bcfc85
toc_source: none (split by chunk of 120 lines, agent manual ingest)
text_source: supplied-text
doc_brief: "Local BRST cohomology in gauge theories — 21 sections: chunk of 120 liness 1-5; chunk of 120 liness 6-10; chunk of 120 liness 11-15"
---
0
(d|δ)/∧
n−k
R.
The results on the groups H
p
k
(δ|d) are summarized in the table below. The first
row contains the characteristic cohomology groups H
n−p
char while F(Σ) corresponds to
the local functionals defined on the stationary surface, i.e., the equivalence classes of
n-forms depending on the original fields alone, where two such forms are identified if
they differ, on the stationary surface, by a d-exact n-form, ω
n
0 ∼ ω
n
0 +dηn−10 +δηn1
. The
characteristic cohomology group H0
char, in particular, contains the functions that are
constant when the equations of motion hold. All the cohomology groups Hi
i
(δ|d) along
the principal diagonal are isomorphic to H0
char/R; those along the parallel diagonals
are isomorphic among themselves. The unwritten groups H
p
k
(δ|d) with k > n all
vanish.
40

k\p 0 1 2 . . . . . . n − 2 n − 1 n
0 H0
char/R H1char H2char H
n−2
char H
n−1
char F(Σ)
1 0 H0
char/R H2
1 H
n−2
1 H
n−1
1 Hn1
2 0 0 H0
char/R H
n−2
2 H
n−1
2 Hn2
.
.
.
.
.
.
n − 2 0 0 0 H0
char/R H
n−1
n−2 Hnn−2
n − 1 0 0 0 0 H0
char/R Hn
n−1
n 0 0 0 0 0 H0
char/R
6.3 Ghosts and H(δ|d)
So far, we have not taken the ghosts into account in the calculation of the homology of
δ modulo d (the ghosts are denoted by C
α
; in Yang-Mills theories one has C
α ≡ CI
).
These are easy to treat since they are not constrained by the equations of motion.
As we have seen, δ acts trivially on them, δCα = 0, and they do not occur in the
δ-transformation of any antifield. Let NC be the counting operator for the ghosts
and their derivatives, NC =
P
n≥0 C
α
(µ1...µn)
∂/∂Cα
(µ1...µn)
. This counting operator is of
course the pure ghost number. The vector space of local forms is the direct sum of
the vector space of forms with zero pure ghost number (= forms which do not depend
on the C
α
(µ1...µn)
) and the vector space of forms that vanish when one puts the ghosts
and their derivatives equal to zero, Ω∗ = Ω∗
NC =0 ⊕ Ω
∗
NC >0
. In fact, Ω∗
NC >0
is itself the
direct sum of the vector spaces of forms with pure ghost number one, two, etc. Since
[NC, δ] = 0, δ(Ω∗
NC =0) is included in Ω∗NC =0 and δ(Ω∗NC >0
) is included in Ω∗
NC >0
.
Theorem 6.3 The cohomology of δ modulo d in form degree n and positive antifield
number vanishes for forms in Ω
∗
NC >0
, Hn
k
(δ|d, Ω
∗
NC>0
) = 0 for k ≥ 1.
Proof: Let ωk = d
nx ak, with k ≥ 1, be a cycle of Hn
k
(δ|d, Ω
∗
NC>0
), δak + ∂µk
µ = 0.
Because of theorem 4.1, δ
δCα δak = 0. Since δ does not involve the ghosts, this implies
δ(
δ
δCα ak) = 0. Theorem 5.1 then yields
δak
δCα
= δbα k+1. (6.20)
Now, by an argument similar to the one that leads to the homotopy formula (4.7),
one finds that ak satisfies
ak(ξ, [C]) − ak(ξ, 0) = ∂µk
µ +
Z 1
0
dλ
λ
[C
α
δak
δCα
](ξ, [λCβ]) (6.21)
where ξ stands for x, the antifields, and all the fields but the ghosts. The second
term in the left-hand side of (6.21) is zero when ak belongs to Ω∗
NC >0
. Using this
41

information and (6.20) in (6.21), together with [δ, Cα
] = 0, one finally gets that
ak = δbk+1 + ∂µk
µ
for some bk+1, kµ.
Using that the isomorphisms of theorem 6.2 remain valid when the ghosts are
included in Ω∗
NC >0
(because they are only based on the algebraic Poincar´e lemma and
on the vanishing homology of δ in all positive antifield numbers), we have
Corollary 6.1 The cohomology groups H
p
k
(δ|d, Ω
∗
NC>0
) and H
n−k
0
(d|δ, Ω
∗
NC>0
) vanish
for all k ≥ 1.
Note that the constant forms do not appear in H
n−k
0
(d|δ, Ω
∗
NC>0
), even if one
considers forms with no explicit x-dependence. This is because the constant forms
do not belong to Ω∗
NC >0
.
To summarize, any mod-d δ-closed form can be decomposed as a sum of terms
of definite pure ghost number, ω =
P
l ω
l
, where ω
l has pure ghost number l. Each
component ω
l
is δ-closed modulo d. According to the above discussion, it is then
necessarily δ-exact modulo d, unless l = 0.
6.4 General results on H(δ|d)
6.4.1 Cauchy order
In order to get additional vanishing theorems on Hn
k
(δ|d), we need more information
on the detailed structure of the theory.
An inspection of the split of the field variables in Eqs. (5.4) through (5.15) shows
that for the Dirac and Klein-Gordon field, the set of independent variables {yA} is
closed under spatial differentiation: ∂µyA ⊂ {yB} for µ = 1, . . .n − 1, while there
are yA such that ∂0yA involves za. For the standard Yang-Mills and Chern-Simons
theories, we have ∂µyA ⊂ {yB} for µ = 2, . . .n − 1, while there are yA such that ∂0yA
or ∂1yA involves za.
We define the Cauchy order of a theory to be the minimum value of q such that
the space of local functions f(y) is stable under ∂µ for µ = q, q + 1, . . ., n − 1 (or,
equivalently, ∂µyA = fµA(y) for all A and all µ = q, . . ., n − 1 where fµA(y) are
local functions which can be expressed solely in terms of the yA). The minimum is
taken over all sets of space-time coordinates and all choices of {yA}. The Dirac and
Klein-Gordon theories are of Cauchy order one, while Chern-Simons and Yang-Mills
theories are of Cauchy order two. The Lagrangian of the standard model defines
therefore a theory of Cauchy order two.
The usefulness of the concept of Cauchy order lies in the following theorem.
Theorem 6.4 For theories of Cauchy order q, the characteristic cohomology is trivial
for all form-degrees p = 1, . . ., n − q − 1:
H
p
0
(d|δ) = δ
p
0 R for p < n − q.
Equivalently, among all cohomological groups Hn
k
(δ|d) only those with k ≤ q may
possibly be nontrivial.
42

The proof of the theorem is given in the appendix 6.B.
In particular, for Klein-Gordon or Dirac theory, only H
n−1
0
(d|δ) ≃ Hn
1
(δ|d) may be
nonvanishing (standard conserved currents), while for Yang-Mills or Chern-Simons
theory, there can be in addition a nonvanishing H
n−2
0
(d|δ) ≃ Hn
2
(δ|d). We shall
strengthen this result by showing that this latter group is in fact zero unless there
are free abelian factors.
Remark: The results on Hn
k
(δ|d) in theorem 6.4 hold in the space of forms with or
without an explicit coordinate dependence. By contrast, the results on the characteristic cohomology hold only in the space of x-dependent forms. If one restricts the
forms to have no explicit x-dependence, there is additional cohomology: the constant
forms encountered above are nontrivial even if one uses the field equations.
6.4.2 Linearizable theories
Let N = Nφ + Nφ∗ + NC∗ , where Nφ =
P
l≥0
φ
i
(λ1...λl)
∂
∂φi
(λ1...λl)
(and similarly for the
other fields), i.e., N is the counting operator for the fields, the antifields and their
derivatives. Decompose the Lagrangian L and the reducibility functions R
+i(µ1...µl)
α
according to the N-degree, L =
P
n≥2 L
(n)
, R
+i(µ1...µl)
α =
P
n≥0
(R
+i(µ1...µl)
α )
(n)
, δ = P
n≥0
δ
(n)
. So, L
(2) is quadratic in the fields and their derivatives, L(3) is cubic etc,
while δ
(0) preserves the polynomial degree, δ(1) increases it by one unit, etc. We say
that a gauge theory can be linearized if the cohomology of δ
(0) (i) is trivial for all
positive antifield numbers and (ii) is in antifield number 0 given by the equivalence
classes of local forms modulo forms vanishing on the surface in the jet space defined
by the linearized equations of motion ∂µ1...µk
δL(2)
δφj = 0. This just means that the field
independent (R
+i(µ1...µl)
α )
(0) provide an irreducible generating set of Noether identities
for the linearized theory.
The Lagrangian of the standard model is clearly linearizable since its quadratic
piece is the sum of the Lagrangians for free Klein-Gordon, Dirac and U(1) gauge
fields. Pure Chern-Simons theory in three dimensions is linearizable too, and so are
effective field theories sketched in Section 5.3.
One may view the condition of linearizability as a regularity condition on the
Lagrangian, which is not necessarily fulfilled by all conceivable Lagrangians of the
Yang-Mills type, although it is fulfilled in the cases met in practice in the usual
physical models. An example of a non-linearizable theory is pure Chern-Simons
theory in (2k +1) dimensions with k > 1. The lowest order piece of the Lagrangian is
of order (k + 1) and so L
(2) = 0 when k > 1. The zero Lagrangian has a much bigger
gauge symmetry than the Yang-Mills gauge symmetry. The non-linearizability of pure
Chern-Simons theory in (2k + 1) dimensions (k > 1) explains some of its pathologies.
[By changing the “background” from zero to a non-vanishing one, one may try to
improve on this, but the issue will not be addressed here].
43

Theorem 6.5 For irreducible linear gauge theories, (i) Hn
k
(δ|d) = 0 for k ≥ 3, (ii)
if NC∗ ω
n
2 = 0, then δωn2 + dωn−1
1 = 0 implies ω
n
2 = δηn3 + dηn−1
2 and (iii) if ω
n
1 ≈ 0,
then δωn
1 + dωn−10 = 0 implies ω
n
1 = δηn2 + dηn−11
.
For irreducible linearizable gauge theories, the above results hold in the space of
forms with coefficients that are formal power series in the fields, the antifields and
their derivatives.
The proof is given in the appendix 6.B.
The theorem settles the case of effective field theories where the natural setting
is the space of formal power series. In order to go beyond this and to make sure that
the power series stop and are thus in fact local forms in the case of theories with a
local Lagrangian, an additional condition is needed.
6.4.3 Control of locality. Normal theories
For theorem 6.5 to be valid in the space of local forms, we need more information on
how the derivatives appear in the Lagrangian. Let N∂ be the counting operator of
P
the derivatives of the fields and antifields, N∂ = N∂φ + N∂φ∗ + N∂C∗ , where N∂φ =
k
kφi
(λ1...λk)
∂
∂φi
(λ1...λk)
and similarly for the antifields. The equations of motions Li = 0
are partial differential equations of order ri and gauge transformations involve a
maximum of ¯lα derivatives (¯lα = 1 for theories of the Yang-Mills type). We define
A =
X
k≥0
h
ri φ
∗
i(λ1...λk)
∂
∂φ∗
i(λ1...λk)
+ mαC
∗
α(λ1...λk)
∂
∂C∗
α(λ1...λk)
i
where mα = ¯lα + maxi,l,(ν1...νl){ri + n∂φ(R
+i(ν1...νl)
α )} with n∂φ(R
+i(ν1...νl)
α ) the largest
eigenvalue of N∂φ contained in R
+i(ν1...νl)
α . In standard, pure Yang-Mills theory, A
reads explicitly
A =
X
k≥0
h
2A
∗µ
I(λ1...λk)
∂
∂A∗µ
I(λ1...λk)
+ 3C
∗
I(λ1...λk)
∂
∂C∗
I(λ1...λk)
i
, (6.22)
since the equations of motion are of second order. For pure Chern-Simons theory in
three dimensions, A is
A =
X
k≥0
h
A
∗µ
I(λ1...λk)
∂
∂A∗µ
I(λ1...λk)
+ 2C
∗
I(λ1...λk)
∂
∂C∗
I(λ1...λk)
i
, (6.23)
since the equations of motion are now of first order.
The degree K = N∂ + A is such that [K, ∂µ] = [N∂, ∂µ] = ∂µ and
[K, δ] = X
k≥0
h
∂(µ1...µk)[(N∂φ − ri)Li]
∂
∂φ∗
i(µ1...µk)
+∂(µ1...µk)[
¯X
lα
l≥0
(N∂φ + ri + l − mα)R
+i(ν1...νl)
α φ
∗
i(ν1...νl)
]
∂
∂C∗
α(µ1...µk)
i
. (6.24)
44

It follows that δ =
P
t
δ
t
, [K, δt] = tδt with t ≤ 0. For a linearizable theory, we
have now two degrees: the degree of homogeneity in the fields, antifields and their
derivatives, for which δ has only nonnegative eigenvalues and the K degree, for which
δ has only nonpositive eigenvalues.
A linearizable theory is called a normal theory if the homology of δ
(0),0
is trivial in
positive antifield number. Let us define furthermore δ
int,t := P
n≥1
δ
(n),t. Examples
of normal theories are (i) pure Chern-Simons theory in three dimensions, (ii) pure
Yang-Mills theory; (iii) standard model. For instance, in the first case, δ
(0),0
reduces
to the Koszul-Tate differential of the U(1)dim(G) Chern-Simons theory, while in the
second case, it reduces to the Koszul-Tate differential for a set of free Maxwell fields.
For these free theories, we have seen that theorem 5.1 holds, and thus, indeed, we
have “normality” of the full theory.
Theorem 6.6 For normal theories, the results of theorem 6.5 extend to the space of
forms with coefficients that are polynomials in the differentiated fields, the antifields
and their derivatives and power series in the undifferentiated fields. Furthermore, if
δ
int,0 = 0, they extend to the space of polynomials in the fields, the antifields and their
derivatives.
The proof is given in the appendix 6.B.
The condition in the last part of this theorem is fulfilled by the Lagrangian of pure
Chern-Simons theory, pure Yang-Mills theory or the standard model, because the
interaction terms in the Lagrangian of those theories contain less derivatives than the
quadratic terms. Thus theorem 6.6 holds in full in these cases. The condition would
not be fulfilled if the theory contained for instance the local function exp(∂µ∂
µφ/k).
We thus see that normal, local theories and effective theories have the same properties from the point of view of the cohomology groups H(δ|d). For this reason, the
terminology “normal theories” will cover both cases in the sequel.
Remark. Part (iii) of theorems 6.5, 6.6 means that global symmetries with onshell vanishing characteristics are necessarily trivial global symmetries in the sense
of lemma 6.1. In particular, in the absence of non trivial Noether identities, weakly
vanishing global symmetries are necessarily related to antisymmetric combinations of
the equations of motions through integrations by parts.
6.4.4 Global reducibility identities and Hn
2
(δ|d)
We define a “global reducibility identity” by a collection of local functions f
α
such
that they give a gauge transformation δfφ
i
as in Eq. (6.10) which is at the same
time an on-shell trivial gauge symmetry δMφ
i as in Eqs. (6.8). Explicitly a global
reducibility identity requires thus
X¯lα
l=0
R
i(µ1...µl)
α ∂(µ1...µl)f
α = −
X
k,m≥0
(−)
k
∂(µ1...µk)[Mj(ν1...νm)i(µ1...µk)∂(ν1...νm)Lj] (6.25)
45

for some local functions Mj(ν1...νm)i(µ1...µk) with the antisymmetry property (6.9). Note
that this is a stronger condition than just requiring that the transformations δfφ
i
vanish on-shell.
A global reducibility identity is defined to be trivial if all f
α vanish on-shell,
f
α ≈ 0, because fα ≈ 0 implies δfφi = −δM φi
for some δM φ
i
. This is seen as follows:
f
α ≈ 0 means fα = δgα
1
for some g
α
1
and implies φ
∗
i
δfφ
i = δ(C∗
α
δgα
1
) + ∂µ( )µ =
−δ[(δC∗
α
)g
α
1
] + ∂µ( )µ; taking now the Euler-Lagrange derivative with respect to φ
∗
i
yields indeed δfφ
i = −δM φi because (δC∗
α
)g
α
1
is quadratic in the φ
∗
i(µ1...µm)
.
The space of nontrivial global reducibility identities is defined to be the space of
equivalence classes of global reducibility identities modulo trivial ones.
Theorem 6.7 In normal theories, Hn
2
(δ|d) is isomorphic to the space of non trivial
global reducibility identities.
Proof: Every cycle of Hn
2
(δ|d) can be assumed to be of the form d
nxa2 with
a2 = C
∗
αf
α + M2 + ∂µ( )µ
, where M2 =
1
2
P
n,m≥0
φ
∗
j(ν1...νn)
φ
∗
i(µ1...µm)Mj(ν1...νn)i(µ1...µm)
such that (6.9) holds (indeed, all derivatives can be removed from C
∗
α by subtracting
a total derivative from a2; the antisymmetry of the M’s follows from the odd grading
of the φ
∗
i
). Taking the Euler-Lagrange derivative of the cycle condition with respect
to φ
∗
i
gives (6.25). Conversely, multiplying (6.25) by φ
∗
i
and integrating by parts
