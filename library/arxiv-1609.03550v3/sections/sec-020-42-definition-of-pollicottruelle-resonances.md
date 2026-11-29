---
doc_id: arxiv-1609.03550v3
doc_title: "MATHEMATICAL STUDY OF SCATTERING RESONANCES"
section_id: sec-020-42-definition-of-pollicottruelle-resonances
section_title: "Definition of Pollicott–Ruelle resonances"
section_number: 4.2
pages: 67-72
source_pdf: 1609.03550v3.pdf
source_sha256: d9b63faf88f4c84d
toc_source: outline
doc_brief: "MATHEMATICAL STUDY OF SCATTERING RESONANCES — 25 sections: Front matter; Introduction; Motivation from quantum mechanics"
---
follow Figure 3. We should consider the power spectrum of correlations:
ˆρf,g(λ) :=
Z ∞
0
eiλtρf,g(t)dt,
(4.10)
which is well deﬁned for Im λ > 0. If we show that
λ 7−→ˆρf,g(λ) continues meromorphically to Im λ > −A,
(4.11)
then the poles of the continuation of ˆρf,g(λ) are the complex frequencies we expect to
appear in expansions of correlations (4.2).
68
MACIEJ ZWORSKI
Let us assume now that the correlations (4.1) are deﬁned using a smooth (not
necessarily invariant) density dm(x). We denote by ⟨•, •⟩the distributional pairing
using this density. In the notation of (4.5) and for Im λ > 0,
ˆρf,g(λ) =
Z ∞
0
⟨e−itPf, g⟩eiλtdt = 1
i ⟨(P −λ)−1f, g⟩
(4.12)
which means that (4.11) follows from
(P −λ)−1 : C∞(M) →D′(M) continues meromorphically to Im λ > −A,
(4.13)
To obtain this meromorphic continuation one wants to ﬁnd suitable spaces on which
P −λ is a Fredholm operator. A microlocal construction of such Hilbert spaces was
provided by Faure–Sj¨ostrand [FS11] but the origins of the method lie in the works on
anisotropic Banach spaces by Baladi–Tsujii [BT07], Blank–Keller–Liverani [BKL02],
Butterley–Liverani [BL07], Gou¨ezel–Liverani [GL06], and Liverani [Li04, Li05] – see
[Ba16] for a recent account in the setting of maps.
Here we will follow a modiﬁed approach of [DZ16a, §§3.1,3.2] where the spaces are
deﬁned using microlocal weights. To describe the spaces we denote by Ψ0+(M) the
space of pseudodiﬀerential operators of order ε for any ε > 0, with σ : Ψm(M) →
Sm(T ∗M)/Sm−1(T ∗M) denoting the symbol map (see (3.22) where we used the semi-
classical symbol, p = σh(P) and [DZ16a, Appendix B] for deﬁnitions and references).
We then put
HrG(M) := exp(−rG(x, D))L2(M),
G ∈Ψ0+(M),
σ(G) = (1 −ψ0(x, ξ))mG(x, ξ) log |ξ|g,
(4.14)
where ψ0 ∈C∞
c (T ∗M, [0, 1]) is 1 near {ξ = 0}, mG(x, ξ) ∈C∞(T ∗M \ 0, [−1, 1]) is
homogeneous of degree 0 and satisﬁes (see (4.7))
mG(x, ξ) =

1
near E∗
s
−1
near E∗
u
HpmG(x, ξ) ≤0,
(x, ξ) ∈T ∗M \ 0.
(4.15)
The existence of such mG is shown in [DZ16a, Lemma C.1]. Intuitively, it is clear that
it can be done if we look at Figure 28: the ﬂow lines of Hp go from E∗
s to E∗
u or towards
the zero section. Hence we can have a function which is 1 near E∗
s and −1 near E∗
u
and decreases along the ﬂow.
The properties of mG and hence of the operator G(x, D) show that for r ≥0,
Hr(M) ⊂HrG(M) ⊂H−r(M).
Moreover, microlocally near E∗
s and E∗
u the space HrG is equivalent to Hr and H−r
respectively. To explain this rigorously we recall the notion of wave front set, WF(u), of
a distribution u ∈D′(Rn) (since the notion is local, or rather microlocal, the deﬁnition
SCATTERING RESONANCES
69
0
Q
∂T
∗M
E∗
u
E∗
s
Figure 28. A schematic representation of the ﬂow on the compactiﬁcation
of T ∗M, T
∗M – by compactiﬁcation we mean replacing each ﬁber T ∗
xM by
a ball T
∗
xM with the boundary corresponding to the sphere at inﬁnity. At
zero energy, p−1(0) = {(x, ξ) : ξ(Xx) = 0} the trapped set of the ﬂow is given
by the zero section and the operator X/i −iQ(x, hD)/h −λ is invertible on
spaces HrG (with uniform bounds once the norms are semiclassical modiﬁed
by changing G(x, D) to G(x, hD)) for Q ≥0 microlocalized to the shaded
region and elliptic in a neighbourhood of the trapped set and Im λ > −r/C0.
Since Q(x, hD) is a compact operator that, and estimates on the adjoint on
dual spaces, shows the Fredholm property of X/i −λ.
works for manifolds as well): for (x, ξ) ∈T ∗Rn \ 0,
(x, ξ) /∈WF(u)
⇕
∃ϕ ∈C∞
c (Rn), ϕ(x)̸ = 0, ε > 0 ∀N ∃CN
|c
ϕu| ≤CN(1 + |η|)−N,
η ∈Rn \ 0,

 η
|η| −ξ
|ξ|

 < ε,
(4.16)
see [H¨oI, Deﬁnition 8.1.2] and [H¨oIII, Theorem 18.1.27] for a useful characterization.
The deﬁnition means that the Fourier transform of a localization of u to a neighbour-
hood of x decays rapidly in a conic neighbourhood of ξ. Rapid decay in all directions
would mean that u is smooth at x and hence WF(u) provides a phase space localized
description of smoothness. We also recall [H¨oI, Deﬁnition 8.2.2]: for a closed conic
subset, Γ, of T ∗M \ 0 (0 denotes the zero section ξ = 0; conic means the invariance
under the multiplicative action of R+ on the ﬁbers),
D′
Γ(M) := {u ∈D′
Γ(M) : WF(u) ⊂Γ}.
(4.17)
With this notation we can say that there exist conic neihbourhoods, Γs and Γu if E∗
u
and E∗
s respectively such that for r ≥0,
HrG(M) ∩D′
Γu(M) = H−r(M) ∩D′
Γu(M),
HrG(M) ∩D′
Γs(M) = Hr(M) ∩D′
Γs(M).
(4.18)
70
MACIEJ ZWORSKI
Hence, our spaces improve regularity along the ﬂow (see Figure 28) and that leads to a
Fredholm property (roughly, the inclusion Hr ,→H−r, r > 0, is a compact operator).
Such spaces appeared in scattering theory long ago: in the work of Melrose [Me82] on
the Poisson formula for resonances and, with an explicit use of microlocal weights (in
the analytic setting via the FBI transform), in the work of Helﬀer–Sj¨ostrand [HS86]
on a microlocal version of complex scaling.
The following theorem was ﬁrst proved by Faure–Sj¨ostrand [FS11] for more speciﬁc
weights G and by Dyatlov–Zworski [DZ16a]. The characterization of resonant states
using a wave front set condition is implicit in [FS11] and is stated in Dyatlov–Faure–
Guillarmou [DFG15, Lemma 5.1] and [DZ16b, Lemma 2.2]. For non-compact M with
hyperbolic trapped sets for the ﬂow ϕt a much more complicated analogue was proved
by Dyatlov–Guillarmou [DG14, Theorem 2].
Theorem 15. Suppose that HrG(M) is deﬁned in (4.14), P = 1
i X, where X is the
generator of the (Anosov) ﬂow. Deﬁne DrG(M) := {u ∈HrG(M) : Pu ∈HrG(M)}.
There exist constants, C0, C1 such that
P −λ : DrG(M) →HrG(M),
r > C0(Im λ)−+ C0,
(4.19)
is a Fredholm family of operators, invertible for Im λ > C1. Hence, λ 7→(P −λ)−1 :
HrG →HrG is a meromorphic family of operators in Im λ > −r/C0 and in particular
(4.13) holds for any A. In addition,
1
2πi trHrG(M)
I
λ
(ζ −P)−1dζ = dim{u ∈D′
E∗u(M) : ∃ℓ(P −λ)ℓu = 0}.
(4.20)
Here the integral is over a suﬃciently small positively oriented circle centered at λ.
This result remains valid for operators P : C∞(M, E) →C∞(M, E) where E is any
smooth complex vector bundle and P is a ﬁrst order diﬀerential system with the
principal part given by P. That will be important in §4.3.
Theorem 15 provides a simple deﬁnition of Pollicott–Ruelle resonances formulated
in terms of the wave front set condition and action on distributions. We state it only
in the scalar case:
Deﬁnition 6. Suppose M is a compact manifold, X ∈C∞(M; TM) generates an
Anosov ﬂow in the sense of (4.4) and E∗
u is deﬁned in (4.7).
We say that λ ∈C is a Pollicott–Ruelle resonance if
∃u ∈D′
E∗u(M) (P −λ)u = 0,
P := 1
i X,
(4.21)
where D′
E∗u(M) is deﬁned in (4.17). The multiplicity of the resonance is deﬁned by the
right hand side of (4.20).
SCATTERING RESONANCES
71
Our insistence of
1
i in P comes from quantum mechanician’s attachment to self-
adjoint operators: P is self-adjoint on L2(M, dm) if the ﬂow admits a smooth invariant
measure dm. In some conventions, e.g. in [DFG15],[GHW16], resonances are given by
s = −iλ.
From the physical point of view this deﬁnition should be stable when the ﬂow is
randomly perturbed, that is if we change
˙x(t) = −Xx(t),
x(0) = x
−→
˙xε(t) = −Xxε(t) +
√
2ε ˙B(t),
xε(0) = x,
(4.22)
where where B(t) is the Brownian motion corresponding a Riemannian metric g on M
– see for instance [El82]. This corresponds to changing the evolution by P = X/i:
e−itPf(x) = f(x(t))
−→
e−itPεf(x) = E [f(xε(t))] ,
Pε := P + iε∆g.
(4.23)
The operator Pε is elliptic for ε > 0 and hence has a discrete spectrum with L2
eigenfunctions. This spectrum converges to the Pollicott–Ruelle resonances as was
shown in [DZ15]. Stability of Pollicott–Ruelle resonances for Anosov maps has been
established by Blank–Keller–Liverani [BKL02] and Liverani [Li05], following a very
general argument of Keller–Liverani [KL99].
Theorem 16. Suppose that λ0 is a Pollicott–Ruelle resonance of multiplicity m (see
Deﬁnition 6). Then there exists r0 > 0, ε0 > 0 such that for 0 < ε < ε0, Pε (deﬁned in
(4.23)) has exactly m eigenvalues {λj(ε)}m
j=1 in D(λ0, r0), and
λj(ε) →λ0,
with the convergence uniform for λ0 in a compact set.
Moreover, if (M, α) is a contact manifold and X is its Reeb vector ﬁeld (see (4.8)),
then for any δ > 0 there exist R > 0 such that for all ε > 0,
Spec(Pε) ∩
 [R, ∞) −i[0, 1
2(γ0 −δ)]

= ∅,
(4.24)
where
γ0 = lim inf
t→∞
1
t inf
x∈M log det
 dγt|Eu(x)

.
(4.25)
The last statement means that an asymptotic resonance free region for contact
ﬂows (see §4.4) is stable under random perturbations. It also comes with polynomial
resolvent bounds (Pε −λ)−1 = (|λ|N0)Hs0→H−s0. Stability of the gap for certain maps
was established by Nakano–Wittsten [NW15].
An elliptic perturbation Pε = X/i + iε∆g is natural when there is no additional
structure. However, for Hamiltonian systems, or more speciﬁcally, for Anosov geodesic
72
MACIEJ ZWORSKI
∗
∗
∗
∗
∗
∗
∗
∗
∗
∗
∗
∗
∗
∗
∗
∗
∗
∗
∗
∗
∗
∗
∗
∗
∗
∗
∗
∗
∗
∗
Re λ
Im λ
γ0
2
Figure 29. A schematic presentation of the results in Theorems 16.
Pollicott–Ruelle resonances of the generator of the ﬂow X (denoted by red
asterisks) are approximated by the eigenvalues of X/i + iε∆g (denoted by
blue circles) uniformly on compact sets. The asymptotic resonance free strip
is uniform with respect to ε.
ﬂows on Riemannian manifolds (Σ, g) – see (4.9) – a more natural operator is given by
ePε := 1
i X + iεe∆g,
e∆gu(z, ω) :=
n
X
i,j
gij(z)∂2
ξiξj [u(z, ξ/|ξ|g)] ,
ω = ξ/|ξ|g,
u(z, •) ∈C∞(S∗
zΣ).
(4.26)
The operator ePε is now only hypoelliptic and the Brownian motion “kick” occurs only in
the momentum variables which is physically natural. The analogue of the ﬁrst part of
Theorem 16 was recently proved by Drouot [Dr16a] and that paper can be consulted
for background information and many references. The proof combined methods of
[DZ15] and semiclassical hypoelliptic estimates inspired by the work of Lebeau [Le07].
An alternative approach to these estimates was given by Smith [Sm16] who adapted
his earlier paper [Sm94] to the semiclassical setting.
We formulate the ePε analogue of the second part of Theorem 16 as
Conjecture 8. Suppose M = S∗Σ, where (Σ, g) is a compact Riemannian manifold
whose geodesic ﬂow is an Anosov ﬂow. Then the second part of Theorem 16 holds with
ePε in place of Pε.
