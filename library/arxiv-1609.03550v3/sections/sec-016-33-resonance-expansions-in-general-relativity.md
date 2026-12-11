---
doc_id: arxiv-1609.03550v3
doc_title: "MATHEMATICAL STUDY OF SCATTERING RESONANCES"
section_id: sec-016-33-resonance-expansions-in-general-relativity
section_title: "Resonance expansions in general relativity"
section_number: 3.3
pages: 55-59
source_pdf: 1609.03550v3.pdf
source_sha256: d9b63faf88f4c84d
toc_source: outline
doc_brief: "MATHEMATICAL STUDY OF SCATTERING RESONANCES — 25 sections: Front matter; Introduction; Motivation from quantum mechanics"
---
some recent results concerning expansions of solutions to wave equations for black hole
metrics in terms of quasi-normal modes (QNM). That is the name by which scattering
resonances go in general relativity [KS99]. We want to emphasize the connection to the
results of §3.1,§3.2 and in particular to the r–normally hyperbolic dynamics [WZ11].
We will consider the case of Kerr–de Sitter, or asymptotically Kerr–de Sitter metrics.
These model rotating black holes in the case of positive cosmological constant Λ >
0. From the mathematical point of view that makes inﬁnity “larger” and provides
exponential decay of waves which makes a rigorous formulation of expansions easier.
When one adds frequency localization weaker expansions are still possible in the Kerr
case – see [Dy15b, Theorem 2],[DZ13, (13)]. References to the extensive mathematics
literature in the case of Λ = 0 can be found in [Dy15b].
To deﬁne the Kerr–de Sitter metric we consider the manifold X = (r+, rC) × S2,
where r+ is interpreted as the event horizon of the black hole and rC the cosmological
11After this survey ﬁrst appeared Conjecture 3 was proved in the case of ﬁnitely generated hyper-
bolic surfaces by Bourgain–Dyatlov [BD17]. That means that for convex co-compact surfaces, Γ \ H2
– see Figure 19 and [Bo16] – there is a high energy gap for all values, 0 ≤δ < 1, of the dimension of
the limit set of Γ – see (3.31). This is the ﬁrst result about gaps for quantum Hamiltonians for any
value of the pressure PE( 1
2) deﬁned in (3.29). The proof is based on the fractal uncertainty principle
of [DZ15] and ﬁne harmonic analysis estimates related to the Beurling–Malliavin multiplier theorem,
see [MNH06] and references given there.
56
MACIEJ ZWORSKI
Figure 24. Left: numerically computed admissible range of parameters for
the subextremal Kerr–de Sitter black hole (light shaded) and the range to
which the resonance expansions of [Dy15b] apply.
QNM are deﬁned and
discrete for parameters below the dashed line, (1 −Λa2/3)3 = 9ΛM2, see
[Dy15b, §3.2]. Right: The dependence of νmax and νmin on the parameters M
and a in the case of Λ = 0. The dashed line indicates the range of validity of
the pinching condition needed for the Weyl law [Dy15a] recalled in Figure 22.
horizon. The wave equation is formulated on R × X using a Hamiltonian deﬁned on
T ∗(R × X). We denote the coordinates on R × X by (t, r, θ, ϕ) and write (ξt, ξr, ξθ, ξϕ)
for the corresponding conjugate (momentum) variables. In this notation the Kerr–de
Sitter Hamiltonian has the following frightening form:
G = ρ−2(Gr + Gθ),
ρ2 = r2 + a2 cos2 θ,
Gr = ∆rξ2
r −(1 + α)2
∆r
((r2 + a2)ξt + aξϕ)2,
Gθ = ∆θξ2
θ + (1 + α)2
∆θ sin2 θ(a sin2 θ ξt + ξϕ)2,
α = Λa2
3 .
∆r = (r2 + a2)

1 −Λr2
3

−2Mr,
∆θ = 1 + α cos2 θ.
(3.46)
Here Λ > 0 is the cosmological constant, a is the rotation speed (a = 0 corresponds
to the simpler case of the Schwarzschild–de Sitter metric), and M > 0 is a parameter
(in the case of Λ = 0 it is the mass of the black hole) – see Figure 24 for the allowed
range of parameters. The Hamiltonian G is the dual metric to the semi-Riemannian
Kerr–de Sitter metric g . The principal symbol of the wave operator □g is given by G.
We refer to Hintz [Hi15] and Hintz–Vasy [HV14b] for a geometric description of these
metrics and deﬁnitions of asymptotically Kerr–de Sitter metrics.
The key fact is that ∆r has simple zeros at r = r+ and r = rC which gives
Pg(λ) := e−iλt□geiλt : C∞(X) →C∞(X),
X = (r+, rC) × S2,
(3.47)
SCATTERING RESONANCES
57
structure similar to that of P(λ) in (3.12), with r = r+ or r = rC corresponding to
x1 = 0 (when a = 0, r ∈(r+, rC) corresponds to x1 > 0; for rotating black holes the
situation is more complicated but microlocally the structure is similar).
Since we are interested in solving □gw = 0 we consider the null geodesic ﬂow ϕt :=
exp tHG (see (3.23)) on the positive light cone C+ ⊂{G = 0}. (Null stands for G = 0
which is preserved by the ﬂow.) The trapped set, K, consists of null geodesics that
stay away from r = r+, r = rC for all times. We refer to Dyatlov [Dy15b, Prop.3.2] for
the description of this trapped set and the constraints on the parameters a, M and Λ.
Here we remark that it has a particularly simple form when a = 0:
K =

(t, 3M, ω; ξt, 0, ω∗) : (ω, ω∗) ∈T ∗S2,
1 −9ΛM 2
27M 2
|ω∗|2
ω = ξ2
t

,
where | • |ω is the standard metric on T ∗
ωS2.
In general K is symplectic in the sense that the symplectic form on T ∗X is nonde-
generate on the surfaces K = K ∩{t = const}. The ﬂow is r-normally hyperbolic for
any r. That means that there exists a Cr splitting TKC+ = TK ⊕V+ ⊕V−, invariant
under the ﬂow and such that for some constants ν > 0, C > 0,
sup
(x,ξ)∈K
|dϕ∓t|V±| ≤Ce−νt,
sup
(x,ξ)∈K
|dϕ±t|TK| ≤Ceν|t|/r, t ≥0.
(3.48)
In other words, the maximal expansion rates (Lyapunov exponents) on the trapped
set are r-fold dominated by the expansion and contraction rates in the directions
transversal to the trapped set. As shown in Hirsch–Pugh–Schub [HPS77] (see also
[Dy15b, §5.2]) r-normal hyperbolicity is stable under perturbations: when Gε is a time
independent (that is, stationary) Hamiltonian such that Gε is close to G in Cr near
K, the ﬂow for Gε is r-normally hyperbolic in the sense that the trapped set Kε has
Cr regularity, is symplectic and (3.48) holds. For Kerr(–de Sitter) metrics the ﬂow
is r-normally hyperbolic for all r as shown by Wunsch–Zworski [WZ11], Vasy [Va13]
and Dyatlov [Dy15b], essentially because the ﬂow on K is completely integrable. The
dependence of maximal and minimal expansion rates on the parameters is shown in
Figure 24.
Vasy’s method [Va13] which was described in §3.1 applies in this setting. Quasi-
normal modes (QNM) for Kerr–de Sitter metrics are deﬁned as in (3.18): they are
complex frequencies λ such that there exist u = u(r, θ, φ) such that
□g(e−iλtu) = 0 and u continues smoothly across the two horizons.
(3.49)
The connection with (3.18) comes from (3.47) and the fact that Pg(λ)u = 0. The same
deﬁnition works for perturbations.
For Schwarzschild–de Sitter black holes, QNM were described by S´a Barreto–Zworski
[SZ97]: at high frequencies they lie on a pseudo-lattice as in the case of one hyperbolic
58
MACIEJ ZWORSKI
closed orbit [GS87] but with multiplicities coming from the spherical degeneracy. Dy-
atlov [Dy12],[Dy15a] went much further by describing QNM for Kerr–de Sitter black
holes: for small values of rotations he showed a Zeeman-like splitting of multiplicities
predicted in the physics literature, and for perturbations of Kerr–de Sitter black holes,
he obtained a counting law (see Figures 22,24). In particular, for small values of a the
results of [Dy12] show that there are no modes with Im λ ≥0. For Kerr black holes
((3.46) with Λ = 0) Shlapentokh-Rothman [SR15] showed that this is the case in the
full range |a| < M. This suggests the following
Conjecture 4. For a, Λ and M satisfying (1 −Λa2/3)3 > 9ΛM 2 and in the shaded
region of Figure 24 (or in some other “large” range of values), any λ̸ = 0 for which
(3.49) holds satisﬁes Im λ < 0 and λ = 0 is a simple resonance.
The study of QNM is motivated by the expectation that forward solutions to □gu =
f ∈C∞
c (R × X) have expansions in terms of uk’s and λk’s satisfying (3.49),
u(t, r, θ, ϕ) ∼
X
k
e−iλktuk(r, θ, ϕ),
but the convergence and errors can be subtle.
The ﬁrst expansion involving inﬁnitely many QNM lying on horizontal strings of
the pseudo-lattice of [SZ97] was obtained by Bony–H¨afner [BH08]. Using his precise
results on the distribution of QNM for Kerr–de Sitter metrics with small values of a,
Dyatlov [Dy12] obtained similar expansions for rotating black holes. In [Dy15a] he
formulated an expansion of waves for perturbations of Kerr–de Sitter metrics in terms
of a microlocal projector, see also [Dy15b].
Here we will only state a simpler result which is an almost immediate consequence
of Theorem 8, Theorem 10 and of gluing results of Datchev–Vasy [DV12]. For tensor-
valued wave equations on perturbations of Schwarzschild–de Sitter spaces (including
Kerr–de Sitter spaces with small values of a) and in any space-time dimension n ≥4
this result was obtained by Hintz [Hi15]. A more precise formulation valid across the
horizons can be found there.
Theorem 12. Suppose that (X, g) is a stationary perturbation of the Kerr–de Sitter
metric in the sense of [Hi15],[HV14b] and that u is the forward solution □gu = f ∈
C∞
c (R × X). Let νmin be the minimal expansion rate at the trapped set given by (3.36)
(see Figure 24). Then for any ε > 0,
u(t, x) =
X
Im λj>−1
2 νmin+ε
mj
X
m=0
dj
X
ℓ=0
tℓe−iλjtujmℓ(x) + OK(e−(νmin/2−ε)t),
x ∈K ⋐X.
SCATTERING RESONANCES
59
When dj = 0, uj,m,0 and λj satisfy (3.49); otherwise the resonance expansion is com-
puted from the residue of λ 7→Pg(λ)−1e−iλt – see [HV14b, §5.1.1] (and [DZ, Theorem
2.7] for a simple example).
