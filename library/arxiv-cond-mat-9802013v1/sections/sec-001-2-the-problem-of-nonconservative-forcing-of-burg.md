---
doc_id: arxiv-cond-mat-9802013v1
doc_title: "arXiv:cond-mat/9802013v1 2 Feb 1998"
section_id: sec-001-2-the-problem-of-nonconservative-forcing-of-burg
section_title: "The problem of nonconservative forcing of Burgers velocity ﬁelds"
section_number: 2
pages: 9-13
source_pdf: arxiv-cond-mat-9802013v1.pdf
source_sha256: cbb27d7fcb803604
toc_source: inferred
---
ers velocity ﬁelds
By embedding the Burgers equation in the Schr¨ odinger’s interpolation framework,
we could consistently handle random transport that is governed by gradient velocity
ﬁelds and gradient-type external conservative forces. The nat ural question at this
point is how to incorporate the the non-gradient (rotational for e xample) velocity
ﬁelds and especially the nonconservative forces. This question may be addressed
without reservations only in the context of the forced Burgers eq uation. Recall that
the Hopf-Cole transformation is applicable only in case of gradient ve locity ﬁelds.
Moreover, the involved Schr¨ odinger’s interpolation framework extends the issue to
the domain of nonequilibrium random phenomena, where standard Sm oluchowski
diﬀusions, [32], are normally discussed in the case of conservative fo rce ﬁelds (and
drifts in consequence).
Remark: Strikingly, an investigation of typical nonconservative e.g. electromag-
netically forced diﬀusions has not been much pursued in the literatur e, although an
issue of deriving the Smoluchowski-Kramers equation (and possibly its large friction
limit) from the Langevin-type equation for the charged Brownian particle in the gen-
eral electromagnetic ﬁeld has been relegated in Ref. [50], Chap. 6.1 t o the status
of the innocent-looking exercise (sic !). On the other hand, the diﬀu sion of realistic
charges in dilute ionic solutions creates a number of additional diﬃculties due to the
apparent Hall mobility in terms of mean currents induced by the elect ric ﬁeld (once
assumed to act upon the system), see e.g. [51, 52] and [53]. In conn ection with the
electromagnetic forcing of diﬀusing charges, the gradient ﬁeld ass umption imposes
a severe limitation if we account for typical (nonzero circulation) fe atures of the
classical motion due to the Lorentz force, with or without the rand om perturbation
component. The purely electric forcing is simpler to handle, since it ha s a deﬁnite
gradient ﬁeld realisation, see e.g. [54] for a recent discussion of rela ted issues. The
major obstacle with respect to our previous (Section 1) discussion is that, if we wish
to regard either the force ⃗F , (8), (12), or drifts ⃗b, ⃗b∗ to have an electromagnetic
origin, then necessarily we need to pass from conservative to non-conservative ﬁelds.
This subject matter has not been signiﬁcantly exploited so far in the nonequilibrium
statistical physics literature.
With this additional (to Burgersian per se) motivation, let us analyse how the
gradient velocity ﬁeld (and conservative force ﬁeld) assumption ca n be relaxed and
nonetheless the exact solutions to the Burgers equation can be ob tained, both in
9
the unforced and forced cases, while involving the primoridal Marko vian diﬀusion
process scenario.
It turns out the the crucial point of our previous discussion lies in a proper
choice of the strictly positive and continuous, in an open space-time area, function
k(⃗ y,s,⃗ x,t) which, if we wish to construct a Markov process, has to satisfy th e
Chapman-Kolmogorov (semigroup composition) equation. It has led us to consider
a pair of adjoint partial diﬀerential equations, (18), as an alterna tive to either (5),
(6) or (14), (15).
The Feynman-Kac integration is predominantly utilised in the quantally ori-
ented literature dealing with Schr¨ odinger operators and their spe ctral properties,
[48, 49]. We shall exploit some of results of this well developed theory. The pertinent
Feynman-Kac potential c(x,t ) in (17), (18) is usually assumed to be a continuous
and bounded from below function, but these restrictions can be substantially relaxed
(unbounded functions are allowed in principle) if we wish to consider general Marko-
vian diﬀusion processes and disregard an issue of the bound state s pectrum and this
of the ground state of the (selfadjoint) semigroup generator, [30, 25]. Actually, what
we need is merely that properties of c(⃗ x,t) allow for the kernel k, (17), that is pos-
itive and continuous. This property is crucial for the Schr¨ odinger boundary-data
problem analysis.
Taking for granted that suitable conditions are fulﬁlled, [48, 31], we can immediately
associate with equations (18) an integral kernel of the time-depe ndent semigroup
(the exponential operator should be understood as time-ordere d expression, since in
general H(τ) may not commute with H(τ ′) for τ ⁄=τ ′):
k(⃗ y,s,⃗ x,t) = [exp(−
∫ t
s
H(τ)dτ)](⃗ y,⃗ x) (23)
where H(τ) = −ν△ +c(τ) is the pertinent semigroup generator. Then, by the
Feynman-Kac formula, [44], we get an expression (17) for the kern el, which in turn
yields (19)-(22), see e.g. [31]. As mentioned before, (20) combined with (17) sets a
probabilistic connection between the Wiener measure corresponding to the standard
Brownian motion with⃗b(⃗ x,t) =⃗0, and this appropriate for the diﬀusion process with
a nonvanishing drift⃗b(⃗ x,t), curl⃗b =⃗0.
Our main purpose is to generalise (23), so that the positive and continuous (semi-
group) kernel function can be associated with stochastic diﬀusion processes, whose
drifts are no longer gradient-ﬁelds. In particular, the forcing is tobe nonconservative.
Since we have no particular hints towards Feynman-Kac type analys is of rota-
tional motions, it seems instructive to invoke the framework of theOnsager-Machlup
10
approach towards an identiﬁcation of most probable paths associa ted with the un-
derlying diﬀusion process, [55, 56, 57]. In this context, the non-co nservative model
system has been investigated in Ref. [58]. Namely, an eﬀectively two- dimensional
Brownian motion was analyzed, whose three-dimensional forward d rift⃗b(⃗ x), b3 = 0
in view of ∂xb1 ⁄=∂yb2 has curl⃗b ⁄= 0. Then, by the standard variational argument
with respect to the Wiener-Onsager-Machlup action, [56, 58],
I{L( ˙⃗ x,⃗ x,t);t1,t 2} = 1
2ν
∫ t2
t1
{1
2[ ˙⃗ x−⃗b(⃗ x,t)]2 +ν∇⃗b(⃗ x,t)}dt , (24)
the most probable trajectory, about which major contributions f rom (weighted)
Brownian paths are concentrated, was found to be a solution of th e Euler-Lagrange
equations, which are formally identical to the equations of motion
¨⃗ qcl = ⃗E + ˙⃗ qcl × ⃗B (25)
of a classical particle of unit mass and unit charge moving in an electric ﬁeld ⃗E and
the magnetic ﬁeld ⃗B. The electric ﬁeld (to be compared with Eq. (9)) is given by:
⃗E = −∇Φ (26)
Φ = −1
2(⃗b2 + 2ν∇⃗b)
while the magnetic ﬁeld has the only nonvanishing component in the z-d irection of
R3:
⃗B =curl⃗b = {0, 0,∂ xb2 −∂yb1} , (27)
Clearly, ⃗B =curl⃗A where ⃗A ˙ =⃗b is the electromagnetic vector potential. The simplest
example is a notorious constant magnetic ﬁeld deﬁned by b1(⃗ x) = − B
2x2, b2(⃗ x) =
B
2x1.
One immediately realizes that the Fokker-Planck equation in this case is incom-
patible with traditional intuitions underlying the Smoluchowski-drift id entiﬁcation:
the forward drift is not proportional to an external force, but to an electromag-
netic potential. Nevertheless, the variational information drawn f rom the Onsager-
Machlup Lagrangian involves the Lorentz force-driven trajectory. Hence, some prin-
cipal eﬀects of the electromagnetic forcing are present in the diﬀusing system, whose
drifts display an ”unphysical” (gauge dependent) form.
On the other hand, if we accept this ”unphysical” random motion to y ield the
representation with the nongradient drift ⃗A: d⃗X(t) = ⃗A(⃗X(t),t )dt+
√
2νd⃗W(t), and
consider the corresponding pair (5), (6) of adjoint diﬀusion equat ions with ⃗A(⃗ x,t)
replacing⃗b(⃗ x,t), then (8) tells us that
(D2
+⃗X)(t) =∂t⃗A + (⃗A · ∇)⃗A +ν△⃗A = −B2
4 {x1,x 2, 0} = −⃗E(⃗ x) (28)
11
where ⃗E(⃗ x) = B2
4 {x1,x 2, 0}, if calculated from (26).
We thus arrive at the purely electric forcing with reversed sign (if compared with
that coming from the Onsager-Machlup argument, (26)) and somewhat surprisingly,
there is no impact of the previously discussed magnetic motion on the level of dy-
namical constraints (8), (13). The adopted recipe is thus incapab le of producing
the magnetically forced diﬀusion process that conforms with argum ents of Section
1. Our toy model is inappropriate and more sophisticated route mus t be adopted.
In below, we shall invoke the Feynman-Kac kernel idea (23), [31]. This approach
has a clear advantage of elucidating the generic issues that hamper attempts to de-
scribe the diﬀussion processes governed by nonconservative (an d electromagnetic in
particular) force ﬁelds.
The Burgers equation and the problem of its nongradient solutions will appear resid-
ually as a byproduct of the more general discussion.
Usually, the selfadjoint semigroup generators attract the atten tion of physicists
in connection with the Feynman-Kac formula. Since electromagnetic ﬁelds provide
most conventional examples of nonconservative forces, we shall concentrate on their
impact on random dynamics.
A typical route towards incorporating electromagnetism comes fr om quantal moti-
vations via the minimal electromagnetic coupling recipe which preserv es the selfad-
jointness of the generator (Hamiltonian of the system). As such, it constitutes a part
of the general theory of Schr¨ odinger operators. A rigorous study of operators of the
form −△+V has become a well developed mathematical discipline, [48]. The study
of Schr¨ odinger operators with magnetic ﬁelds, typically of the form −(∇ −i⃗A)2 +V ,
is less advanced, although specialised chapters on the magnetic ﬁeld issue can be
found in monographs devoted to functional integration methods, [48, 59], mostly in
reference to seminal papers [60, 61].
From the mathematical point of view, it is desirable to deal with magne tic ﬁelds
that go to zero at inﬁnity, which is certainly acceptable on physical g rounds as well.
The constant magnetic ﬁeld (see e.g. our previous considerations) does not meet
this requirement, and its notorious usage in the literature makes us (at the moment)
to decline the asymptotic assumption and inevitably fall into a number of serious
complications.
One obvious obstacle can be seen immediately by taking advantage of the ex-
isting results, [60]. Namely, an explicit expression for the Feynman-K ac kernel in a
constant magnetic ﬁeld, introduced through the the minimal electr omagnetic cou-
pling assumption H(⃗A) = − 1
2(∇ −i⃗A)2, is available (up to irrelevant dimensional
12
constants):
exp[−tH(⃗A)](⃗ x,⃗ y) = [ B
4πsinh( 1
2Bt)]( 1
2πt )1/2 (29)
×exp{− 1
2t(x3 −y3)2 − B
4coth(B
2t)[(x2 −y2)2 + (x1 −y1)2] −iB
2 (x1y2 −x2y1)} .
Clearly, it is not real (hence non-positive and directly at variance with the major
demand in the Schr¨ odinger interpolation problem, as outlined in Section 1), except
for directions ⃗ ythat are parallel to a chosen ⃗ x.
Consequently, a bulk of the well developed mathematical theory is o f no use for
our purposes and new techniques must be developed for a consiste nt description
of the electromagnetically forced diﬀusion processes along the lines of Section 1,
i.e. within the framework of Schr¨ odinger’s interpolation problem. Als o, another
approach is necessary to generate solutions of the Burgers equa tion that are not in
the gradient form.
