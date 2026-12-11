---
doc_id: dyatlov-zworski2019
doc_title: "MATHEMATICAL THEORY OF SCATTERING RESONANCES Version 1.0 (August 19, 2022) Semyon Dyatlov, UC Berkeley and MIT Maciej Zworski, UC Berkeley"
section_id: sec-082-b5-weyl-inequalities-and-fredholm-determinants
section_title: "B.5. Weyl inequalities and Fredholm determinants"
section_number: null
pages: 505-512
source_pdf: dyatlov-zworski2019.pdf
source_sha256: 694d0542c6e2ce66
toc_source: outline
doc_brief: "MATHEMATICAL THEORY OF SCATTERING RESONANCES Version 1.0 (August 19, 2022) Semyon Dyatlov, UC Berkeley and MIT Maciej Zworski, UC Berkeley — 107 sections: Front matter; PREFACE; Chapter 1. Introductio"
---
505
which gives (B.4.12).
REMARK. The example above can be generalized. It leads to another
characterization of the trace class: K ∈L1(H) if and only if K = E1E∗
2
where Ej : H0 →H and
∥E∗
j ∥L2(H,H0) :=
X
k
∥E∗
j ψk∥2
H0 < ∞.
for any (or one) orthormal basis of H. The operators in L2(H, H0) are called
Hilbert–Schmidt operators.
B.5. WEYL INEQUALITIES AND FREDHOLM
DETERMINANTS
We now discuss the relation of singular values and the trace with the spec-
trum. Let A : H →H be a compact operator and λ0(A), λ1(A), . . . be its
eigenvalues, listed according to multiplicity and ordered so that
(B.5.1)
|λ0(A)| ≥|λ1(A)| ≥|λ2(A)| ≥. . .
If A has only ﬁnitely many eigenvalues, we put the rest of λj(A) equal to
zero. We always have λj(A) →0 and A −λI is invertible unless λ = 0 or
λ is an eigenvalue. The spectral projection corresponding to an eigenvalue
λ̸ = 0 of A is deﬁned by
(B.5.2)
Πλ :=
1
2πi
I
λ
(zI −A)−1 dz,
λ̸ = 0,
where the integral is taken over a contour enclosing λ but no other eigen-
values or zero. By the Cauchy formula and the identity
(zI −A)−1(wI −A)−1 = (w −z)−1((zI −A)−1 −(wI −A)−1),
z̸ = w
we see that Π2
λ = Πλ (see Theorem C.9 for a detailed argument). Moreover,
Πλ, is compact since A is compact and
Πλ = A
2πi
I
λ
z−1(zI −A)−1 dz.
therefore, Πλ has ﬁnite rank. The (algebraic) multiplicity of λ, mA(λ), is
deﬁned as
(B.5.3)
mA(λ) := rank Πλ.
Since A commutes with Πλ and thus A(Ran Πλ) ⊂Ran Πλ, and moreover λ
is the only eigenvalue of A|Ran Πλ, therefore
(A −λI)mA(λ)Πλ = 0.
506
B. WEYL INEQUALITIES AND FREDHOLM DETERMINANTS
B.5.1. Weyl Inequalities. We start with
PROPOSITION B.23. In the notation of (B.5.1) we have, for each n,
(B.5.4)
n−1
Y
j=0
|λj(A)| ≤
n−1
Y
j=0
sj(A).
Proof. 1.
We may assume that λn−1(A)̸ = 0.
Let H1 ⊂H be the ﬁ-
nite dimensional Hilbert space spanned by some linearly independent set
u0, . . . , un−1 of eigenvectors of A corresponding to λ0(A), . . . , λn−1(A). If
mA(λj) > dim ker(A −λjI),
for some λj, then, once we are out of eigenvectors of A, we add to the list
vectors in ker((A −λjI)2), then vectors in ker((A −λjI)3), and so on. Then
A(H1) ⊂H1 and the restriction A|H1 has eigenvalues λ0(A), . . . , λn−1(A),
counted with multiplicity.
2. Denote by ι : H1 →H the inclusion map and by π : H →H1, the orthog-
onal projector. Then the operator A1 := πAι : H1 →H1 has eigenvalues
λ0(A), . . . , λn−1(A) and by (B.3.6), we ﬁnd sj(A1) ≤sj(A) for all j. Now,

n−1
Y
j=0
λj(A)

 = | det(A1)| = | det(A∗
1A1)|1/2 =
n−1
Y
j=0
sj(A1) ≤
n−1
Y
j=0
sj(A)
which proves (B.5.4).
□
We next present the following inequality of Hardy–Littlewood–P´olya. It
holds under weaker assumptions but we only need the following version:
LEMMA B.24. Assume that Φ ∈C∞(R; R), Φ′ ≥0, Φ′′ ≥0, and Φ(x) →
0, xΦ′(x) →0 as x →−∞. Then for all a1 ≥· · · ≥an, b1 ≥· · · ≥bn such
that
k
X
j=1
aj ≤
k
X
j=1
bj,
1 ≤k ≤n,
we have
k
X
j=1
Φ(aj) ≤
k
X
j=1
Φ(bj),
1 ≤k ≤n.
Proof. 1. By Taylor’s formula, we have
Φ(x) = Φ(y) + (x −y)Φ′(y) +
Z x
y
(x −t)Φ′′(t) dt.
Letting y →−∞, we see that
(B.5.5)
Φ(x) =
Z x
−∞
(x −t)Φ′′(t) dt =
Z ∞
−∞
(x −t)+Φ′′(t) dt,
B.5. WEYL INEQUALITIES AND FREDHOLM DETERMINANTS
507
where the integral converges absolutely as Φ′′ ≥0.
2. From (B.5.5) we see that
k
X
j=1
Φ(aj) =
Z ∞
−∞

k
X
j=1
(aj −t)+

Φ′′(t) dt.
Therefore, it suﬃces to prove that for each t ∈R,
k
X
j=1
(aj −t)+ ≤
k
X
j=1
(bj −t)+.
Fix t and choose the largest ℓ≤k such that aℓ−t > 0. Then
k
X
j=1
(aj −t)+ =
ℓ
X
j=1
(aj −t) ≤
ℓ
X
j=1
(bj −t) ≤
k
X
j=1
(bj −t)+
and the proof is ﬁnished.
□
Combining Proposition B.23 and Lemma B.24, we immediately get the
following general Weyl inequality:
PROPOSITION B.25. Assume that f ∈C∞(0, ∞) is real-valued, f′ ≥0,
limx→+0 f(x) = 0, limx→+0 f′(x)x log x = 0, and t 7→f(et) is convex. Then
for each compact operator A and each n, we have
(B.5.6)
n−1
X
j=0
f(|λj(A)|) ≤
n−1
X
j=0
f(sj(A)).
Proof. Deﬁne Φ(t) := f(et) and note that Φ satisﬁes the assumptions of
Lemma B.24. Proposition B.23 shows that
k−1
X
j=0
log |λj(A)| ≤
k−1
X
j=0
log sj(A)
for all k and (B.5.6) follows.
□
We write down two particularly useful special cases. Taking f(x) = x
in Proposition B.25, we obtain for all n,
(B.5.7)
n−1
X
j=0
|λj(A)| ≤
n−1
X
j=0
sj(A),
while taking f(x) = log(1 + x), we get
(B.5.8)
n−1
Y
j=0
(1 + |λj(A)|) ≤
n−1
Y
j=0
(1 + sj(A)).
508
B. WEYL INEQUALITIES AND FREDHOLM DETERMINANTS
Note that (B.5.7) in particular implies
(B.5.9)
∞
X
j=0
|λj(A)| ≤∥A∥1.
B.5.2. Fredholm determinants. Assume that A : H →H is a ﬁnite
rank operator and λ0(A), . . . , λn−1(A) are its non-zero eigenvalues ordered
as in (B.5.1). Then the determinant of I −A is deﬁned as
(B.5.10)
det(I −A) =
n−1
Y
j=0
(1 −λj(A)).
This is of course consistent with the deﬁnition for ﬁnite dimensional H. If for
some ﬁnite dimensional space V , Ran(A) ⊂V if π : H →V is the orthogonal
projection onto V then the determinant is equal to the determinant of π(I −
A) : V →V . (To see this note if (A −λ)ℓv = 0, λ̸ = 0 then v ∈Ran A ⊂V .
Hence, the non-zero eigenvalues of A are the same as non-zero eigenvalues
of A|V .)
By (B.5.8), we ﬁnd
(B.5.11)
| det(I −A)| ≤
∞
Y
j=0
(1 + sj(A)) ≤e∥A∥1.
From the properties of the determinant on ﬁnite dimensional spaces, we have
for ﬁnite rank operators A, B
det((I −A)(I −B)) = det(I −A) det(I −B),
(B.5.12)
when rank A, rank B < ∞, and
det(I −AB) = det(I −BA),
(B.5.13)
when rank A < ∞.
For the last identity we use the fact that the nonzero eigenvalues of AB
and BA coincide with multplicities – to see it, note that for each λ̸ = 0 and
each j, the maps
ker((BA −λ)j) A
−→ker((AB −λ)j) B
−→ker((BA −λ)j)
are injective. We can also see it by noting that for λ̸ = 0, (AB −λ)−1 =
λ−1A(BA −λ)−1B −λ−1.
We also see from (B.5.10) that I −A is invertible if and only if det(I −
A)̸ = 0.
Another useful identity is given in the following lemma:
B.5. WEYL INEQUALITIES AND FREDHOLM DETERMINANTS
509
LEMMA B.26. Suppose that t 7→At, t ∈[0, 1], is a C1 family of ﬁnite
rank operators such that for some ﬁxed ﬁnite dimensional subspace V ⊂H,
Ran(At) ⊂V,
I −At is invertible for t ∈[0, 1].
Then
(B.5.14)
∂t log det(I −At) = −tr((I −At)−1∂tAt).
Proof. 1. Let π : H →V be the orthogonal projection then Bt := π(I −At) :
V →V and det(I −At) = det Bt where det Bt is deﬁned as the determi-
nant on the ﬁnite dimensional space V .
Similarly, trH(I −At)−1∂tAt =
trV B−1
t
∂Bt. Hence we need to prove that for a family, Bt, of invertible
operators on a ﬁnite dimensional Hilbert space,
(B.5.15)
∂log det Bt = tr B−1
t
∂Bt.
2. We ﬁrst prove a version of Jacobi’s formula: suppose τ 7→C(τ) : Cn →Cn
is a C1 family of matrices such that C(0) = ICn. Then
(B.5.16)
∂τ det C(τ)|τ=0 = tr ∂τC(0).
In fact, let Cj(τ) be columns of C(τ) = [C1(τ), · · · , Cn(τ)] and ej be the
standard basis of Cn. Then
∂τ det C(τ)|τ=0 =
n
X
j=1
det[C1(0), · · · , ∂τCj(0), · · · , Cn(0)]
=
n
X
j=1
det[e1, · · · , ∂τCj(0), · · · , en]
=
n
X
j=1
∂τCjj(0) = tr ∂τC(0).
3. We now identify V with Cn and apply (B.5.16) to C(τ) := B−1
t
Bt+τ so
that
∂t log det Bt = ∂τC(τ)|τ=0 = tr ∂τC(0) = tr B−1
t
∂tBt,
which is (B.5.16).
□
We can now deﬁne the determinant for operator A of trace class.
PROPOSITION B.27. The the map A 7→det(I −A) deﬁned for ﬁnite
rank operators extends uniquely to a continuous (nonlinear) functional on
L1(H; H).
510
B. WEYL INEQUALITIES AND FREDHOLM DETERMINANTS
Proof. 1. We ﬁrst consider the case when I −A is invertible. Let Bk be a
family of ﬁnite rank operators such that ∥A−Bk∥1 →0. If k and ℓare large
enough than the there exists C such that for all t ∈[0, 1],
∥(I −(tBℓ+ (1 −t)Bk))−1∥H→H ≤C.
We then deﬁne B(t) := tBℓ+ (1 −t)Bk. By (B.5.14), for all t ∈[0, 1]
|∂t log det(I −B(t))| = | tr((I −B(t))−1(Bℓ−Bk))|
≤∥(I −B(t))−1(Bℓ−Bk)∥1 ≤C∥Bℓ−Bk∥1.
Hence, as Bk is a Cauchy sequence in L1,
| log det(I −Bℓ) −log(det(I −Bk))| ≤C∥Bℓ−Bk∥L1 →0,
k, ℓ→∞.
In particular, for m suﬃciently large, the limit
νm := lim
k→∞(log det(I −Bk) −log det(I −Bm))
exists. We then put
det(I −A) = det(I −Bm)eνm
and the estimates above show that A 7→det(I −A) is continuous on the
open subset of L1 consisting of operators for which I −A is invertible.
2. Suppose now that I −A is not invertible. If Bk are as in Step 1, we claim
that det(I −Bk) →0. Since for each j,
| det(I −Bk)| ≤|1 −λj(Bk)|
Y
r
(1 + |λr(Bk)|) ≤|1 −λj(Bk)|e∥Bk∥1,
it suﬃces to show that for each ε > 0 and each k large enough depending
on ε, there exists j such that |1 −λj(Bk)| ≤ε.
3. Suppose the opposite holds. Then, by passing to a subsequence, we may
assume that exists ε > 0 such that |1−λj(Bk)| ≥ε for all j, k. We may also
choose ε so that 1 is the only eigenvalue of A such that |1 −λ| ≤ε. Then
as k →∞,
0 =
I
|1−λ|=ε
(z −Bk)−1 dz →
I
|1−λ|=ε
(z −A)−1 dz,
however the right-hand side is nonzero applied to any eigenvector of A with
eigenvalue 1, a contradiction.
□
This ﬁnishes the veriﬁcation that det(I −A) extends to a continuous
functional on operators of trace class, A. The identities (B.5.12) and (B.5.13)
then extend to
det((I −A)(I −B)) = det(I −A) det(I −B),
(B.5.17)
B.5. WEYL INEQUALITIES AND FREDHOLM DETERMINANTS
511
for A, B ∈L1(H; H) and
det(I −AB) = det(I −BA),
A ∈L1(H1; H2),
B ∈L(H2; H1).
(B.5.18)
PROPOSITION B.28. If A ∈L1(H; H), then I −A is invertible if and
only if det(I −A)̸ = 0.
Proof. If I −A is not invertible, then det(I −A) = 0 by Step 2 of the proof of
Proposition B.27. If I −A is invertible, then (I −A)−1 = (I −B), where B =
−A(I −A)−1 is of trace class. Then by (B.5.12), 1 = det(I −A) det(I −B)
and hence det(I −A)̸ = 0.
□
The following estimates involving determinants will also be useful
PROPOSITION B.29. Suppose that A, B ∈L1. Then
(B.5.19)
| det(I + A)| ≤e∥A∥1
and
(B.5.20)
| det(I + A) −det(I + B)| ≤∥A −B∥1e1+∥A∥1+∥B∥1.
In the case of matrices we know that (I −A)−1 can expressed using
Cramer’s rule and hence its norm can be estimated using | det(I −A)|−1.
There is also an inﬁnite dimensional version of this result:
(B.5.21)
∥(I −A)−1∥≤det(I + (A∗A)
1
2 )
| det(I −A)|
,
A ∈L1 ,
see [GK69, Theorem 5.1, Chapter 5.1].
We ﬁnally discuss determinants of holomorphic families of operators.
Assume that A(z) is a holomorphic family of operators in trace class for z
in some domain Ω⊂C. Using Proposition B.20, we write
(B.5.22)
det(I −A(z)) = lim
N→∞det(I −ΠNA(z)),
and the limit so far is pointwise in z.
However, | det(I −ΠNA(z))| ≤
e∥ΠNA(z)∥1 ≤e∥A(z)∥1 is bounded locally uniformly in z as N →∞. These
uniform boundedness shows equicontinuity (using the Cauchy formula for
the derivative) and hence the limit (B.5.22) is actually uniform on compact
sets. As a corollary, the determinant det(I −A(z)) is a holomorphic func-
tion of z, and for z such that I −A(z) is invertible, we ﬁnd using (B.5.14)
and (B.5.22),
(B.5.23)
∂z log det(I −A(z)) = −tr
 (I −A(z))−1∂zA(z)

.
512
B. WEYL INEQUALITIES AND FREDHOLM DETERMINANTS
