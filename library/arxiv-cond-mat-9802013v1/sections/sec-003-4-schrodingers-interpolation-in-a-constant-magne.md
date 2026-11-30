---
doc_id: arxiv-cond-mat-9802013v1
doc_title: "arXiv:cond-mat/9802013v1 2 Feb 1998"
section_id: sec-003-4-schrodingers-interpolation-in-a-constant-magne
section_title: "Schr¨odinger’s interpolation in a constant magnetic ﬁeld and quantally inspired generalisations"
section_number: 4
pages: 18-22
source_pdf: arxiv-cond-mat-9802013v1.pdf
source_sha256: cbb27d7fcb803604
toc_source: inferred
---
netic ﬁeld and quantally inspired generalisations
Presently, we shall conﬁne our attention to the simplest case of a constant magnetic
ﬁeld, deﬁned by the vector potential ⃗A = {− B
2x2, + B
2x1, 0}. Here, ⃗B = {0, 0,B },
∇⃗A = 0 and curl ⃗B =⃗0 which signiﬁcantly simpliﬁes formulas (32)-(42).
As emphasized before, most of our discussion was based on the existence assump-
tion for fundamental solutions of the (adjoint) parabolic equation s (33), (37). For
magnetic ﬁelds, which do not vanish at spatial inﬁnities (hence for ou r ”simplest”
choice), the situation becomes rather complicated. Namely, an exp ression for
c ⃗A(⃗ x,t) =c(⃗ x,t) − B2
16ν (x2
1 +x2
2) (43)
includes a repulsive harmonic oscillator contribution.
For the existence of a well deﬁned Markovian diﬀusion process it app ears neces-
sary that a nonvanishing contribution from an unbounded from abo vec(⃗ x,t) would
counterbalance the harmonic repulsion.
To see that this must be the case, let us formally constrain θ(⃗ x,t) =exp(Φ(⃗ x,t)) to
yield (in accordance with (9)) the identity:
c(⃗ x,t) =∂tΦ +ν[∇Φ]2 +ν△Φ = 0 . (44)
Then, we deal with the simplest version of the adjoint system (35), (37) where, in
view of ∇ · ⃗A = 0 =c, there holds:
∂tθ = −ν[∇ − 1
2ν
⃗A]2θ = −ν△θ + ⃗A · ∇θ − 1
4ν [⃗A]2θ (45)
∂tθ∗ =ν[∇ + 1
2ν
⃗A]2θ∗ =ν△θ∗ + ⃗A · ∇θ∗ + 1
4ν [⃗A]2θ∗ .
18
With our choice, curl ⃗A = {0, 0,B }, the equations (45) do not possess a funda-
mental solution, which would be well deﬁned for all (⃗ x,t) ∈ R3 ×R+: everything
because of the harmonic repulsion term in the forward parabolic equ ation. We can
prove (this purely mathematical argument is not reproduced in the present paper)
that the function k(⃗ y,s,⃗ x,t), :
k(⃗ y,s,⃗ x,t) = [ B
4πsin( 1
2B(t −s))]( 1
2π(t −s))1/2 (46)
×exp{− 1
2(t −s)(x3 −y3)2 −B
4cot(B
2 (t−s))[(x2 −y2)2+(x1 −y1)2]−B
2 (x1y2 −x2y1)}
only when restricted to timest−s ≤ π
B is an acceptable example of a unique positive
(actually, positivity extends to timest −s ≤ 2π
B ) fundamental solution of the system
(44), (rescaled to yield ν → 1
2). Here, formally, (46) can be obtained from the
expression (29) by the replacement ⃗A → −i⃗A.
An immediate insight into a harmonic repulsion obstacle can be achieved after
an x −y-plane rotation of Cartesian coordinates: x′
1 =x1cos(ωt) −x2sin(ωt), x′
2 =
x1sin(ωt) + x2cos(ωt), x′
3 = x3, t′ = t with ω = B
4√ν . Then, equations (45) get
transformed into an adjoint pair:
∂t′θ = −ν△′θ −ω2(x′2
1 +x′2
2 )θ (47)
∂t′θ∗ =ν△′θ∗ +ω2(x′2
1 +x′2
2 )θ∗ .
Notice that the transformation ω → iω would replace repulsion in (47) by the
harmonic attraction. On the other hand, we can get rid of the repu lsive term by
assuming thatc(⃗ x,t), (43) does not identically vanish. For example, we can formally
demand that, instead of (44), c(⃗ x,t) = + B2
8ν (x2
1 +x2
2) plays the rˆ ole of an electric
potential. Then, harmonic attraction replaces repulsion in the ﬁnalform of equations
(35), (37).
As a byproduct, we are given a transition probability density of the d iﬀusion
process governed by the adjoint system (cf. (28)):
∂tθ = −ν△θ + ⃗A · ∇θ (48)
∂tθ∗ =ν△θ∗ + ⃗A · ∇θ∗ .
with ⃗A = B
2 {−x2,x 1, 0}. Namely, by means of the previous x −y-plane rotation,
(48) is transformed into a pair of time adjoint heat equations:
∂t′θ = −ν△′θ , ∂t′θ∗ =ν△′θ∗ (49)
19
whose fundamental solution is the standard heat kernel.
Finding explicit analytic solutions of rather involved equations (35), ( 37) is a
formidable task on its own, in contrast to much simpler-unforced or conservatively
forced dynamics issue.
Interestingly, we can produce a number of examples by invoking the quantum
Schr¨ odinger dynamics. This quantum inspiration has been proved to be very useful
in the past, [36, 37]. At this point, we shall follow the idea of Ref. [31] w here
the strategy developed for solving the Schr¨ odinger boundary data problem has been
applied to quantally induced stochastic processes (e.g. Nelson’s diﬀu sions, [35, 38]).
They were considered as a particular case of the general theory a ppropriate for
nonequilibrium statistical physics processes as governed by the ad joint pair (18),
and exclusively in conjunction with Born’s statistical postulate in qua ntum theory.
The Schr¨ odinger picture quantum evolution is then consistently re presentable
as a Markovian diﬀusion process. All that follows from the previously outlined
Feynman-Kac kernel route, [35, 38, 36, 31, 32, 40, 41], based on exploiting the
adjoint pairs of parabolic equations. However, the respective sem igroup theory has
been developed for pure gradient drift ﬁelds, hence without refer ence to any impact
of electromagnetism on the pertinent diﬀusion process. And electr omagnetism is
deﬁnitely ubiquitous in the world of quantum phenomena.
Let us start from an ordinary Schr¨ odinger equation for a charged particle in an
arbitrary external electromagnetic ﬁeld, in its standard dimension al form. To con-
form with the previous notation let us absorb the charge e and mass m parameters
in the deﬁnition of ⃗A(⃗ x) and the potential φ(⃗ x), e.g. we consider B instead of e
mB
and φ instead φ/m. Additionally, we set ν instead of ¯h
2m. Then, we have:
i∂tψ(⃗ x,t) = −ν(∇ − i
2ν
⃗A)2ψ(⃗ x,t) + 1
2νφ(⃗ x)ψ(⃗ x,t) . (50)
The standard Madelung substitution ψ = exp(R +iS) allows to introduce the
real functions θ = exp(R +S) and θ∗ = exp(R −S) instead of complex ones ψ,ψ.
They are solutions of an adjoint parabolic system (35), (37), wher e the impact of
(50) is encoded in a speciﬁc functional form of, otherwise arbitrar y potential c(⃗ x,t):
c(⃗ x,t) = 1
2ν Ω(⃗ x,t) = 1
2ν [2Q(⃗ x,t) −φ(⃗ x)] (51)
Q(⃗ x,t) = 2ν2 △ρ1/2(⃗ x,t)
ρ1/2(⃗ x,t) = 2ν2[△R(⃗ x,t) + [∇R(⃗ x,t)]2] .
The quantum probability densityρ(⃗ x,t) =ψ(⃗ x,t)ψ(⃗ x,t) =θ(⃗ x,t)θ∗(⃗ x,t) displays
a factorisationρ =θθ∗ in terms of solutions of adjoint parabolic equations, which we
20
recognize to be characteristic for probabilistic solutions (Markov diﬀusion processes)
of the Schr¨ odinger boundary data problem (cf. Section 1), [36, 32, 31, 40]. It is easy
to verify the validity of the Fokker-Planck equation whose forwarddrift has the form
(38). Also, equations (40), (41) do follow with Ω = 2 Q −φ.
By deﬁning ⃗E = −∇φ (with φ utilised instead of e
mφ), we immediately arrive
at the complete Lorentz force contribution in all acceleration form ulas (before, we
have used curl ⃗B = 0):
∂t⃗b + (⃗b · ∇)⃗b +ν△⃗b =⃗b × ⃗B + ⃗E +νcurl ⃗B + 2∇Q (52)
∂t⃗b∗ + (⃗b∗ · ∇)⃗b∗ −ν△⃗b∗ =⃗b∗ × ⃗B + ⃗E −νcurl ⃗B + 2∇Q .
Moreover, the velocity ﬁeld named the current velocity of the ﬂow, ⃗ v= 1
2(⃗b +⃗b∗),
enters the familiar local conservation laws (see also [32] for a discus sion of how the
”quantum potential” Q aﬀects such laws in case of the standard Brownian motion
and Smoluchowski-type diﬀusion processes)
∂ρ = −∇(⃗ vρ) (53)
∂t⃗ v+ (⃗ v· ∇)⃗ v=⃗ v× ⃗B + ⃗E + ∇Q .
A comparison with (33)-(43) shows that equations (50)-(53) can be regarded
as the specialized version of the general external forcing problem with an explicit
electromagnetic (Lorentz force-inducing) contribution and an arbitrary term of non-
electromagnetic origin, which we denote byc(⃗ x,t) again. Obviously, c is represented
in (51), by 1
νQ(⃗ x,t).
We have therefore arrived at the following ultimate generalization of the adjoint
parabolic system (18), that encompasses the nonequilibrium statis tical physics and
essentially quantum evolutions on an equal footing (with no clear-cut discrimination
between these options, as in Ref. [31]) and gives rise to an external (Lorentz)
electromagnetic forcing:
∂tθ(⃗ x,t) = [−ν(∇ − 1
2ν
⃗A)2 − 1
2νφ(⃗ x) +c(⃗ x,t)]θ(⃗ x,t) (54)
∂tθ∗(⃗ x,t) = [ν(∇ + 1
2ν
⃗A)2 + 1
2νφ(⃗ x) −c(⃗ x,t)]θ∗(⃗ x,t) .
A subsequent generalisation encompassing time-dependent electr omagnetic ﬁelds is
immediate.
The adjoint parabolic pair (54) of equations can thus be regarded to determine a
Markovian diﬀusion process in exactly the same way as (18) did. If on ly a suitable
21
choice of vector and scalar potentials in (54) guarrantees a continuity and positivity
of the involved semigroup kernel (take the Radon-Nikodym density of the form (34),
with Ω → −φ + Ω , and integrate with respect to the conditional Wiener measure) ,
then the mere knowledge of such integral kernel suﬃces for the im plementation of
steps (18)-(22), with u → θ∗, v → θ. To this end it is not at all necessary that
k(⃗ x,s,⃗ y,t) is a fundamental solution of (54). A suﬃcient condition is that the
semigroup kernel is a continuous (and positive) function. The kern el may not even
be diﬀerentiable, see e.g. Ref. [31] for a discussion of that issue whic h is typical for
quantal situations.
After adopting (54) as the principal dynamical ingredient of the ele ctromagnet-
ically forced Schr¨ odinger interpolation, we must slightly adjust theemerging accel-
eration formulas. Namely, they have the form (52) , but we need to replace 2Q(⃗ x,t)
by, from now on arbitrary, potential Ω( ⃗ x,t) = 2νc(⃗ x,t). The second equation in
(53) also takes a new form:
∂t⃗ v+ (⃗ v· ∇)⃗ v=⃗ v× ⃗B + ⃗E + ∇(Ω −Q) (55)
see e.g. Ref. [32] for more detailed explanation of this step. The pre sence in (54) of
the density-dependent −∇Q term ﬁnds its origin in the identity⃗b −⃗b∗ = 2ν∇ρ(⃗ x,t)
and is a necessary consequence of the involved (forced in the present case) Brownian
motion, see e.g. [66, 67, 39].
Finally, the second equation (52) with Ω replacing 2Q is the most general form of
the Burgers equation with an external forcing, where the electro magnetic (Lorentz
force) contribution has been extracted for convenience. Solutio ns of this equa-
tion must be sought for in the form (39), which generalizes the logar ithmic Hopf-
Cole transformation to non-gradient drift ﬁelds. Equations (54) a re the associated
parabolic partial diﬀerential (generalised heat) equations, that completely determine
probabilistic solutions (Markovian diﬀusion processes) of the Schr¨odinger boundary
data (interpolation) problem. In turn, for this particular random t ransport, the
forced Burgers velocity ﬁelds play the rˆ ole of backward drifts of the process.
