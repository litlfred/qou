---
doc_id: arxiv-hep-th-0002245v3
doc_title: "Local BRST cohomology in gauge theories"
section_id: sec-001-chunks-6-10
section_title: "chunk of 120 liness 6-10"
pages: 6-10
source_file: 0002245v3.pdf.txt
source_sha256: be719287c2bcfc85
toc_source: none (split by chunk of 120 lines, agent manual ingest)
text_source: supplied-text
doc_brief: "Local BRST cohomology in gauge theories — 21 sections: chunk of 120 liness 1-5; chunk of 120 liness 6-10; chunk of 120 liness 11-15"
---
about the system. The reason that the BRST symmetry is important at the quantum
level is that the standard method for quantizing a gauge theory begins with fixing the
gauge. The BRST symmetry and its cohomology become then substitutes for gauge
invariance, which would be otherwise obscure. The realization that BRST theory
is also useful at the classical level is more recent. We start by listing the quantum
questions for which the local BRST cohomology is relevant (points 1 though 4 below).
We then list the classical ones (points 5 and 6).
9

1. Gauge anomalies: H1,n(s|d).
Before even considering whether a quantum gauge field theory is renormalizable, one must check whether the gauge symmetry is anomaly-free. Indeed,
quantum violations of the classical gauge symmetry presumably spoil unitarity
and probably render the quantum theory inconsistent. As shown in [45, 46, 47],
gauge anomalies A =
R
a are ghost number one local functionals constrained
by the cocycle condition sA = 0, i.e.,
sa + dm = 0, (2.23)
which is the BRST generalization of the Wess-Zumino consistency condition
[227]. Furthermore, trivial solutions can be removed by adding local counterterms to the action. Thus, the cohomology group H1,n(s|d) characterizes completely the form of the non trivial gauge anomalies. Once H1,n(s|d) is known,
only the coefficients of the candidate anomalies need to be determined.
The computation of H1,n(s|d) was started in [89, 192, 55, 193, 234, 235, 40,
201, 41, 174, 96, 97, 13, 14] and completed in the antifield-independent case in
[61, 63, 62, 92, 101]. Some aspects of solutions with antifields included have
been discussed in [47, 88, 11, 12, 65] ; the general solution was worked out more
recently in [21, 23, 24].
2. Renormalization of Yang-Mills gauge models: H0,n(s|d).
Yang-Mills theory in four dimensions is power-counting renormalizable [145,
146, 147, 148]. However, if one includes interactions of higher mass dimensions, or considers the Yang-Mills Lagrangian in higher spacetime dimensions,
one loses power-counting renormalizability. To consistently deal with these
theories, the effective theory viewpoint is necessary [222] (for recent reviews,
see [184, 115, 155, 175, 180]). The question arises then as to whether these
theories are renormalizable in the “modern sense”, i.e., whether the gauge
symmetry constrains the divergences sufficiently, so that these can be absorbed by gauge-invariant counterterms at each order of perturbation theory [119, 223, 224, 225]. This is necessary for dealing meaningfully with
loops – and not just tree diagrams. This question can again be formulated
in terms of BRST cohomology. Indeed, the divergences and counterterms
are constrained by the cocycle condition (2.23) but this time at ghost number zero; and trivial solutions can be absorbed through field redefinitions
[231, 45, 46, 47, 87, 210, 217, 218, 219, 167, 7, 8, 224].
Thus it is H0,n(s|d) that controls the counterterms. The question raised above
can be translated, in cohomological terms, as to whether the most general
solution of the consistency condition sa + dm = 0 at ghost number zero can
be written as a = h dnx + sb + dn where h is a local function which is off-shell
gauge invariant up to a total derivative. The complete answer to this question,
which is affirmative when the gauge-group is semi-simple, has been worked out
recently [21, 23, 24].
10

3. Renormalization of composite, gauge-invariant operators: H0
(s) and H0,n(s|d).
The renormalization of composite gauge-invariant operators arises in the analysis of the operator product expansion, relevant, in particular, to deep inelastic
scattering. In the mid-seventies, it was conjectured that gauge-invariant operators can only mix, upon renormalization, with gauge-invariant operators or with
gauge-variant operators which vanish in physical matrix elements [156, 157, 158]
(see also [86, 90]).
As established also there, the conjecture is equivalent to proving that in each
BRST cohomological class at ghost number zero, one can choose a representative that is strictly gauge-invariant. For local operators involving the variables
and their derivatives (at a given, unspecified, point) up to some finite order, the
relevant cohomology is H0(s). The problem is to show that the most general
solution of sa = 0 at ghost number zero is of the form a = I + sb, where I is
an invariant function of the curvatures F
I
µν , the fields ψ
i and a finite number
of their covariant derivatives. For operators of low mass dimension, the problem involves a small number of possible composite fields and can be analyzed
rather directly. However, power counting becomes a less constraining tool for
operators of high mass dimension, since the number of composite fields with the
appropriate dimensions proliferates as the dimension increases. One must use
cohomological techniques that do not rely on power counting. The conjecture
turns out to be correct and was proved first (in four spacetime dimensions) in
[152]. The proof was streamlined in [135] using the above crucial decomposition
of s into δ + γ. Further information on this topic may be found in [77]. Recent
applications are given in [78, 129].
In the same way, the cohomological group H0,n(s|d) controls the renormalization of integrated gauge-invariant operators R
d
nx O(x), or, as one also says,
operators at zero momentum. As mentioned above, its complete resolution has
only been given recently [21, 23, 24].
4. Anomalies for gauge invariant operators: H1(s) and H1,n(s|d).
The question of mixing of gauge invariant operators as discussed in the previous
paragraph may be obstructed by anomalies if a non gauge invariant regularization and renormalization scheme is or has to be used [91]. To lowest order, these
anomalies are ghost number 1 local functions a and have to satisfy the consistency condition sa = 0. BRST-exact anomalies are trivial because they can be
absorbed through the addition of non BRST invariant operators, which compensate for the non invariance of the scheme. This means that the cohomology
constraining these obstructions is H1(s). Similarly, the group H1,n(s|d) controls
the anomalies in the renormalization of integrated gauge invariant composite
operators [91].
5. Generalized conservation laws - “Characteristic cohomology” and BRST cohomology in negative ghost number
11

The previous considerations were quantum. The BRST cohomology captures
also important classical information about the system. For instance, it has
been proved in [23] that the BRST cohomology at negative ghost number is
isomorphic to the so-called “characteristic cohomology” [214, 215, 72], which
generalizes the familiar notion of (non-trivial) conserved currents. A conserved
current can be defined (in Hodge dual terms) as an (n−1)-form that is d-closed
modulo the equations of motion,
dj ≈ 0 (2.24)
where ≈ means “equal when the equations of motion hold”. One says that
a conserved current is (mathematically) trivial when it is on-shell equal to an
exact form (see e.g. [178]),
j ≈ dm, (2.25)
where m is a local form. The characteristic cohomology in form degree n−1 is by
definition the quotient space of conserved currents by trivial ones. The characteristic cohomology in arbitrary form degree is defined by the same equations,
taken at the relevant form degrees. The characteristic cohomology in formdegree n − 2 plays a rˆole in the concept of “charge without charge” [177, 211].
The exact correspondence between the BRST cohomology and the characteristic
cohomology is as follows [23]: the characteristic cohomology H
n−k
char in formdegree n−k is isomorphic to the BRST cohomology H−k,n(s|d) in ghost number
−k and maximum form-degree n.
1 Cocycles of the cohomology H−k,n(s|d)
involve necessarily the antifields since these are the only variables with negative
ghost number.
The reformulation of the characteristic cohomology in terms of BRST cohomology is particularly useful in form degree < n − 1, where it has yielded new
results leading to a complete calculation of H
n−k
char for k > 1. It is also useful in
form-degree n − 1, where it enables one to work out the explicit form of all the
conserved currents that are not gauge-invariant (and cannot be invariantized
by adding trivial terms) [22]. The calculation of the gauge-invariant currents
is more complicated and depends on the specific choice of the Lagrangian, contrary to the characteristic cohomology in lower form-degree.
6. Consistent interactions: H0,n(s0|d), H1,n(s0|d) - Uniqueness of Yang-Mills cubic
vertex
Is is generally believed that the only way to make a set of massless vector fields
consistently interact is through the Yang-Mills construction - apart from interactions that do not deform the abelian gauge transformations and involve only the
abelian curvatures or abelian Chern-Simons terms. Partial proofs of this result
exist [9, 220, 20] but these always make implicitly some restrictive assumptions
1The isomorphism assumes the De Rham cohomology of the spacetime manifold to be trivial.
Otherwise, the statement needs to be refined along the lines of [100]. A proof of the isomorphism is
given in sections 6 and 7.
12

on the number of derivatives involved in the coupling or the polynomial degree
of the interaction. In fact, a counterexample exists in three spacetime dimensions, which generalizes the Freedman-Townsend model for two-forms in four
dimensions [111, 3, 4].
The problem of constructing consistent (local) interactions for a gauge field
theory has been formulated in general terms in [50]. It turns out that this
formulation has in fact a natural interpretation in terms of deformation theory
and involves the computation of the free BRST cohomologies H0,n(s0|d) and
H1,n(s0|d)[19] (see also [118, 190, 137]), where s0 is the free BRST differential.
The BRST point of view systematizes the search for consistent interactions and
the demonstration of their uniqueness up to field redefinitions.
We present in this report complete results on Hk(s). We also provide, for a
very general class of Lagrangians, a complete description of the cohomological groups
H(s|d) in terms of the non trivial conserved currents that the model may have. So,
all these cohomology groups are known once all the global symmetries of the theory
have been determined – a problem that depends on the Lagrangian. Furthermore,
we show that the cocycles in the cohomological groups H0,n(s|d) (counterterms) and
H1,n(s|d) (anomalies) may be chosen not to involve the conserved currents when the
Yang-Mills gauge group has no abelian factor (in contrast to the groups Hg,n(s|d) for
other values of g). So, in this case, we can also work out completely H0,n(s|d) and
H1,n(s|d), without specifying L. We also present complete results for H−k,n(s|d) (with
k > 1) as well as partial results for H−1,n(s|d). Finally, we establish the uniqueness
of the Yang-Mills cubic vertex in four spacetime dimensions, using a result of Torre
[203].
2.4 Cohomology and antifields
The cohomological investigation of the BRST symmetry was initiated as early as in
the seminal papers [45, 46, 47], which gave birth to the modern algebraic approach
to the renormalization of gauge theories (for a recent monograph on the subject,
see [182]; see also [181, 54, 103, 120]). Many results on the antifield-independent
cohomology were established in the following fifteen years. However, the antifielddependent case remained largely unsolved and almost not treated at all although
a complete answer to the physical questions listed above requires one to tackle the
BRST cohomology without a priori restrictions on the antifield dependence.
In order to deal efficiently with the antifields in the BRST cohomology, a new
qualitative ingredient is necessary. This new ingredient is the understanding that
the antifields are algebraically associated with the equations of motion in a welldefined fashion, which is in fact quite standard in cohomology theory. With this
novel interpretation of the antifields, new progress could be made and previous open
conjectures could be proved.
Thus, while the original point of view on the antifields (sources coupled to the
BRST variations of the fields [45, 46, 47, 231, 232]) is useful for the purposes of
renormalization theory, the complementary interpretation in terms of equations of
13

motion is quite crucial for cohomological calculations. Because this interpretation of
the antifields, related to the so-called “Koszul-Tate complex”, plays a central rˆole in
our approach, we shall devote two entire sections to explaining it (sections 5 and 6).
The relevant interpretation of the antifields originates from work on the Hamiltonian formulation of the BRST symmetry, developed by the Fradkin school
[107, 108, 109, 27, 110, 31], where a similar interpretation can be given for the momenta conjugate to the ghosts [130, 99, 176, 71, 131, 105, 189]. The reference [105]
deals in particular with the case of reducible constraints, which is the closest to the
Lagrangian case from the algebraic point of view. The extension of the work on
the Hamiltonian Koszul-Tate complex to the antifield formalism was carried out in
[106, 132]. Locality was analyzed in [133].
What enabled one to identify the Koszul-Tate differential as a key building block
was the attempt to generalize the BRST construction to more general settings, in
which the algebra of the gauge transformations closes only “on-shell”. In that case,
it is crucial to introduce the Koszul-Tate differential from the outset; the BRST
differential is then given by s = δ + γ + “more”, where “more” involves derivations
of higher antifield number. Such a generalization was first uncovered in the case of
supergravity [154, 191]. The construction was then systematized in [83, 212] and
given its present form in [28, 30, 33]. However, even when the algebra closes off-shell,
the Koszul-Tate differential is a key ingredient for cohomological purposes.
2.5 Further comments
The antifield formalism is extremely rich and we shall exclusively be concerned here
with its cohomological aspects in the context of local gauge theories. So, many of
its properties (meaning of antibracket and geometric interpretation of the master
equation [228], anti-BRST symmetry with antifields [34], quantum master equation
and its regularization [32, 204, 149, 202]) will not be addressed. A review with the
emphasis on the algebraic interpretation of the antifields used here is [134]. Other
reviews are [205, 206, 117].
It would be impossible - and out of place - to list here all references dealing with
one aspect or the other of the antifield formalism; we shall thus quote only some papers
from the last years which appear to be representative of the general trends. These
are [35, 159, 1, 122, 123] (geometric aspects of the antifield formalism), [199, 116, 37]
(Sp(2)-formalism), [36] (quantum antibrackets), [51] (higher antibrackets). We are
fully aware that this list is incomplete but we hope that the interested reader can
work her/his way through the literature from these references.
Finally, a monograph dealing with aspects of anomalies complementary to those
discussed here is [52].
2.6 Appendix 2.A: Gauge-fixing and antighosts
The BRST differential as we have introduced it is manifestly gauge-independent since
nowhere in the definitions did we ever fix the gauge. That this is the relevant differential for the classical questions described above (classical deformations of the
14

action, conservation laws) has been established in [19, 23]. Perhaps less obvious is
the fact that this is also the relevant differential for the quantum questions. Indeed,
the BRST differential is usually introduced in the quantum context only after the
gauge has been fixed and one may wonder what is the connection between the above
definitions and the more usual ones.
A related aspect is that we have not included the antighosts. There is in fact a
good reason for this, because these do not enter the cohomology: they only occur
through “trivial” terms because, as one says, they are in the contractible part of the
algebra [194].
To explain both issues, we first recall the usual derivation of the BRST symmetry.
First, one fixes the gauge through gauge conditions
F
I = 0, (2.26)
where the F
I
involve the gauge potential, the matter fields and their derivatives.
For instance, one may take F
I = ∂µAI
µ
(Lorentz gauge). Next, one writes down the
gauge-fixed action
SF = S
inv + Sgf + Sghost (2.27)
where S
inv =
R
d
nx L is the original gauge-invariant action, Sgf is the gauge-fixing
term
S
gf =
Z
d
nx bI (FI +
1
2
b
I
) (2.28)
and S
ghost is the ghost action,
S
ghost = −i
Z
d
nx

DµC
J
δ(C¯
IF
I
)
δAJ
µ
− e CJ T
i
Jjψ
j
δ(C¯
IF
I
)
δψi

. (2.29)
The b
I
’s are known as the auxiliary fields, while the C¯
I are the antighosts. We take
both the ghosts and the antighosts to be real.
The gauge-fixed action is invariant under the BRST symmetry σAI
µ = DµC
I
,
σψi = −eCIT
i
Ijψ
j
, σCI = (1/2)efKJ
IC
JCK, σC¯
I = ibI and σbI = 0. This follows
from the gauge-invariance of the original action as well as from σ
2 = 0. σ coincides
with s on AI
µ
, ψ
i and CI but we use a different letter to avoid confusion. One can
view the auxiliary fields b
I as the ghosts for the (abelian) gauge shift symmetry
C¯
I → C¯I + ǫI under which the original Lagrangian is of course invariant since it does
not depend on the antighosts.
To derive the Ward-Slavnov-Taylor identities associated with the original gauge
symmetry and this additional shift symmetry, one introduces sources for the BRST
variations of all the variables, including the antighosts and the auxiliary b
I
-fields.
This yields
S
total = Sinv + Sgf + Sghost + Ssources (2.30)
with
S
sources = −
Z
d
nx (σAI
µK
µ
I + σψiKi + σCILI + ibIMI
) (2.31)
15

where K
µ
I
, Ki, LI and MI are respectively the sources for the BRST variations of
AI
µ
, ψi, C
I and C¯
I . We shall also denote by NI
the sources associated with bI .
The antighosts C¯
I , the auxiliary fields bI and their sources define the “non-minimal
sector”.
The action S
total fulfills the identity
(S
total, Stotal) = 0 (2.32)
where the “antibracket” ( , ) is defined by declaring the sources to be conjugate to
the corresponding fields, i.e.,
(A
I
µ
(x), Kν
J
(y)) = δ
I
J
δ
ν
µ
δ
n
(x − y), (C
I
(x), LJ (y)) = δ
I
J
δ
n
(x − y) etc. (2.33)
The generating functional Γ of the one-particle irreducible proper vertices coincides
with S
total to zeroth order in ~,
Γ = S
total + ~Γ(1) + O(~2
). (2.34)
The perturbative quantum problem is to prove that the renormalized finite Γ,
obtained through the addition of counterterms of higher orders in ~ to S
total , obeys
the same identity,
(Γ, Γ) = 0 (2.35)
These are the Ward-Slavnov-Taylor identities (written in Zinn-Justin form) associated
with the original gauge symmetry and the antighost shift symmetry. The problem
involves two aspects: anomalies and stability.
General theorems [172, 163, 164] guarantee that to lowest order in ~, the breaking
∆k of the Ward identity,
(Γ, Γ) = ~
k∆k + O(~k+1), (2.36)
is a local functional. The identity (Γ,(Γ, Γ)) = 0, then gives the lowest order consistency condition
S∆k = 0, (2.37)
where S is the so-called (linearized) Slavnov operator, S · = (S
total
, ·) which fulfills
S
2 = 0 because of (2.32). Trivial anomalies of the form SΣk can be absorbed through
the addition of finite counterterms, so that, in the absence of non trivial anomalies,
(2.35) can be fulfilled to that order. Hence, non trivial anomalies are constrained by
the cohomology of S in ghost number 1.
The remaining counterterms Sk of that order must satisfy
SSk = 0, (2.38)
in order to preserve the Ward identity to that order. Solutions of the form
S(something) can be removed through field redefinitions or a change of the gauge
conditions. The question of stability in the minimal, physical, sector is the question
whether any non trivial solution of this equation can be brought back to the form
S
inv by redefinitions of the coupling constants and field redefinitions. Thus, it is the
cohomology of S in ghost number 0 which is relevant for the analysis of stability.
16

As it has been defined, S acts also on the sources and depends on the gauge-fixing.
However, the gauge conditions can be completely absorbed through a redefinition of
the antifields
A
∗µ
I = K
µ
I +
δΨ
δAI
µ
, (2.39)
ψ
∗
i = Ki +
δΨ
δψi
, (2.40)
C¯∗I = MI +
δΨ
δC¯
I
, (2.41)
C
∗
I = LI +
δΨ
δCI
, (2.42)
b
∗I = NI +
δΨ
δbI
, (2.43)
where, in our case, Ψ is given by
Ψ = i C¯
I (F
I +
1
2
b
I
). (2.44)
This change of variables does not affect the antibracket (”canonical transformation
generated by Ψ”). In terms of the new variables, S
total becomes
S
total = Sinv −
Z
d
nx
h
(sAI
µ
)A
∗µ
I + (sψi
)ψ
∗
i + (sCI
)C
∗
I
i
+ S
NonMin (2.45)
where the non-minimal part is just
S
NonMin = −i
Z
d
nx bI C¯∗I
(2.46)
The Slavnov operator becomes then
S = s + i Zd
nx
h
bI (x)
δ
δC¯
I (x)
− C¯∗I(x)
δ
δb∗I(x)
i
(2.47)
where here, s acts on the variables AI
µ
, ψ
i
, C
I of the “minimal sector” and on their
antifields A
∗µ
I
, ψ
∗
i
, C
∗
I
and takes exactly the form given in (2.8), while the remaining
piece is contractible and does not contribute to the cohomology (see appendix B).
Thus, H(S) and H(s) are isomorphic, as are H(S|d) and H(s|d): any cocycle of S
may be assumed not to depend on the variables C¯
I , C¯∗I
, b
∗I and bI of the “nonminimal sector” and is then a cocycle of s. Furthermore, for chains depending on the
variables of the minimal sector only, s-coboundaries and S-coboundaries coincide.
Hence, the cohomological problems indeed reduce to computing H(s) and H(s|d).
Remarks:
(i) Whereas the choice made above to introduce sources also for the antighosts C¯
I
and the auxiliary b
I fields is motivated by the desire to have a symmetrical description
of fields and sources with respect to the antibracket (2.33) and a BRST transformation
17

that is canonically generated on all the variables, other authors prefer to introduce
sources for the BRST variations of the variables AI
µ
, ψi and C
I only. In that approach,
the final BRST differential in the physical sector is the same as above, but the non
minimal sector is smaller and consists only of C¯
I and b
I
.
(ii) In the case of standard Yang-Mills theories in four dimensions, one may wonder whether one has stability of the complete action (2.30) not only in the relevant,
physical sector but also in the gauge-fixing sector, i.e., whether linear gauges are
stable. Stability of linear gauges can be established by imposing legitimate auxiliary
conditions. In the formalism where the antighosts and auxiliary fields have no antifields, these auxiliary conditions are the gauge condition and the ghost equation,
fixing the dependence of Γ on b
I and C¯
I respectively. The same result can be recovered in the approach with antifields for the antighosts and the auxiliary fields.
The dependence of Γ on the variables of the non minimal sector is now fixed by the
same ghost equation as before, while the gauge condition is modified through the
additional term −iC¯∗
I
b
I
. In addition, one imposes: δΓ/δC¯∗
I = −ib
I and δΓ/δb∗
I = 0.
(iii) One considers sometimes a different cohomology, the so-called gauge-fixed
BRST cohomology, in which there is no antifield and the equations of motion of the
gauge-fixed theory are freely used. This cohomology is particularly relevant to the
”quantum Noether method” for gauge-theories [150, 151]. The connection between
the BRST cohomology discussed here and the gauge-fixed cohomology is studied in
[136, 26], where it is shown that they are isomorphic under appropriate conditions
which are explicitly stated.
2.7 Appendix 2.B: Contractible pairs
We show here that the antighosts and the auxiliary fields do not contribute to the
cohomology of S. This is because C¯
I and bI form “contractible pairs”,
SC¯
I = i bI , SbI = 0, (2.48)
and furthermore, the S-transformations of the other variables do not involve C¯
I or
bI . We shall repeatedly meet the concept of “contractible pairs” in this work.
Let N be the operator counting C¯
I and bI and their derivatives,
N = C¯
I
∂
∂C¯
I
+ bI
∂
∂bI
+
X
t>0
h
∂µ1...µtC¯
I
∂
∂(∂µ1...µtC¯
I )
+ ∂µ1...µtbI
∂
∂(∂µ1...µtbI )
i
. (2.49)
One has [N, S] = 0 and in fact N = S̺ + ̺S with
̺ = −i C¯
I
∂
∂bI
− i
X
t>0
∂µ1...µtC¯
I
∂
∂(∂µ1...µtbI )
