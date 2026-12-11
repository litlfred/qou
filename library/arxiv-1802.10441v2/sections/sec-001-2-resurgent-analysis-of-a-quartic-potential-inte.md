---
doc_id: arxiv-1802.10441v2
doc_title: "A Primer on Resurgent Transseries and Their Asymptotics"
section_id: sec-001-2-resurgent-analysis-of-a-quartic-potential-inte
section_title: "Resurgent Analysis of a Quartic-Potential Integral"
section_number: 2
pages: 7-9
source_pdf: 1802.10441v2.pdf
source_sha256: 09567e3c413cfb2c
toc_source: outline
doc_brief: "A Primer on Resurgent Transseries and Their Asymptotics — The computation of observables in general interacting theories, be them quantum mechanical, ﬁeld, gauge or string theories, is a non-trivial"
---
Resurgent Analysis of a Quartic-Potential Integral
Let us begin by setting up some notation and deﬁnitions which will be needed in order to develop
the resurgence analyses that follow. As mentioned earlier, there are a few reviews on the theory of
resurgence and its associated transseries and alien calculus, but on what concerns an introduction
to resurgent asymptotics we are not aware of much beyond section 2 of [16]. We begin precisely by
recalling a few formulae from that paper. Consider an observable Φ := ⟨O⟩and its perturbative
computation in some coupling constant, denoted by x, which as usual we shall take around x ∼0.
The perturbative series2
Φ(0)(x) ≃
+∞
X
g=0
Φ(0)
g
xg+1
(2.1)
is asymptotic with zero radius of convergence if its coeﬃcients grow as Φ(0)
g
∼g!. But if this
power-series does not converge for any non-zero value of x, then how can one compute the
observable Φ as a function of the coupling? One of the most powerful frameworks to extract
information out of this type of asymptotic series is Borel analysis, where one starts with the
Borel transform; a linear map acting on formal power series
B: C[[x]] →C[[s]]
(2.2)
xα+1 7→B

xα+1
(s) =
sα
Γ(α + 1).
(2.3)
2Note that at this stage we are not concerned on the details of how the perturbative series for the observable
Φ was obtained, nor on whether this observable may also have a nonperturbative deﬁnition beyond perturbation
theory. The machinery of resurgence simply starts from such a perturbative expansion, and works regardless of the
aforementioned possibilities. As such, this series may equally arise from, e.g., Rayleigh–Schr¨odinger perturbation
theory in quantum mechanics, Feynman diagrams in ﬁeld theory, or a perturbative solution to some diﬀerential
equation. In the following we shall be more speciﬁc on how to compute perturbative series in examples.
– 6 –
This produces a new series, B[Φ(0)](s), out of the asymptotic series (2.1), which has ﬁnite non-zero
convergence radius, as its coeﬃcients no longer grow factorially but instead only exponentially
fast. It may thus be analytically continued throughout s ∈C, into a function, albeit having
singularities and branch cuts. Once this is done, and chosen a direction θ in the complex s-plane
along which B[Φ(0)](s) has no singularities, the Borel resummation (or inverse Borel transform)
SθΦ(0)(x) =
Z eiθ∞
0
ds B[Φ(0)](s) e−s
x
(2.4)
ﬁnally associates a ﬁnite value to the divergent sum (2.1), for each x. If the Borel transform was
an entire function this would pretty much be the end of the story. But that can only happen
if the original series was not asymptotic to begin with; being asymptotic, then B[Φ(0)](s) will
have singularities—and this is instead the beginning of a fascinating story. Indeed, if B[Φ(0)](s)
has singularities along θ, this (singular) direction is now known as a Stokes line, where (2.4)
is no longer well-deﬁned: there is an ambiguity concerning along which direction should these
singularities be avoided by the integration contour.
But if the end-result of this process of
resummation might be ambiguous, it would seem we still cannot compute the observable Φ as a
function of x? In order to solve this issue, one ﬁrst deﬁnes lateral Borel resummations, Sθ±Φ(0)(x),
which avoid all singularities via a contour just to the left (to the right) of the direction θ. They
naturally lead to diﬀerent results and the one seemingly simple question which actually sparks
many features of resurgence is: are these left- and right-lateral resummations related somehow?
As it turns out, and as we shall pedagogically discuss at greater length in this section—and,
in a more rigorous mathematical language, in appendix A—, the answer to the above question
is “yes”. The lateral Borel resummations lead to distinct sectorial resummations of our original
asymptotic series, but they are nonetheless connected via the so-called Stokes automorphism Sθ,
Sθ+ = Sθ−◦Sθ.
(2.5)
In words, there is an operator, Sθ, relating both resummations (and essentially encoding all
the singular structure along the Stokes direction θ), and which we shall explain below how to
construct starting from a simple example. This is also the point where alien calculus kicks in, as
the Stokes automorphism may be computed in terms of the alien derivative, ∆ω, a diﬀerential
operator encoding the singular behaviour of the Borel transform at the point ω. We shall also
explain in the following how this alien derivative may be very simply read from the Borel structure
of a given asymptotic series.
Furthermore, it turns out that Sθ ∼exp

e−ω
x ∆ω

with ω in
the θ–direction (more on all this below), a relation which also implies that the aforementioned
ambiguity is nonperturbative (or non-analytic), essentially of order ∼e−1
x . Clearly, if we know
all possible Stokes automorphisms associated to all Stokes lines, or, equivalently, all possible alien
derivatives along these same singular directions, then we will know how to match all possible
sectorial resummations and it is thus possible to reconstruct the nonperturbative solution of
the problem at hand, anywhere in the coupling-constant complex-plane. Because each of these
matches is non-analytic in ∼e−1
x , this further implies that the nonperturbative solution we are
trying to construct must involve all possible such (exponential-type) instanton contributions.
This naturally leads to our next ingredient.
As we shall see, the calculation of alien derivatives is undissociated from transseries, gen-
eral solutions to nonlinear problems, going beyond the realm of power series. For example, a
– 7 –
transseries ansatz for our resurgent function, depending on a single parameter σ, could be
Φ(x, σ) =
+∞
X
n=0
σn Φ(n)(x),
(2.6)
where Φ(0)(x) is the formal asymptotic power series (2.1), and where the Φ(n)(x) are the n-
instanton contributions,
Φ(n)(x) ≃e−n A
x
+∞
X
g=1
Φ(n)
g
xg+βn,
(2.7)
with A the instanton action and βn a characteristic exponent. The exponentials in (2.7) are
non-analytic. In this way, indeed the transseries (2.6) includes all possible (exponential-type)
instanton contributions, going beyond the realm of power-series and organizing itself as a double
series: for each n as an asymptotic series, and for the sum in n as a “power series” in the non-
analytic term e−A
x . The transseries parameter σ is an instanton counting parameter, associated to
the instanton action A, and it parameterizes diﬀerent choices of boundary conditions for whatever
problem one is addressing (e.g., (2.6) would be an appropriate solution ansatz for a ﬁrst-order
nonlinear ordinary diﬀerential equation, representing a one-parameter family of solutions for
unspeciﬁed σ). Generically one should consider transseries depending on multiple parameters;
e.g., a two-parameter transseries was fundamental in the solution to the Painlev´e I equation and
the quartic matrix model in [130, 16], or the solution to the Painlev´e II equation in [210]. Even
more complicated multi-parameter transseries solutions seem to appear within the topological
string theory context, e.g., [97, 77, 78, 76]. In particular, note that a problem whose transseries
solution involves k-parameters will have multiple instanton sectors, labeled by a set of integers
n = (n1, . . . , nk) ∈Nk, as Φ(n)(x). The n = (0, . . . , 0) sector is the perturbative sector, the
n = (n1, 0, . . . , 0) sector is a typical instanton sector associated to the instanton action A1, but
most sectors will be mixed and one may even ﬁnd new (“unusual”) sectors associated to complex
instantons as in, e.g., [220, 23, 24, 228, 130, 16, 210, 27, 135, 78, 79, 66].
Finally, let us mention that the reason why the automorphism Sθ in (2.5) is known as the
Stokes automorphism is, of course, because it precisely describes Stokes phenomena—which we
already explained qualitatively in the introduction. We may now be a bit more quantitative by
considering the one-parameter transseries (2.6), for which θ = 0 is a singular direction of the
Borel transform, i.e., it is a Stokes line (for A > 0). As we shall explain later, applying the
Stokes automorphism (2.5) one ﬁnds
S+Φ(x, σ) = S−Φ (x, σ + S1) ,
(2.8)
where S1 is a Stokes constant as in (1.3). One immediately realizes that this expression, (2.8),
precisely describes the Stokes phenomena of classical asymptotics within the resurgence frame-
work: starting out with σ = 0, all that the transseries (2.6) includes is the original perturbative
series (2.1). But once we cross a Stokes line, signaled by the fact that the Borel resummation
(2.4) is no longer yielding correct results, then (2.8) above will make appear a series of expo-
nentially suppressed terms, as in (2.7), which correct the Borel resummation of the perturbative
expansion and which may eventually grow and take over the dominance of the transseries (2.6).
