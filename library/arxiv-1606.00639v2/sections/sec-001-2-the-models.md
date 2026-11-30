---
doc_id: arxiv-1606.00639v2
doc_title: "Product blocking measures and a particle system proof of the Jacobi triple product Márton Balázs∗ Ross Bowen †"
section_id: sec-001-2-the-models
section_title: "The models"
section_number: 2
pages: 2-5
source_pdf: arxiv-1606.00639v2.pdf
source_sha256: 2797fddb31cd1d60
toc_source: outline
doc_brief: "Product blocking measures and a particle system proof of the Jacobi triple product Márton Balázs∗ Ross Bowen † — We review product form blocking measures in the general fram ework of nearest neighbor"
---
The family of models we investigate is closely related to the misanthrope processes
introduced by Cocozza-Thivent [12] and further generalize d in T´ oth and Valk´ o [28]
and in Bal´ azs [5]. The deviation form their original setup i s that we shall sometimes
restrict the volume from Z to a half-inﬁnite integer line or to a ﬁnite segment, and
that in search for reversible product distributions we can r elax some assumptions that
were required before to obtain certain telescopic properti es of the generator.
Given are two, possibly inﬁnite, integers −∞ ≤ ℓ ≤ 0 ≤ r ≤ ∞, and our dynamics
will take place over the integer one-dimensional lattice Λ : = {i : ℓ−1 < i < r+1} ⊆ Z.
The deﬁnition of the model also involves two other, possibly inﬁnite, integers −∞ ≤
ωmin ≤ 0 < ω max ≤ ∞ , and we deﬁne I : = {z : ωmin − 1 < z < ω max + 1} ⊆ Z. The
state space Ω of our process will be a subset of I Λ . Special restrictions will be placed
to ensure that Ω stays countable.
To proceed with the deﬁnition we introduce the I Λ → Z+ ∪ {∞} functions
(2.1) Np(z) : =
0∑
i=ℓ
(zi − ωmin) and Nh(z) : =
r∑
i=1
(ωmax − zi).
Notice that when ωmin = 0 and ωmax = 1, as is the case for the asymmetric simple
exclusion (ASEP) below, Np counts the number of particles ( zi = 1) on the left of
2
position 1
2 , and Nh the number of holes ( zi = 0) right of position 1
2 . On this intuition
we call zi − ωmin the number of particles (and ωmax − zi the number of holes) at site
i whenever ωmin (ωmax, respectively) is ﬁnite. Our state space is deﬁned as
(2.2) Ω : =
{
z ∈ I Λ :
(
ℓ > −∞ or Np(z) < ∞
)
and
(
r < ∞ or Nh(z) < ∞
)}
.
In words, if the volume Λ is inﬁnite to the left ( ℓ = −∞) then we restrict ωmin > −∞
and the state space can only have ﬁnitely many particles on th e left of position 1
2 . The
interpretation is similar with restricting ωmax and the number of holes on the right of 1
2
when r = ∞. Even when ℓ = −∞ (r = ∞), partitioning w.r.t. ﬁnite min {i : zi ⁄= ωmin}
and max i≤ 0(zi − ωmin) (max {i : zi ⁄= ωmax} and max i>0(ωmax − zi), respectively), we
see that Ω is indeed countable.
We deﬁne our Markovian evolution in one, two or three pieces, depending on
ﬁniteness of ℓ and r. Deﬁne the possible jumps
(
zi,j )
k : =



zk, if k ⁄= i, j,
zi − 1, if k = i,
zj + 1, if k = j
for k ∈ Λ. Notice that this deﬁnition makes sense even if i or j is not in Λ, we will
use this at the boundaries of Λ. Fix p and q : I 2 → R+ rate functions with
(2.3) p(ωmin, ·) ≡ p(·, ω max) ≡ q(ωmax, ·) ≡ q(·, ω min) ≡ 0
whenever ωmin (respectively, ωmax) is ﬁnite; further restrictions on these rates will
apply. The bulk part of the dynamics takes place inside Λ, and is governed by the
generator
(Lbulkϕ)(z) : =
r− 1∑
i=ℓ
[
p(zi, z i+1) ·
(
ϕ(zi,i+1) − ϕ(z)
)
+ q(zi, z i+1) ·
(
ϕ(zi+1,i) − ϕ(z)
)]
.
Notice that the sum is ﬁnite for any z ∈ Ω, hence no restriction is needed on the
function ϕ : Ω → R.
When ℓ > −∞, we deﬁne the left boundary rates pℓ and qℓ : I → R+ with
(2.4) qℓ(ωmin) = 0 , and pℓ(ωmax) = 0 if ωmax < ∞,
and the left boundary generator
(Lℓϕ)(z) : = pℓ(zℓ) ·
(
ϕ(zℓ− 1,ℓ) − ϕ(z)
)
+ qℓ(zℓ) ·
(
ϕ(zℓ,ℓ− 1) − ϕ(z)
)
.
When ℓ = −∞ we simply take Lℓ ≡ 0.
Similarly, when r < ∞, we deﬁne the right boundary rates pr and qr : I → R+
with
(2.5) qr(ωmax) = 0 , and pr(ωmin) = 0 if ωmin > −∞,
and the right boundary generator
(Lrϕ)(z) : = pr(zr) ·
(
ϕ(zr,r+1) − ϕ(z)
)
+ qr(zr) ·
(
ϕ(zr+1,r) − ϕ(z)
)
.
When r = ∞ we just take Lr ≡ 0.
The boundary generators describe the interaction of the pro cess with reservoirs at
positions (if ﬁnite) ℓ − 1 and r + 1. The full dynamics of the process is given by the
generator L = Lbulk + Lℓ + Lr.
Next we describe further restrictions on the jump rates. The se closely follow [28]
and [5], except for the order of triple sums condition and the symmetry of the function
3
s further below, which they have but we do not need here. We assu me attractivity of
the process: whenever y, z, z + 1 ∈ I,
p(z + 1, y ) ≥ p(z, y ) q(y, z + 1) ≥ q(y, z ),
p(y, z + 1) ≤ p(y, z ) q(z + 1, y ) ≤ q(z, y ),
pℓ(z + 1) ≤ pℓ(z) qℓ(z + 1) ≥ qℓ(z),
pr(z + 1) ≥ pr(z) qr(z + 1) ≤ qr(z).
As the next lemma shows, these assumptions allow us to constr uct our processes in
great generality, and will also be useful when formulating t he stationary marginals
later.
Lemma 2.1. The dynamics with the assumptions so far is well deﬁned and ke eps the
countable state space Ω for all times.
Next we discuss irreducibility of the state space Ω. To this o rder, the next as-
sumption we make is
except for (2.3), (2.4) and (2.5), all jump rates p, q, pℓ, qℓ, pr, qr are non-zero.
Naturally, our reversible dynamics can be cut anywhere by a f reezing boundary con-
dition, but we are not interested in these cases here, hence t he assumption for the
boundary rates.
If either ℓ or r is ﬁnite, then the boundary can add or remove an arbitrary num ber
of particles and Ω is irreducible. An interesting phenomeno n occurs, however, when
both ℓ and r are inﬁnite and we have no boundaries. Recall (2.1) and deﬁne the Ω → Z
function
N (z) : = Nh(z) − Np(z).
As already observed by Liggett [21] for ASEP, this quantity i s conserved by the dy-
namics. To see this notice that N could only change by a particle jumping from 0 to
1 or from 1 to 0. In both cases Nh and Np change by the same amount ( ∓1). Hence
in this doubly inﬁnite-volume case we set
(2.6) Ω n : = {z ∈ Ω : N (z) = n}
for n ∈ Z, and notice that these are precisely the closed irreducible components for
the dynamics on Ω.
Finally, to prepare for product blocking measures, we impos e further restrictions
on the rates p and q. We assume the existence of reals 1
2 < p = 1 − q ≤ 1, a function
f : I → R+ with f (ωmin) = 0 if ωmin is ﬁnite, and a function s : I × I → R+ with
which the bulk jump rates take the form
p(y, z ) = p · s(y, z + 1) · f (y) and q(y, z ) = q · s(y + 1, z ) · f (z).
In fact here we slightly extended the domain of s by s(ωmax+1, ·) = s(·, ω max+1) = 0 if
ωmax is ﬁnite. Attractivity implies that s is non-increasing in each of its variables, and
f is non-decreasing. We also assume that f is such that the open interval ( θmin, θ max),
to be deﬁned below, is non-empty. E.g, f cannot be the constant function across the
whole of I: −∞ ≤ inf z∈ I f (z) < supz∈ I f (z) ≤ ∞ when ωmin = −∞ and ωmax = ∞.
We give numerous examples of models in Section 4.
4
