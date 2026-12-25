---
doc_id: arxiv-2404.11550v3
doc_title: "Modular resurgent structures"
section_id: sec-005-new-perspectives-on-resurgence-via-l-functions
section_title: "New perspectives on resurgence via L-functions"
section_number: null
pages: 9-15
source_pdf: arxiv-2404.11550v3.pdf
source_sha256: e54620fc3f2b343a
toc_source: outline
---
New perspectives on resurgence via L-functions
One of the main features of resurgent asymptotic series is that one can compute the non-perturbative
information hidden in the divergence of their coefficients by studying the structure of singularities
in the Borel plane. Namely, starting from a germ at the origin, that is, the Borel transform of
the asymptotic series, and analytically continuing it to the whole complex plane, it is possible to
reconstruct a new germ at each singular point, as briefly reviewed in Section 2.1. This collection of
resurgent germs of analytic functions dictates the exponentially small corrections to be added to the
original, divergent formal power series.
– 8 –
In the example of the spectral trace of local P2, the resurgent structure appears trivial at first
glance, as the germs at the singularities are all constants. Yet, as first discovered in [21] and fully
decoded in [22], when globally viewed as a sequence, these constants possess rich analytic number-
theoretic properties that make contact with the realm of L-functions and quantum modular forms.
Furthermore, when considering both weak and strong coupling limits, a unique strong-weak resurgent
symmetry holds, exchanging the perturbative and non-perturbative data in the two regimes. Since
these features can be generalized to a whole new class of asymptotic series, the results of [21, 22]
encourage us to adopt a novel perspective and motivate the following discussion.
Let us start by clarifying the notions of L-series and L-function adopted throughout this work.
Definition 3.1. A Dirichlet series is a formal series of the type
F(s) =
∞
X
m=1
Am
ms ,
(3.1)
where s is a formal variable and {Am} is a sequence of complex numbers. If the series converges
absolutely in the right half-plane {ℜ(s) > α} ⊂C, where
α := inf {α ∈R : F(s) converges absolutely for ℜ(s) > α} ,
(3.2)
then F(s) defines a holomorphic function there and α is called abscissa of (absolute) convergence. If
the coefficients are multiplicative, i.e., Amn = AmAn whenever m, n are coprime, then F(s) satisfies
the Euler product expansion4
F(s) =
Y
p∈P
∞
X
e=0
Ape
pes ,
ℜ(s) > α ,
(3.3)
where P is the set of prime numbers. A Dirichlet series that converges absolutely in a right half-plane
and satisfies the Euler product in that region is called L-series. When it exists, the meromorphic
continuation of an L-series to a larger domain containing {ℜ(s) < 0} ⊂C defines an L-function.
If the Dirichlet series in Eq. (3.1) converges absolutely with abscissa α, some moderate bounds
on the growth of the coefficients and their partial sums as m →∞follow. In particular,
∀ε > 0 ,
|Am| = o(mα+ε) ,
N
X
m=1
|Am| = O(Nα+ε) .
(3.4)
We can now formally present and prove the relevant statements that serve as building blocks
in the new paradigm of modular resurgence. The following result is a generalization of the exact
large-order relations of [21, Sections 4.2.3 and 4.3.3].
Proposition 3.1. Let ˜g(y) = P∞
n=1 anyn ∈C[[y]] be a Gevrey-1 asymptotic series such that
an = Γ(n)
2πi
X
m∈Z̸=0
Sm
ζnm
,
n ∈Z>0 ,
(3.5)
where ζm, Sm, m ∈Z̸=0, are complex numbers satisfying P
m∈Z̸=0 |Sm ζ−n
m | < ∞for all n ∈Z>0.
Then, the Borel transform B[˜g] ∈C{ζ} is a resurgent function with only simple poles at the locations
ζm and corresponding Stokes constants Sm.
4If the coefficients are completely multiplicative, i.e., Amn = AmAn for all m, n, one has F(s) = Q
p∈P(1−Ap/ps)−1
for ℜ(s) > α.
– 9 –
Proof. By definition, the Borel transform of ˜g is the series
B[˜g](ζ) =
∞
X
n=1
an
Γ(n)ζn−1 =
1
2πi
∞
X
n=1
X
m∈Z̸=0
Sm
ζnm
ζn−1 ∈C{ζ} .
(3.6)
Since ˜g is Gevrey-1, the coefficients an have factorially divergent growth, i.e.,
|an| ≤Γ(n)|A|−n+1 ,
n ≥1 ,
(3.7)
for some constant A ∈C.
Hence, the n-series in Eq. (3.6) converges absolutely for |ζ| < |A|.
Moreover, for a fixed value of n, the m-series is absolutely convergent by assumption. It follows that
we can exchange the order of summation and obtain
B[˜g](ζ) =
1
2πi
X
m∈Z̸=0
Sm
ζm
∞
X
n=1
 ζ
ζm
n−1
= −1
2πi
X
m∈Z̸=0
Sm
ζ −ζm
,
(3.8)
which is a meromorphic function with simple poles at ζ = ζm and Stokes constants Sm.
Note that Eq. (3.5) can be equivalently written as
an =
Γ(n)
2πi An
X
m∈Z̸=0
Sm
mn ,
n ∈Z>0 ,
(3.9)
when ζm = Am, m ∈Z̸=0, for some constant A ∈C. Besides, the converse of Proposition 3.1 holds.
Proposition 3.2. Let ˜g(y) = P∞
n=1 anyn ∈C[[y]] be a Gevrey-1 asymptotic series such that the
Borel transform B[˜g] ∈C{ζ} is a resurgent function with only simple poles at the locations ζm
and corresponding Stokes constants Sm, where ζm, Sm, m ∈Z̸=0, are complex numbers satisfying
P
m∈Z̸=0 |Sm ζ−n
m | < ∞for all n ∈Z>0. Then, the coefficients an are given by Eq. (3.5).
Proof. Since the Borel transform of ˜g has only simple poles at ζ = ζm with residues −Sm/(2πi) for
m ∈Z̸=0, and no additional holomorphic part, we can write it as
B[˜g](ζ) = −1
2πi
X
m∈Z̸=0
Sm
ζ −ζm
,
(3.10)
which is absolutely convergent away from the poles by assumption.
For |ζ| < infm|ζm|, we can
expand the geometric series on the RHS around ζ = 0 and exchange the summation order, yielding
the n-series in Eq. (3.6). The expected formula for an then follows.
The exact coefficient expression in Eq. (3.9) can be written in the form
an =
Γ(n)
2πi An (L+(n) −(−1)nL−(n)) ,
n ∈Z>0 ,
(3.11)
where we have introduced the Dirichlet series
L+(s) =
X
m>0
Sm
ms ,
L−(s) = −
X
m>0
S−m
ms
(3.12)
– 10 –
for s ∈C. Thus, for each positive integer n, the coefficient an is obtained by evaluating the Dirichlet
series of the Stokes constants at s = n, up to simple prefactors. Recall that Eq. (3.11) requires the
convergence condition included in Propositions 3.1 and 3.2, that is, P
m∈Z̸=0 |Sm m−n| < ∞, which
holds, for instance, when the Dirichlet series in Eq. (3.12) have abscissa α < 1. If α = 1, then either
ℜ(s) = α is included in the domain of absolute convergence of L±(s), or the formula in Eq. (3.11)
diverges for n = 1 and therefore only applies to n ≥2. More generally, the exact large-order relation
in Eq. (3.11) gives a finite answer for an when n > α and diverges for n < α. Whenever the Dirichlet
series above have a right half-plane of absolute convergence, an additional result can be proven.
Proposition 3.3. Let {Sm}, m ∈Z̸=0, be a sequence of complex numbers such that the Dirichlet
series L±(s) in Eq. (3.12) converge absolutely in {ℜ(s) > α} ⊂C. Let q = e2πiy and
f(y) =











X
m>0
Smqm
if
ℑ(y) > 0
−
X
m<0
Smqm
if
ℑ(y) < 0
(3.13)
be the generating series of the complex numbers Sm. We denote by f|H± the restriction of f to H±,
respectively. Then, f(y) is holomorphic in C \ R, and there is a canonical correspondence between
the pair of Dirichlet series L± and the pair of q-series f|H± via Mellin transform and its inverse.
Proof. Let us denote α′ := max(0, α). A simple computation shows that
(2π)−sΓ(s)L±(s) =
Z ∞
0
ts−1 f(±it) dt ,
ℜ(s) > α′ ,
(3.14)
whose RHS is the Mellin transform of the q-series f|H± after a change of variable. Conversely, by the
Mellin inversion theorem, we have that5
f(±it) =
1
2πi
Z C+i∞
C−i∞
(2πt)−sΓ(s) L±(s) ds ,
t > 0 ,
(3.15)
that is, f|H± can be recovered via the inverse Mellin transform of the functions in Eq. (3.14) for a
fixed real number C > α′. Finally, Eq. (3.15) can be analytically continued to f(y), y ∈C \ R.
Note that Proposition 3.3 applies when the Dirichlet series in Eq. (3.12) are L-series. We can
equivalently consider another pair of L-series, that is,
L0(s) =
X
m∈Z̸=0
Sm
|m|s ,
L1(s) =
X
m∈Z̸=0
sgn(m) Sm
|m|s ,
(3.16)
which are again in a one-to-one correspondence with the generating function f(y) in Eq. (3.13).
Indeed, L0, L1 can be written as the linear combinations
L0(s) =
X
m>0
Sm
ms +
X
m<0
Sm
(−m)s = L+(s) −L−(s) ,
L1(s) =
X
m>0
Sm
ms −
X
m<0
Sm
(−m)s = L+(s) + L−(s) .
(3.17)
5The properties of the Mellin transform constrain the asymptotic behavior of the q-series f. Specifically, we have
that f(±it) = O(t−α′
) for t →0+ and f(±it) = O(t−∞) for t →+∞.
– 11 –
We can then construct the meromorphic extension of these L-series, or the L-series in Eq. (3.12),
that is, the corresponding L-functions. The following result states that the perturbative coefficients
of the asymptotic series obtained by expanding the q-series f(y) for y →0 with ℑ(y) > 0 can be
written in closed form in terms of the analytic continuation of the L-series L+(s). An analogous
statement holds for ℑ(y) < 0.
Proposition 3.4. Let {Sm}, m ∈Z̸=0, be a sequence of complex numbers such that the Dirichlet
series L±(s) in Eq. (3.12) converge absolutely in {ℜ(s) > α} ⊂C and can be meromorphically
continued to {ℜ(s) < 0} ⊂C through a functional equation. Let
˜f±(y) =
∞
X
n=0
b(±)
n yn ∈C[[y]]
(3.18)
be the asymptotic series6 of the generating function f(y), defined in Eq. (3.13), as y →0 with
ℑ(y) > 0 and ℑ(y) < 0, respectively. Then, the perturbative coefficients b(±)
n
are given by
b(±)
n
= L±(−n)(2πi)n
n!
,
n ∈Z≥0 ,
(3.19)
where L±(−n) is defined via the functional equation.
Proof. Let us take ℑ(y) > 0 and consider the q-series in Eq. (3.13). Computing the formal power
series expansion of qm = e2πimy for y →0 and m ∈Z>0 fixed yields
f(y) =
∞
X
m=1
Sme2πimy ∼
∞
X
m=1
∞
X
n=0
Sm
(2πi)n
n!
mnyn .
(3.20)
Formally exchanging the order of summation, we obtain that
˜f+(y) =
∞
X
n=0
∞
X
m=1
Sm
m−n
(2πi)n
n!
yn =
∞
X
n=0
L+(−n)(2πi)n
n!
yn ,
(3.21)
where we make sense of L+(−n) through the meromorphic continuation of L+(s).
The case of
ℑ(y) < 0 is entirely analogous.
Note that Proposition 3.4 applies when the Dirichlet series in Eq. (3.12) are L-functions. More-
over, depending on the explicit form of the functional equation satisfied by L±(s), it might happen
that L±(−n) is not well-defined for some n ∈Z≥0. In this case, the computation of the corresponding
perturbative coefficients b(±)
n
through the formula in Eq. (3.19) requires a separate ad-hoc analysis.
The paradigm
We can now apply the statements above to build the modular resurgence paradigm. To do so, we
assemble the key ingredients in this construction and the net of relations among them along the
same lines of [22, Section 3]. Let us give a step-by-step overview below.
6Notice that the full asymptotic expansion contains an additional Riemann integral term, which we do not consider
here. See [33, Section 6.7 by Zagier].
– 12 –
• Let ˜g ∈C[[y]] be a Gevrey-1 formal power series whose perturbative coefficients can be written
in the form of Eq. (3.5) with ζm = Am, m ∈Z̸=0, for some constant A ∈C, and Sm ∈C such
that P
m∈Z̸=0 |Smm−n| < ∞for all n ∈Z>0. By Proposition 3.1, ˜g(y) is a simple resurgent
series whose Borel transform has a single tower of simple poles at the locations ζm with Stokes
constants Sm.
• Assume that the complex numbers Sm, m ∈Z̸=0, are the coefficients of two L-series L±(s),
where {ℜ(s) > α ≥0} ⊂C, defined as in Eq. (3.12). Following Proposition 3.3, we define their
generating function f(y), y ∈C \ R, in Eq. (3.13), by taking the inverse Mellin transform of
L±(s) as in Eq. (3.15).
• Assume that L±(s) can be meromorphically continued to {ℜ(s) < 0} ⊂C, i.e., they are L-
functions. Denote by ˜f± ∈C[[y]] the asymptotic series of f(y) as y →0 with ℑ(y) > 0 and
ℑ(y) < 0, respectively. Following Proposition 3.4, the perturbative coefficients of ˜f±(y) are
explicitly given by the values of the L-functions L±(s) at negative integers as in Eq. (3.19),
respectively. Note that L±(−n) for n ∈Z>0 are computed via the functional equation that gives
the analytic continuation of the corresponding L-series. Sometimes, the analytic continuation
of an L-function is described in terms of a different L-function with different coefficients.
Assume this is the case and denote the new coefficients by Rm ∈C, m ∈Z̸=0.
• Crucially, the resurgent structures of ˜f±(y) are fully determined by the functional equation
satisfied by L±(s), respectively. Assume that the perturbative coefficients of
˜f(y) = ˜f+(y) −˜f−(−y)
(3.22)
can be written in terms of ηm and Rm in the form of Eq. (3.5), where ηm = Bm, m ∈Z̸=0, for
some constant B ∈C, while also P
m∈Z̸=0 |Rmm−n| < ∞for all n ∈Z>0. By Proposition 3.1,
˜f(y) is a simple resurgent series whose Borel transform has a single tower of simple poles at
the locations ηm with Stokes constants Rm.
• Let L′
±(s), where {ℜ(s) > β ≥0} ⊂C, be the two L-series, defined as in Eq. (3.12), with
coefficients Rm, m ∈Z̸=0. Following Proposition 3.3, we can build their generating function
g(y), y ∈C \ R, defined as in Eq. (3.13), by taking the inverse Mellin transform of L′
±(s) as in
Eq. (3.15).
• Finally, L′
±(s) are L-functions by definition, and therefore they can be meromorphically con-
tinued to {ℜ(s) < 0} ⊂C. Denote by ˜g± ∈C[[y]] the asymptotic series of g(y) as y →0 with
ℑ(y) > 0 and ℑ(y) < 0, respectively. Again, following Proposition 3.4, the perturbative coeffi-
cients of ˜g±(y) are explicitly given by the values of the L-functions L′
±(s) at negative integers
as in Eq. (3.19), respectively. Once more, L′
±(−n) for n ∈Z>0 are computed by means of
the functional equation that gives the analytic continuation of the corresponding L-series. By
construction, these are determined by L±(s). We recover the original formal power series as
˜g(y) = ˜g+(y) −˜g−(−y) .
(3.23)
Notice that the above relations among the dual resurgent structures of the pair of asymptotic
series ˜g, ˜f fit into a unique global construction that generalizes the strong-weak symmetry of [22]. For
– 13 –
instance, the L-functions L±, L′
± are called resurgent L-functions in [22, Section 3]. We summarize
the previous circular argument in the commutative diagram below.
L′
±(s)
g(y)
˜g(y)
{Sm}
{Rm}
˜f(y)
f(y)
L±(s)
inverse Mellin
functional equation
y→0
resurgence
L-function
L-function
resurgence
y→0
inverse Mellin
(3.24)
Here, a special place is occupied by the two-headed diagonal arrow representing the functional
equation connecting the two pairs of resurgent L-functions. Moreover, the q-series g, f are such that
one equals the discontinuity of the asymptotic expansion of the other in the appropriate variables.
Corollary 3.5. Let ˜g ∈C[[y]] be a Gevrey-1 asymptotic series whose Borel transform has a tower of
simple poles at the locations ζm = Am, m ∈Z̸=0, for some constant A ∈C, and Stokes constants
Sm ∈C. Let f(y) be the generating series of the Stokes constants, as in Eq. (3.13). Then, the
discontinuities of ˜g across its Stokes rays can be expressed as
discθ[˜g](y) =
∞
X
m=1
Sm e−Am/y = f

−A
2πiy

,
y ∈H+ ∩{ℜ(e−iθy) > 0} ,
(3.25a)
discθ+π[˜g](y) =
∞
X
m=1
S−m eAm/y = −f

−A
2πiy

,
y ∈H−∩{ℜ(e−iθy) > 0} ,
(3.25b)
where 0 ≤θ < π is the argument of the singularities in the upper half of the Borel plane.
Proof. The statement follows from Eqs. (2.12) and (3.13).
Remark 3.1. From the conventional point of view in resurgence, considering the generating series
of the Stokes constants is rather unusual, as one would not generally expect them to define a function.
However, we argue here that when the resurgent structure of an asymptotic series is of a particu-
larly simple type, while its Stokes constants have special analytic and number-theoretic properties,
studying the generating series of the Stokes constants allows us to construct a new asymptotic series
whose resurgence is deeply related to that of the original one. This is the domain of application of
modular resurgence, as described above. We are therefore prompted to advocate a novel perspective
on resurgence that investigates the properties of the Stokes constants in their own right.
