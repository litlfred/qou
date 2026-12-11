---
doc_id: arxiv-1609.03550v3
doc_title: "MATHEMATICAL STUDY OF SCATTERING RESONANCES"
section_id: sec-015-32-resonance-free-regions
section_title: "Resonance free regions"
section_number: 3.2
pages: 45-55
source_pdf: 1609.03550v3.pdf
source_sha256: d9b63faf88f4c84d
toc_source: outline
doc_brief: "MATHEMATICAL STUDY OF SCATTERING RESONANCES — 25 sections: Front matter; Introduction; Motivation from quantum mechanics"
---
P = P(h) := −h2∆g + V,
(3.20)
on Riemannian manifolds (M, g) where M is isometric to (Rn, g0) outside of a com-
pact set, with g0 the Euclidean metric, and V ∈C∞
c (Rn; R). More general classes of
metrics and potentials can be considered – see [Sj96a]. We could also generalize the
class of manifolds – see [WZ00]. Later in this section we will also discuss the case of
asymptotically hyperbolic manifolds of §3.1.
The method of complex scaling (see [Sj96a],[WZ00]) gives (see Figure 20)
(P −z)−1 : C∞
c (M) →C∞(M)
continues meromorphically from Im z > 0
to Im z > −θ Re z, Re z > 0.
(3.21)
We denote the set of poles of (P(h) −z)−1, that is the set of resonances of P(h), by
Res(P(h)) (we include h to stress the dependence on our semiclassical parameter).
The asymptotic parameter h is supposed to be small and we will consider resonances
of P(h) near a ﬁxed energy level. When V ≡0 then the limit h →0 corresponds to
of radiation patterns of resonant states, F in (3.10), also when the metric is not even. The award of
the prize (see footnote 6) took place at http://www.latabledulancaster.fr on November 30, 2016.
46
MACIEJ ZWORSKI
the high energy limit but even in that case the link with physical intuitions around
classical/quantum correspondence is useful.
The distribution of resonances is closely related to the properties of the classical
Hamiltonian ﬂow
ϕt : T ∗M →T ∗M,
ϕt := exp(tHp),
p := |ξ|2
g + V (x),
(3.22)
where T ∗M is the cotangent bundle of M, and Hp is the Hamilton vector ﬁeld of p. In
local coordinates (x, ξ) ∈T ∗M, x ∈M,
Hp =
n
X
j=1
∂ξjp ∂xj −∂xjp ∂ξj.
(3.23)
To deﬁne the trapped set we ﬁrst deﬁne incoming and outgoing sets at a given
interval of energies J ⊂R:
Γ±
J := {(x, ξ) ∈p−1(J) : π(ϕt(x, ξ))̸ →∞as t →∓∞},
π : T ∗M →M,
π(x, ξ) := x.
(3.24)
and the trapped set at energy E:
KJ = Γ+
J ∩Γ−
J .
(3.25)
If J = {E} then we write K{E} = KE. The simplest is “non-trapping scattering” in
which KE = ∅. This implies that KJ = ∅for some neighbourhood J of E – see [DZ,
§6.1] for other basic properties of Γ± and K.
The behaviour of the ﬂow near the trapped set has an eﬀect on the distribution of
scattering resonances and in particular on the type of resonance free regions. As in
§2.4 we consider diﬀerent possibilities:
Im z > −G(h),
| Re z −E| < δ,
G(h) =







(a)
e−α/h,
α > 0
(b)
γh
(c)
Mh log 1
h
(d)
γhβ,
β ∈R, γ > 0
(3.26)
In the case of P(h) = −h2∆g (or for obstacle problems) this is equivalent to resonance
free regions (2.45) with
F(x) = 2xG(1/x).
(3.27)
Note that λ2 = h2z; this is consistent with dynamical quantities deﬁned for p = |ξ|2
g
in the z-picture and for p = |ξ|g in the λ picture. Nevertheless this is potentially
confusing when comparing results involving (3.29) and (3.36).
The following table indicates various stable dynamical conﬁgurations with pointers
to the literature (we refer to (3.26) for the types of resonance free regions):
SCATTERING RESONANCES
47
Hamiltonian ﬂow
Resonance free region and resolvent bounds
General case
(a) [Bu02],[CV02],[Vo14],[Da14],[RT15],[Sh16],[DZ, §6.4];
optimal for shape resonances [HS86],[FLM11], and
for “resonances from quasimodes” [TZ98],[St99]
[Gan15],[DZ, §7.3]; corresponding cut-oﬀresolvent
bounds (cf.(2.46)) also optimal [DDZ15]
Normally hyperbolic trapping
(b) with γ given by a “Lyapounov exponent” [Dy16a],
[GS88], [NZ15], [WZ11],[DZ, §6.3];
optimal for one closed hyperbolic orbit [GS87]
and for r-normally hyperbolic trapping [Dy15a]
Hyperbolic trapped set
(b) with γ determined by a topological pressure of
the trapped set [NZ09a]; an improved gap expected;
known for hyperbolic quotients [Na05],[St11],[DZ15]
Smooth non-trapping
(c) with arbitrarily large M [Ma02b],[SZ07]
a-Gevrey non-trapping
(d) with β = 1 −1/a [Ro01]
Analytic non-trapping
(d) with β = 0 [HS86],[Sj90]; optimal with density
∼h−n via Sj¨ostrand’s trace formula [Sj96b], [DZ, §7.4]
(See Deﬁnitions 4,5 for deﬁnitions hyperbolic and normally hyperbolic trapped sets
and (3.29),(3.36) for deﬁnitions of “Lyapounov exponenents” and topogical pressure
respectively; smooth, Gevrey and analytic refers to the regularity of the coeﬃcients of
the operator P.)
The ﬁrst case we will consider is that of hyperbolic trapped sets:
Deﬁnition 4. Suppose that dp|p−1(E)̸ = 0. We say that the ﬂow ϕt is hyperbolic on
KE, if for any ρ ∈KE, the tangent space to p−1(E) at ρ splits into ﬂow, unstable and
stable subspaces:
i) Tρ(p−1(E)) = RHp(ρ) ⊕E+
ρ ⊕E−
ρ ,
dim E±
ρ = n −1
ii) dϕt
ρ(E±
ρ ) = E±
ϕt(ρ) ,
∀t ∈R
iii) ∃λ > 0 , and a smooth metric ρ 7→∥• ∥ρ such that
∥dϕt
ρ(v)∥ϕt(ρ) ≤e−λ|t|∥v∥ρ ,
for all v ∈E∓
ρ , ±t ≥0.
(3.28)
For more on this in dynamical systems see [KH97, §17.4]. One important property
is the stability of this condition. We also remark that the existence of the metric ∥•∥ρ
in part (iii) or (3.28) follows from the same estimates for some metric with Ce−λ|t| on
the right hand side. Examples include p = |ξ|2
g where the curvature is negative near
the trapped set or p = |ξ|2 + V (x) where V is a potential given by several bumps (see
48
MACIEJ ZWORSKI
[NZ15, Figure 1]). In obstacle scattering trapped sets are hyperbolic for several convex
obstacles satisfying Ikawa’s non-eclipse condition (see [NSZ14, (1.1)]).
A dynamically deﬁned function which plays a crucial role here is the topological
pressure. We present a deﬁnition valid when closed trajectories are dense in KE – that
is the case in the examples mentioned above. Let γ denote a closed trajectory of ϕt
on p−1(E) and Tγ its length. We then deﬁne
PE(s) := lim
T→∞
1
T log
X
T≤Tγ≤T+1
J+(γ)−s,
J+(γ) :=
Z Tγ
0
ϕ+(ϕt(ργ))dt,
ργ ∈γ,
ϕ+(ρ) := d
dt log det(dϕt(ρ)|+
Eργ )|t=0
(3.29)
and the expression is independent of the choice of ργ ∈γ and of the density deﬁning
the determinant. (Strictly speaking this is the pressure associated to −sϕ+ but as that
is the only one we will consider we just call it the pressure.)
This deﬁnition is not the one that is in fact useful in the study of resonances but it
is the simplest one to state. It can be interpreted as follows: because of (iii) in (3.28)
we have J+(γ) > 1 (here we choose the determinant using the density coming from the
metric ∥• ∥ρ) and this expression measures the averaged rate of expansion in ustable
directions E+
ργ along the closed orbit γ. Hence J+(γ)−s gets smaller with increasing
s. On the other hand, the count over closed orbits of length Tγ ∼T measures the
complexity of the dynamical system: it is more complex if there are more closed orbits
of lengths in [T, T + 1]. It follows that for s > 0, PE(s) measures the ﬁght between
complexity and dispersion in the unstable directions. If PE(s0) = 0 then for s > s0
the dispersion wins. For two dimensional systems the Bowen pressure formula shows
that the Hausdorﬀdimension of the trapped set is given in terms of s0:
dim KE = 2s0 + 1,
(3.30)
– see for instance [Io08] and references given there. When p = |ξ|2
g on a convex co-
compact surface, M = Γ\H2 – see Figure 19 – then, in that special constant curvature
case, we have for any E > 0,
dim KE = 2δ + 1,
PE(s) = 2E−1
2(δ −s),
δ := dim Λ(Γ),
Λ(Γ) := Γz ∩∂H2.
(3.31)
The set Λ(Γ) is called the limit set of Γ and the deﬁnition does not depend on the
choice of z ∈H2 – see [Bo16] and references given there.
The analogue of Ikawa’s result for several convex obstacles [Ik88], postulated in-
dependently in the physics literature by Gaspard–Rice [GR89], was established for
operators of the form (3.20) by Nonnenmacher–Zworski [NZ09a],[NZ09b]. Thanks to
the results of §3.1 the result also holds for −h2∆g on even asymptotically hyperbolic
SCATTERING RESONANCES
49
manifolds. In that case it generalizes celebrated results of Patterson and Sullivan (see
[Bo16]) formulated using dimension of the limit set (3.31). That gap is shown as the
top line on the right graphs in Figure 21.
Theorem 9. Suppose that an operator (3.20) has a hyperbolic trapped set at energy
E, in the sense of Deﬁnition 4. If the pressure deﬁned in (3.29) satisﬁes
0 > PE(1
2)
(3.32)
then there are no resonances near E with Im z > hPE(1
2).
More precisely, if γE(δ) := min|E−E′|≤δ(−PE′(1
2)) then
∃δ > 0 ∀γ < γE(δ) ∃h0
Res(P(h)) ∩([E −δ, E + δ] −ih[0, γ]) = ∅,
(3.33)
when h < h0. In addition for any χ ∈C∞
c (M), we have, for some c, C > 0,
∥χ(P −z)−1χ∥L2→L2 ≤Ch−1+cIm z/h log 1
h ,
(3.34)
for z ∈[E −δ, E + δ] −ih[0, γ].
It is not clear if the pressure condition (3.32) is needed to obtain a resonance strip
– see Theorem 11 below. What seems to be clear is that PE(1
2) is a robust classical
quantity determining the strip while the improvements require analysing quantum
eﬀects. The upper bound (3.34) is optimal for Im z = 0 thanks to a general result of
Bony–Burq–Ramond [BBR10],[DZ, §7.1].
Applications of the estimate (3.34) include local smoothing estimates with a logarith-
mic loss by Datchev [Da09] and Strichartz estimates with no loss by Burq–Guillarmou–
Hassell [BGH10]. The method of proof was used by Schenck [Sc10] to obtain decay
estimates for damped wave equations and by Ingremeau [In15] to describe distorted
plane waves in quantum chaotic scattering.
For an outline of the proof and a more relevant description of the pressure function we
refer to [NZ09a, §2] and to an excellent survey by Nonnenmacher [No11, §8.1] where a
discussion of optimality can also be found. Here we make one general comment relevant
also in the case of Theorem 10 below. Thanks to the “gluing” results of Datchev–Vasy
[DV12] one can prove existence of the pole free region (3.33) and the cut-oﬀresolvent
bound (3.34) for a simpler operator modiﬁed by a complex absorbing potential 10:
PW := −h2∆g + V (x) −iW,
W ∈C∞(M; [0, 1]),
with W(x) ≡1 for |x| > R where R is chosen large enough. The operators PW −z :
H2 →L2 are Fredholm operators for Im z > −1 and are invertible for Im z > 0. As
10This method is related to a method used in chemistry to compute resonances – see [RM95] and
[SM92] for the original approach and [J∗14] for some recent developments and references. A simple
mathematical result justifying this computational method is given in [Zw16b]: if V ∈L∞
comp(Rn) then
the eigenvalues of −∆+ V −iεx2 converge to resonances of −∆+ V uniformly on compact subsets
of the region arg z > −π/4.
50
MACIEJ ZWORSKI
Figure 21. Left: resonances for X(6, 7, 7) and Y (7, 7, π/2) from [Dy16b,
Appendix] (see Figure 19 for the deﬁnition and picture of these surfaces; here
we show the poles of the continuation of (−∆g −λ2 −1
4)−1). The top line
is the pressure gap (3.33) with P(1
2) = 1
2 −δ. The lower line is given by
half of the classical decay rate, P(1)/2 = (1 −δ)/2 where δ is the dimension
of the limit sets for the two surfaces – see (3.31). Right: numerical illustra-
tion of Theorems 13 and 14 with the standard [GLZ04],[DD13] and improved
[Dy16b] fractal Weyl laws – see §3.4 – for the corresponding surfaces; here
N(R, β) is the number of resonances in | Re λ| ≤R, Im λ > 1
2 + (β −1)δ.
The “chain patterns” visible on the left (which are even more pronounced for
more symmetric systems such as X(ℓ, ℓ, ℓ) – see [BW16]) have been recently
investigated by Weich [We15].
shown in [NZ15, §8] the estimates on (PW −z)−1 imply estimates (3.34) while being
easier to obtain.
The trapped sets to which Theorem 9 applies are typically fractal. In fact, in di-
mension 2 the condition PE(1
2) < 0 is equivalent to the trapped set being ﬁlamentary
in the sense that dim KE < 2, that is the trapped set is below the mean of the max-
imal dimension 3 and the minimal dimension 1 (direction of the ﬂow). We will now
consider another case in which the trapped set is smooth but with hyperbolicity in the
transversal direction:
Deﬁnition 5. We say that the Hamiltonian ﬂow is normally hyperbolic at energy E if
for some δ and J = [E −δ, E +δ], KJ is a smooth symplectic submanifold of T ∗M, and
there exists a continuous distribution of linear subspaces, KJ ∋ρ 7−→E±
ρ ⊂Tρ(T ∗M),
SCATTERING RESONANCES
51
Re λ
Im λ
−1
2 (νmin−ε)
−1
2 (νmax+ε)
−(νmin−ε)
R
Figure 22. A schematic presentation of the results of [Dy15a] for an operator
−∆g with an r-normally hyperbolic trapped set. Here R = 1/h and we use the
resolvent (−∆g −λ2)−1. The resonance free strip is the same as in Theorem
10 and the resonances in the strip Im λ > −1
2(νmax + ε) satisfy a Weyl law:
|{λ : Im λ > −1
2(νmax + ε), 0 < Re λ < R}| ∼Rn−1 vol(K[0,1])/(2π)n−1 – see
[Dy15a, Theorem 3].
invariant under the ﬂow, dϕt(E±
ρ ) = E±
ϕt(ρ), satisfying, dim E±
ρ = d⊥and
TρKJ ∩E±
ρ = E+
ρ ∩E−
ρ = {0},
Tρ(T ∗X) = TρKδ ⊕E+
ρ ⊕E−
ρ ,
∀v ∈E±
ρ ,
∀t > 0,
∥dϕ∓t(ρ)v∥ϕ∓t(ρ) ≤Ce−λt∥v∥ρ ,
(3.35)
form some smoothly varying norm on Tρ(T ∗M), ρ 7→∥• ∥ρ.
This dynamical conﬁguration is stable under perturbations under a stronger addi-
tion condition of r-normal hyperbolicity. Roughly speaking that means that the ﬂow
on KJ has weaker expansion and contraction rates than the ﬂow in the transversal di-
rections – see [HPS77],[Dy15a] for precise a deﬁnition and (3.48) below for an example.
Normally hyperbolic trapping occurs in many situations: for instance, for null ﬂows
for black hole metrics, see [DZ13],§3.3, and in molecular dynamics, see [NZ15, Re-
mark 1.1],[SWW06],[G∗10]. Another important example comes from contact Anosov
ﬂows lifted to the cotangent bundle, see [Ts12],[NZ15, Theorem 4], §4.4. The following
general result was proved by Nonnenmacher–Zworski [NZ15]:
Theorem 10. Suppose that for P given by (3.20) and that at energy E the trapped
set is hyperbolic in the sense of Deﬁnition 5. Deﬁne the minimal expansion rate by
νmin := lim inf
t→∞
1
t inf
ρ∈KE log det

dϕt|E+
ρ

.
(3.36)
Then near E there are no resonances with Im z > −hνmin/2. More precisely
∃δ ∀ε > 0 ∃h0
Res(P(h)) ∩
 [E −δ, E + δ] −ih1
2[0, µmin −ε]

= ∅,
(3.37)
and the estimate (3.34) holds in this resonance free region.
For more general trapped sets but for analytic coeﬃcients of P and without the
estimate (3.34), the resonance free region (3.37) was obtained early on by G´erard–
Sj¨ostrand [GS88]. Sometimes, for instance in the case of black holes, d⊥= 1 (see
52
MACIEJ ZWORSKI
(3.35)), Γ±
J (see (3.24)) are smooth, and TρKJ ⊕E+
ρ = TρΓ±
J . In that case a resonance
free region Im z > −h/C and the bound (3.34) was obtained by Wunsch–Zworski
[WZ11]. An elegant proof with the width (3.36) and a sharp resolvent estimate was
given by Dyatlov [Dy16a][DZ, §6.3]. The width given by νmin is essentially optimal as
one can already see from the work of G´erard–Sj¨ostrand [GS87] on the pseudo-lattice
of resonances generated by a system with one hyperbolic closed orbit. A general result
was provided by Dyatlov [Dy15a]: if KE is r-normally hyperbolic for any r and if the
maximal expansion rate νmax satisﬁes νmax < 2νmin, then the resonance free region
is essentially optimal in the sense that in the strip below Im z = hνmin/2 there exist
inﬁnitely many resonances – see Figure 22.
We now discuss improvements over the pressure gap. The ﬁrst such improvement for
scattering resonances was achieved by Naud [Na05] who extended Dolgopyat’s method
[Do98] to the case of convex co-compact quotients and showed that there exists γ > 0
such that when δ < 1
2 (see (3.31)) then there are no resonances other than i(δ −1
2)
with Im λ > δ −1
2 −γ. The Dolgopyat method was further developed by Stoyanov
[St11] for higher dimensional quotients (as an application of general results) and by
Oh–Winter [OW16] for uniform gaps for arithmetic quotients. Petkov–Stoyanov [PS10]
also adapted Dolgopyat’s method to the case of several convex obstacles. All of these
results assume that PE(1
2) ≤0.
A new method for obtaining improved resonance free regions, applicable also when
PE(1
2) > 0, was introduced by Dyatlov–Zahl [DZ15]. It is based on a fractal uncer-
tainty principle (FUP) which in [DZ15] was combined with an investigation of additive
structure of limit sets (see (3.31)) to obtain an improved gap for quotients Γ\H2, with
δ(Γ) ≈1
2. In particular that produced the ﬁrst resonance free strips when PE(1
2) > 0.
Roughly speaking the standard uncertainty principle says that wave functions can-
not be strongly localized in both position and frequency near a point. The fractal
uncertainty principle (FUP) states that a wave function cannot be strongly localized
in both position and frequency near a fractal set. To describe FUP rigorously we will
use a simpler model studied recently by Dyatlov and Jin [DJ16]: open quantum maps
with products of exact Cantor sets as trapped sets.
Open quantum maps have been studied in physics and mathematics. They are quan-
tizations of symplectic relations on T2 = R2/Z2 where the symplectic relations have
features of Poincar´e maps in scattering theory: see Nonnenmacher [No11, §5] for a gen-
eral introduction, [DJ16, §1.4] for references to the physics literature, Nonnenmacher–
Sj¨ostrand–Zworski [NSZ11] for a reduction of chaotic scattering problems to quan-
tizations of Poincar´e maps and Nonnenmacher–Zworski [NZ07] for quantization of
piecewise smooth relations.
An example of a piecewise smooth symplectic relation is shown on the left in Fig-
ure 23: the torus is divided into ﬁve “vertical strips”, three of them are thrown out and
SCATTERING RESONANCES
53
Spectrum
P(1/2)
FUP
P(1)/2
Figure 23. Left: a schematic representation of an open baker map (a piece-
wise smooth symplectic relation) κM,A: R2/Z2 ∋(y, η) 7→(My−a, (η+a)/M),
(y, η) ∈(a/M, (a + 1)/M), a ∈A ⊂{0, . . . , M −1}, here with M = 5,
A = {1, 3}. A quantization, B5N, of this open map (relation) is given in
(3.38). Right: resonances of B5N with N = 54. Diﬀerent theoretical gaps are
also shown: for this quantum map the fractal uncertainty principle (FUP) of
[DJ16],[DZ15] does produce an optimal gap.
the remaining two are stretched/contracted and then shifted (the caption to Figure 23
has a general formula for κM,A.) This relation, κ5,{1,3}, is quantized by the following
family of matrices:
B5N := F∗
5N






0
0
0
0
0
0
χNFNχN
0
0
0
0
0
0
0
0
0
0
0
χNFNχN
0
0
0
0
0
0






(3.38)
where FL is the unitary Fourier transform on ℓ2
L := ℓ2(Z/LZ), χN := diag (χ(j/N))
for χ ∈C∞
c ((0, 1); [0, 1]).
On the classical level a relation κ deﬁnes discrete time analogues of (3.24) and (3.25):
Γ± :=
\
±r≥0
κr(T2),
K = Γ+ ∩Γ−.
54
MACIEJ ZWORSKI
In the case of κM,A we have
Γ−= C × S1,
Γ+ = S1 × C,
K = C × C,
dim K = 2δ,
C :=
\
k
[
j∈Ck
 j
M k , j + 1
M k

,
Ck :=
(k−1
X
j=0
ajM j : aj ∈A
)
,
δ := dim C = log |A|
log M .
(3.39)
If we think of T2 as being an analogue of a hypersurface Σ transversal to the ﬂow
then K is the analogue KE ∩Σ. The linearization of κM,A (at regular points) has
eigenvalues M, M −1 and hence we can think of κ as the ﬂow at time t = log M with
the expansion rate λ = 1 (see (iii) in (3.28)). The pressure of the suspension at time
log M is given by
P(s) = δ −s,
(3.40)
see [No11, §8] for a discussion of pressure for suspensions.
The operator BN is considered as quantization of the propagator at time t = log M
with h = 2π/N. Hence the conceptual correspondence between eigenvalues of BN and
resonances of semiclassical operators P(h) (established in some cases in [NSZ11]) is
Spec(BN) ∋λ = e−itz/h ←→z ∈Res(P(h)).
Since t = log M the correspondence between resonances free regions is given by the
following
([1, 2] −ih[0, γ]) ∩Res(P(h)) = ∅←→Spec(BN) ∩{|λ| ≥M −γ} = ∅.
(3.41)
In view of this and (3.40) the analogue of (3.33) is
∀ε > 0
Spec(BN) ∩{|λ| ≥M δ−1
2 +ε} = ∅,
N ≥Nε,
(3.42)
see [No11, §8].
The general principle of [DZ15] and [DJ16] for quantization of κM,A goes as follows.
In the notation of (3.38) and (3.39) we say that
FUP holds with exponent γ ⇐⇒∥1lCk FN 1lCk ∥ℓ2
N→ℓ2
N ≤CN −γ.
(3.43)
Then we have (see [DJ16, Proposition 2.7] for this case and [DZ15, Theorem 3] for the
case of convex co-compact quotients)
FUP holds with exponent γ
=⇒∀ε > 0 Spec(BN) ∩{|λ| ≥M −γ+ε} = ∅,
for N > Nε,
The case of γ = 1
2 −δ is easy to establish but a ﬁner analysis of FUP gives [DJ16]:
SCATTERING RESONANCES
55
Theorem 11. Suppose that BN is a quantization of κM,A and δ is given in (3.39).
Then there exists
β > max(0, 1
2 −δ)
(3.44)
such that
∀ε > 0
Spec(BN) ∩{|λ| ≥M −β+ε} = ∅,
N > Nε.
(3.45)
A numerical illustration of Theorem 11 is shown in Figure 23.
In the example
presented there the numerically computed best exponent in FUP (3.43) is sharp. Some
other examples in [DJ16] show however that it is not always the case. We will return
to open quantum maps in §3.4.
Theorem 11 is the strongest gap result for hyperbolic trapped sets and it suggests
that a resonance free strip of size h exists for all operators P(h) with such trapped
sets:
Conjecture 3. 11 Suppose that P(h) given by (3.20) has a compact hyperbolic trapped
set KE in the sense of Deﬁnition 4 (and M is a manifold for which we have an eﬀective
meromorphic continuation of (P(h) −z)−1). Then there exists γ > 0, δ > 0 and h0
such that
Res(P(h)) ∩([E −δ, E + δ] −ih[0, γ]) = ∅,
h < h0.
