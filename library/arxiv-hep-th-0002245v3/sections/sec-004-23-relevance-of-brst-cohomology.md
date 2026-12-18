---
doc_id: arxiv-hep-th-0002245v3
doc_title: "arXiv:hep-th/0002245v3 13 Nov 2000"
section_id: sec-004-23-relevance-of-brst-cohomology
section_title: "Relevance of BRST cohomology"
section_number: 2.3
pages: 9-14
source_pdf: 0002245v3.pdf
source_sha256: 5ee9e6cfdd557a06
toc_source: inferred
---
As stated above, the BRST symmetry provides an extremely eﬃc ient tool for inves-
tigating many aspects of a gauge theory. We review in this sub section the contexts
in which it is useful. We shall only list the physical questio ns connected with BRST
cohomological groups without making explicitly the connec tion here. This connection
can be found in the references listed in the course of the disc ussion. [Some comments
on the link between the BRST symmetry and perturbative renor malization are sur-
veyed – very brieﬂy – in appendix 2.A below to indicate the con nection with the
gauge-ﬁxed formulation in which these questions arose ﬁrst .]
A crucial feature of the BRST diﬀerential s is that it is a diﬀerential, i.e., it
squares to zero,
s2 = 0. (2.14)
In Yang-Mills type theories (and in other gauge theories for whichs =δ +γ) this is
equivalent to the fact that δ and γ are diﬀerentials that anticommute,
δ2 = 0, δγ +γδ = 0, γ2 = 0. (2.15)
The BRST cohomology is deﬁned as follows. First, the BRST coc ycles A are
objects that are “BRST -closed”, i.e., in the kernel of s,
sA = 0. (2.16)
Because s squares to zero, the BRST-coboundaries, i.e., the objects t hat are BRST-
exact (in the image of s) are automatically closed,
A =sB ⇒ sA = 0. (2.17)
The BRST-cohomology is deﬁned as the quotient space Ker s/Ims,
H(s) = Kers
Ims. (2.18)
An element in H(s) is an equivalence class of BRST-cocycles, where two BRST-
cocycles are identiﬁed if they diﬀer by a BRST-coboundary. O ne deﬁnes similarly
H(δ) and H(γ).
One can consider the BRST cohomology in the space of local fun ctions or in the
space of local functionals. In the ﬁrst instance, the “cocha ins” are local functions,
i.e., are functions of the ﬁelds, the ghosts, the antiﬁelds a nd a ﬁnite number of their
derivatives. In the second instance, the cochains are local functionals i.e., integrals of
local volume-forms, A =
∫
a,a =fd nx, where f is a local function in the above sense
(n denotes the spacetime dimension). When rewritten in terms o f the integrands
(see subsection 4.4), the BRST cocycle and coboundary condi tions s
∫
a = 0 and∫
a =s
∫
b become respectively
sa +dm = 0 (cocycle condition) , (2.19)
a =sb +dn (coboundary condition), (2.20)
for some local ( n − 1)-forms m and n. For this reason, we shall reserve the notation
H(s) for the BRST cohomology in the space of local functions and d enote by H(s|d)
the BRST cohomology in the space of local functionals. So H(s|d) is deﬁned by (2.19)
and (2.20), while H(s) is deﬁned by
sa = 0 (cocycle condition) , (2.21)
a =sb (coboundary condition). (2.22)
In both cases, a and b (and m,n ) are local forms.
One may of course ﬁx the ghost number and consider cochains wi th deﬁnite
ghost number. At ghost number j, the corresponding groups are denoted H j(s)
andH j,n(s|d) respectively, where in the latter instance the cochains ha ve form-degree
equal to the spacetime dimension n. The calculation of H j,n(s|d) is more complicated
than that of H j(s) because one must allow for the possibility to integrate by p arts.
It is useful to consider the problem deﬁned by (2.19), (2.20) for other values p of the
form-degree. The corresponding cohomology groups are deno ted by H j,p(s|d).
Both cohomologies H(s) and H(s|d) capture important physical information
about the system. The reason that the BRST symmetry is import ant at the quantum
level is that the standard method for quantizing a gauge theo ry begins with ﬁxing the
gauge. The BRST symmetry and its cohomology become then subs titutes for gauge
invariance, which would be otherwise obscure. The realizat ion that BRST theory
is also useful at the classical level is more recent. We start by listing the quantum
questions for which the local BRST cohomology is relevant (p oints 1 though 4 below).
We then list the classical ones (points 5 and 6).
1. Gauge anomalies: H 1,n(s|d).
Before even considering whether a quantum gauge ﬁeld theory is renormaliz-
able, one must check whether the gauge symmetry is anomaly-f ree. Indeed,
quantum violations of the classical gauge symmetry presuma bly spoil unitarity
and probably render the quantum theory inconsistent. As sho wn in [45, 46, 47],
gauge anomalies A =
∫
a are ghost number one local functionals constrained
by the cocycle condition sA = 0, i.e.,
sa +dm = 0, (2.23)
which is the BRST generalization of the Wess-Zumino consist ency condition
[227]. Furthermore, trivial solutions can be removed by add ing local countert-
erms to the action. Thus, the cohomology group H 1,n(s|d) characterizes com-
pletely the form of the non trivial gauge anomalies. Once H 1,n(s|d) is known,
only the coeﬃcients of the candidate anomalies need to be det ermined.
The computation of H 1,n(s|d) was started in [89, 192, 55, 193, 234, 235, 40,
201, 41, 174, 96, 97, 13, 14] and completed in the antiﬁeld-in dependent case in
[61, 63, 62, 92, 101]. Some aspects of solutions with antiﬁel ds included have
been discussed in [47, 88, 11, 12, 65] ; the general solution w as worked out more
recently in [21, 23, 24].
2. Renormalization of Yang-Mills gauge models: H 0,n(s|d).
Yang-Mills theory in four dimensions is power-counting ren ormalizable [145,
146, 147, 148]. However, if one includes interactions of hig her mass dimen-
sions, or considers the Yang-Mills Lagrangian in higher spa cetime dimensions,
one loses power-counting renormalizability. To consisten tly deal with these
theories, the eﬀective theory viewpoint is necessary [222] (for recent reviews,
see [184, 115, 155, 175, 180]). The question arises then as to whether these
theories are renormalizable in the “modern sense”, i.e., wh ether the gauge
symmetry constrains the divergences suﬃciently, so that th ese can be ab-
sorbed by gauge-invariant counterterms at each order of per turbation the-
ory [119, 223, 224, 225]. This is necessary for dealing meani ngfully with
loops – and not just tree diagrams. This question can again be formulated
in terms of BRST cohomology. Indeed, the divergences and cou nterterms
are constrained by the cocycle condition (2.23) but this tim e at ghost num-
ber zero; and trivial solutions can be absorbed through ﬁeld redeﬁnitions
[231, 45, 46, 47, 87, 210, 217, 218, 219, 167, 7, 8, 224].
Thus it is H 0,n(s|d) that controls the counterterms. The question raised above
can be translated, in cohomological terms, as to whether the most general
solution of the consistency condition sa +dm = 0 at ghost number zero can
be written as a =hd nx +sb +dn where h is a local function which is oﬀ-shell
gauge invariant up to a total derivative. The complete answe r to this question,
which is aﬃrmative when the gauge-group is semi-simple, has been worked out
recently [21, 23, 24].
3. Renormalization of composite, gauge-invariant operato rs: H 0(s) and H 0,n(s|d).
The renormalization of composite gauge-invariant operato rs arises in the anal-
ysis of the operator product expansion, relevant, in partic ular, to deep inelastic
scattering. In the mid-seventies, it was conjectured that g auge-invariant opera-
tors can only mix, upon renormalization, with gauge-invari ant operators or with
gauge-variant operators which vanish in physical matrix el ements [156, 157, 158]
(see also [86, 90]).
As established also there, the conjecture is equivalent to p roving that in each
BRST cohomological class at ghost number zero, one can choos e a representa-
tive that is strictly gauge-invariant. For local operators involving the variables
and their derivatives (at a given, unspeciﬁed, point) up to s ome ﬁnite order, the
relevant cohomology is H 0(s). The problem is to show that the most general
solution of sa = 0 at ghost number zero is of the form a = I +sb, where I is
an invariant function of the curvatures F I
µν, the ﬁelds ψi and a ﬁnite number
of their covariant derivatives. For operators of low mass di mension, the prob-
lem involves a small number of possible composite ﬁelds and c an be analyzed
rather directly. However, power counting becomes a less con straining tool for
operators of high mass dimension, since the number of compos ite ﬁelds with the
appropriate dimensions proliferates as the dimension incr eases. One must use
cohomological techniques that do not rely on power counting . The conjecture
turns out to be correct and was proved ﬁrst (in four spacetime dimensions) in
[152]. The proof was streamlined in [135] using the above cru cial decomposition
ofs intoδ +γ. Further information on this topic may be found in [77]. Rece nt
applications are given in [78, 129].
In the same way, the cohomological group H 0,n(s|d) controls the renormaliza-
tion of integrated gauge-invariant operators
∫
dnx O(x), or, as one also says,
operators at zero momentum. As mentioned above, its complet e resolution has
only been given recently [21, 23, 24].
4. Anomalies for gauge invariant operators: H 1(s) and H 1,n(s|d).
The question of mixing of gauge invariant operators as discu ssed in the previous
paragraph may be obstructed by anomalies if a non gauge invar iant regulariza-
tion and renormalization scheme is or has to be used [91]. To l owest order, these
anomalies are ghost number 1 local functions a and have to satisfy the consis-
tency condition sa = 0. BRST-exact anomalies are trivial because they can be
absorbed through the addition of non BRST invariant operato rs, which com-
pensate for the non invariance of the scheme. This means that the cohomology
constraining these obstructions is H 1(s). Similarly, the group H 1,n(s|d) controls
the anomalies in the renormalization of integrated gauge in variant composite
operators [91].
5. Generalized conservation laws - “Characteristic cohomo logy” and BRST coho-
mology in negative ghost number
The previous considerations were quantum. The BRST cohomol ogy captures
also important classical information about the system. For instance, it has
been proved in [23] that the BRST cohomology at negative ghos t number is
isomorphic to the so-called “characteristic cohomology” [ 214, 215, 72], which
generalizes the familiar notion of (non-trivial) conserve d currents. A conserved
current can be deﬁned (in Hodge dual terms) as an ( n − 1)-form that is d-closed
modulo the equations of motion,
dj ≈ 0 (2.24)
where ≈ means “equal when the equations of motion hold”. One says tha t
a conserved current is (mathematically) trivial when it is o n-shell equal to an
exact form (see e.g. [178]),
j ≈dm, (2.25)
wherem is a local form. The characteristic cohomology in form degree n−1 is by
deﬁnition the quotient space of conserved currents by trivi al ones. The charac-
teristic cohomology in arbitrary form degree is deﬁned by th e same equations,
taken at the relevant form degrees. The characteristic coho mology in form-
degree n − 2 plays a rˆ ole in the concept of “charge without charge” [177 , 211].
The exact correspondence between the BRST cohomology and th e characteristic
cohomology is as follows [23]: the characteristic cohomolo gy H n−k
char in form-
degreen−k is isomorphic to the BRST cohomology H −k,n(s|d) in ghost number
−k and maximum form-degree n.1 Cocycles of the cohomology H −k,n(s|d)
involve necessarily the antiﬁelds since these are the only v ariables with negative
ghost number.
The reformulation of the characteristic cohomology in term s of BRST coho-
mology is particularly useful in form degree <n − 1, where it has yielded new
results leading to a complete calculation of H n−k
char for k >1. It is also useful in
form-degreen − 1, where it enables one to work out the explicit form of all the
conserved currents that are not gauge-invariant (and canno t be invariantized
by adding trivial terms) [22]. The calculation of the gauge- invariant currents
is more complicated and depends on the speciﬁc choice of the L agrangian, con-
trary to the characteristic cohomology in lower form-degre e.
6. Consistent interactions: H 0,n(s0|d),H 1,n(s0|d) - Uniqueness of Yang-Mills cubic
vertex
Is is generally believed that the only way to make a set of mass less vector ﬁelds
consistently interact is through the Yang-Mills construction - apart from interac-
tions that do not deform the abelian gauge transformations a nd involve only the
abelian curvatures or abelian Chern-Simons terms. Partial proofs of this result
exist [9, 220, 20] but these always make implicitly some rest rictive assumptions
1The isomorphism assumes the De Rham cohomology of the spacet ime manifold to be trivial.
Otherwise, the statement needs to be reﬁned along the lines o f [100]. A proof of the isomorphism is
given in sections 6 and 7.
on the number of derivatives involved in the coupling or the p olynomial degree
of the interaction. In fact, a counterexample exists in thre e spacetime dimen-
sions, which generalizes the Freedman-Townsend model for t wo-forms in four
dimensions [111, 3, 4].
The problem of constructing consistent (local) interactio ns for a gauge ﬁeld
theory has been formulated in general terms in [50]. It turns out that this
formulation has in fact a natural interpretation in terms of deformation theory
and involves the computation of the free BRST cohomologies H 0,n(s0|d) and
H 1,n(s0|d)[19] (see also [118, 190, 137]), where s0 is the free BRST diﬀerential.
The BRST point of view systematizes the search for consisten t interactions and
the demonstration of their uniqueness up to ﬁeld redeﬁnitio ns.
We present in this report complete results on H k(s). We also provide, for a
very general class of Lagrangians, a complete description o f the cohomological groups
H(s|d) in terms of the non trivial conserved currents that the mode l may have. So,
all these cohomology groups are known once all the global sym metries of the theory
have been determined – a problem that depends on the Lagrangi an. Furthermore,
we show that the cocycles in the cohomological groups H 0,n(s|d) (counterterms) and
H 1,n(s|d) (anomalies) may be chosen not to involve the conserved curr ents when the
Yang-Mills gauge group has no abelian factor (in contrast to the groups H g,n(s|d) for
other values of g). So, in this case, we can also work out completely H 0,n(s|d) and
H 1,n(s|d), without specifying L. We also present complete results for H −k,n(s|d) (with
k >1) as well as partial results for H −1,n(s|d). Finally, we establish the uniqueness
of the Yang-Mills cubic vertex in four spacetime dimensions , using a result of Torre
[203].
