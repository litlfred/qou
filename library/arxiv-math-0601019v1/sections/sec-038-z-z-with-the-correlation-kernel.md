---
doc_id: arxiv-math-0601019v1
doc_title: "arXiv:math/0601019v1 [math.CO] 1 Jan 2006"
section_id: sec-038-z-z-with-the-correlation-kernel
section_title: "Z with the correlation kernel"
section_number: Z
pages: 38-62
source_pdf: 0601019v1.pdf
source_sha256: c08f79d3b76a8398
toc_source: inferred
doc_brief: "arXiv:math/0601019v1 [math.CO] 1 Jan 2006 — Periodic Schur process is a generalization of the Schur proc ess intro- duced in [OR1] (math.CO/0107056)."
---
Kσ,τ (x −y) =



1
2πi
eic
∫
e−ic
(
H(a(σ,τ ];ζ−1)H(b(σ,τ ];ζ)
)−1 dζ
ζx−y+1, σ ≤τ,
− 1
2πi
e−ic
∫
eic
H(a(τ,σ ];ζ−1)H(b(τ,σ ];ζ) dζ
ζx−y+1, σ >τ,
where the integrals are taken over positively oriented arch es of the unit circle.
Comments. 1. The equal time values of the kernel above are exactly those of t he
discrete sine kernel on Z; for any τ ∈ Z
Kτ,τ (x −y) = 1
2πi
eic
∫
e−ic
dζ
ζx−y+1 = eic(x−y) −e−ic(x−y)
2πi(x −y) = sin(c(x −y))
π(x −y) .
In this sense the kernels Kσ,τ (x −y) provide extensions of the discrete sine kernel.
2. The point processes in questions are clearly invariant with respec t to the shifts
of the space coordinate. If one wants the processes to be invaria nt with respect to
the time shifts as well, one has to take all specializations a[k] to be the same, and
all specializations b[k] to be the same.
3. Using Lemma 4.1 we can slightly relax the conditions on the specializat ions
a[k], b[k] by allowing the parameters αi to be equal to 1. (Recall that they are
required to be strictly less than 1 by the deﬁnition of admissible specia lizations.)
Taking trivial specializations a[k] and choosing b[k] so that H(b[k];u) = (1 −u)−1,
we obtain the kernel
Kσ,τ (x −y) =



1
2πi
eic
∫
e−ic
(1 −ζ)τ−σ dζ
ζx−y+1, σ ≤τ,
− 1
2πi
e−ic
∫
eic
(1 −ζ)τ−σ dζ
ζx−y+1, σ >τ,
which is the incomplete beta kernel of [OR1]. We will also see this kernel arising
in the bulk limit of the cylindric partitions in the subsequent sections.
4. The choice H(a[k];u) = H(b[k];u) = econstk·u yields the extension of the
discrete sine kernel obtained in [BO2, Theorem 4.2].
Proof. It suﬃces to prove the statement for the processes on {1,...,N } × Z and
ﬁnite sequences {a[k],b [k]}N
k=1 of admissible specializations. Indeed, then one can
just embed such processes in 2 Z×Z and take the limit as N → ∞ using Lemma 4.1.
In the ﬁnite N case we use Proposition 4.3 to construct a process on {1,..., 2N +
1} ×Z with extra 2(N + 1) specializationsa[N + 1],b [N + 1],...,a [2N + 1],b [2N + 1]
deﬁned by
a[N +k] = b[k], b [N +k] = a[k], k = 1,...,N,
H(a[2N + 1];u) = H(b[2N + 1];u) = eMu, M > 0.
14i.e., with determinantal correlation functions.
PERIODIC SCHUR PROCESS AND CYLINDRIC PARTITIONS 39
Then
2N +1⨄
k=1
a[k] = a =b =
2N +1⨄
k=1
b[k],
H(a[2N + 1];ζ−1)H(b[2N + 1];ζ) = e2Mℜζ.
Choosing the constant C in Proposition 4.3 to be C = e2M cosc, for ζ on the unit
circle we obtain
lim
M→∞
1
1 +C
(
H(a;ζ−1)H(b;ζ)
)−1 =
{ 1, ℜζ >cosc,
0, ℜζ <cosc,
lim
M→∞
1
1 +C−1H(a;ζ−1)H(b;ζ) =
{ 0, ℜζ >cosc,
1, ℜζ <cosc.
Hence, as M → ∞ we have the convergence of the correlation functions of our M -
dependent processes restricted to {1,...,N } × Z to the needed values, and Lemma
4.1 completes the proof. □
5. Cylindric partitions
Cylindric partitions were ﬁrst introduced by I. Gessel and C. Kratt enthaler in
[GK]. We will initially follow their paper in our exposition.
Let λ and µ be two partitions. Assume that λ ⊃ µ and denote the length
(=number of nonzero parts) of λ by l. A plane partition of shape λ/µ is a planar
arrayπ of integers of the form
π1,µ1+1 · · · π1,λl · · · · · · π1,λ1
π2,µ2+1 · · · π2,µ1+1 · · · π2,λl · · · π2,λ2
· · · · · · · · · · · · · · · · · · · · ·
πl,µl+1 · · · πl,µ2+1 · · · πl,µ1+1 · · · πl,λl
such that the rows and columns are weekly decreasing: πi,j ≥ πi,j+1 and πi,j ≥
πi+1,j .
A cylindric partition of shape λ/µ/d can be viewed as a plane partition with an
additional relation between the ﬁrst and the last rows. This relation depends on
an integral parameter d and it has the form πl,j ≥π1,j+d for all j. In other words,
a cylindric partition has to remain a plane partition when the last row sh ifted by
d to the right is placed on top of the ﬁrst row. Here is an example of a cy lindric
partition of shape (8 , 6, 3)/(3, 1)/4. On the second picture the shifted last row (in
bold) is placed on top of the ﬁrst one.
7 5 2 1
10 10 6 5 1 1
11 9 1
11 9 1
7 5 2 1
10 10 6 5 1 1
11 9 1
Note that d has to be greater or equal to µ1.
The norm |π| of the cylindric partition π is the sum of its elements. In the
example above |π| = 68.
For our purposes it is more convenient to parameterize cylindric par titions dif-
ferently. Namely, let us read them along the lines with ﬁxed content j −i (these
40 ALEXEI BORODIN
lines are parallel to the diagonal which has content zero). On each lin e we observe
an ordinary partition, and partitions on neighboring lines are diﬀeren t by adding
or removing a horizontal strip. 15 The necessary number of ﬁxed content lines to be
taken into account is equal to N :=l +d, and the content can be considered as an
element of the cyclic group Z/NZ of order N .
The example above leads to the following (periodic with period N = 7) sequence
of partitions:
... ≺ (11, 2, 1) ≻ (9, 1) ≺ (10, 1) ≻ (10) ≻ (6) ≺ (7, 5) ≻ (5, 1) ≺ (11, 2, 1) ≻...
The “ ≺” or “ ≻” relation of the neighboring partitions depends on the boundary
of the Young diagram µ: horizontal edges correspond to “ ≻” and vertical edges
correspond to “ ≺”.
It is impossible to reconstruct λ andµ from such a sequence of partitions: in the
example above if we remove the last row from the second picture the n the resulting
partition sequence will be the same while we would be looking at a cylindric par-
tition of type (6 , 6, 6)/(3, 2)/4. However, d and l remain invariant — d is equal to
the total number of “ ≺” and l is equal to the total number of “ ≻” in a period.
Let us encode the sequence of “ ≻” and “ ≺” by assigning to a cylindric partition
a periodic sequence of 1’s and −1’s; 1’s correspond to ≻’s and −1’s correspond to
≺’s. Thus, the example above produces ( ..., −1, 1, −1, 1, 1, −1, 1, −1, 1,... ) (this
sequence is periodic with period N = 7). We will call this sequence the proﬁle of
the corresponding cylindric partition. Clearly, the proﬁle depends o nly on µ,d , and
l, but not on λ.
We say that the proﬁle is marked if there is a marked −1 in each period, and
the distance between any marked −1’s is a multiple of the period. In other words,
if we consider proﬁles as maps from Z/NZ to {−1, 1} then marking corresponds to
choosing a distinguished element of Z/NZ in the preimage of −1.
In order to associate a marked proﬁle to any cylindric partition we will mark the
−1’s corresponding to the relation of partitions in lines with content d and −l + 1.
Thus, in our example the marked −1’s corresponds to (5 , 1) ⊂ (11, 9, 1) and the
marked proﬁle is
(..., −1∗, 1, −1, 1, 1, −1, 1, −1∗, 1,... ).
Marked proﬁles are in one-to-one correspondence with triples ( µ,d,l ) with d ≥µ1
and l ≥ℓ(µ).
Let us associate to any marked proﬁle two periodic sequences A[k], B[k] with
period N and elements 0 or 1 such that the diﬀerence A[k] −B[k] gives the element
of the proﬁle with distance k from the marked −1. In the example above
A = (..., 0∗, 1, 0, 1, 1, 0, 1, 0∗, 1,... ),
B = (..., 1∗, 0, 1, 0, 0, 1, 0, 1∗, 0,... ),
where we marked A[0 modN ] and B[0 modN ]. As was mentioned above, we have
d =
N∑
k=1
A[k], l =
N∑
k=1
B[k].
15Recall that a Young diagram (equivalently, a partition) ν can be obtained from another Young
diagram κ by adding a horizontal strip (notation κ ≺ ν or ν ≻ κ ) if and only if νi ≥ κ i ≥ νi+1
for all i ≥ 1.
PERIODIC SCHUR PROCESS AND CYLINDRIC PARTITIONS 41
For any integer m let m(N ) be the smallest positive integer such that
m ≡m(N ) mod N.
For instance, 1(N ) = 1 and −1(N ) = N − 1.
In what follows we will be interested in probability measures on cylindric parti-
tionsπ with ﬁxed µ,d , and l (equivalently, ﬁxed marked proﬁle), whose weights are
proportional to s|π|, where s ∈ (0, 1) is a parameter. We will call these probability
measures uniform as the weights of the cylindric partitions with the same norm are
equal. The next statement provides the partition function for the weightss|π|.
Proposition 5.1. For any partition µ and integers d ≥µ1, l ≥ℓ(µ), the following
identity holds:
∑
{λ:ℓ(λ)≤l}
∑
{π:π has shape λ/µ/d}
s|π| =
∏
n≥1
1
1 −snN
∏
p∈1,N :A[p ]=1
q∈1,N :B[q ]=1
1
1 −s(p−q)(N )+(n−1)N ,
where N = d +l, and A[k] and B[k] are sequences of 0’s and 1’s associated to
(µ,d,l ) as described above.
Comments. 1. It is convenient to view the function ( p −q)(N ) as an array on the
N ×N torus with rows and columns parameterized by p and q:


N N − 1 N − 2 ... 3 2 1
1 N N − 1 ... 4 3 2
2 1 N ... 5 4 3
... ... ... ... ... ... ...
... ... ... ... ... ... ...
N − 2 N − 3 N − 4 ... 1 N N − 1
N − 1 N − 2 N − 3 ... 2 1 N


In the formula above we choose rows p such that A[p] = 1 and columns q such that
B[q] = 1. Note that the sets of rows and columns chosen in such a way fo rm a
disjoint splitting of {1,...,N } into two sets; the ﬁrst set contains d elements and
the second set contains l elements. Hence, the total number of factors in the second
product equals dl.
2. The right-hand side of the formula for the partition function dep ends on
the proﬁle of ( µ,d,l ), but not on the marked proﬁle. This is in agreement with
rotational symmetry of the problem. The sum in the left-hand side o f the formula
may be viewed as the sum over all cylindric partitions with ﬁxed marked proﬁle.
3. If d = 0 then µ must be empty, and all rows of the corresponding cylindric
partitions become identical. Accordingly, the second product in the right-hand side
disappears, and we recover the formula for the partition function of the weights
s(# of boxes)·N on ordinary partitions.
4. If d,l ≫ 1 and A = (1, 1,..., 1, 0, 0..., 0∗), B = (0, 0,..., 0, 1, 1..., 1∗) then
µ =dl and the corresponding cylindric partitions of small enough norm are in one-
to-one correspondence with similar plane partitions. Accordingly, lo oking at the top
right corner of the matrix in Comment 1 above, we see that the part ition function
for small powers of s looks like that for the plane partitions: ∏
n≥1(1−sn)−n. In the
42 ALEXEI BORODIN
limit d,l → ∞ one recovers the celebrated MacMahon’s formula for the partition
function of the weights snorm on plane partitions.
5. The case of largest rotational symmetry corresponds to A = (1, 0, 1, 0,..., 1, 0∗)
and B = (0, 1, 0, 1,..., 0, 1∗). Then l = d, N = 2d, and µ = (d,d − 1,..., 2, 1) is
the staircase partition. In this case the formula for the partition f unction slightly
simpliﬁes to give
∏
n≥1
1
1 −s2nd
d∏
m=1
1
(1 −s2m−1+2(n−1)d)d .
Proof. It is well known that the skew Schur function sλ/µ specialized at a single
variablex is nonzero if and only if λ ≻µ, in which case sλ/µ(x) = x|λ|−|µ|.
This observation immediately implies that cylindric partitions in question are
in one-to-one correspondence with trajectories of the periodic S chur process with
period N determined by the specializations (see §1 for notations)
~an[k] = 1
nA[k], ~bn[k] = 1
nB[k], k = 1,...,N,
or, in diﬀerent terms,
H(a[k];u) = (1 −sku)−A[k], H (b[k];u) = (1 −s−ku)−B[k], k = 1,...,N.
Namely, we read the cylindric partitions along the lines with ﬁxed conte nt, and the
resulting ordinary partitions form a periodic Schur process. Recall that following
the marking rule we denote the partition coming from the line with cont ent (m
mod N ) by λ(m+l). In particular, the marked place of the proﬁle corresponds to
the relation λ(0) ≺λ(1).
The formula of Proposition 5.1 is then a direct corollary of Proposition 1.1. □
The one-to-one correspondence of the cylindric partitions with a g iven proﬁle
and trajectories of the periodic Schur process explained in the pro of above also
implies that we can use the results of §2 to obtain the correlation functions of the
uniform measure on cylindric partitions.
We deﬁne the correlation functions of the uniform measure on cylind ric partitions
with a given proﬁle as the dynamical correlation functions of the cor responding
periodic Schur process.
Proposition 5.2. The correlation functions of the uniform measure on cylindr ic
partitions with a given proﬁle {A[k],B [k]}N
k=1 have the following form: For any
n ≥ 1, τ1,...,τ n ∈ {1,...,N }, x1,...,x n ∈ Z′,
ρn(τ1,x 1;... ;τn,xn) =
∮
|z|=1
det[K(τi,xi;τj,xj )]n
i,j=1
θ3(z;t)dz
z ,
wheret =sN ,
K(σ,x ;τ,y ) = −
∏
n≥1(1 −tn)3
θ3(z;t) (2πi)2
∮
ζ
∮
η
F (σ,ζ )
F (τ,η−1)
θ3(zζη ;t)
θ3(−ζηt− 1
2 ;t)
dζdη
ζx+ 1
2ηy+ 1
2
,
the integrals are taken over circles centered at the origin w ith radii satisfying
sσ+1 < |ζ|<s σ, s −τ < |η|<s−τ−1, |ζη |> 1 if σ =τ,
PERIODIC SCHUR PROCESS AND CYLINDRIC PARTITIONS 43
and
F (τ,ζ ) = exp
∑
n≥1
1
n(1 −snN )
( τ∑
k=1
B[k](s−kζ)n +
N∑
k=τ +1
B[k](sN−kζ)n
−
τ∑
k=1
A[k](sk+N/ζ)n −
N∑
k=τ +1
A[k](sk/ζ)n
)
.
Proof. The statement follows from Theorem 2.2, Proposition 2.1, and Remar k 2.4.
The only new eﬀect that we have to be careful about is the choice of the contours of
integration, because the function F (τ,ζ ) is correctly deﬁned by the formula above
only in the ring sτ +1< |ζ|<s τ , which explains our conditions on the contours. □
Remark 5.3. The integration over z in the formula for the correlation functions
above can be carried out explicitly to produce a multivariate integral formula similar
to that in Corollary 2.8.
Remark 5.4. The function F (τ,ζ ) can be written in terms of inﬁnite products:
F (τ,ζ ) =
∏
k∈1,τ :A[k]=1
(
sk+N/ζ;t
)
∞
∏
k∈τ +1,N :A[k]=1
(
sk/ζ;t
)
∞
∏
k∈1,τ :B[k]=1
(
s−kζ;t
)
∞
∏
k∈τ +1,N:B[k]=1
(
sN−kζ;t
)
∞
,
where, as usual, ( a;t)∞ =∏
n≥1(1 −atn). This formula also provides the analytic
continuation of F (τ,ζ ) from the ring sτ +1< |ζ|<s τ .
6. Bulk of large cylindric partitions
with finite or slowly growing period
In this section we compute the local limit of the correlation functions of the
uniform measure on cylindric partitions with ﬁxed proﬁle {A[k],B [k]}N
k=1 in two
cases: when N is ﬁxed and the proﬁle does not depend on the small parameter
r = lnt−1 =N lns−1, and when N is growing in such a way that r still tends to 0
as s → 1−.
In both cases an important role is played by the parameter
κ = l
d =
∑ N
k=1B[k]
∑ N
k=1A[k]
which we call the slope of the proﬁle. In the case of growing N in order to have a
limit we will need to assume that the slope tends to a limiting value strictly between
0 and ∞.
We need to do some preliminary work before stating the results.
For any κ> 0, let Γ κ be the contour in the complex plane deﬁned by
Γ κ =
{
z = 1 − sin(1+κ )φ
sin κφ eiφ |φ ∈ (− π
1+κ , π
1+κ )
}
=
{
−
sin ϕ
1+κ
sin ϕ
1+κ −1
eiϕ |ϕ ∈ (−π,π )
}
.
44 ALEXEI BORODIN
This is a piecewise smooth closed curve which has a corner-like singular ity at
z = 1 as φ → ± π
1+κ or ϕ → ±π. The origin is located inside Γ κ . The curve is also
symmetric with respect to the real axis, it intersects the negative semiaxis at the
pointz = −κ−1, and Γ κ 1 is located inside Γ κ 2 if κ1 > κ2. Note that Γ 1 is the unit
circle, which is the only case when the curve is smooth at z = 1. Whenever we use
Γ κ as the integration contour, we will assume that it is oriented counte rclockwise.
Our interest in the family {Γ κ } is explained by the following statement. We use
the principal branch of the logarithm function below.
Lemma 6.1. For any κ > 0, set fκ (z) = κ ln(1 −z) + ln(1 −z−1). This is a
holomorphic function on C \ R≥0, and
{z ∈ C \ R≥0 |fκ (z) ∈ R} = R<0 ∪ Γ κ .
Further, ℑfκ (z)< 0 if and only if z is located inside Γ κ and below the real axis or
outside Γ κ and above the real axis.
On the curve Γ κ the function fκ equals
fκ
(
1 − sin(κ +1)φ
sin κφ eiφ)
= κ ln
(
sin(κ +1)φ
sin κφ
)
+ ln
(
sin(κ +1)φ
sinφ
)
.
This function increases on (− π
κ +1, 0), decreases on (0, π
κ +1 ), and its maximal value
on Γ κ equals
fκ (−κ−1) = ln(1 + κ) + κ ln(1 + κ−1).
Proof. We have
dfκ (reiϕ)
dr =r−1
(
κ − 1 + κ
1 −reiϕ
)
=r−1
(
κ − (1 + κ)(1 −re−iϕ)
|1 −reiϕ|2
)
,
whence on any ray {z =reiϕ |r> 0}, the function ℑfκ (z) is strictly decreasing as
a function of r forϕ ∈ (0,π ), and it is strictly increasing for ϕ ∈ (−π, 0). Thus, on
any such ray there cannot be more than one point z such that fκ (z) ∈ R.
On the other hand, for z = 1 − sin(κ +1)φ
sin κφ eiφ ∈ Γ κ we compute
z = − sinφ
sin κφei(κ +1)φ, z −1 = − sin κφ
sinφ e−i(κ +1)φ, 1 −z−1 = sin(κ +1)φ
sinφ e−iκφ,
which implies the ﬁrst statement of the lemma and the formula for fκ on the curve.
Since (
sin(κ +1)φ
sin κφ
)′
= sin(2κ +1)φ−(2κ +1) sinφ
2(sin κφ)2 < 0,
(
sin(κ +1)φ
sinφ
)′
= κ sin(2κ +1)φ−(2κ +1) sin κφ
2(sinφ)2 < 0,
forφ ∈ (0, π
κ +1 ), and fκ restricted to Γ κ is an even function of φ, the last claim of
the lemma also follows. □
For any proﬁle {A[k],B [k]} denote
A(σ,τ ] =
τ∑
k=σ+1
A[k], B (σ,τ ] =
τ∑
k=σ+1
B[k].
Then d =A(0,N ],l =B(0,N ], and κ =B(0,N ]/A(0,N ].
Now we can state the main result of this section.
PERIODIC SCHUR PROCESS AND CYLINDRIC PARTITIONS 45
Theorem 6.2. In the limit s → 1−, the correlation functions of the uniform
measure on cylindric partitions with a given proﬁle {A[k],B [k]}N
k=1 have a limit
in the following sense: Choose x1(s),...,x n(s) ∈ Z + 1
2 such that as s → 1−,
rxk(s) →γ for all k = 1,...,n and some γ ∈ R, and all pairwise distances xi −xj =
xi(s) −xj(s) remain constant. Then for any τ1,...,τ n ∈ {1,...,N }
lim
s→1−
ρn(τ1,x 1(s);...,τ n,xn(s)) = det
[
K(γ)
τi,τj (xi −xj)
]n
i,j=1,
where the correlation kernel has the form
K(γ)
σ,τ (x −y) =



1
2πi
∮
Γ κ
(1 −ζ)B(σ,τ ](1 −ζ−1)A(σ,τ ]
1 +eγ(1 −ζ)l(1 −ζ−1)d
dζ
ζx−y+1, σ ≤τ,
− 1
2πi
∮
Γ κ
(1 −ζ)−B(τ,σ](1 −ζ−1)−A(τ,σ]
1 +e−γ(1 −ζ)−l(1 −ζ−1)−d
dζ
ζx−y+1 , σ>τ.
Comments. 1. By Lemma 6.1, the expression (1 −ζ)l(1 −ζ−1)d is nonnegative on
Γ κ , which shows that the kernel K(γ)
σ,τ is correctly deﬁned for σ ≤τ . On the other
hand, for σ>τ we can rewrite the formula for the kernel as
K(γ)
σ,τ (x −y) = − 1
2πi
∮
Γ κ
eγ(1 −ζ)l−B(τ,σ](1 −ζ−1)d−A(τ,σ]
1 +eγ(1 −ζ)l(1 −ζ1)d
dζ
ζx−y+1,
and this integral also always makes sense.
2. The global limit density function
ρ(γ) = K(γ)
τ,τ (0) = 1
2πi
∮
Γ κ
1
1 +eγ(1 −ζ)l(1 −ζ−1)d
dζ
ζ
does not depend on τ , which means that it is invariant with respect to rotations
of the cylindric partitions. Note also that ρ(γ) depends on the ﬁxed proﬁle only
through d = A(0,N ] and l = B(0,N ], or, in other words, through the period
N =d +l and the slope κ =l/d.
3. The simplest nontrivial (i.e., not coinciding with the uniform measure on ordi-
nary partitions) example is d =l = 1. Then Γ κ is the unit circle, and it is not hard
to evaluate the global limit density function and the corresponding h ypothetical
limit shape (see Comment 3 after Theorem 3.1 for explanations) explic itly:
ρ(γ) = 1√1 + 4eγ , v (u) = u + 4 arctanh(
√
1 + 4eu) + iπ
2 .
For larger values of d andl explicit integration is also possible but as d andl grows
it becomes increasingly tedious.
4. A formal application of Theorem 3.1 to the uniform measure on cylin dric
partitions produces the correct integrand in the formula for the lim it kernel, but
the integration contour is diﬀerent unless κ = 1. For κ ⁄= 1 using the unit circle
(as Theorem 3.1 suggests) instead of the curve Γ κ may lead to a wrong answer!
46 ALEXEI BORODIN
Theorem 6.3. In the limit
s → 1−, d → ∞, l → ∞, r = −N lns → 0, l/d → κ> 0,
the correlation functions of the uniform measure on cylindr ic partitions with a given
proﬁle {A[k],B [k]}N
k=1 have a limit in the following sense: Choose x1(s),...,x n(s) ∈
Z+ 1
2 such that as s → 1−,rxk(s)/N →γ for all k = 1,...,n and some γ ∈ R, and
all pairwise distances xi −xj =xi(s) −xj(s) remain constant. Also choose the time
moments τ1(s),...,τ n(s) such that as s → 1 the pairwise distances τi(s) −τj(s)
remain uniformly bounded. Then
ρn(τ1(s),x 1(s);...,τ n(s),xn(s)) = det
[
K(γ)
τi(s),τj(s)(xi −xj)
]n
i,j=1 +o(1),
where the estimate is uniform over any set of proﬁles with the slope uniformly
convergent to κ as s → 1, and the correlation kernel has the following form:
K(γ)
τ,τ (x −y) = δx−y,0 if γ ≤γ0(κ) := − ln(1 + κ)
1 + κ − ln(1 + κ−1)
1 + κ−1 ,
and for γ >γ0(κ), using the notation ζ(φ) = 1 − sin(1+κ )φ
sin κφ eiφ, we have
K(γ)
σ,τ (x −y) =



1
2πi
ζ(φ)∫
ζ(φ)
(1 −ζ)B(σ,τ ](1 −ζ−1)A(σ,τ ] dζ
ζx−y+1, σ ≤τ,
− 1
2πi
ζ(φ)∫
ζ(φ)
(1 −ζ)−B(τ,σ](1 −ζ−1)−A(τ,σ] dζ
ζx−y+1 , σ>τ,
where both integration contours leave the origin on their le ft sides, and the constant
φ = φ(γ) ∈ (0, π
1+κ ) from the limits of the integrals above is uniquely determine d
by the relation
−(1 + κ)γ = κ ln
(
sin(κ +1)φ
sin κφ
)
+ ln
(
sin(κ +1)φ
sinφ
)
.
Comments. 1. The existence of the unique φ(γ) for γ >γ0, as well as nonexistence
of φ satisfying the relation above for γ < γ0, follows directly from Lemma 6.1.
Using this lemma it is also easy to see that the statement of Theorem 6 .3 can be
formally deduced from Theorem 6.2. Indeed,
ln
(
eγ(1 −ζ)l(1 −ζ−1)d)
=N
(γ
N + κ
1+κ ln(1 −ζ) + 1
1+κ ln(1 −ζ−1)
)
= N
1+κ
((1+κ )
N γ +fκ (ζ)
)
.
Thus, for ζ ∈ Γ κ , N → ∞,γ → ∞, and γ/N →ˆγ we have
lim
N→∞
eγ(1 −ζ)l(1 −ζ−1)d =
{ 0, f κ (ζ)< −(1 + κ)ˆγ,
+∞, f κ (ζ)> −(1 + κ)ˆγ.
Substituting this limit relation in the formulas of Theorem 6.2 we recove r the for-
mulas of Theorem 6.3.
PERIODIC SCHUR PROCESS AND CYLINDRIC PARTITIONS 47
2. The global limit density function for γ <γ0(κ) is identically equal to 1, while
for γ >γ0(κ) it is equal to
ρ(γ) = K(γ)
τ,τ = 1
2πi
ζ(φ)∫
ζ(φ)
dζ
ζ = − argζ(φ)
π = 1 − (1 + κ)φ
π .
Note that this expression is independent of τ , which reﬂects the rotational invari-
ance of the limit density. As γ →γ0 we haveφ(γ) → 0 and ρ(γ) → 1. On the other
hand, as γ → +∞ we have φ(γ) → π
1+κ and ρ(γ) → 0.
The fact that ρ(γ) ≡ 1 for γ < γ0 means that the random Young diagrams in
question have the lower edge — the event of having columns of length substantially
greater than Nγ 0(κ)/r has vanishing probability.
3. For κ = 1 the formulas simplify, and we obtain
κ ln
(
sin(κ +1)φ
sin κφ
)
+ ln
(
sin(κ +1)φ
sinφ
)
= 2 ln(2 cosφ), γ 0 = − ln 2,
ρ(γ) =
{
2
π arcsin(e−γ
2 ), γ > − ln 2,
1, γ < − ln 2.
Since 2
π arcsin(e−γ
2 ) = 1
π arccos(1 − e−2γ
2 ), in this case the global limit density
coincides (up to rescaling of γ by 2) with that for the largest section of random
plane partitions with uniform measure, see §3.1.10 of [OR1] with τ = 0.
4. Equal time values of the limit correlation kernel equal
Kτ,τ (x −y) = 1
2πi
ζ(φ)∫
ζ(φ)
dζ
ζx−y+1 =
(
sin κφ
sinφ
)x−y sin
(
(π − (1 + κ)φ)(x −y)
)
π(x −y) .
The prefactor
(
sin κφ
sinφ
)x−y
can be ignored as it cancels out in the determinantal
expression for the correlation functions, and we obtain the discre te sine kernel.
Hence, the full kernel Kσ,τ (x −y) can be viewed as an extension of the discrete
sine kernel. Let us show that this extension belongs to the family of e xtensions
constructed in Theorem 4.4 above. For σ ≤τ we have
Kσ,τ (x −y) = ( −1)A(σ,τ ] 1
2πi
ζ(φ)∫
ζ(φ)
(1 −ζ)τ−σdζ
ζx−y+1+A(σ,τ ]
= (−1)A(σ,τ ]
(
sin κφ
sinφ
)x−y+A(σ,τ ] 1
2πi
ei(π−(1+κ )φ)
∫
ei((1+κ )φ−π)
(1 − sinφ
sin κφζ)τ−σdζ
ζx−y+1+A(σ,τ ]
while for σ>τ
Kσ,τ (x −y) = −(−1)A(τ,σ]
(
sin κφ
sinφ
)x−y−A(σ,τ ] 1
2πi
ei((1+κ )φ−π)
∫
ei(π−(1+κ )φ)
(1 − sinφ
sin κφζ)σ−τdζ
ζx−y+1−A(τ,σ] .
48 ALEXEI BORODIN
Once again, the prefactors can be ignored, and after shifting the space variable x
at time τ by x ↦→x +A(T,τ ] for a ﬁxed T and all τ , we see that the correlation
functions are determinants of the kernel



1
2πi
ei(π−(1+κ )φ)
∫
ei((1+κ )φ−π)
(1 − sinφ
sin κφζ)τ−σdζ
ζx−y+1 , σ ≤τ,
− 1
2πi
ei((1+κ )φ−π)
∫
ei(π−(1+κ )φ)
(1 − sinφ
sin κφζ)σ−τdζ
ζx−y+1 , σ >τ,
where the integrals are taken over positively oriented arches of th e unit circle.
For κ = 1 this is exactly the incomplete beta kernel arising in the bulk limit of
uniform measures on plane partitions, see [OR1].
If κ > 1 then sinφ
sin κφ < 1 and the kernel coincide with one of the stationary
kernels aﬀorded by Theorem 4.4; one has to take H(a[k];u) ≡ 1, H(b[k];u) =
(1 − sinφ
sin κφu)−1 for all k ∈ Z.
Finally, if κ < 1 then sinφ
sin κφ > 1, and one more shift of the space variable x
at time τ by x ↦→x −T +τ (or, equivalently, the shift x ↦→x −B(T,τ ] of the
initial space variable x at time τ ) for a ﬁxed T and all τ , brings our kernel, up to
irrelevant prefactors, to the kernel of Theorem 4.4 with H(a[k];u) = (1 − sin κφ
sinφ u)−1
and H(b[k];u) ≡ 1 for all k ∈ Z.
Observe that all these kernels are invariant with respect to time sh ifts. Thus,
the bulk behavior of our cylindric partitions with slowly growing period N is rota-
tionally invariant and independent of the initial proﬁle except for its s lope, after we
perform the above shifting of the space variables. However, thes e shifts do depend
on the proﬁle.
Proof of Theorems 6.2 and 6.3. As in the proof of Theorem 3.1, let us introduce a
new integration variable ξ =ζη and rewrite the kernel from Proposition 5.2 in the
form
K(σ,x ;τ,y ) = −
∏
n≥1(1 −tn)3
θ3(z;t) (2πi)2
∮
ξ
∮
ζ
F (σ,ζ )
F (τ,ζξ−1)
θ3(zξ;t)
θ3(−ξt− 1
2 ;t)
dζdξ
ζx−y+1ξy+ 1
2
,
where, by Remark 5.4,
F (σ,ζ )
F (τ,ζξ−1) =
∏
k∈1,τ :B[k]=1(1 −s−kζ/ξ )∏
k∈1,σ:B[k]=1(1 −s−kζ)
∏
k∈σ+1,N :A[k]=1(1 −sk/ζ)
∏
k∈τ +1,N:A[k]=1(1 −skξ/ζ )
×
∏
k∈1,N :B[k]=1
(s−ktζ/ξ ;t)∞
(s−ktζ;t)∞
∏
k∈1,N :A[k]=1
(skt/ζ;t)∞
(sktξ/ζ ;t)∞
.
Here, according to Proposition 5.2, the integrals are taken over cir cles centered at
the origin with radii satisfying sσ+1 < |ζ| < sσ and sτ +1 < |ζ|/|ξ| < sτ plus the
additional condition |ξ|> 1 if σ =τ .
The proof proceeds along the same lines as that of Theorem 3.1. The only major
obstacle is the unboundedness of the ratio F (σ,ζ )/F (τ,ζξ−1) on the integration
contours. Recall that in Theorem 3.1 we imposed the condition Ak = Bk which
PERIODIC SCHUR PROCESS AND CYLINDRIC PARTITIONS 49
ensured the needed boundedness when |ζ| and |ξ| were close to 1. Here we only
have such “self-adjointness” in the case κ = 1; for general κ> 0 we need to deform
the ζ-integration contour.
Clearly, the ﬁrst factor in the formula for F (σ,ζ )/F (τ,ζξ−1) above remains
bounded as s → 1 as long as the factors in the denominator do not approach zero.
Furthermore, as ξ → 1 and s → 1, it tends to (1 −ζ)B(σ,τ ](1 −ζ−1)A(σ,τ ] forσ ≤τ ,
and to (1 −ζ)−B(τ,σ](1 −ζ−1)−A(τ,σ] for σ > τ. As we will see, only integration
over inﬁnitesimally close to 1 ξ’s yields a nonzero contribution, and this asymptotics
gives the corresponding factors in the ﬁnal formula for the corre lation functions.
The second factor needs more attention. Recall that the dilogarit hm function is
deﬁned in the unit disc by the power series
dilog(z) =
∞∑
n=1
zn
n2 .
Its analytic continuation is provided by the integral representatio n
dilog(z) = −
∫ z
0
ln(1 −x)dx
x ,
which shows that z = 1 is the branching point of this function. We will consider
dilog(z) as the holomorphic function on C \ (1, +∞) deﬁned by the integral above
with the principal branch of ln(1 −x). Note that the jump of dilog( z) across (1, +∞)
is purely imaginary, which means that ℜ dilog(z) is a continuous function on C.
Our interest in dilog( · ) is explained by the fact that
ln(x;t)∞ =
∞∑
n=0
ln(1 −xtn) = 1
1 −t
∞∑
n=0
(xtn −xtn+1) ln(1 −xtn)
xtn
is, up to the factor (1 −t)−1, a Riemannian sum for the integral representation
of dilog(x). Thus, using the mean value theorem to estimate the remainder, f or
x ∈ C \ [1, +∞) we obtain
ln(x;t)∞ = −(1 −t)−1 dilog(x) +O
(
dist(1, {rx | 0 ≤r ≤ 1})−1)
, t → 1,
and the estimate is uniform on compact sets. (The remainder may be come large as
x approaches the cut [1 , +∞).)
This asymptotic relation shows that the second factor in the formu la for the
ratio F (σ,ζ )/F (τ,ζξ−1), as t → 1, is approximated by
exp
(
−l(dilog(ζ/ξ ) − dilog(ζ)) +d(dilog(1/ζ) − dilog(ξ/ζ ))
1 −t
)
.
Note also that, since dilog ′(x) = − ln(1 −x)/x, as ξ → 1 we have
l(dilog(ζ/ξ )−dilog(ζ))+d(dilog(1/ζ)−dilog(ξ/ζ )) ∼ lnξ(l ln(1−ζ)+d ln(1−ζ−1)),
which coincides, up to multiplication by d lnξ, with function fκ (ζ) introduced in
Lemma 6.1 above.
50 ALEXEI BORODIN
Lemma 6.4. For any κ> 0 and ξ ⁄= 1 on the unit circle, set
fκ,ξ(ζ) = κ(dilog(ζ/ξ ) − dilog(ζ)) + dilog(1/ζ) − dilog(ξ/ζ ).
Then fκ,ξ is a holomorphic function on C \ {R+ ∪ξR+}, its real part is continuous
on C, and
{ζ ∈ C | ℜfκ,ξ(ζ) = 0 } =
√
ξ · R ∪ Γ κ,ξ,
where Γ κ,ξ is a piecewise smooth closed curve which encloses the origin and inter-
sects each ray eiϕR+ ⊈ √ξ · R at a single point. Further, ℜfκ,ξ(ζ)< 0 if and only
if ζ is inside Γ κ,ξ and to the left of the line √ξ · R, or ζ is outside Γ κ,ξ and to the
right of the line √ξ · R.
The curve Γ κ 1,ξ lies inside Γ κ 2,ξ if κ1 > κ2; the curve Γ 1,ξ is the unit circle.
Also, as ξ → 1, we have Γ κ,ξ → Γ κ in the sense that the intersection points of Γ κ,ξ
with rays eiϕR+ converge to the corresponding intersection points of Γ κ .
Proof. The fact that fκ,ξ takes real values on √ξ · R follows from the relation
dilog(x) = dilog(x). On the other hand, on any ray we compute
ℜdfκ,ξ(reiϕ)
dr = 1 + κ
r ln
⏐⏐⏐⏐
1 −reiϕ
ξ −reiϕ
⏐⏐⏐⏐.
This expression is negative if ζ is to the right of the line √ξ · R, and it is positive
if ζ is to the left of the line √ξ · R.
Using the asymptotic relation
lim
r→+∞
ℜ
(
dilog(−reiψ1 ) − dilog(−reiψ2 )
)
= 1
2 (ψ2
1 −ψ2
2), −π ≤ψ1,ψ 2 ≤π,
we see that the limits of fκ,ξ(reiϕ) as r → 0+ and r → +∞ exist, and if eiϕR+ ⊈√ξ · R then they are nonzero and have diﬀerent signs. Since the real par t of
the derivative along any such ray is sign deﬁnite, this implies the existe nce and
uniqueness of the needed intersection points as well as the inequalit ies on ℜfκ,ξ(ζ).
Similar arguments show that dfκ ,ξ(ζ)
dζ vanishes at exactly two points located in√ξ · R+ and √ξ · R−. These are the points where Γ κ,ξ intersects the critical line√ξ·R. Thus, the curve is closed, and a standard implicit function theorem argument
implies the smoothness.
Since the limit values lim r→0+fκ,ξ(reiϕ) do not depend on κ, while the absolute
value of the derivative |ℜ dfκ ,ξ(reiϕ)
dr | is an increasing (and linear) function of κ, we
see that the larger κ the sooner fκ,ξ(reiϕ) reaches 0 as r increases. This implies
the inclusion property of the curves Γ κ,ξ. Finally, the convergence of Γ κ,ξ to Γ κ
follows from the asymptotic relation fκ,ξ(ζ) ∼ lnξfκ (ζ) as ξ → 1, Lemma 6.1, and
the fact that ln ξ is purely imaginary as |ξ| = 1. □
From this moment the proof very much resembles that of Theorem 3 .1. For
ξ bounded away from the point 1 we use Lemma 6.4 to deform the ζ-integration
contour to the one where the ratio F (σ,ζ )/F (τ,ζξ−1) remains bounded as t → 1.
The result of Proposition 3.2(i) then implies that the integral over su chξ tends to
zero. On the other hand, for ξ close to 1 we deform the ζ-contour to Γ κ and use
PERIODIC SCHUR PROCESS AND CYLINDRIC PARTITIONS 51
Proposition 3.2(i) together with the asymptotics of F (σ,ζ )/F (τ,ζξ−1) to see that
(cf. the formula before Lemma 3.3)
K(σ,x ;τ,y ) ∼ 1
2(iπ)2
∫
Γ κ
∏
k∈1,τ :B[k]=1(1 −ζ)
∏
k∈1,σ:B[k]=1(1 −ζ)
∏
k∈σ+1,N :A[k]=1(1 − 1/ζ)
∏
k∈τ +1,N:A[k]=1(1 − 1/ζ)
×
∫ +∞±iε
−∞±iε
e
iu
π
(
lnz−γ−l ln(1−ζ)−d ln(1−ζ−1)
)
eu −e−u
dudζ
ζx−y+1 ,
ast → 1,ε> 0 is small enough, the sign in ±iε is “+” for σ ≤τ and “−” for σ>τ ,
and γ is replaced by γN in the case of Theorem 6.3. The integration variable u is
related to ξ via u = −iπr−1 lnξ.
The integral over u is evaluated by Lemma 3.3 to give
±iπ
1 +
(
z−1eγ(1 −ζ)l(1 −ζ−1)d)±1 .
Finally, similarly to the proof of Theorem 3.1, the integration over z (see the formula
of Proposition 5.2) is shown to be asymptotically equivalent to substit uting z = 1.
In the case of Theorem 6.3 the argument is exactly the same except for the fact
thateγ(1 −ζ)l(1 −ζ−1)d converges to either 0 or + ∞, see Comment 1 to Theorem
6.3. However, Lemma 3.3 can still be applied because its estimates rem ain uniform
as long as (in the notation of Lemma 3.3) εℜa is uniformly bounded and |ℑa| is
bounded away from 1. Since ε can be made arbitrarily small, ℜa is allowed to
converge to ±∞.
We skipped the discussion of several technical issues here. One sh ould make
sure that the deformation of ζ-contours happens in such a way that the poles of
the ratio F (σ,ζ )/F (τ,ζξ−1) are not passed in the process; the remainder in the
approximation of ln(x,t )∞ by dilog(x) may grow as x approaches cut x ∈ (1, +∞),
and one needs to control the growth of the derivative of the rema inder term in order
to apply Lemma 3.3. All these issues can be resolved. However, the a rguments are
rather tedious although fairly straightforward, and we omit them. □
7. Bulk of large cylindric partitions
with period of intermediate growth
In the previous section we have seen that if the period N is small comparing
to | lns|−1 then the global density function for the uniform measure on cylindr ic
partitions with a ﬁxed proﬁle, when the partitions are scaled by | lns|, converges to
a rotationally invariant limit which depends only on the average slope of the proﬁle.
In this section we consider the case when t = sN has a nontrivial limit strictly
between 0 and 1. Equivalently, N lns−1 → lnt−1 ∈ (0, +∞). This situation is much
more complex because, as we will see, the global density is no longer r otationally
invariant.
It is worth noting that if N grows fast enough (so that t → 0) then the random
cylindric partitions split into disjoint independent random plane partit ions located
at the “corners” of the proﬁle provided that these corners are d eep enough.
We will consider in detail two cases: the most rotationally symmetric o ne with
{A[k]} and {B[k]} being periodic of ﬁnite period (in the notation of §5 this means
that µ is the staircase-like partition), and the most rotationally asymmetr ic one
52 ALEXEI BORODIN
with {A[k]} and B{[k]} consisting of two blocks of zeroes and ones (this means
that µ is either empty or it is the rectangle d ×l).
In both cases we will assume that the average slope κ is equal to 1. This will
allow us to obtain asymptotic results without substantially deforming the contours
in our integral representation for the correlation kernel. We hope to consider more
general cases in a subsequent publication.
Proposition 7.1. Consider the uniform measure on cylindric partitions with a
given proﬁle {A[k],B [k]}N
k=1 and assume that the sequences {A[k]} and {B[k]} are
periodic with an even period M and A(0,M ] = B(0,M ] = M/2. Then as
s → 1−, N → ∞, s N →t ∈ (0, 1),
the limit of the correlation functions of this measure is des cribed by Theorem 6.3
above with κ = 1 (see also Comment 3 after Theorem 6.3).
Proof. For the sake of convenience let us consider the case when the large period
N is a multiple of the small period M ;N/M ∈ Z. This assumption is by no means
necessary and can be easily removed.
Also, using the rotational invariance, we may assume without loss of general-
ity that all the time moments τ1(s),...,τ n(s) from the statement of Theorem 6.3
remain positive and uniformly bounded as s → 1.
As in the proof of Theorems 6.2 and 6.3, we start with the integral re presentation
for the correlation kernel K(σ,x ;τ,y ) given in Proposition 5.2. We have
F (σ,ζ )
F (τ,η−1) =
∏
k∈1,τ :B[k]=1(1 −s−k/η)∏
k∈1,σ:B[k]=1(1 −s−kζ)
∏
k∈1,τ :A[k]=1(1 −skη)∏
k∈1,σ:A[k]=1(1 −sk/ζ)
×
∏
k∈1,N :B[k]=1
(sN−k/η;t)∞
(sN−kζ;t)∞
∏
k∈1,N :A[k]=1
(sk/ζ;t)∞
(skη;t)∞
.
Using the periodicity assumption, we can rewrite the second factor as
∏
k∈1,M :B[k]=1
(sM−k/η;sM )∞
(sM−kζ;sM )∞
∏
k∈1,M :A[k]=1
(sk/ζ;sM )∞
(skη;sM )∞
(here the base t of all products ( x;t)∞ changed from t to sM ).
Starting from this moment the proof almost literally repeats the pro of of Theo-
rem 2 in [OR1], see §§3.1.3-3.1.9. Approximating ( x;sM ) by the dilogarithm func-
tion (see the previous section) and keeping in mind that A(0,M ] = B(0,M ] = M/2,
we obtain that ass → 1 the second factor in the formula for the ratio F (σ,ζ )/F (τ,η )
above is approximated by
exp
(M (dilog(ζ) − dilog(1/ζ) + dilog(η) − dilog(1/η))
2(1 −sM )
)
.
Note that 1 −sM can be replaced by M | lns| as s → 1.
The only other two factors in the integral representation of K(σ,x ;τ,y ) which
may not have a ﬁnite limit as s → 1 are ζ−x− 1
2η−y− 1
2 . Since x,y ∼ γ/| lns|, we
can include these factors into the exponential above to obtain
exp
(dilog(ζ) − dilog(1/ζ) − 2γ lnζ + dilog(η) − dilog(1/η) − 2γ lnη
2| lns|
)
.
PERIODIC SCHUR PROCESS AND CYLINDRIC PARTITIONS 53
Following §3.1 of [OR1] we see that the function
ℜ
(
dilog(ζ) − dilog(1/ζ) − 2γ lnζ
)
,
which clearly vanishes on the unit circle |ζ| = 1, is negative slightly inside the unit
circle if − 1
2 arcsin(e−γ
2 ) ≤ argζ ≤ 1
2 arcsin(e−γ
2 ) and slightly outside the unit circle
if | argζ| > 1
2 arcsin(e−γ
2 ); the points arg ζ = ± 1
2 arcsin(e−γ
2 ) with |ζ| = 1 are the
critical points of the function dilog(1 /ζ) − dilog(ζ) − 2γ lnζ.
We would like to deform both ζ- and η-integration contours to put them in the
domain where the exponential above converges to zero, i.e. where
ℜ
(
dilog(ζ) − dilog(1/ζ) − 2γ lnζ
)
< 0, ℜ
(
dilog(η) − dilog(1/η) − 2γ lnη
)
< 0
(this corresponds to using the contour γ< from [OR1]). However, there is an ob-
stacle: the function θ3(−ζηt− 1
2 ;t), which enters the denominator of the integrand
in the formula for K(σ,x ;τ,y ), vanishes when ζη = 1. Thus, while deforming the
contours we have to add the residues corresponding to the poles ζη = 1.
Consider the case σ ≤ τ ﬁrst. Then Proposition 5.2 states that the ζ- and
η-contours are such that η-contour contains the 1 /ζ-contour. Since our desired
contours go inside the unit circle when the arguments of ζ and η are inside the
interval (− 1
2 arcsin(e−γ
2 ), 1
2 arcsin(e−γ
2 )), this is where the residues have to be added.
Forγ <− ln 2 the residues have to be taken along the whole integration contou r.
Observe that
− Resη=1/ζ
∏
n≥1(1 −tn)3θ3(zζη ;t)
θ3(z;t)θ3(−ζηt− 1
2 ;t)
F (σ,ζ )
F (τ,η )
1
ζx+ 1
2ηy+ 1
2
=
∏
k∈σ+1,τ :B[k]=1(1 −s−kζ)∏
k∈σ+1,τ :A[k]=1(1 −sk/ζ)
ζx−y+1 ,
which asymptotically equals (1 −ζ)B(σ,τ ](1 −ζ−1)A(σ,τ ]/ζx−y+1 as s → 1. (Recall
that we assumed in the beginning of the proof that the time moments σ,τ remain
bounded as s → 1.) Thus, the residue contribution is asymptotically equal to
1
2πi
∫ e
i
2 arcsin( e−γ
2 )
e− i
2 arcsin( e−γ
2 )
(1 −ζ)B(σ,τ ](1 −ζ−1)A(σ,τ ] dζ
ζx−y+1 .
On the other hand, the integral when ζ and η range over the desired contour
converges to zero as s → 1, see §3.1.1 of [OR1] for additional explanations.
The arguments for σ>τ are very similar.
Note that all the estimates are uniform in the parameter z, |z| = 1, and the ﬁnal
asymptotic expressions are independent of z. This means that the integration over
z in the formula of Proposition 5.2 in the limit s → 1 can be simply removed. □
Now let us consider the non-symmetric case. Take d =l =N/2 and
{A[k]}N
k=1 = (1, 1,..., 1/bracehtipupleft/bracehtipdownright/bracehtipdownleft/bracehtipupright
N/2
, 0,..., 0, 0/bracehtipupleft/bracehtipdownright/bracehtipdownleft/bracehtipupright
N/2
), {B[k]}N
k=1 = (0, 0,..., 0/bracehtipupleft/bracehtipdownright/bracehtipdownleft/bracehtipupright
N/2
, 1,..., 1, 1/bracehtipupleft/bracehtipdownright/bracehtipdownleft/bracehtipupright
N/2
)
54 ALEXEI BORODIN
(we are assuming that N is even). This corresponds to the square partition µ =
(N
2 )
N
2 , and the random sequences of ordinary partitions of the form
λ(1) ≻λ(2) ≻ · · · ≻ λ( N
2 +1) ≺λ( N
2 +2) ≺ · · · ≺ λ(N ) ≺λ(N +1) =λ(1).
We will describe the limit of the correlation functions near the largest partition
λ(1) and near the smallest partition λ( N
2 +1). (Recall that the time variable of the
periodic Schur process or, equivalently, the index of the Young diag rams above,
may be viewed as an element of Z/NZ.)
Theorem 7.2. In the limit
s → 1−, N → ∞, s N →t ∈ (0, 1)
the correlation functions of the uniform measure on cylindr ic partitions with the
proﬁle as above have limits in the following sense: Choose x1(s),...,x n(s) ∈ Z + 1
2
such that as s → 1−, | lns| ·xk(s) → γ for all k = 1,...,n and some γ ∈ R, and
all pairwise distances xi −xj =xi(s) −xj (s) remain constant.
(i) Choose the time moments τ1(s),...,τ n(s) ∈ {−N
2,..., N
2 } such that as s → 1
the absolute values |τi(s)| remain uniformly bounded. Then
ρn(τ1(s),x 1(s);...,τ n(s),xn(s)) = det
[
K (γ)
τi(s),τj (s)(xi −xj )
]n
i,j=1 +o(1),
where the correlation kernel has the following form:
K(γ)
τ,τ (x −y) = δ(x −y) if γ ≤γmin
1 (t) := 2 ln (−
√
t;t)∞
(−1;t)∞
,
and for γ >γmin
1 (t)
K(γ)
σ,τ (x −y) =



1
2πi
eic
∫
e−ic
(1 −ζ)B(σ,τ ](1 −ζ−1)A(σ,τ ] dζ
ζx−y+1, σ ≤τ,
− 1
2πi
eic
∫
e−ic
(1 −ζ)−B(τ,σ](1 −ζ−1)−A(τ,σ] dζ
ζx−y+1 , σ>τ,
where the constant c = c(γ) ∈ (0,π ) from the limits of integration is uniquely
determined by the relation
γ = 2 ln
⏐⏐⏐⏐
(eic√
t;t)∞
(eic;t)∞
⏐⏐⏐⏐.
(ii) Choose the time moments τ1(s),...,τ n(s) ∈ { 1,...,N } such that as s → 1
the absolute values |τi(s) − N
2 | remain uniformly bounded. Then the asymptotics
of the correlation functions has the determinantal form as i n (i) above with the
correlation kernel given by
K (γ)
τ,τ (x −y) =



δ(x −y), if γ ≤γmin
2 (t) := 2 ln (−t;t)∞
(−
√
t;t)∞
,
0, if γ ≥γmax
2 (t) := 2 ln (t;t)∞
(
√
t;t)∞
,
PERIODIC SCHUR PROCESS AND CYLINDRIC PARTITIONS 55
and for γ ∈ (γmin
2 (t),γ max
2 (t)) it is given by the formula of (i) above, where the
constant c =c(γ) ∈ (0,π ) from the limits of integration is uniquely determined by
the relation
γ = 2 ln
⏐⏐⏐⏐
(eict;t)∞
(eic√
t;t)∞
⏐⏐⏐⏐.
Comments. 1. For any t ∈ (0, 1) the functions
γ1(t,c ) = 2 ln
⏐⏐⏐⏐
(eic√
t;t)∞
(eic;t)∞
⏐⏐⏐⏐, γ 2(t,c ) = 2 ln
⏐⏐⏐⏐
(eict;t)∞
(eic√
t;t)∞
⏐⏐⏐⏐
as functions of c are strictly decreasing on (0 ,π ), and
lim
c→0
γ1(t,c ) = + ∞, lim
c→π
γ1(t,c ) = γmin
1 (t),
lim
c→0
γ2(t,c ) = γmax
2 (t), lim
c→π
γ2(t,c ) = γmin
2 (t).
Indeed, this follows from the fact that for any α,β ∈ (0, 1) and c ∈ (0,π ), we have
d
dc
⏐⏐⏐⏐
1 −αβeic
1 −αeic
⏐⏐⏐⏐
2
= − 2α(1 −β)(1 −α2β) sin(c)
|1 −αeic|4 < 0.
The decay of γ1(t,c ) and γ2(t,c ) guarantees the existence of the unique c ∈ (0,π )
satisfying the needed relation.
2. The global density function in both (i) and (ii) is given by
ρ(γ) =



1, γ ≤γmin
1,2 (t),
1
πc(γ), γ min
1,2 (t) ≤γ ≤γmax
1,2 (t),
0, γ ≥γmax
1,2 (t),
whereγmax
1 (t) = + ∞. In particular, in (i) we see that the random Young diagrams
have only the lower edge, while in (ii) there are both the lower and the u pper edges.
3. The functions γ1,2(t,c ) can be written in terms of the Jacobi elliptic sine
function:
⏐⏐⏐⏐
(eic√
t;t)∞
(eic;t)∞
⏐⏐⏐⏐
2
= t
1
8
2
√
k
1
sn
(Kc
π ,k
)
sin
(c
2
),
⏐⏐⏐⏐
(eict;t)∞
(eic√
t;t)∞
⏐⏐⏐⏐
2
=
√
k
2t
1
8
sn
(Kc
π ,k
)
sin
(c
2
) ,
k = θ2
2(0;t)
θ2
3(0;t), K = π
2θ2
3(0;t).
Note that as t → 1, the elliptic sine tends to 1, and the formulas of both (i) and
(ii) degenerate to those of Comment 3 after Theorem 6.3. This agre es with the fact
that if N is growing slowly then the global limit density function is rotationally
invariant.
On the other hand, as t → 0 in the setting of (i) we have
eγ = |(eic(γ)√
t;t)∞|2
|(eic(γ);t)∞|2 → 1
|1 −eic(γ)|2 = 1
2(1 − cosc(γ)) or c(γ) → arccos
(
1−e−γ
2
)
56 ALEXEI BORODIN
which is exactly the behavior of the largest section of the random pla ne partitions,
cf. §3.1.10 of [OR1] with τ = 0. This agrees with the fact that if N grows too fast
then the random cylindric partitions split into disjoint independent pla ne partitions
located in deep corners of the proﬁle (in this case we have only one su ch corner).
Proof. The proof is very similar to that of Proposition 7.1 and [OR1, Theorem 2 ].
The only diﬀerence from the arguments used for Proposition 7.1 is in t he speciﬁcs
of the functions F (τ,ζ ). Using Remark 5.4, for bounded τ >0 we have
F (τ,ζ ) =
τ∏
k=1
(
1 −sk/ζ
)−1
N/2∏
k=1
(
sk/ζ;t
)
∞
N/2−1∏
k=0
(
skζ;t
)
∞
.
The ﬁrst factor has the ﬁnite limit (1 −ζ−1)−τ , while for the second factor we have
N/2−1∏
k=0
(
skx;t
)
∞ = (x;s)∞(xt;s)∞(xt2;s)∞ · · ·
(x
√
t;s)∞(xt
√
t;s)∞(xt2√
t;s)∞ · · ·
∼ exp 1
| lns|
∞∑
m=0
(dilog(xtm√
t) − dilog(xtm)).
Thus, in F (τ,ζ ) we have the factor
exp 1
| lns|
∞∑
m=0
(dilog(ζtm) − dilog(ζtm√
t) − dilog(tm/ζ) + dilog(tm√
t/ζ))
times the part which has a ﬁnite limit as s → 1.
The real part of the above sum is identically equal to zero on the unit circle
|ζ| = 1. Furthermore, the derivative of this sum with respect to ζ multiplied by ζ
equals (for |ζ| = 1)
−2 ln
∏
m≥0
⏐⏐⏐⏐
1 −ζtm
1 −ζtm√
t
⏐⏐⏐⏐ = 2 ln
⏐⏐⏐⏐
(ζ
√
t;t)∞
(ζ;t)∞
⏐⏐⏐⏐.
From Comment 1 above we know that for any γ ∈ (γmin
1 , +∞) this expression is
strictly greater than γ on the arch arg ζ ∈ (−c(γ),c (γ)), where c = c(γ) satisﬁes
the relation in the hypothesis (i) above, and it is strictly less than γ on the com-
plementary arch. This means that if we deform the ζ-integration contour so that it
goes slightly inside the unit circle for arg ζ ∈ (−c(γ),c (γ)), and slightly outside the
unit circle for | argζ| > c(γ), then the factor F (τ,ζ )ζ−x− 1
2 with x ∼ γ/| lns| will
exponentially decay on this contour.
Similarly, for τ =N −ˆτ with nonnegative and bounded ˆτ we have
F (τ,ζ ) =
ˆτ∏
k=0
(
1 −skζ/t
)
N/2∏
k=1
(
tsk/ζ;t
)
∞
N/2−1∏
k=0
(
skζ/t;t
)
∞
PERIODIC SCHUR PROCESS AND CYLINDRIC PARTITIONS 57
which has the same asymptotically nontrivial part as before up to th e change ζ →
tζ. This means that in this case the desired ζ-integration contour is obtained from
the one in the previous case by multiplication by t.
The proof of (i) proceeds in the same way as the proof of Propositio n 7.1: The
deformation of contours to the desired ones meets an obstacle of the theta function
θ3(−ζηt− 1
2 ;t) in the denominator of the integrand vanishing for ζη = 1 or ζη =t;
evaluating the corresponding residue yields the limit correlation kern el, while the
remaining integrals over the constructed contours tend to zero a s s → 1. The
estimates are uniform in z, |z| = 1, and the limiting kernel is independent of z; thus,
the integration over z in the formula for the correlation functions in Proposition
5.2 can be removed.
In order to prove (ii) we need to consider F (τ,ζ ) where τ = N/2 + ~τ with
bounded ~τ . The asymptotically nontrivial part is independent of the sign of ~τ , so
let us take ~τ >0 to be concrete. We have
F (τ,ζ ) =
~τ∏
k=1
(
1 −
√
tskζ
)
N/2∏
k=1
(
tsk/ζ;t
)
∞
N/2−1∏
k=0
(
skζ;t
)
∞
.
The ﬁrst factor has a ﬁnite limit as s → 1, while the second factor (the ratio)
produces
exp 1
| lns|
∞∑
m=0
(dilog(ζtm) − dilog(ζtm√
t) − dilog(tm+1/ζ) + dilog(tm+1√
t/ζ)).
The real part of this sum vanishes on the circle |ζ| =
√
t. Further, on this circle
the derivative of the sum multiplied by ζ equals
2 ln
⏐⏐⏐⏐
(ζ0t;t)∞
(ζ0
√
t;t)∞
⏐⏐⏐⏐, ζ 0 = ζ
|ζ|.
The remaining part of the proof is just as in the case (i) considered a bove. It is
worth noting that for γ > γmax
2 the deformation of the contours to the domain
of exponential decay of the integrand does not meet any obstacle s, and thus the
limiting kernel is identically equal to zero. □
8. On a measure of Nekrasov and Okounkov
A large part of the material presented in this section is the result of joint dis-
cussions of the author and Grigori Olshanski.
Our goal in this ﬁnal section is to demonstrate how the techniques d eveloped in
the ﬁrst three sections apply to a remarkable measure on partition s introduced by
Nekrasov and Okounkov in [NO].
Fixµ ∈ C andt ∈ (0, 1). The object of interest is a (generally speaking, complex)
measure on the set of all partitions given by the formula, see [NO, §6.2],
Mµ,t(λ) =
∏
n≥1
(1 −tn)1−µ2
·t|λ| ∏
□∈λ
h(□ )2 −µ2
h(□ )2 , λ ∈ Y.
58 ALEXEI BORODIN
Here the product is taken over all boxes of the Young diagram λ, and h(□ ) denotes
the length of the hook rooted at the given box. The sum of the weigh tsMµ,t(λ) over
all partitions λ is identically equal to 1, see [NO, (6.12)]. Note that this measure
becomes a probability measure (meaning that all weights are nonnegative) if µ ∈iR.
One interesting feature of measures Mµ,t is that they interpolate between the
uniform measure on partitions arising at µ = 0, and the poissonized Plancherel
measure which is obtained by the limit transition
lim
µ→∞,t→0
µ2t→−θ
Mµ,t(λ) = e−θθ|λ| ∏
□∈λ
1
h(□ )2 =e−θ
(
dimλθ
|λ|
2
|λ|!
)2
.
Here dim λ is the dimension of the irreducible representation of the symmetric
group S|λ|. We refer the reader to [BOO] for details and further references on the
Plancherel measures.
Let us denote by ρµ the specialization of the algebra of symmetric functions Λ
such that
hn(ρµ) = (µ)n
n! , n ≥ 0, or H(ρµ,u ) = (1 −u)−µ.
Here (a)k =a(a + 1) = ... (a +k − 1) denotes the Pochhammer symbol.
The applicability of the periodic Schur process results follows from
Lemma 8.1. For any κ,λ ∈ Y chooser ≥ max{ℓ(κ),ℓ (λ)} and set
ki =κi −i +r, l i =λi −i +r, i = 1,...,r.
Then
∑
ν∈Y
sκ/ν(ρµ)sλ/ν (ρ−µ) =
∏
□∈κ
h(□ ) +µ
h(□ )
∏
□∈λ
h(□ ) −µ
h(□ )
×
(−1)
r(r−1)
2 µr∏
1≤i<j≤r(ki −kj +µ)(li −lj −µ)∏ r
i,j=1(µ +ki −lj) .
In particular, for κ =λ the last factor turns into 1 and we obtain
∑
ν∈Y
sλ/ν(ρµ)sλ/ν (ρ−µ) =
∏
□∈λ
h(□ )2 −µ2
h(□ )2 .
Comments. 1. Only ﬁnitely many terms in the sums over ν above are nonzero.
2. The formula for κ =λ can be easily extracted from the Fock space represen-
tation of the measure Mµ,t given in [NO].
Proof. Since the terms of the sum vanish unless ν ⊂κ and ν ⊂λ, we can restrict
the sum to ν with ℓ(ν) ≤r. Denote ni =νi −i, i = 1,...,r .
The Jacobi-Trudi formula for the skew Schur functions, see [Macd , §I (5.4)], gives
sκ/ν = det[hki−nj ]r
i,j=1, s λ/ν = det[hli−nj ]r
i,j=1.
PERIODIC SCHUR PROCESS AND CYLINDRIC PARTITIONS 59
Applying the Cauchy-Binet summation formula, we obtain
∑
ν∈Y
sκ/ν(ρµ)sλ/ν (ρ−µ) =
∑
n1>···>nr≥0
det[hki−nj (ρµ)]r
i,j=1 det[hli−nj (ρ−µ)]r
i,j=1
= det


min{ki,lj}∑
m=0
hki−m(ρµ)hlj−m(ρ−µ)


r
i,j=1
= det


min{ki,lj}∑
m=0
(µ)ki−m
(ki −m)!
(µ)lj−m
(lj −m)!


r
i,j=1
Using the identity
min{k,l}∑
m=0
(µ)k−m
(k −m)!
(µ)l−m
(l −m)! = µ(µ + 1)k(−µ + 1)l
k!l! (µ +k −l) ,
which can be proved by induction on min {k,l } with k −l ﬁxed, and the formula
for the Cauchy determinant
det
[ 1
µ +ki −lj
]r
i,j=1
= (−1)
r(r−1)
2
∏
1≤i<j≤r(ki −kj )(li −lj)∏ r
i,j=1(µ +ki −lj) ,
we obtain∑
ν∈Y
sκ/ν(ρµ)sλ/ν (ρ−µ)
= (−1)
r(r−1)
2 µr
r∏
i=1
(µ + 1)ki (−µ + 1)li
ki!li!
∏
1≤i<j≤r(ki −kj)(li −lj)∏ r
i,j=1(µ +ki −lj) .
Finally, we use the fact that the set of hook lengths {h(□ )}□∈κ can be obtained
as the union of sets {1,...,k i} for i = 1,...,r minus the set of numbers {ki −
kj}1≤i<j≤r, and similarly for λ. This brings us to the desired formula. □
Let us now associate to the measure Mµ,t a measure on point conﬁgurations
(subsets) in Z′ = Z + 1
2 via the map
Y − →2Z′
, λ ↦→
{
λi −i + 1
2
}
i≥1.
The correlation functions of this measure on point conﬁgurations a re given by
ρn(x1,...,x n) =
∑
λ∈Y:{λi−i+ 1
2}i≥1⊃{x1,...,xn}
Mµ,t(λ).
We will also need the shift-mixed version ofMµ,t. For any z ∈ C\{−t± 1
2, −t± 3
2,... }
deﬁne the measure Mµ,t,z on Y × Z as the product-measure
Mµ,t,z(λ,S ) = zSt
S2
2
θ3(z;t)Mµ,t(λ),
cf. §2. We associate to this measure a measure on point conﬁgurations in Z′ via
the map
Y × Z − →2Z′
, λ ↦→
{
S +λi −i + 1
2
}
i≥1.
Its correlation functions are given by
ρshift
n (x1,...,x n) =
∑
(λ,S)∈Y×Z:{S+λi−i+ 1
2}i≥1⊃{x1,...,xn}
Mµ,t,z(λ,S ).
The two sets of correlation functions are related as described in Pr oposition 2.1.
60 ALEXEI BORODIN
Proposition 8.2. The correlation functions of the shift-mixed measure Mµ,t,z have
determinantal form: For any n = 1, 2,... and x1,...,x n ∈ Z′,
ρshift
n (x1,...,x n) = det[Kµ,t,z(xi,xj )]n
i,j=1,
where the correlation kernel has the form
Kµ,t,z(x,y ) = −
∏
n≥1(1 −tn)3
θ3(z;t) (2πi)2
×
∮
ζ
∮
η
∏
m≥0
(1 −ζtm)µ(1 −tm+1/ζ)µ
(1 −tm/η)µ(1 −ηtm+1)µ
θ3(zζη ;t)
θ3(−ζηt− 1
2 ;t)
dζdη
ζx+ 1
2ηy+ 1
2
.
Here both integration contours are simple positively orien ted loops going around the
origin such that
t< |ζ|< 1< |η|<t−1, 1< |ζη |<t−1,
and we use the principal branch of the logarithm to deﬁne ( · )µ.
Proof. Consider the periodic Schur process with N = 1 and specializations a =a[1]
and b =b[1] of Λ deﬁned by
H(a;u) = (1 −αu)−µ, H (b;u) = (1 −αu)µ, 0<α< 1.
Then by Proposition 1.1
∑
λ∈Y
t|λ|∑
ν∈Y
sλ/ν(a)sλ/ν (b) =
∏
n≥1
(1 −α2tn)µ2
1 −tn ,
which converges to ∏
n≥1(1 −tn)µ2−1 as α → 1. Since f (a) → f (ρµ) and f (b) →
f (ρµ) for any f ∈ Λ as α → 1, we see that the weights of the periodic Schur process
above as well as those of its shift-mixed version converge to the co rresponding
weights of Mµ,t and Mµ,t,z. Then the fact that the sum of the weights in all cases
is identically equal to one, implies the convergence of the correlation functions of
the (shift-mixed) Schur process to those of Mµ,t and Mµ,t,z.
On the other hand, the analytic version of Theorem 2.2 (see also Rem arks 2.3
and 2.4) gives the formula for the correlation functions of the shift -mixed Schur
process introduced above. Taking the limit α → 1 in the integral representation of
the kernel given in Remark 2.4 completes the proof. □
Let us now restrict our attention to the case when the measures Mµ,t andMµ,t,z
become probability measures (in other words, all weights are nonne gative). This
happens when µ =iµ0 with µ0 ∈ R, and z ∈ R+.
Theorem 8.3. Assume that µ = iµ0 with µ0 ∈ R, and z > 0. Then as t → 1
the correlation functions of the shift-mixed measure Mµ,t,z have the following limit:
Choosex1(t),...,x n(t) ∈ Z′ such that as t → 1, | lnt|·xk(t) →γ for all k = 1,...,n
and some γ ∈ R, and all pairwise distances xi −xj =xi(t) −xj (t) are independent
of t. Then
lim
t→1
ρshift
n (x1(t),...,x n(t)) = det
[
K(z,γ,µ )(xi −xj)
]n
i,j=1,
PERIODIC SCHUR PROCESS AND CYLINDRIC PARTITIONS 61
where the correlation kernel has the following form
K(z,γ,µ )(d) = 1
2πi
∮
|ζ=1|
1
1 +z−1eγ(1 −ζ)−µ(1 −ζ−1)µ
dζ
ζd+1, d ∈ Z.
Under the same assumptions the correlation functions of the measureMµ,t converge
to the limiting expression above evaluated at z = 1.
Comments. 1. For |ζ| = 1 we have
(1 −ζ)−iµ0 (1 −ζ−1)iµ0 =
{ eµ0(argζ−π), 0< argζ ≤π,
eµ0(argζ+π), −π ≤ argζ <0.
The change of sign of µ0 is equivalent to the change of variable ζ → ζ−1 in the
integral above, which in its turn is equivalent to transposing the cor relation kernel.
Clearly, this operation does not change the correlation functions.
2. The global limit density function for the shift-mixed case is equal t o
ρ(γ) = K(z,γ,µ )(0) = 1
2π
(∫ π
0
dφ
1 +z−1eγ+µ0(φ−π) +
∫ 0
−π
dφ
1 +z−1eγ+µ0(φ+π)
)
= 1
2πµ0
ln eγ +zeπµ0
eγ +ze−πµ0
,
and one has to substitute z = 1 to get the formula corresponding to the non-mixed
measure Mµ,t.
3. In the limit µ0 → +∞, γ → ∞ so that γ/µ0 → ˆγ, the correlation kernel
K(z,γ,µ ) becomes equivalent to the discrete sine kernel, cf. Example 3.4:
lim
µ0→+∞,γ→∞,
γ/µ0→ˆγ
K(z,γ,µ )(x −y) =



0, ˆγ ≥π,
e
i
2 (π−ˆγ)(x−y) · sin
(π−ˆγ
2 (x −y)
)
π(x −y) , −π <ˆγ <π,
δ(x −y), γ ≤ −π.
The proof of Theorem 8.3 is completely analogous to that of Theorem 3.1 and
we omit it.
References
[AESW] M. Aissen, A. Edrei, I. J. Schoenberg, A. Whitney, On the Generating Functions of
Totally Positive Sequences , Proc. Natl. Acad. Sci. USA 37 (1951), no. 5, 303-307.
[BOk] A. Borodin and A. Okounkov, A Fredholm determinant formula for Toeplitz determi-
nants, Integral Equations Operator Theory 37 (2000), no. 4, 386–396, math/9907165.
[BOO] A. Borodin, A. Okounkov and G. Olshanski, Asymptotics of Plancherel measures for
symmetric groups , J. Amer. Math. Soc. 13 (2000), 491–515; math/9905032.
[BO1] A. Borodin and G. Olshanski, Distributions on partitions, point processes and the hy-
pergeometric kernel, Comm. Math. Phys. 211 (2000), no. 2, 335–358; math/9904010.
[BO2] A. Borodin and G. Olshanski, Stochastic dynamics related to Plancherel measure on
partitions, Preprint, 2004; arXiv: math-ph/0402064.
[BR] A. Borodin and E. Rains, Eynard-Mehta theorem, Schur process, and their pfaﬃan
analogs, to appear in Jour. Stat. Phys., arXiv: math-ph/0409059.
62 ALEXEI BORODIN
[CK] R. Cerf and R. W. Kenyon, The low-temperature expansion of the Wulﬀ crystal in the
3D Ising model , Comm. Math. Phys. 222 (2001), no. 1, 147–179.
[DVJ] D. J. Daley, D. Vere–Jones, An introduction to the theory of point processes , Springer
series in statistics, Springer, 1988.
[Ed] A. Edrei, On the generating functions of totally positive sequences. II, J. Analyse Math.
2 (1952), 104–109.
[Er] A. Erdelyi, ed., Higher transcendental functions. , vol. 3, New York, McGraw-Hill, 1955.
[F] F. G. Frobenius, ¨Uber die elliptischen Functionen zweiter , Art. J. f¨ ur die reine und
angew. Math. 93 (1882), 53–68.
[GR] G. Gasper and M. Rahman, Basic hypergeometric series , Cambridge University Press,
1990.
[GK] I. Gessel and C. Krattenthaler, Cylindric partitions, Trans. Amer. Math. Soc. 349 (1997),
no. 2, 429–479.
[J1] K. Johansson, Discrete polynuclear growth and determinantal processes , Comm. Math.
Phys. 242 (2003), 277–329; arXiv: math.PR/0206208.
[J2] K. Johansson, The Arctic circle boundary and the Airy process , Ann. Prob. 30 (2005),
no. 1, 1–30; arXiv: math.PR/0306216.
[Ke] S. V. Kerov, Asymptotic Representation Theory of the Symmetric Group an d its Appli-
cations in Analysis , Translations of mathematical monographs, vol. 219, Amer. Math.
Soc., Providence, RI, 2003.
[Ko] K. Koike, On the decomposition of tensor products of the representati ons of the classical
groups: by means of the universal characters , Adv. Math. 74 (1989), no. 1, 57–86.
[Macc] O. Macchi, The fermion process — a model of stochastic point process wit h repulsive
points, Transactions of the Seventh Prague Conference on Informat ion Theory, Statistical
Decision Functions, Random Processes and of the Eighth Euro pean Meeting of Statisti-
cians (Tech. Univ. Prague, Prague, 1974), Vol. A, Reidel, Do rdrecht, 1977, pp. 391–398.
[Macd] I. G. Macdonald, Symmetric functions and Hall polynomials , 2nd edition, Oxford Uni-
versity Press, 1995.
[NO] N. Nekrasov and A. Okounkov, Seiberg-Witten Theory and Random Partitions , Preprint,
2003, arXiv: hep-th/0306238.
[O1] A. Okounkov, Inﬁnite wedge and measures on partitions , Selecta Math. 7 (2001), no. 1,
57–81; math/9907127.
[O2] A. Okounkov, The uses of random partitions , Preprint, 2003, arXiv: math-ph/0309015.
[OP] A. Okounkov and R. Pandharipande, Gromov-Witten theory, Hurwitz theory, and com-
pleted cycles , Preprint, 2002, arXiv: math.AG/0204305.
[OR1] A. Okounkov and N. Reshetikhin, Correlation functions of Schur process with applica-
tions to local geometry of a random 3–dimensional Young diag ram, J. Amer. Math. Soc.
16 (2003), 581–603; arXiv: math.CO/0107056.
[OR2] A. Okounkov and N. Reshetikhin, Random skew plane partitions and the Pearcey process ,
arXiv: math.CO/0503508.
[PS] M. Pr¨ ahofer and H. Spohn, Scale invariance of the PNG droplet and the Airy process ,
J. Stat. Phys. 108 (2002), 1071–1106; arXiv: math.PR/0105240.
[R] E. M. Rains, Transformations of elliptic hypergeometric integrals, Preprint, 2003, arXiv:
math.QA/0309252.
[Th] E. Thoma, Die unzerlegbaren, positive-deﬁniten Klassenfunktionen der abz¨ ahlbar unend-
lichen, symmetrischen Gruppe , Math. Zeitschr. 85 (1964), 40-61.
[Ts] T. Tsuda, Universal Characters and an Extension of the KP Hierarchy , Comm. Math.
Phys. 248 (2004), 501526.
[V] A. M. Vershik, Statistical mechanics of combinatorial partitions, and th eir limit shapes ,
Funct. Anal. Appl. 30 (1996), 90–105.
