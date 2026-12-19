---
doc_id: arxiv-2007.08280v4
doc_title: "EXPONENTIAL PERIODS AND O-MINIMALITY"
section_id: sec-021-54-the-definition-of-kontsevich-and-zagier
section_title: "The definition of Kontsevich and Zagier"
section_number: 5.4
pages: 34-39
source_pdf: 2007.08280v4.pdf
source_sha256: c482d3abac6921cb
toc_source: outline
---
sevich and Zagier give the following deﬁnition. An exponential period in
the sense of Kontsevich–Zagier is “an absolutely convergent integral of the
EXPONENTIAL PERIODS AND O-MINIMALITY 35
product of an algebraic function with the exponent of an alge braic function,
over a real semi-algebraic set, where all polynomials enter ing the deﬁnition
have algebraic coeﬃcients”. We take this to mean numbers of t he form
∫
G
e−fω
where G⊂ Rn is semi-algebraic over ˜Q = Q∩ R, f∈ Q(z1,...,z n), and ω
a rational algebraic diﬀerential form deﬁned over Q such that the integral
converges absolutely. It is not clear to us if they want dim( G) = n. In
this case, there is a prefered orientation from the orientat ion of Rn, in the
general case we have to orient G.
We have shown that naive and generalised naive exponential periods over
Q are absolutely convergent. In particular, a generalised na ive exponential
period over Q is an exponential period in the sense of Kontsevich–Zagier.
What about the converse?
Example 5.16. Let G = [1,∞)⊂ R, f =iz, ω = 1
z2 dz. Then
∫
G
e−fω =
∫ ∞
1
1
t2 e−it dt =
∫ ∞
1
1
t2 cos(t) dt−i
∫ ∞
1
1
t2 sin(t) dt
converges absolutely because sin and cos are bounded by 1. Ho wever, the
data do not deﬁne a generalised naive exponential period. Th e interval
G is not a cycle for rapid decay homology of ( A1,{1}). We do not have
limt→∞ℜ(f(t))→∞ onG. In more detail: as we will see in Proposition 6.4,
rapid decay 1-cycles for (A1,f ) are represented by 1-chains inB◦(A1,f ) with
boundary in ∂B ◦(A1,f ). In the present case ∂B ◦(A1,f )⊂ ˜P1 is
∂B ◦(A1,f ) ={s∞∈ ∂˜P1|ℜ (f(s))> 0} ={s∞∈ ∂˜P1|ℑ (s)< 0}
whereas the end point of G is 1∞ withℑ(s) = 0.
This example led us to conjecture that not all exponential pe riods in
the sense of Kontsevich–Zagier are (generalised) naive exp onential periods.
However, Jossen [Jos21] communicated the following argume nt to us: For
δ≥ 0 let γδ : [0,∞)→ C be given by t↦→δt +it and consider
I(δ) =
∫
γδ
e−fω.
For δ = 0 we get back the integral considered above. For δ > 0 it is a
generalised naive exponential period. Moreover, its value is independent
of δ (use Cauchy’s theorem). Finally, absolute convergence of a ll integrals
implies that lim δ→0I(δ) = I(0) and even I(δ) = I(0) for some/all δ > 0.
This makes I(0) a (generalised) naive exponential period.
This leads us to expect:
Conjecture 5.17 (Jossen). All periods in the sense of Kontsevich–Zagier
are (generalised) naive exponential periods.
We propose the following modiﬁcation:
Deﬁnition 5.18. An absolutely convergent exponential period over k is a
complex number obtained as the value of an absolutely conver gent integral
36 JOHAN COMMELIN, PHILIPP HABEGGER, AND ANNETTE HUBER
of the form
(5)
∫
G
e−fω
whereG⊂ Cn is a pseudo-oriented (not necessarily closed)k0-semi-algebraic
subset,ω is a rational algebraic diﬀerential form on An
k that is regular on G,
f a rational function on An
k regular on G and the closure of f(G) in ˜P1 is
contained in B◦.
We denote by Pabs(k) the set of all absolutely convergent exponential
periods over k.
Remark 5.19. The regularity condition for f and ω onG is harmless. We
may replaceG by the open subset G′ of points in which f andω are regular.
The value of the integral only changes if dim(G /integerdivideG′) = dim(G), i.e., if there
is an openU⊂G on whichf orω are have poles. The integral
∫
U e−fω does
not make sense in this case, so we deﬁnitely want to exclude it . Note that
the condition on f(G) excludes Example 5.16 where we have f(G) = [i,i∞]
and i∞ /∈B◦.
We are going to show that every absolutely convergent exponential period
is a generalised naive exponential period. Also for later us e, let us be more
precise.
Proposition 5.20. Let α be an absolutely convergent exponential period
over k⊂ R with domain of integration as in (5) of dimension d. Then there
are:
• a smooth aﬃne variety X over k of dimension d,
• a simple normal crossings divisor Y⊂X,
• a closed k-semi-algebraic subset G⊂X(R) of dimension d such that
∂G =G /integerdivideGint is contained in Y ,
• a pseudo-orientation on G,
• a morphism f : Xk(i)→ A1
k(i) such that f|G : G→ C is proper and
such that the closure f(G)⊂ ˜P1 is contained in B◦,
• a regular algebraic d-form ω on Xk(i),
such that
α =
∫
G
e−fω.
Proof. We start with a presentation
α =
∫
G
e−fω
with G of dimension d, f and ω as in the deﬁnition of an absolutely con-
vergent exponential period and modify the data without chan ging the value.
This means G⊂ Cn is a pseudo-oriented k(i)-semi-algebraic subset (not
necessarily closed), ω a rational algebraic diﬀerential form on An
k(i) regular
on G, and f a regular function on An
k(i) regular on G with closure of f(G)
in ˜P1 contained in B◦.
With the same trick as in Lemma 5.7, we may assume that G⊂ Rn =
An
k(R) is k-semi-algebraic with f,ω algebraic over k(i).
EXPONENTIAL PERIODS AND O-MINIMALITY 37
LetX0⊂ Pn
k be the Zariski-closure of G. It is an algebraic variety deﬁned
over k of dimension d, see the characterisation of dimension in [BCR98,
Deﬁnition 2.8.1]. Moreover, dim X0(R) = d as a real algebraic set. By
assumption,f is a rational map on X0,k(i). After replacing X0 by a blow-up
centered in the smallest subvariety ofX0 deﬁned overk containing the locus
of indeterminancy of f, it extends to a morphism f0 : X0,k(i)→ P1
k(i). By
construction,G⊂X0(R). Let G0 := ¯G⊂X an
0 be the closure. It is contained
in X0(R) and compact because so is X an
0 . It inherits a pseudo-orientation
fromG. Let Y0⊂X0 be the union of X0,sing and the Zariski closure of ∂G0,
where the boundary is taken inside X0(R). It has dimension less than d.
As the next step, let π : X1→X0 be a resolution of singularities at which
the preimage Y1 of Y0 is a divisor with normal crossings. The map π is
an isomorphism outside Y0. As Y0⊂ X0 has codimension at least 1, the
intersection G0∩Y0(R) has real codimension at least 1 in G0. Let G1 be
the “strict transform” of G0 in X an
1 , i.e., the closure of the preimage of
U = G0 /integerdivide(G0∩Y0(R)). By construction ∂G1⊂ G1 /integerdivideπ−1(U)⊂ Y1. Let
ω1 = π∗ω. Let f1 = f◦π. By Lemma 3.16 (4), the set G1 inherits a
pseudo-orientation. Moreover,∫
G1
e−f1ω1 =
∫
G
e−fω,
where the left hand side converges absolutely because the ri ght hand side
does.
We claim that after further blow-ups, we can reachπ2 :X2→X1 preserv-
ing the properties of X1, Y1, and G1 such that, in addition, points of G2 in
the polar locus of ω2 are contained in the polar locus of f2 =f1◦π2.
We ﬁrst prove the claim. Let X1,∞ be the polar locus of f and X1,ω the
polar locus of ω, i.e., the smallest closed subvarieties over k such that their
base change to k(i) contains the poles of f and ω, respectively. Note that
G1 is disjoint from X1,∞ because f1 is regular on G1 andG1 is contained in
the real points of X1.
Let x∈G1 be a point at which f1 is regular, but ω1 has a pole. Let U1
be a small compact neighbourhood of x in G1 in which f1 is regular. By
assumption, ∫
U1
e−f1ω1
converges absolutely. As f1 is regular on U1, the factor e −f1 and its inverse
are bounded. Hence the absolute convergence of the integral is equivalent
to the absolute convergence of the integral∫
U ′
1
ω1.
This case already shows up in the case of ordinary periods, se e the proof of
[HMS17, Lemma 12.2.4]. The following argument is due to Belkale and Bros-
nan in [BB03]: After a blow-up X2→X1 we ﬁnd holomorphic coordinates
such that the pull-back ω2 of ω1 has the shape
unit×
n∏
j=1
zej
j dz1∧···∧ dzn
38 JOHAN COMMELIN, PHILIPP HABEGGER, AND ANNETTE HUBER
withej∈ Z and such that G2 contains a full coordinate quadrant. Absolute
convergence is only possible if ej≥ 0 for all j, i.e., if ω2 is regular on U2.
This ﬁnishes the proof of the claim.
Let X be the complement of the polar loci of f2 and ω2, Y = X∩Y2,
f and ω the restrictions of f2 and ω2 to X, and G = X an∩G2. The map
f2 : G2→ (P1)an is proper, and hence so is f : G→ C. The data satisfy
all properties stated in the proposition, with the exceptio n that X is only
quasi-projective rather than aﬃne. We have X⊂ PN
k for someN. Let H be
the hypersurface deﬁned by the equation X 2
0 +··· +X 2
N = 0. Then PN
k /integerdivideH
is aﬃne.
Note thatG∩H an =∅ becauseG⊂ PN(R) andH(R) =∅. Hence we may
replaceX byX /integerdivide(X∩H)⊂ PN /integerdivideH, making it quasi-aﬃne. This means that
it is open in a closed aﬃne subvarietyX ′⊂ PN /integerdivideH. The complement X ′/integerdivideX
is closed, hence of the form V (s1,...,s m) for ﬁnitely many si∈O (X ′). Let
H ′ =V (s2
1 +··· +s2
m). Then H ′(R)⊂V (s1,...,s m)(R) is disjoint of X(R),
so we have X(R) = (X /integerdivideH ′)(R). Hence we may replace X by its open
subset X ′ /integerdivideH ′, making it aﬃne as a the complement of a hypersurface in
an aﬃne variety. □
Corollary 5.21. The set of absolutely convergent exponential period equals
the set of generalised naive exponential periods:
Pgnv(k) =Pabs(k).
Proof. By Corollary 5.12, every generalised naive exponential per iod is an
absolutely convergent exponential period.
Let α be an absolutely convergent exponential period. By the same ar-
gument as for naive exponential periods (see Lemma 5.6), we m ay replace
k by k∩ R. We apply Proposition 5.20. Let X, G, etc. be as speciﬁed
there. In particular, X is aﬃne and we ﬁx an embedding X ⊂ An. The
morphism f : Xk(i)→ A1
k(i) extends to a rational morphism An
k(i)→ A1
k(i).
The diﬀerential formω onX extends to a rational diﬀerential form on An
k(i).
This data satisfy the assumptions of the deﬁnition of a gener alised naive
exponential period. □
Remark 5.22. In the deﬁnition of absolutely convergent exponential peri -
ods, we may restrict to G⊂ Rn, by the analogue of Lemma 5.7. However,
it is not clear to us if we may additionally require n = dim(G). We tend to
expect that it fails to be true.
The analogous statement for ordinary periods holds true bec ause they
turn out to be volumes of bounded semi-algebraic sets (see [H MS17, Sec-
tion 12.2], also [VS21]). We have replaced this by our Theore m 3.23. Close
inspection of the proof only shows that every naive exponent ial period (and
hence by Theorem 12.4 also all absolutely convergent expone ntial periods)
can be written as a Z-linear combination of numbers of the form
∫
G
e−f dx1∧···∧ dxn
for G⊂ Rn of dimension n, f : G→ C continuous with semi-algebraic real
and imaginary part.
EXPONENTIAL PERIODS AND O-MINIMALITY 39
Remark 5.23. We pick up again on Example 5.16. As explained previously,
the integral
∫ ∞
1 e−it dt
t2 converges absolutely, but does not obviously deﬁne a
generalised naive period. We concentrate on the real part. I ntegration by
parts gives
∫ ∞
1
cos(t)
t2 dt = cos(1)−
∫ ∞
1
sin(t)
t dt
= cos(1)− π
2 +
∫ 1
0
sin(t)
t dt
because of the classical identity
∫ ∞
0
sin(t)
t dt = π
2 . Note that the function
sin(t)
t is entire, so there are no convergence issues with the last in tegral. The
numbers cos(1) and π/2 are deﬁnable in the o-minimal structure Rsin,exp
of Deﬁnition 2.13. The same is true for the function sin(t)
t . Hence we have
written our number as the volume of a set that is deﬁnable in Rsin,exp. Note,
however, that the formula does not give a presentation as an a bsolutely
convergent exponential period. We have
∫ 1
0
sin(t)
t dt =
∫ 1
0
ℑ
(eit
t
)
dt,
but the real part does not converge for the choice G = (0, 1), f = iz, and
ω = dz
z .
