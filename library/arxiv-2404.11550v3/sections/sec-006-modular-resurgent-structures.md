---
doc_id: arxiv-2404.11550v3
doc_title: "Modular resurgent structures"
section_id: sec-006-modular-resurgent-structures
section_title: "Modular resurgent structures"
section_number: null
pages: 15-18
source_pdf: arxiv-2404.11550v3.pdf
source_sha256: e54620fc3f2b343a
toc_source: outline
---
Modular resurgent structures
Our previous discussion highlights the leading role of the L-functions and their functional equation
in describing new features of a particular type of resurgent asymptotic series. In this section, we
address the relationship between quantum modularity and resurgent structures, which will clarify
our choice of name for the paradigm of modular resurgence. We start by proposing the following
definitions of modular resurgent structure and modular resurgent series (MRS).
Definition 3.2. A Gevrey-1 asymptotic series ˜g ∈CJyK has a modular resurgent structure if the
following conditions hold.
– 14 –
1. The Borel transform B[˜g] ∈C{ζ} has a tower of singularities at the locations ζm = Am,
m ∈Z̸=0, for some constant A ∈C, in the complex ζ-plane.
2. For every m ∈Z̸=0, the resurgent series at the singularity ζm is the constant function Sm ∈C,
i.e., the Stokes constant.
3. The Stokes constants Sm, m ∈Z̸=0, are the coefficients of two L-functions
L+(s) =
X
m>0
Sm
ms ,
L−(s) = −
X
m>0
S−m
ms .
(3.26)
A Gevrey-1 asymptotic series with a modular resurgent structure is a modular resurgent series.
Note that in the definition of a modular resurgent structure, we have left unspecified the type
of singularities appearing in the Borel plane. However, their nature directly affects the expression
of the coefficients of the asymptotic series ˜g(y). For instance, when all singularities in the tower
are simple poles, as in Propositions 3.1 and 3.2, the perturbative coefficients depend on the Stokes
data via the exact large-order relations in Eq. (3.5). Recall that this assumption is made throughout
Section 3.1. In fact, the modular resurgence paradigm, as discussed before, applies to a canonical
pair of MRSs ˜g(y) and ˜f(y) whose Borel transforms possess a tower of simple poles and such that
one reproduces the asymptotic expansion of the discontinuity of the other (see Corollary 3.5). The
paradigm thus formalizes an exchange of perturbative and non-perturbative information between
opposite asymptotic regimes in the same spirit as strong-weak dualities in physical theories. Notice
also that not all MRSs fulfill the criteria for the paradigm to apply.
The conjectures
Let us now state our main conjectures. Specifically, a q-series with modular resurgent asymptotics
is expected to be a holomorphic quantum modular form and, if it is the inverse Mellin transform of
an L-function, to agree with the median resummation of its asymptotic expansion.
Conjecture 1. Let g: H →C be a q-series where q = e2πiy. If its Mellin transform is an L-function
and its asymptotic expansion ˜g(y) as y →0 with ℑ(y) > 0 has a modular resurgent structure, then
the median resummation of ˜g(y) reconstructs the original function g(y), that is,
Smed
θ
[˜g](y) = g(y) ,
y ∈H ∩{ℜ(e−iθy) > 0} ,
(3.27)
where θ is the argument of the singularities in the Borel plane.
Conjecture 2. Let g: H →C be a q-series where q = e2πiy. If its asymptotic expansion ˜g(y) as
y →0 with ℑ(y) > 0 has a modular resurgent structure, then the function g(y) is a holomorphic
quantum modular form for a subgroup Γ ⊆SL2(Z).
We can attempt to change the assumptions in Conjectures 1 and 2 along the same lines as in
Zagier’s strange identity [30] and consider functions that are defined only over the rationals. This is,
in fact, the setting where quantum modular forms were originally introduced [2], as briefly discussed
in Section 2.2. Conjectures 1 and 2 then become the following.
Conjecture 3. Let g: Q →C be a q-series where q = e2πiy. If its Mellin transform is an L-function
and its asymptotic expansion ˜g(y) as y →i0 extends to y ∈C and has a modular resurgent structure,
then the median resummation of ˜g(y) reconstructs the original function g(y), that is,
Smed
θ
[˜g](y) = g(y) ,
y ∈Q ∩{ℜ(e−iθy) > 0} ,
(3.28)
where θ is the argument of the singularities in the Borel plane.
– 15 –
Conjecture 4. Let g: Q →C be a q-series where q = e2πiy. If its asymptotic expansion ˜g(y) as
y →i0 extends to y ∈C and has a modular resurgent structure, then the function g(y) is a quantum
modular form for a subgroup Γ ⊆SL2(Z).
We stress that to perform a resurgent analysis of the formal power series ˜g(y) appearing in
Conjectures 3 and 4, it is necessary to complexify the variable y. Namely, ˜g(y) must be analytically
continued to y ∈C. In Conjecture 3, the median resummation Smed
θ
[˜g](y) is then restricted to the
original domain of the function g(y) to make sense of Eq. (3.28).
Remark 3.2. Not all (holomorphic) quantum modular forms give rise to MRSs. Indeed, by con-
struction, those whose cocycle hγ has a convergent asymptotic expansion at γ−1(∞) for all γ ∈Γ
cannot be described via modular resurgence. For instance, this is the case of the function ˜∆defined
in Eq. (2.23), whose cocycle is a polynomial—hence, its resurgent structure is empty.
Note that the generating function of the Stokes constants in Eq. (3.13) is supported on C \ R.
Indeed, all statements above can be recast for a q-series g: H−→C, in which case the relevant
asymptotic expansion is obtained in the limit y →0 with ℑ(y) < 0.
As we discuss in Section 4, Conjectures 1 and 2 are verified by the generating functions of the
weak and strong coupling Stokes constants for log Tr(ρP2) [21, 22] (see Section 4.1) and a family of
examples built from the theory of Maass cusp forms and their periods (see Theorems 4.2 and 4.3).
Besides, if we relax the assumption that g must be a q-series, then MRSs satisfying our conjectures
can be built from general cusp forms (see Theorem 4.4). Evidence in support of Conjectures 3 and 4
is given by the Kontsevich–Zagier series7 [17, 30], the WRT invariants for a family of Seifert fibered
homology spheres [15, Theorem 3], the LMO ( ˆZ) invariants for a family of plumbed 3-manifolds [3, 4],
and conjecturally the q-series σ and σ∗in [2, Example 1]. According to [17, Conjecture 1.4], yet
more instances of Conjecture 3 might appear in quantum topology. We leave a more comprehensive
overview of current evidence for future work.
The role of L-functions
As we have already pointed out, the modular resurgence paradigm of Section 3.1 is essentially
governed by the functional equation for the L-functions defined by the Stokes constants. However,
at this stage, more assumptions may be needed to fully characterize these resurgent L-functions and
potentially enable us to prove the modular resurgence conjectures of Section 3.2. Let us collect here
some considerations in this direction.
Firstly, Proposition 3.4 implies that the asymptotic series of the generating function of the Stokes
constants is dictated by the analytic continuation of the corresponding L-function. This is the core
of the modular resurgence paradigm represented by the commutative diagram in Eq. (3.24). In some
examples, as in the case of Eq. (4.23), the functional equation for L±(s) in Eq. (3.12) is written in
terms of the same L-functions. Equivalently, it might occur that the asymptotic expansion in the
limit y →0 with ℑ(y) > 0 (respectively, ℑ(y) < 0) of the generating function of the Stokes constants
{Sm}, m ∈Z̸=0, which are obtained from the resurgence of a MRS ˜g(y), reproduces the same ˜g+(y)
(respectively, ˜g−(y)). In this case, the diagram in Eq. (3.24) reduces to the one below.
L±(s)
g(y)
˜g(y)
{Sm}
functional
equation
inverse Mellin
y→0
resurgence
L-function
(3.29)
7In the case of the Kontsevich–Zagier series, the resurgent structure has a half-tower of fractional power singularities,
and not simple poles, contrary to what occurs in the examples discussed in this paper.
– 16 –
This simplified version of the modular resurgence paradigm is observed, among others, in the exam-
ples of the series σ and σ∗, whose L-function was first studied by Cohen in [34].8 More generally, a
similar behavior is observed when g is the function associated with a Maass cusp form of the kind
considered in [25]. See Proposition 4.1.
Secondly, we might ask how to distinguish which L-functions can appear within the modular
resurgence framework and which cannot. For instance, can L-functions coming from modular forms
occur? As we will discuss in Section 4.3, when Lg(s) is the L-function associated with a general
cusp form g : H →C, we can take the generating function in Eq. (3.13) to be the Fourier series
of g(y) itself. However, the asymptotic expansion of the cusp form for y →0 gives a convergent
power series—in other words, the resurgent structure is trivial. An additional step is then warranted,
although at the cost of breaking modular invariance. Namely, we will argue that adding to g an
appropriate correction that is uniquely and explicitly determined by its Fourier coefficients, we can
construct a new function f : H →C, and expanding the latter in the limit y →0 yields a Gevrey-1
asymptotic series ˜f ∈C[[y]]. In this case, the simplified modular resurgence diagram in Eq. (3.29)
does not close, as pictured below.
Lg(s)
g(y)
f(y)
˜f(y)
{Am}
inverse Mellin
y→0
resurgence
L-function
(3.30)
This implies that L-functions coming from general cusp forms cannot appear in the original version
of the modular resurgence paradigm. Nonetheless, as we prove in Section 4.3, the above formal
power series ˜f fits the definition of a modular resurgent series and the function f satisfies the theses
of Conjectures 1 and 2 despite not being a q-series.
