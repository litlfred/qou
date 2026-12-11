---
doc_id: arxiv-1510.00971v4
doc_title: "AN OVERVIEW OF PERIODIC ELLIPTIC OPERATORS"
section_id: sec-003-13-hill-operator
section_title: "Hill operator"
section_number: 1.3
pages: 6-15
source_pdf: 1510.00971v4.pdf
source_sha256: 456f1fff4cb8bf15
toc_source: outline
doc_brief: "AN OVERVIEW OF PERIODIC ELLIPTIC OPERATORS — The article surveys the main topics, techniques, and results of the theory of periodic operators arising in mathemati- cal physics and other areas."
---
cients can be reduced to the case of ﬁrst order systems. It is, however,
useful to consider the special case of the so called Hill operator:
(1.8)
H = −d2
dx2 + V (x)
with a “nice” real 1-periodic potential V on R. Again, we will assume
the excessive condition of continuity of V , although much weaker con-
ditions suﬃce (see, e.g., [105, 118, 276, 333, 400]). The domain of the
operator will be, by deﬁnition, the Sobolev space H2(R). Deﬁned this
way, the operator is self-adjoint3 [118].
1.3.1. Monodromy, discriminant, and such. We will be interested in
the spectral problem for the Hill operator:
(1.9)
−d2u
dx2 + V (x)u = λu.
In accordance to the general Floquet theory approach, we consider the
fundamental system of two (analytic in λ) solutions φ(x, λ), ψ(x, λ):
(1.10)
φ(0, λ) = ψ′
x(0, λ) = 1, φ′
x(0, λ) = ψ(0, λ) = 0.
This enables us to consider the monodromy matrix
(1.11)
M(λ) :=

φ(1, λ)
ψ(1, λ)
φ′
x(1, λ)
ψ′
x(1, λ)

.
The determinant det M(λ) is the Wronskian of this fundamental system
of solutions, evaluated at t = 1. Since the Wronskian is constant in
time and equal to 1 at t = 0, we conclude that
(1.12)
det M(λ) = 1.
2See the discussion of dual lattices and quasimomenta in Section 2.
3It is not hard to show that if one deﬁnes the operator on the space C∞
0 (R), it
will be essentially self-adjoint, with the only self-adjoint extension described above.
AN OVERVIEW OF PERIODIC ELLIPTIC OPERATORS
7
Thus, since we are interested in the eigenvalues of the monodromy
matrix, all the pertinent information is contained in the trace of M:
(1.13)
∆(λ) := Tr M(λ) = φ(1, λ) + ψ′
x(1, λ),
which is called the discriminant, or the Lyapunov function of the
Hill operator (1.8).
Thus, all Floquet multipliers z, being the eigenvalues of M, can be
found from the secular equation
(1.14)
z2 −∆(λ)z + 1 = 0.
Its roots provide Floquet multipliers and quasimomenta for a given λ:
(1.15)
eik = z = 0.5

∆(λ) ±
p
∆(λ)2 −4

.
It is now easy to come up with the following result (a compilation of
various statements from standard books, e.g. [118,400]):
Theorem 1.9.
(1) If |∆(λ)| < 2, then
• the Floquet multipliers are complex, distinct, of the absolute
value 1, and complex conjugate to each other.
• In particular, the quasimomentum is real and if k is a
quasi-momentum, then −k is4.
• All solutions of Hu = λu are bounded.
• The Lyapunov exponent5 is equal to zero.
(2) If |∆(λ)| = 2, then
• The two Floquet multipliers coincide and are equal to 1 or
−1.
• Quasimomentum is either k = 0, or k = π ( mod 2π).
• All solutions of Hu = λu are bounded or polynomially
bounded.
• The Lyapunov exponent is equal to zero.
(3) If |∆(λ)| > 2, then
• the Floquet multipliers are real, distinct, and reciprocal to
each other.
• Quasimomenta are complex.
• Solutions of Hu = λu grow exponentially.
• The Lyapunov exponent is positive and equal to |ℑk|.
4This observation also follows from the fact that, due to the potential being real
and for real λ, complex conjugate of a solution is a solution as well. In physics
terms, this is a reﬂection of the time reversibility of the dynamical system with
the Hill operator as the Hamiltonian.
5The Lyapunov exponent r characterises the maximal possible rate ert of the
exponential growth of solutions.
8
PETER KUCHMENT
Let us look at the case of the free operator (i.e., with zero potential).
The straightforward calculation shows then that the free discriminant is
∆0(λ) = 2 cos(
√
λ). In particular, it is an entire function of exponential
order 1/2, i.e.
|∆0(λ)| ≤CeC|λ|1/2
for some C > 0. Its graph looks as shown in Fig. 1. The properties
Figure 1. The graph of the free discriminant.
of the discriminant in presence of a periodic potential have also been
studied thoroughly (see, e.g., [118,276,386]). As in the free case, it is
an entire function of exponential order 1/2:
|∆(λ)| ≤CeC|λ|1/2.
The Figure 2 gives an idea of its behavior.
Figure 2. Discriminant for a periodic Hill equation.
Notice that the extrema of the free discriminant are located exactly
on the boundary of the horizontal strip |∆| ≤2. They get shifted in
the periodic case (without any new ones being created), but cannot
move into the interior of this strip (see detailed considerations, e.g.,
AN OVERVIEW OF PERIODIC ELLIPTIC OPERATORS
9
in [118]). In particular, the pieces of the function ∆(λ) between its
consecutive hits of the lines ∆= ±2, are monotonic. We will provide
a simple explanation of this monotonicity a little bit later. The reader
will see later on that absence of any analog of this monotonicity in
higher dimensions is responsible for signiﬁcant changes in some spectral
properties in comparison with 1D.
Deﬁnition 1.10. The closures of the segments where |∆(λ)| < 2
(shown in red in the ﬁgure below) are called the stability zones or
spectral bands. The segments between the bands are called insta-
bility zones or spectral gaps. We will denote by gn ≥0 the length
of the nth gap, n = 1, 2, . . . .
Figure 3. Stability zones (spectral bands), shown in
red, are separated by the instability zones (spectral gaps)
.
Remark 1.11. Thus, we conclude that the spectral bands are character-
ized by the quasimomentum being real and Lyapunov exponent being
equal to zero. Correspondingly, the spectral gaps are characterized by
the complex quasimomentum and positive Lyapunov exponent.
1.3.2. Spectrum of the Hill operator. So far, the name “spectral band”
was not explicitly related to the spectrum of the Hill operator H =
−d2/dx2 + V (x). It is not hard to show (which will be explained later
on in the higher dimensions), that the spectrum σ(H) indeed coincides
with the union of all spectral bands. E.g., existence of bounded gener-
alized solutions inside the spectral bands allows one to show that the
bands do belong to the spectrum. Indeed, cutting oﬀthese solutions at
inﬁnity provides approximate eigenfunctions. On the other hand, one
can show that inside the gaps there is no spectrum.
We now collect some important features of the spectrum:
10
PETER KUCHMENT
Theorem 1.12.
(1) There exists a sequence of real numbers
(1.16)
a1 < b1 ≤b2 < a2 ≤a3 < .... 7→∞
(ends of the spectral bands) such that the spectrum σ(H) coin-
cides with the union of all spectral bands Ij
(1.17)
σ(H) =
[
j∈Z+
Ij,
where
(1.18)
I1 = [a1, b1], I2 = [b2, a2], I3 = [a3, b3], ....
(2) The spectral bands have ﬁnite lengths and do not overlap, but
might touch (see the proof in Lemma 1.17).
(3) Generically (in the Baire category sense), w.r.t.
to
the C∞potential, all gaps are present (open), i.e. there
are no equalities in (1.16), so the bands do not touch [355].
(4) Finite gap (ﬁnite zone) potentials, i.e. those that lead to
ﬁnitely many open gaps only, are very special and can be all
described [113, 114, 307, 308]. However, they form a dense set
in the space of all C∞-potentials [73,278,279].
(5) There are no open gaps if and only if the potential is constant
(the famous Borg’s theorem [49]).
(6) The rate of the gaps’ sizes gn decay when n →∞determines
smoothness of the potential [104–106, 277]. For instance, C∞
potentials correspond to the gap size decaying faster than any
power of 1/n. See, e.g. [106, pp. 96–97] for detailed history.
(7) There are isospectral potentials. The sets of isospectral ﬁnite-
zone potentials form tori [283,284,307].
1.3.3. Dispersion relation. We will introduce now the important notion
of the dispersion relation for the Hill operator. It is rarely discussed
in mathematics literature devoted to periodic ODEs, but it is central
in solid state physics and crucial for the higher dimension considera-
tions (see Firsova [152,153] on the Riemann surface of quasimomentum
techniques in 1D).
The dispersion relation describes the spectral parameter λ as a (mul-
tiple valued) function of the crystal momentum k:
AN OVERVIEW OF PERIODIC ELLIPTIC OPERATORS
11
Deﬁnition 1.13. The dispersion relation (or the Bloch variety
BH) of the Hill operator H is the subset of Rk × Rλ deﬁned as follows:
(1.19)
BH := {(k, λ) ∈R2 | Hu = λu has a non-trivial Floquet-Bloch
solution u(x) = eikxp(x) with the quasi-momentum k}
The complex dispersion relation (or complex Bloch variety)
BH,C is deﬁned analogously, only allowing both k and λ to be complex.
One immediately obtains the following statement:
Theorem 1.14.
(1) The dispersion relation is 2π-periodic with respect to k.
(2) The real dispersion relation is even with respect to k.
The
complex one is invariant with respect to the mapping (k, λ) 7→
(−k, λ). (Indeed, due to the potential being real, the complex
conjugate of a Floquet solution is also a Floquet solution.)
(3) The spectrum of the operator H coincides with the projection of
its (real) dispersion relation onto the spectral λ-axis.
(4) If the branches of the multiple valued function k ∈R 7→λ ∈R
are labeled in increasing order (λ1(k) ≤λ2(k) ≤...), then the
range of the jth branch is the jth spectral band of H.
(5) In terms of the discriminant, the dispersion relation (both in
the real and complex incarnations) is described as the set of all
(correspondingly real or complex) solutions (k, λ) of the equation
(1.20)
∆(λ) −2 cos k = 0.
In other words, it is the graph of the multiple-valued function
(1.21)
λ = ∆−1(2 cos k).
Formula (1.21) is less useful than (1.20), due to its multiple valued
(and branching) nature. On the other hand, the function F(λ, k) :=
∆(λ) −2 cos k is an entire function in C2 of a ﬁnite exponential order
(equal to 1 in the Hill’s case). In particular, one can make the following
observation, which gains prominence in PDE situation:
Proposition 1.15. The dispersion relation of the Hill operator is a
principal (i.e., of co-dimension one) analytic subset in C2.
Let us look at the case of the free operator. Then the dispersion
relation boils down to cos
√
λ = cos k, or to the union of inﬁnitely
many parabolic branches
(1.22)
λ = (k + 2nπ)2, n ∈Z,
see Fig. 4. Due to the periodicity with respect to k, it is customary
12
PETER KUCHMENT
Figure 4. The dispersion relation (over the whole
quasi-momentum line) of the free operator.
to draw the dispersion relation only over the interval [−π, π] (later on,
this interval will acquire the name of a Brillouin zone). In fact, due
to the evenness, one can, without loosing any information, restrict to
[0, π] (reduced Brillouin zone) only (see Fig. 5).
Figure 5. The dispersion relation of the free operator.
One can see that the seeming complexity of the dispersion relation
even in the free case, is an illusion, since one observes a single period
view of a periodic sequence of parabolas.
Let us see how the picture gets perturbed when a small periodic po-
tential V (x) is turned on (Fig. 6). You see that under this perturbation
AN OVERVIEW OF PERIODIC ELLIPTIC OPERATORS
13
Figure 6. The dispersion relation in presence of a potential.
some gaps are opening. However, it seems that over [0, π] each branch
is still monotonic. Let us see why this is indeed true:
Lemma 1.16.
(1) Each branch λj(k) of the dispersion relation is monotonic over
[0, π].
(2) In particular, the spectral band edges occur only at k = 0 and
k = π, i.e. for periodic or anti-periodic problems for the Hill
operator.
Proof. Indeed, if this were not true, taking into account the evenness
with respect to k, one would have situation like in Fig. 7. If we pick
the value of λ at the level shown, we will ﬁnd four values of k where
this level is reached. This means that the equation Hu = λu has four
independent solutions. The ODE being of the second order, this is
impossible.
□
The same argument shows impossibility of band overlaps, as in Fig.
8:
Thus, one concludes:
Lemma 1.17. The spectral bands of the Hill operator do not overlap
(although they might touch).
Remark 1.18. Notice that the conclusions about monotonicity, band
edges occurring at k = 0 and k = π only, and absence of band overlap
14
PETER KUCHMENT
Figure 7. Non-monotonicity is impossible.
Figure 8. No band overlap.
were drawn from the fact that the second order ODE cannot have
more than two independent solutions. One can wonder, whether this
is just an artifact of our proof, or something deeper. For instance, this
AN OVERVIEW OF PERIODIC ELLIPTIC OPERATORS
15
counting cannot be used for PDEs. And indeed, we will see that for
PDEs all these claims are in general incorrect.
We formulate now without proofs some additional spectral proper-
ties:
Theorem 1.19.
(1) The pure point and singular continuous spectra of the Hill op-
erator are empty.
Thus, the spectrum is absolutely continu-
ous6 [118,245,333].
(2) The dispersion relation, as an analytic set, is irreducible (mod-
ulo the 2π shifts of the quasi-momentum).
In other words,
any open part of the dispersion relation uniquely determines
the whole of it. To put it still diﬀerently, the smooth part of
BH is connected [232] (see also [17]). (See [317] for additional
irreducibility results for periodic ODEs.)
(3) The Bloch variety (which is analytic, as we know), is generically
not algebraic (e.g., [283,284]).
