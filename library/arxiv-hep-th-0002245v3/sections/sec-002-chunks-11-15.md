---
doc_id: arxiv-hep-th-0002245v3
doc_title: "Local BRST cohomology in gauge theories"
section_id: sec-002-chunks-11-15
section_title: "chunk of 120 liness 11-15"
pages: 11-15
source_file: 0002245v3.pdf.txt
source_sha256: be719287c2bcfc85
toc_source: none (split by chunk of 120 lines, agent manual ingest)
text_source: supplied-text
doc_brief: "Local BRST cohomology in gauge theories — 21 sections: chunk of 120 liness 1-5; chunk of 120 liness 6-10; chunk of 120 liness 11-15"
---
. (2.50)
̺ is called a contracting homotopy for N with respect to S. Now, let a be S-closed.
One can expand a according to the N-degree, a =
P
k≥0
ak with Nak = kak. One
has Sak = 0 since [N, S] = 0. It is easy to show that the components of a with
k > 0 are all S-exact. Indeed, for k > 0 one has ak = (1/k)Nak = (1/k)(S̺ + ̺S)ak
18

and thus ak = Sbk with bk = (1/k)̺ak. Accordingly, a = a0 + S(
P
k>0
bk). Hence,
the ”non-minimal part” of an s-cocycle is always trivial. Furthermore, by analogous
arguments, an s-cocycle a is trivial if and only if its ”minimal part” a0 is trivial in
the minimal sector.
Similarly, if a is a solution of the consistency condition, Sa + dm = 0, one has
Sak + dmk = 0 and one gets, for k 6= 0, ak = Sbk + dnk with bk = (1/k)̺ak and
nk = (1/k)̺mk (thanks to [N, d] = 0, d̺ + ̺d = 0). Thus, the cohomology of S can
be non-trivial only in the space of function(al)s not involving the antighosts and the
auxiliary fields bI .
The same reasoning applies to the antifields C¯∗I and b
∗I
, which form also contractible pairs since
SC¯∗I = 0, Sb
∗I = −i C¯∗I
. (2.51)
The argument is actually quite general and constitutes one of our primary tools for
computing cohomologies. We shall make a frequent use of it in the report, whenever
we have a pair of independent variables (x, y) and a differential ∆ such that ∆x = y
and ∆y = 0, and the action of ∆ on the remaining variables does not involve x or y.
19

3 Outline of report
The calculation of the BRST cohomology is based on the decomposition of s into
δ + γ, on the computation of the individual cohomologies of δ and γ and on the
descent equations. Our approach follows [21, 23, 24], but we somewhat streamline
and systematize the developments of these papers by starting the calculation ab initio.
This enables one to make some shortcuts in the derivation of the results.
We start by recalling some useful properties of the exterior derivative d in the
algebra of local forms (section 4). In particular, we establish the important “algebraic
Poincar´e lemma” (theorem 4.2), which is also a tool repeatedly used in the whole
report.
We compute then H(δ) and H(δ|d) (sections 5 and 6, respectively). 0ne can
establish general properties of H(δ) and H(δ|d), independently of the model and
valid for other gauge theories such as gravity or supergravity. In particular, the
relationship between H(δ|d) and the (generalized) conservation laws is quite general,
although the detailed form of the conservation laws does depend of course on the
model. We have written section 6 with the desire to make these general features
explicit. We specialize then the analysis to gauge theories of the Yang-Mills type.
Within this set of theories (and on natural regularity and normality conditions on
the Lagrangian), the groups H(δ|d) are completely calculated, except Hn
1
(δ|d), which
is related to the global symmetries of the model and can be fully determined only
when the Lagrangian is specified.
In section 7, we establish the general link between H(s), H(δ) and H(γ) (respectively, H(s|d), H(δ|d) and H(γ|d)). The connection follows the line of “homological
perturbation theory” and applies also to generic field theories with a gauge freedom.
We compute next H(γ) (section 8). The calculation is tied to theories of the
Yang-Mills type but within this class of models, it does not depend on the form of
the Lagrangian since γ involves only the gauge transformations and not the detailed
dynamics. We first show that the calculation of H(γ) reduces to the problem of
computing the Lie algebra cohomology of the gauge group formulated in terms of the
curvature components, the matter fields, the antifields, and their covariant derivatives, and the undifferentiated ghosts. This is a well-known mathematical problem
whose general solution has been worked out long ago (for reductive Lie algebras).
Knowing the connection between H(δ), H(γ) and H(s) makes it easy to compute
H(s) from H(δ) and H(γ).
We then turn to the computation of H(s|d). The relevant mathematical tool
is that of the descent equations, which we first review (section 9). Equipped with
this tool, we calculate H(s|d) in all form and ghost degrees in a smaller algebra
involving only the forms C
I
, dCI, AI, dAI and their exterior products (section 10).
Although this problem is a sub-problem of the general calculation of H(s|d), it turns
out to be crucial for investigating solutions of the consistency condition sa + dm = 0
that “descend non trivially”. The general case (in the algebra of all local forms not
necessarily expressible as exterior products of C
I
, dCI, AI and dAI) is treated next
(section 11), paying due attention to the antifield dependence.
Because the developments in section 11 are rather involved, we discuss their phys20

ical implications in a separate section (section 12). The reader who is not interested
in the proofs but only in the results may skip section 11 and go directly to section 12.
We explain in particular there why the antifields can be removed from the general
solution of the consistency condition at ghost numbers zero (counterterms) and one
(anomalies) when the gauge group is semisimple. We also explain why the anomalies can be expressed solely in terms of C
I
, dCI, AI and dAIin the semisimple case
[61, 62, 101]. These features do not hold, however, when there are abelian factors or
for different values of the ghost number.
The case of a system of free abelian gauge fields, relevant to the construction
of consistent couplings among massless vector particles, has special features and is
therefore treated separately in section 13. We also illustrate the general results in
the case of pure Chern-Simons theory in three dimensions, where many solutions
disappear because the Yang-Mills curvature vanishes when the equations of motion
hold (section 14).
Finally, the last section reviews the literature on the calculation of the local BRST
cohomology H(s|d) for other local field theories with a gauge freedom.
21

4 Locality - Algebraic Poincar´e lemma: H(d)
Since locality is a fundamental ingredient in our approach, we introduce in this subsection the basic algebraic tools that allow one to deal with locality. The central idea
is to consider the “fields” φ
i and their partial derivatives of first and higher order as
independent coordinates of so-called jet-spaces. The approach is familiar from the
variational calculus where the fields and their partial derivatives are indeed treated as
independent variables when computing the derivatives ∂L/∂φi or ∂L/∂(∂µφ
i
) of the
Lagrangian L. Fields, in the usual sense of “functions of the space-time coordinates”,
emerge in this approach as sections of the corresponding jet-bundles.
What are the “fields” will depend on the context. In the case of gauge theories
of the Yang-Mills type, the “fields” φ
i may be the original classical fields AI
µ and ψ
i
,
or may be these fields plus the ghosts. In some other instances, they could be the
original fields plus the antifields, or the complete set of all variables introduced in the
introduction. The considerations of this section are quite general and do not depend
on any specific model or field content. So, we shall develop the argument without
committing ourselves to a definite set of variabes.
4.1 Local functions and jet-spaces
A local function f is a smooth function of the spacetime coordinates, the field variables
φ
i and a finite number of their derivatives, f = f(x, [φ]), where the notation [φ] means
dependence on φ
i
, φi
µ
, . . ., φi
(µ1...µk)
for some finite k (with φ
i
µ ≡ ∂µφ
i
, φ
i
(µ1...µk) ≡
∂(µ1. . .∂µk)φ
i
). A local function is thus a function on the “jet space of order k”
J
k
(E) = M × V
k
(for some k), where M is Minkowski (or Euclidean) spacetime
and where V
k
is the space with coordinates given by φ
i
, φi
µ
, . . ., φi
(µ1...µk)
– some of
which may be Grassmannian. The fields and their various derivatives are considered
as completely independent in J
k
(E) except that the various derivatives commute, so
that only the completely symmetric combinations are independent coordinates.
In particular, the jet space of order zero J
0
(E) ≡ E is coordinatized by x
µ and
φ
i
. A field history is a section s : M −→ E, given in coordinates by x 7−→ (x, φ(x)).
A section of E induces a section of J
k
(E), with φ
i
(µ1...µk)
|s = ∂
kφi
(x)/∂xµ1. . . ∂xµk .
Evaluation of a local function at a section yields a spacetime function. The independence of the derivatives reflects the fact that the only local function f(x, [φ]) which
is zero on all sections is the function f ≡ 0.
Because the order in the derivatives of the relevant functions is not always known
a priori, it is useful to introduce the infinite jet-bundle π
∞ : J∞(E) = M ×V∞ → M,
where coordinates on V
∞ are given by φi
, φi
µ
, φi
(µ1µ2)
, . . ..
In our case where spacetime is Minkowskian (or Euclidean) and the field manifold is homeomorphic to R
m (with m the number of independent real fields φi
,
i = 1, . . ., m), the jet-bundles are trivial and the use of bundle terminology may
appear a bit pedantic. However, this approach is crucial for dealing with more complicated situations in which the spacetime manifold and/or the field manifold is topologically non-trivial. Global aspects related to these features will not be discussed
22

here. They come over and above the local cohomologies analyzed in this report, which
must in any case be understood2. We refer to [174, 101, 25] for an analysis of BRST
cohomology taking into account some of these extra global features.
In the case of field theory, the local functions are usually polynomial in the derivatives. This restriction will turn out to be important in some of the next sections.
However, for the present purposes, it is not necessary. The theorems of this section
and the next are valid both in the space of polynomial local functions and in the
space of arbitrary smooth local functions. For this reason, we shall not restrict the
functional space of local functions at this stage.
4.2 Local functionals - Local p-forms
An important class of objects are local functionals. They are given by the integrals
over space-time of local n-forms evaluated at a section. An example is of course the
classical action.
Local p-forms are by definition exterior forms with coefficients that are local functions,
ω =
1
p!
dxµ1 ∧ . . . ∧ dxµp ωµ1...µp(x, [φ]). (4.1)
We shall drop the exterior product symbol ∧ in the sequel since no confusion can
arise.
Thus, local functionals evaluated at the section s take the form F(f, s) = R
M
ω|s
with ω the n-form ω = fdnx, where d
nx = dx0
· · · dxn−1. In the case of the action, f
is the Lagrangian density.
It is customary to identify local functionals with the formal expression R
M
ω prior
to evaluation.
4.3 Total and Euler-Lagrange derivatives
The total derivative ∂µ is the vector field defined on local functions by
∂µ =
∂
∂xµ
+ φ
i
µ
∂
∂φ + φ
i
(µν)
∂
∂φi
ν
+ . . . =
∂
∂xµ
+
X
k≥0
φ
i
(µν1...νk)
∂
∂φi
(ν1...νk)
, (4.2)
where for convenience, we define the index (ν1 . . .νk) to be absent for k = 0. These
vector fields commute, [∂µ, ∂ν] = 0. Note that ∂µφ = φµ, ∂µ∂νφ = φµν etc... Furthermore, evaluation at a section and differentiation commute as well:
(∂µf)|s =
∂
∂xµ
(f|s). (4.3)
The Euler-Lagrange derivative δ
δφi
is defined on a local function f by
δf
δφi
=
∂f
∂φi
− ∂µ
∂f
∂φi
µ
+ . . . =
X
k≥0
(−)
k
∂(µ1...µk)
∂f
∂φi
(µ1...µk)
, (4.4)
2Our considerations are furthermore sufficient for the purposes of perturbative quantum field
theory.
23

where ∂(µ1...µk) = ∂µ1
. . .∂µk.
4.4 Relation between local functionals and local functions
A familiar property of total derivatives ∂µj
µ
is that they have vanishing EulerLagrange derivatives. The converse is also true. In fact, one has
Theorem 4.1 (i) A local function is a total derivative iff it has vanishing EulerLagrange derivatives with respect to all fields,
f = ∂µj
µ ⇔
δf
δφi
= 0 ∀ φ
i
. (4.5)
(ii) Two local functionals F, G agree for all sections s, F(f, s) = G(g, s) iff their
integrands differ by a total derivative, f = g + ∂µj
µ
, for some local functions j
µ
,
whose boundary integral vanishes, H
∂M j = 0.
Proof: (i) Let
N =
X
k≥0
φ
i
(µ1...µk)
∂
∂φi
(µ1...µk)
.
We start from the identity
f(x, [φ]) − f(x, 0) = Z 1
0
dλ d
dλf(x, [λφ]) = Z 1
0
dλ
λ
[Nf](x, [λφ]). (4.6)
Using integrations by parts and f(x, 0) = ∂µk
µ
(x) (which holds as a consequence of
the standard Poincar´e lemma for R
n
), one gets
f(x, [φ]) = ∂µj
µ +
Z 1
0
dλ
λ
[φ
i
δf
δφi
](x, [λφ]). (4.7)
for some local functions j
µ
. Thus, δf/δφi = 0 ∀i implies f = ∂µj
µ
. Evidently, j
µ
is
polynomial whenever f is.
Conversely, we have
[
∂
∂φi
(µ1...µk)
, ∂ν ] = δ
µ1
(ν
· · · δ
µk
λk−1)
∂
∂φi
(λ1...λk−1)
. (4.8)
[For k = 0: [∂/∂φi, ∂ν] = 0.] This gives
X
k≥0
(−)
k
∂(µ1...µk)
∂(∂ν j
ν
)
∂φi
(µ1...µk)
=
X
k≥0
(−)
k
∂(µ1...µkν)
∂jν
∂φi
(µ1...µk)
+
X
k≥1
(−)
k
∂(νλ1...λk−1)
∂jν
∂φi
(λ1...λk−1)
= 0. (4.9)
24

(ii) That two local functionals whose integrands differ by a total derivative with
vanishing boundary integral agree for all sections s follows from (4.3) and Stokes theorem. Conversely, F(f, s) = G(g, s) for all s, implies I =
R
M
d
nx (f −g)|φi(x)+εηi(x) = 0
for all ε. Thus, for sections η
i
(x) which vanish with a sufficient number of their
derivatives at ∂M, using integrations by parts and (4.3), one gets 0 = d
dε |ǫ=0I =
R
M
d
nx ηi
(x)
δ(f−g)
δφi
|φi(x), which implies δ(f−g)
δφi = 0 for all φ
i and concludes the proof
by using (i).
Remarks:
(i) The first part of this theorem can be reformulated as the statement that “terms
in a classical Lagrangian give no contributions to the classical equations of motion
iff they are total derivatives”. It is crucial to work in jet space for this statement
to be true since the Poincar´e lemma for the standard De Rham cohomology in R
n
implies that any function of x can be written as a total derivative. Thus, if we
were to consider na¨ıvely the Lagrangian L as a function of the spacetime coordinates
(L = L(x)), we would get an apparent contradiction, since on the one hand the
Euler-Lagrange equations are in general not empty while on the other hand L can be
written as a total derivative in x-space. The point is of course that L would not be
given in general by the total derivative of a local vector density.
(ii) The theorem leads to the following view on local functionals, put forward in
explicit terms in [114]: local functionals can be identified with equivalence classes
of local functions modulo total derivatives. This is legitimate whenever the surface
terms can be neglected or are not under focus. This is the case in the physical
situations described in the introduction (e.g. in renormalization theory, the classical
fields in the effective action Γ are in fact sources yielding 1-particle irreducible Green
functions. They can be assumed to be of compact support in that context). In the
remainder of the report, we always use this identification.
4.5 Algebraic Poincar´e lemma - H(d)
Let Ω be the algebra of local forms. The exterior (also called horizontal) differential
in Ω is defined by d = dxµ∂µ with ∂µ given by formula (4.2).
The derivative d satisfies d
2 = 0 because the dxµ anticommute while the ∂µ
commute. The complex (Ω, d) is called the horizontal complex. Its elements, the
local forms, are also called the horizontal forms, or just the “forms”. The p-forms ω
p
satisfying dωp = 0 are called closed, or cocycles (of d), the ones given by ω
p = dωp−1
,
which are necessarily closed, are called exact or coboundaries (of d). The cohomology
group H(d, Ω) is defined to be the space of equivalence classes of cocycles modulo
coboundaries, [ω
p
] ∈ Hp(d, Ω) if dωp = 0 with ω
p ∼ ωp + dωp−1
.
Integrands of local functionals are local n-forms. A local n-form ω
n = dnxf
is exact, ω
n = dωn−1
(with ω
n−1 a local (n − 1)-form), if and only if f is a total
derivative; one has
d
nxf = dωn−1 ⇔ f = ∂µjµ ⇔
δf
δφi
= 0 ∀ φ
i
(4.10)
25

where the first equivalence holds with ω
n−1 = −
1
(n−1)!ǫµν1...νn−1 dxν1
. . .dxνn−1 j
µ
and
the second one holds by theorem 4.1. Due to dωn = 0, theorem 4.1 can thus be
reformulated as the statement that local functionals are described by Hn(d, Ω), and
that Hn(d, Ω) is given by the equivalence classes [ω
n
] having identical Euler-Lagrange
derivatives, ω
n = fdnx ∼ ω′n = f′dnx if δ
δφi (f − f
′
) = 0. An important result is the
following on the cohomology of d in lower form degrees.
Theorem 4.2 The cohomology of d in form degree strictly smaller than n is exhausted by the constants in form degree 0,
0 < p < n : dωp = 0 ⇔ ω
p = dωp−1
;
p = 0 : dω0 = 0 ⇔ ω
0 = constant . (4.11)
Theorem 4.1 (part (i)) and theorem 4.2, which give the cohomology of d in the
algebra of local forms, are usually collectively referred to as the “algebraic Poincar´e
lemma”. The proof below applies to the case of a polynomial dependence on derivatives. Proofs covering the smooth case can be found in the literature cited at the end
of this section.
Proof: As in (4.6), we have the decomposition ω(x, dx, [φ]) = ω0 + ˜ω, where ω0 =
ω(x, dx, 0) and ˜ω(x, dx, [φ]) = R 1
0
dλ
λ
[Nω](x, dx, [λφ]).
The condition dω = 0 then implies separately dxµ ∂
∂xµ ω0 = 0 and dω˜(x, dx, [φ]) = 0
because d is homogeneous of degree zero in λ and commutes with N.
Defining ρ
′ = xν ∂
∂dxν , we have {dxµ ∂∂xµ , ρ′} = x
µ ∂
∂xµ + dxν ∂∂dxν . Using a homotopy
formula analogous to (4.6) for the variables x
µ
, dxµ, we get ω0(x, dx, 0) = ω(0, 0, 0) +
d
R 1
0
dλ
λ
[ρ
′ω0](λx, λdx, 0), which is the standard Poincar´e lemma.
Let t
ν =
P
k≥0
kδν
(µ1
δ
λ1
µ2
. . .δλk−1
µk)
φ
i
(λ1...λk−1)
∂
∂φi
(µ1...µk)
. Then
[t
ν
, ∂µ] = δ
ν
µN. (4.12)
If one defines D+νω˜ =
R 1
0
dλ
λ
[t
νω˜](x, dx, [λφ]), one gets
[D
+ν
, ∂µ]˜ω = δ
ν
µω, ˜ (4.13)
because ∂µ is homogeneous of degree 0 in λ. With ρ = D+ν ∂
∂dxν , one has
{d, ρ}ω˜ = [D
+ν
∂ν − dxµ
∂
∂dxµ
]˜ω = [∂νD
+ν + (n − dxµ
∂
∂dxµ
)]˜ω. (4.14)
Let α = n − p, for p < n. Apply the previous relation to a d-closed p-form ˜ω
p
to get
dω˜
p = 0 ⇒ ω˜p = d
ρ
α
ω˜
p −
1
α
∂νD
+νω˜p
. (4.15)
We want to use this formula recursively. In order to do so, we need some relations
for the operators Pm = ∂ν1. . .∂νmD+ν1
. . .D+νm where, by definition P0 = 1. (4.13)
implies [P1, d]˜ω = dω˜ and P1Pmω˜ = [Pm+1 +mPm]˜ω. The latter allows one to express
26

Pm in terms of P1: Pmω˜ = Πm−1
l=0 (P1 − l)˜ω. If ˜ω is closed, it follows that dPmω˜ = 0.
Together with (4.14) (applied to a p-form Pmω˜
p
