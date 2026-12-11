---
doc_id: arxiv-cond-mat-9802013v1
doc_title: "arXiv:cond-mat/9802013v1 2 Feb 1998"
section_id: sec-000-1-burgers-velocity-ﬁelds-and-the-related-stochas
section_title: "Burgers velocity ﬁelds and the related stochastic transport processes"
section_number: 1
pages: 2-9
source_pdf: arxiv-cond-mat-9802013v1.pdf
source_sha256: cbb27d7fcb803604
toc_source: inferred
---
tic transport processes
The Burgers equation, [1, 2], recently has acquired a considerable p opularity in the
variety of physical contexts, [3]-[20]. An exhaustive discussion of its role in accoustic
turbulence and gravitational contexts, where the emergence of shock pressure fronts
is crucial, can be found in the monograph [17].
As is well known, the logarithmic Hopf-Cole transformation, [2], allows to replace
the nonlinear problem (”nonlinear diﬀusion equation”, [1]) by a linear pa rabolic
equation. Because of this equivalence all gradient-type solutions o f the Burgers
equation are known exactly.
At the moment we shall preserve the gradient form restriction forBurgers velocity
ﬁelds, but consider a more general form of the Burgers equation t hat accounts for
an external force ﬁeld ⃗F (⃗ x,t):
∂t⃗ v+ (⃗ v· ∇)⃗ v=ν△⃗ v+ ⃗F (⃗ x,t) . (1)
Let us mention that many of recent investigations were devoted to the analysis of
curl⃗ v=⃗0 solutions that are statistically relevant in view of the random initial d ata
choice and/or inclusion of the random forcing term (the random pot ential in the
related Parisi-Kardar equation, [11]).
However, irrespective of whether we need or need not the statist ical input, an issue
of matter transport driven by those nonlinear velocity ﬁelds needs the knowledge
of an exact evolution of concentration and/or density ﬁelds. Much in the spirit of
early hydrodynamical studies of advection and diﬀusion of passive t racers [21, 22],
see also [23].
This particular issue is addressed in the present paper, under a simp lifying assump-
tion of nonrandom initial data and deterministic force ﬁelds.
Following the traditional motivation (applicable both to incompressible and in-
ﬁnitely compressible liquids, [1]), we regard the stochastic diﬀusion pr ocess as a
primary phenomenon responsible for the emergence of (1) and thu s justifying the
”nonlinear diﬀusion equation” phrase in this context.
Knowing the Burgers velocity ﬁelds, one is tempted to ask what is the particular
dynamics (of matter or probability density ﬁelds) that is consistent with the chosen
Burgers velocity ﬁeld evolution. The corresponding passive scalar ( tracer or con-
taminant) advection-in-a-ﬂow problem, [14, 11, 16], is normally intro duced through
the parabolic dynamics:
∂tT + (⃗ v· ∇)T =ν△T (2)
see e. g. also [21, 22, 23]. For incompressible ﬂuids, (2) coincides with the con-
ventional Fokker-Planck equation for the diﬀusion process. This f eature does not
2
persist in the compressible case.
While looking for the stochastic implementation of the microscopic (mo lecular) dy-
namics (2), [24, 11, 16, 23], it is assumed that the ”diﬀusing scalar” ( contaminant
in the lore of early statistical turbulence models) obeys an Itˆ o equation:
d⃗X(t) =⃗ v(⃗ x,t)dt +
√
2νd⃗W (t) (3)
⃗X(0) =⃗ x0 → ⃗X(t) =⃗ x
where the given forced Burgers velocity ﬁeld is perturbed by the no ise term rep-
resenting a molecular diﬀusion. In the, by now conventional, Itˆ o re presentation of
diﬀusion-type random variable ⃗X(t) one explicitly refers to the standard Brownian
motion (e.g. the Wiener process)
√
2ν⃗W(t), instead of the usually adopted formal
white noise integral
∫ t
0⃗ η(s)ds, coming from the Langevin-type version of (3).
Under these premises, while taking for granted that there is a diﬀusion process
involved, we cannot view equations (1)-(3) as completely independe nt (disjoint)
problems: the velocity ﬁeld ⃗ vcannot be quite arbitrarily inferred from (1) or any
other velocity-deﬁning equation without verifying the consistency conditions, which
would allow to associate (2) and (3) with a well deﬁned random dynamic s, and
Markovian diﬀusion in particular, [25, 26].
In connection with the usage of Burgers velocity ﬁelds (with or witho ut external
forcing) which in (3) clearly are intended to replace the standard forward drift of the
would-be-involved Markov diﬀusion process, we have not found in the literature any
attempt to resolve apparent contradictions arising if (2) and/or ( 3) are deﬁned by
means of (1). In particular, the usage of a continuity equation ∂tρ = −∇(⃗ vρ), where
⃗ v=⃗ v(⃗ x,t) stands for the Burgers ﬁeld and ρ is the density of transported matter,
is at variance with the explicit diﬀusion scenario. Also, an issue of the n ecessary
correlation (cf. [16], Chap.7.3, devoted to the turbulent transport and the re lated
dispersion of contaminants) between the probabilistic Fokker-Plan ck dynamics of
the diﬀusing tracer, and this of the passive tracer (contaminant) concentration (2),
has been left aside in the literature.
Moreover, rather obvious hesitation could have been observed in a ttempts to
establish the most appropriate matter transport rule, if (1)-(3) are adopted. De-
pending on the particular phenomenological departure point, one e ither adopts the
standard continuity equation, [3, 4], that is certainly valid to a high de gree of ac-
curacy in the low viscosity limit (we refer to the standard terminology that comes
from viscous ﬂuid models; here, ν stands for the diﬀusion constant) ν ↓ 0 of (1)-(3),
but incorrect on mathematical grounds if there is a diﬀusion involved and simulta-
neously a solution of (1) is interpreted as the respective current velocity of the ﬂow:
∂tρ(⃗ x,t) = −∇[⃗ v(⃗ x,t)ρ(⃗ x,t)] . Alternatively, following the white noise calculus tra-
dition telling that the stochastic integral ⃗X(t) =
∫ t
0⃗ v(⃗X(s),s )ds +
∫ t
0⃗ η(s)ds implies
3
the Fokker-Planck equation, one adopts, [24]:∂tρ(⃗ x,t) =ν△ρ(⃗ x,t) − ∇[⃗ v(⃗ x,t)ρ(⃗ x,t)]
which is clearly problematic in view of the classic Mc Kean’s discussion of t he prop-
agation of chaos for the Burgers equation, [27, 28, 29] and the de rivation of the
stochastic ”Burgers process” in this context: ”the fun begins in t rying to describe
this Burgers motion as the path of a tagged molecule in an inﬁnite bath of like
molecules”, [27].
To put things on the solid ground, let us consider a Markovian diﬀusion process,
which is characterised by the transition probability density (genera lly inhomoge-
neous in space and time law of random displacements) p(⃗ y,s,⃗ x,t), 0 ≤s< t ≤T ,
and the probability density ρ(⃗ x,t) of its random variable ⃗X(t), 0 ≤ t ≤ T . The
process is completely determined by these data. For clarity of discu ssion, we do not
impose any spatial boundary restrictions, nor ﬁx any concrete limit ing value of T
which, in principle, can be moved to inﬁnity.
The conditions valid for any ǫ> 0:
(a) there holds limt↓s
1
t−s
∫
|⃗ y−⃗ x|>ǫp(⃗ y,s,⃗ x,t)d3x = 0,
(b) there exists a (forward) drift ⃗b(⃗ x,s) =limt↓s
1
t−s
∫
|⃗ y−⃗ x|≤ǫ(⃗ y−⃗ x)p(⃗ x,s,⃗ y,t)d3y,
(c) there exists a diﬀusion function (in our case it is simply a diﬀusion co eﬃcientν)
a(⃗ x,s) =limt↓s
1
t−s
∫
|⃗ y−⃗ x|≤ǫ(⃗ y−⃗ x)2p(⃗ x,s,⃗ y,t)d3y,
are conventionally interpreted to deﬁne a diﬀusion process, [26, 25 ]. Under suitable
restrictions the function:
g(⃗ x,s) =
∫
p(⃗ x,s,⃗ y,T)g(⃗ y,T)d3y (4)
satisﬁes the backward diﬀusion equation (notice that the minus sign appears, in
comparison with (2))
−∂sg(⃗ x,s) =ν△g(⃗ x,s) + [⃗b(⃗ x,s) · ∇]g(⃗ x,s) . (5)
Let us point out that the validity of (5) is known to be a necessary condition for the
existence of a Markov diﬀusion process, whose probability density ρ(⃗ x,t) is to obey
the Fokker-Planck equation. Here, the new velocity ﬁeld, named th e forward drift
of the process ⃗b(⃗ x,t), replaces the previously utilized Burgers ﬁeld ⃗ v(⃗ x,t))):
∂tρ(⃗ x,t) =ν△ρ(⃗ x,t) − ∇ · [⃗b(⃗ x,t)ρ(⃗ x,t)] . (6)
The case of particular interest in the nonequilibrium statistical physics literature
appears when p(⃗ y,s,⃗ x,t) is a fundamental solution of (5) with respect to variables
⃗ y,s, [30, 25, 26], see however [31] for an alternative situation. Then, t he transi-
tion probability density satisﬁes also the Fokker-Planck equation in the remaining
⃗ x,tpair of variables. Let us emphasize that these two equations form a n adjoint
4
pair, referring to the slightly counterintuitive for physicists, altho ugh transparent
for mathematicians, [33, 34, 35, 36, 37], issue of time reversal of d iﬀusion processes.
After adjusting (3) to the present context, ⃗X(t) =
∫ t
0 ⃗b(⃗X(s),s )ds+
√
2ν⃗W (t) we
realise, [38, 35, 36, 37], that for any smooth function f(⃗ x,t) of the random variable
⃗X(t) the conditional expectation value:
lim∆ t↓0
1
∆t[
∫
p(⃗ x,t,⃗ y,t+ ∆t)f(⃗ y,t+ ∆t)d3y −f(⃗ x,t)] = (D+f)(⃗X(t),t ) = (7)
= (∂t + (⃗b · ∇) +ν△)f(⃗ x,t)
⃗X(t) =⃗ x
determines the forward drift ⃗b(⃗ x,t) (if we set components of ⃗X instead of f) and
allows to introduce the local ﬁeld of (forward) accelerations assoc iated with the
diﬀusion process, which we constrain by demanding (see e.g. Refs. [3 8, 35, 36, 37]
for prototypes of such dynamical constraints):
(D2
+⃗X)(t) = (D+⃗b)(⃗X(t),t ) = (∂t⃗b + (⃗b · ∇)⃗b +ν△⃗b)(⃗X(t),t ) = ⃗F (⃗X(t),t ) (8)
where, at the moment arbitrary, function ⃗F (⃗ x,t) may be interpreted as the exter-
nal deterministic forcing applied to the diﬀusing system, [32]. In part icular, if we
assume that drifts remain gradient ﬁelds, curl⃗b =⃗0, under the forcing, then those
that are allowed by the prescribed choice of ⃗F (⃗ x,t) must fulﬁll the compatibility
condition (notice the conspicuous absence of the standard Newto nian minus sign in
this analogue of the second Newton law)
⃗F(⃗ x,t) = ∇Ω(⃗ x,t) (9)
Ω(⃗ x,t) = 2ν[∂tΦ + 1
2(
⃗b2
2ν + ∇ ·⃗b)] .
This establishes the connection of the forward drift ⃗b(⃗ x,t) = 2ν∇Φ(⃗ x,t) with the
(Feynman-Kac, cf. [32, 31]) potential Ω( ⃗ x,t) of the chosen external force ﬁeld.
The latter connection, without invoking the Feynman-Kac formula, is frequently
exploited in the theory of Smoluchowski-type diﬀusion processes, w hen the Fokker-
Planck equation is transformed into the associated generalised diﬀu sion equation.
One of distinctive features of Markovian diﬀusion processes with th e positive
density ρ(⃗ x,t) is that the notion of the backward transition probability density
p∗(⃗ y,s,⃗ x,t) can be consistently introduced on each ﬁnite time interval, say 0 ≤
s<t ≤T :
ρ(⃗ x,t)p∗(⃗ y,s,⃗ x,t) =p(⃗ y,s,⃗ x,t)ρ(⃗ y,s) (10)
5
so that
∫
ρ(⃗ y,s)p(⃗ y,s,⃗ x,t)d3y = ρ(⃗ x,t) and ρ(⃗ y,s) =
∫
p∗(⃗ y,s,⃗ x,t)ρ(⃗ x,t)d3x. This
allows to deﬁne (cf. [38, 32, 39, 40] for a discussion of these conce pts in case of the
most traditional Brownian motion and Smoluchowski-type diﬀusion pr ocesses)
lim∆ t↓0
1
∆t[⃗ x−
∫
p∗(⃗ y,t− ∆t,⃗ x,t)⃗ yd3y] = (D−⃗X)(t) =⃗b∗(⃗X(t),t ) (11)
(D−f)(⃗X(t),t ) = (∂t + (⃗b∗ · ∇) −ν△)f(⃗X(t),t )
Accordingly, the backward version of the dynamical constraint imposed on the local
acceleration ﬁeld reads
(D2
−⃗X)(t) = (D2
+⃗X)(t) = ⃗F (⃗X(t),t ) (12)
where under the gradient-drift ﬁeld assumption, curl⃗b∗ = 0 we have explicitly in-
volved the forced Burgers equation (cf. (1)):
∂t⃗b∗ + (⃗b∗ · ∇)⃗b∗ −ν△⃗b∗ = ⃗F (13)
Here, [35, 36, 32], in view of ⃗b∗ = ⃗b − 2ν∇lnρ, we deal with ⃗F (⃗ x,t) previously
introduced in (9). A notable consequence is that the Fokker-Planc k equation (6)
can be transformed to an equivalent form of:
∂tρ(⃗ x,t) = −ν△ρ(⃗ x,t) − ∇[⃗b∗(⃗ x,t)ρ(⃗ x,t)] (14)
which however describes a density evolution in the reverse sense of time (!).
At this point let us recall that equations (5) and (6) form a natural adjoint
pair of equations that determine the Markovian diﬀusion process in t he chosen time
interval [0,T ]. Clearly, an adjoint of (14), reads:
∂sf(⃗ x,s) =ν△f(⃗ x,s) − [⃗b∗(⃗ x,s) · ∇]f(⃗ x,s) (15)
where:
f(⃗ x,s) =
∫
p∗(⃗ y,0,⃗ x,s)f(⃗ y,0)d3y , (16)
to be compared with (4),(5) and the previously mentioned passive sc alar dynamics
(2), see e.g. also [24]. Here, manifestly, the time evolution of the bac kward drift is
governed by the Burgers equation, and the diﬀusion equation (15) is correlated (via
the deﬁnition (10)) with the probability density evolution rule (14).
This pair only can be consistently utilized if the diﬀusion proces is to be driven
by forced (or unforced) Burgers velocity ﬁelds. Certainly, the co ntinuity equation
postulated to involve the Burgers ﬁeld as the current velocity, doe s not hold true in
this context.
6
Let us point out that the study of diﬀusion in the Burgers ﬂow may be gin from
ﬁrst solving the Burgers equation (12) for a chosen external force ﬁeld, next specify-
ing the probability density evolution (14), eventually ending with the corresponding
”passive contaminant” concentration dynamics (15), (16). All th at remains in per-
fect agreement with the heuristic discussion of the concentration dynamics given in
Ref. [16], Chap. 7.3. where the ”backward dispersion” problem with ” time running
backwards” was found necessary to predict the concentration.
All that means that equations (1)-(3) can be reconciled in the fram ework set by
(4)-(16). Then, the ”nonlinear diﬀusion equation” does indeed ref er to consistent
stochastic diﬀusion processes.
We are now at the point where the Burgers equation and the related matter
transport can be consistently embedded in the general probabilistic framework of the
so-called Schr¨ odinger’s boundary data (stochastic interpolation) problem, [36, 37, 31,
32, 40, 41], see also [47, 44]. In this setting, the familiar Hopf-Cole tr ansformation,
[2, 45], of the Burgers equation into the generalised diﬀusion equatio n (yielding
explicit solutions in the unforced case) receives a useful generalisa tion.
Indeed, in that framework, [32, 31], the problem of deducing a suitable Markovian
diﬀusion process was reduced to investigating the adjoint pairs of p arabolic partial
diﬀerential equations, like e.g. (5), (6) or (14), (15). In case of g radient drift ﬁelds
this amounts to checking (this imposes limitations on the admissible for ce ﬁeld
potential, cf. also formula (9)) whether the Feynman-Kac kernel
k(⃗ y,s,⃗ x,t) =
∫
exp[−
∫ t
s
c(ω(τ),τ )dτ]dµ(y,s)
(x,t)(ω) (17)
is positive and continuous in the open space-time area of interest, a nd whether it
gives rise to positive solutions of the adjoint pair of generalised heat equations:
∂tu(⃗ x,t) =ν△u(⃗ x,t) −c(⃗ x,t)u(⃗ x,t) (18)
∂tv(⃗ x,t) = −ν△v(⃗ x,t) +c(⃗ x,t)v(⃗ x,t)
wherec(⃗ x,t) = 1
2ν Ω(⃗ x,t) follows from the previous formulas. In the above,dµ(⃗ y,s)
(⃗ x,t)(ω)
is the conditional Wiener measure over sample paths of the standar d Brownian
motion.
Solutions of (18), upon suitable normalisation give rise to the Markovian diﬀusion
process with the factorised probability density ρ(⃗ x,t) = u(⃗ x,t)v(⃗ x,t) wich interpo-
lates between the boundary density data ρ(⃗ x,0) and ρ(⃗ x,T), with the forward and
backward drifts of the process deﬁned as follows:
⃗b(⃗ x,t) = 2ν ∇v(⃗ x,t)
v(⃗ x,t) (19)
7
⃗b∗(⃗ x,t) = −2ν ∇u(⃗ x,t)
u(⃗ x,t)
in the prescribed time interval [0 ,T ]. The transition probability density of this
process reads:
p(⃗ y,s,⃗ x,t) =k(⃗ y,s,⃗ x,t)v(⃗ x,t)
v(⃗ y,s) , (20)
Here, neitherk, (17), norp, (20) need to be the fundamental solutions of appropriate
parabolic equations, see e.g. ref. [31] where an issue of diﬀerentiab ility is analyzed.
The corresponding (since ρ(⃗ x,t) is given) transition probability density, (10), of
the backward process has the form:
p∗(⃗ y,s,⃗ x,t) =k(⃗ y,s,⃗ x,t)u(⃗ y,s)
u(⃗ x,t) . (21)
Obviously, [31, 36], in the time interval 0 ≤s<t ≤T there holds:
u(⃗ x,t) =
∫
u0(⃗ y)k(⃗ y,s,⃗ x,t)d3y and v(⃗ y,s) =
∫
k(⃗ y,s,⃗ x,T)vT(⃗ x)d3x.
By deﬁning Φ ∗ = logu , we immediately recover the traditional form of the
Hopf-Cole transformation for Burgers velocity ﬁelds: ⃗b∗ = −2ν∇Φ∗. In the special
case of the standard free Brownian motion, there holds ⃗b(⃗ x,t) =⃗0 while ⃗b∗(⃗ x,t) =
−2ν∇logρ (⃗ x,t).
Our discussion provides a complete identiﬁcation of the stochastic d iﬀusion pro-
cess underlying both the deterministically forced Burgers velocity dynamics and the
related matter transport, (14), the latter in terms of suitable de nsity ﬁelds. The
generalisation of the Hopf-Cole procedure to this case involves a po werful method-
ology of Feynman-Kac kernel functions and yields exact formulas f or solutions for
the forced Burgers equation. Let us stress that the connection between the Burgers
equation and the generalised (forward) heat equation is not merely a formal trick
that generates solutions to the nonlinear problem. The forward eq uation (18) in
fact carries a complete information about the implicit backward stochastic evolution
, that is a Markov diﬀusion process for which the Burgers-velocity d riven transport
is appropriate. Notice that the transition probability density (21) obeys the familiar
Chapman-Kolmogorov formula. If we wish to analyze a concrete den sity ﬁeld gov-
erned by this process, any two boundary density data ρ(⃗ x,0) and ρ(⃗ x,T) allow to
deduce the ultimate form of the (more traditional, forward) diﬀusio n process (20),
by means of the Schr¨ odinger boundary data problem, [36, 31]. The n, the adjoint
pair of equations (18) gives all details of the dynamics, with (19)-(21) as a necessary
consequence. On the other hand, the presented discussion implies a direct import
of the shock-type matter density proﬁles to the general nonequ ilibrium statistical
physics of diﬀusion-type processes.
8
