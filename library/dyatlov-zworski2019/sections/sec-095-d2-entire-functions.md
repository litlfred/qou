---
doc_id: dyatlov-zworski2019
doc_title: "MATHEMATICAL THEORY OF SCATTERING RESONANCES Version 1.0 (August 19, 2022) Semyon Dyatlov, UC Berkeley and MIT Maciej Zworski, UC Berkeley"
section_id: sec-095-d2-entire-functions
section_title: "D.2. Entire functions"
section_number: null
pages: 539-543
source_pdf: dyatlov-zworski2019.pdf
source_sha256: 694d0542c6e2ce66
toc_source: outline
doc_brief: "MATHEMATICAL THEORY OF SCATTERING RESONANCES Version 1.0 (August 19, 2022) Semyon Dyatlov, UC Berkeley and MIT Maciej Zworski, UC Berkeley — 107 sections: Front matter; PREFACE; Chapter 1. Introductio"
---
539
exists a set, SL
l=1 D(al, rl), formed by the union of L ≤N discs, D(al, rl),
centered at some points al ∈C, such that PL
ℓ=1 rℓ< 2eη and
(D.1.17)
N
Y
n=1
|z −zn| > ηM ,
z ∈C \
L
[
ℓ=1
D(aℓ, rℓ) .
For the proof see for instance [Ha89, Lemma 6.17].
2. Returning to (D.1.14) we see from (D.1.11) and (D.1.17) that
(D.1.18)
Re g(z) = log |f(z)| −log |P(z)| ≤(1 + log 1
ηC1)M,
z ∈Ω\
L
[
ℓ=1
D(aℓ, rℓ).
If η is small enough, there exists an open, simply connected Ω′ such that
Ω0 ⋐Ω′ ⋐Ωand ∂Ω′ ∩D(aℓ, rℓ) = ∅, 1 ≤ℓ≤L.
(We again use the
Riemann mapping theorem to obtain a bi-holomorphic F from Ωto D(0, 1)
and note that the sum of diameters F(D(al, rℓ)) is bounded by Cη. Hence
there exists r > 1−Cη such that ∂D(0, r) is disjoint from the union of these
images. We then choose η small enough so that F(Ω0) ⋐D(0, r).)
The maximum principle and (D.1.18) now give
(D.1.19)
Re g(z) ≤C5M,
z ∈Ω′.
Since log |P(z)| ≤C5M,
Re g(z0) ≥log |f(z0)| −log |P(z0)| ≥−C6M,
and Im g(z0) = 0 (by assumption) we get |g(z0)| ≤C7M. This and (D.1.19)
now show that we can apply (D.1.8) with Ω1 replaced by Ω′ to obtain
(D.1.15).
□
D.2. ENTIRE FUNCTIONS
We recall some facts about entire referring to [Le64] for proofs and more
details.
Suppose that f : C →C is a holomorphic function. We then say that f
is an entire function. We can use canonical products to factorize f and that
is particularly nice for functions with a polynomial growth of the number of
zeros. For that we recall the deﬁnition
Ep(z) = (1 −z) exp

z + z2
2 + · · · zp
p

.
540
D. ENTIRE FUNCTIONS
If a sequence {zk}∞
k=1, zk ∈C, satisﬁes
(D.2.1)
X
1
|zn|p+1 < ∞
then the inﬁnite Weierstrass product
(D.2.2)
P(z) :=
∞
Y
k=1
Ep(z/zk)
conveges and
mP (z) :=
1
2πi lim
ϵ→0
I
γϵ(z)
P ′(w)
P(w) dw = |{k : zk = z}| .
where γϵ(z) is the positively oriented circle [0, 2π) ∋t 7→z + ϵeit.
Using the notation n(r) above we have the following estimate:
(D.2.3)
max
|z|≤r log |P(z)| ≤kprp
Z r
0
n(t)
tp+1 dt + r
Z ∞
r
n(t)
tp+2 dt

.
In particular, when
(D.2.4)
n(r) ≤Crp ,
we have
(D.2.5)
log |P(z)| ≤C|z|p log |z|.
A lower bound also holds and here is the case we use.
When (D.2.4) is
satisﬁed then for any ϵ > 0 there existst r0 such that
(D.2.6)
log |P(z)| ≥−|z|p+ϵ ,
z /∈
[
mP (w)>0
D(w, ⟨w⟩−p−ϵ) ,
|z| ≥r0 .
One consequence of these two bounds and of (D.1.6) is a version of
Hadarmard’s factorization theorem: suppose that f is entire and that
|f(z)| ≤CeC|z|p.
If {zk}∞
k=1 are the zeros of f (included according to their multiplicities)
then
(D.2.7)
f(z) = eg(z)P(z),
where P(z) is given by (D.2.2) and g is a polynomial of degree less than or
equal to p.
We say that f is of exponential type τ ∈[0, ∞] if
lim sup
r→∞
log supλ≤r |f(r)|
r
= τ .
D.2. ENTIRE FUNCTIONS
541
When the type satisﬁes 0 < τ < ∞the function is of normal type. The
indicator function h gives a more precise notion of order:
h(θ) := lim sup
r→∞
log |f(reiθ)|
r
.
It turns out that the function h is an indicator function of a convex set
K ⊂C:
h(θ) = sup
z∈K
(cos θ Re z + sin θ Im z) .
The set K is called the indicator diagram of f.
When h(θ) is a limit along a density one sequence of r’s (not just lim sup)
and the convergence is uniform in θ, the function f is said to have completely
regular growth. In that case we can describe the distribution of zeros in
sectors using the indicator function – see [Le64]. Here we quote a speciﬁc
result which is used in Section 2.5:
THEOREM D.2 (Asymptotics of zeros). If f is of exponential type in
C and if
(D.2.8)
Z
R
log+ |f(x)|
1 + x2
dx < ∞,
log+ r := max(log r, 0).
then f has completely regular growth and the indicator diagram of f is given
by an interval If ⊂iR.
For ϵ > 0 deﬁne Λϵ := {z = eiθx : x ∈R, |θ| < ϵ}. Then, writing mf(z)
for the multiplicity of a zero of f,
lim
r→∞
1
r
X
z∈∁Λϵ∩D(0,r)
mf(z) = 0,
lim
r→∞
1
r
X
z∈Λϵ∩D(0,r)
mf(z) = |If|
2π .
It is not diﬃcult to check that if f satisﬁes (D.2.8) and it has normal
type τ then
(D.2.9)
|f(z)| ≤(1 + |z|)Neτ(Im z)−=⇒If = [−iτ, 0] .
Appendix E
