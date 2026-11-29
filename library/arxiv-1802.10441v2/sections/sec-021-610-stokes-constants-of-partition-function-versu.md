---
doc_id: arxiv-1802.10441v2
doc_title: "A Primer on Resurgent Transseries and Their Asymptotics"
section_id: sec-021-610-stokes-constants-of-partition-function-versu
section_title: "Stokes Constants of Partition Function versus Free Energy: Resonance"
section_number: 6.10
pages: 150-151
source_pdf: 1802.10441v2.pdf
source_sha256: 09567e3c413cfb2c
toc_source: outline
doc_brief: "A Primer on Resurgent Transseries and Their Asymptotics — The computation of observables in general interacting theories, be them quantum mechanical, ﬁeld, gauge or string theories, is a non-trivial"
---
Stokes Constants of Partition Function versus Free Energy: Resonance
In the present resonant case, Stokes data for the free energy may also be equated with that for
the partition function. Indeed, such relations follow in the exact same way as in the non-resonant
case, earlier addressed in subsection 6.5. This is essentially because the fact that the free-energy
inherits the fundamental Borel singularities of the partition-function still holds in the presence of
resonance. Given the similarity of the argument, we will not repeat the full calculation. Instead,
we shall limit ourselves to pointing out the diﬀerences due to resonance, and then list the values
for the free-energy Stokes coeﬃcients as they relate to partition-function Stokes-data.
The analysis in subsection 6.5 is valid up to the determination of the Stokes automorphism
along θ = 0 with respect to the free-energy transseries parameters τi, starting in (6.112) (equiv-
alently, along θ = π, starting in (6.123)). As stated many times before, the bridge equations im-
plement a bridge between alien-operators ∆and regular-derivatives ∂, which in the non-resonant
case is implemented by the map (6.113). Applying the exact same such procedure to the present
resonant case, this implies we now need to match (6.112) with135
e−nA
x ∆nA =
X
{ℓ∈Z2|ℓ·A=nA}

SF(0)
ℓ
τ −ℓ1
1
τ −ℓ2
2
∂
∂τ0
+ SF(1)
ℓ
τ 1−ℓ1
1
τ −ℓ2
2
∂
∂τ1
+ SF(2)
ℓ
τ −ℓ1
1
τ 1−ℓ2
2
∂
∂τ2

.
(6.201)
The sum is over ℓ· A = nA (where n ∈N+ for the θ = 0 direction), which implies that the
vector-entries of ℓ= (ℓ1, ℓ2) obey the constraint ℓ1 = n + 2ℓ2. The diﬀerential-operator in the
right-hand side of (6.201) may thus be rewritten as136
SF(0)
(n+2ℓ2,ℓ2) τ −n−2ℓ2
1
τ −ℓ2
2
∂
∂τ0
+SF(1)
(n+2ℓ2,ℓ2) τ 1−n−2ℓ2
1
τ −ℓ2
2
∂
∂τ1
+SF(2)
(n+2ℓ2,ℓ2) τ −n−2ℓ2
1
τ 1−ℓ2
2
∂
∂τ2
. (6.202)
The required match now easily follows. Using (6.201) with (6.202), and then comparing against
(6.112) is quite straightforward. For instance, consider the terms which are proportional to
∂
∂τ0 .
Their matching requires
+∞
X
n=1
−⌊n
2 ⌋
X
ℓ2=−∞
SF(0)
(n+2ℓ2,ℓ2) τ −n−2ℓ2
1
τ −ℓ2
2
= SZ
ω20τ2.
(6.203)
This implies there is a single (free energy) non-zero Stokes coeﬃcient, associated to the τ0-action.
One must set ℓ2 = −1—and subsequently n = 2—in which case this Stokes coeﬃcient is
SF(0)
(0,−1) = SZ
ω20
( = −2 ).
(6.204)
135Recall that the entries ℓi are assumed to be such that all powers of the τi are non-negative.
136Where ℓ2 must still satisfy the τi-regularity requirements, which are now n-dependent.
– 149 –
As another example, let us consider the terms which are proportional to
∂
∂τ1 . Their matching
now requires
+∞
X
n=1
−⌊n−1
2 ⌋
X
ℓ2=−∞
SF(1)
(n+2ℓ2,ℓ2) τ 1−n−2ℓ2
1
τ −ℓ2
2
= SZ
ω01 + SZ
ω21 τ2 −SZ
ω20 τ1τ2.
(6.205)
For example, if ℓ2 = 0 we must further have n = 1 in which case one obtains the ﬁrst term on
the right-hand-side, resulting in SF(1)
(1,0) = SZ
ω01. Repeating the same procedure for the other terms
in (6.205), and for the matching associated to terms proportional to
∂
∂τ2 , yields:
SF(1)
(1,0) = SZ
ω01
( = 2 ),
(6.206)
SF(1)
(1,−1) = SZ
ω21
( = 0 ),
(6.207)
SF(1)
(0,−1) = −SZ
ω20
( = 2 ),
(6.208)
SF(2)
(0,−1) = −SZ
ω20
( = 2 ).
(6.209)
Interestingly enough, these are the exact same formulae as in subsection 6.5.
Having computed all non-vanishing Stokes coeﬃcients associated to the free-energy Stokes
discontinuities along θ = 0, let us address the same problem along θ = π. The matching is now
done against (6.123), and the procedure is completely analogous to the one above (just recall
that in (6.201) n now is n < 0). The ﬁnal result is:
SF(2)
(0,1) = SZ
ω02
( = 2 ),
(6.210)
SF(2)
(−1,1) = −SZ
ω12
( = 0 ),
(6.211)
SF(0)
(−1,0) = SZ
ω10
( = −2 ),
(6.212)
SF(1)
(−1,0) = −SZ
ω10
( = 2 ),
(6.213)
SF(2)
(−1,0) = −SZ
ω10
( = 2 ).
(6.214)
Again, these end-up being the exact same formulae as in subsection 6.5.
Having matched Stokes data from the partition function with that for the resonant free-
energy associated to the elliptic potential, all we have left to do is to proceed with the numerical
checks of nonlinear resonant resurgence, via our usual large-order analyses.
