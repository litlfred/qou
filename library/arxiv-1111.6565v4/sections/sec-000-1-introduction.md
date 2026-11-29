---
doc_id: arxiv-1111.6565v4
doc_title: "THE (q, t)-GAUSSIAN PROCESS"
section_id: sec-000-1-introduction
section_title: "Introduction"
section_number: 1
pages: 1-6
source_pdf: arxiv-1111.6565v4.pdf
source_sha256: c4292535b5f29889
toc_source: outline
doc_brief: "THE (q, t)-GAUSSIAN PROCESS — The (q, t)-Fock space Fq,t(H ), introduced in this paper, is a deformation of the q-Fock space of Bo˙zejko and Speicher."
---
Non-commutative probability refers, in broad terms, to a generalization of the classical proba-
bility theory to encompass quantum observables. In particular, Kolmogorov’s probability triple
is replaced by a non-commutative probability space (A , ϕ), where A is a unital ∗-algebra whose
elements are interpreted as non-commutative random variables and the unital linear functional ϕ
plays the role of the expectation. Particularly relevant examples are to be found among algebras of
linear operators on the Bosonic and Fermionic Fock spaces together with the corresponding vacuum
expectation states. The Bosonic and Fermionic annihilation operators, {a+
i } and {a−
i } respectively,
together with their adjoints (the creation operators) satisfy the commutation relations
(a+
i )(a+
j )∗−(a+
j )∗(a+
i ) = δi,j
(CCR)
(a−
i )(a−
j )∗+ (a−
j )∗(a−
i ) = δi,j,
(CAR)
where (CCR) is referred to as the canonical commutation relations1 and (CAR) as the canonical
anti-commutation relations.
The question underlying this work arose while the author was visiting her advisor, T. Kemp, at the University of
California in San Diego. The author’s research was supported by the Claude E. Shannon Research Assistantship at
MIT and the Chateaubriand Fellowship at the Institut Gaspard Monge of the Univerist´e Paris-Est, co-advised by Ph.
Biane.
Address 1: Massachusetts Institute of Technology, Room 2-341, 77 Massachusetts Avenue, Cambridge, MA 02139.
Address 2: Universit´e Paris-Est, LIGM, Copernic 4B03R, 77454 Marne-la-Vall´ee cedex 2, France.
Email: blitvic@mit.edu.
1It should be noted that the operators participating in CCR are in fact not bounded and do not live in a ∗-algebra.
Rather, they are aﬃliated with one and the corresponding ∗-algebra can be identiﬁed with L∞of the Gaussian
measure. All other examples throughout this paper will take place in ∗-algebras of bounded operators.
1
arXiv:1111.6565v4  [math.OA]  21 Mar 2012
In the setting of (CCR), of particular note is the fact that the Bosonic ﬁeld operator s1 = a1 +a∗
1
can be naturally identiﬁed with the classical Gaussian random variable.2 It is in this context that
Frisch and Bourret [1] ﬁrst considered a deformation of the canonical (anti-)commutation relations,
as aia∗
j −qa∗
jai = γi,jδi,j, for q ∈[−1, 1] and γi,j some positive-deﬁnite function, and studied the
properties of the “parastochastic” random variable ai + a∗
i .
However, it was only two decades
later, in Bo˙zejko and Speicher’s independent study of deformed commutation relations [2], that
the existence question was resolved and such processes constructed. (For existence proofs, see also
[3, 4, 5, 6, 7, 8, 9].) In particular, Bo˙zejko and Speicher constructed a suitably deformed Fock space
on which the creation and annihilation operators (analogues of those on the classical Fock spaces)
satisﬁed the deformed commutation relation:
aia∗
j −qa∗
jai = δi,j.
(q-CR)
The setting for these operators is provided by a direct sum of single particle spaces
F = (CΩ) ⊕
M
n≥1
H ⊗n
C
(1)
with Ωbeing some distinguished unit vector and HC the complexiﬁcation of some real separable
Hilbert space H . On this space, one can deﬁne the deformed sesquilinear form ⟨ξ, η⟩q = ⟨ξ, Pqη⟩0,
where ⟨, ⟩0 is the usual inner product on the full Fock space (cf. Section 3). The particularly
insightful choice of a positive “projection” operator Pq, which would turn ⟨, ⟩q into a bona ﬁde
inner product and have the classical creation operator and its resulting adjoint satisfy (q-CR),
was the key element in Bo˙zejko and Speicher’s construction. Consider the unitary representation
π 7→U(n)
π
of the symmetric group Sn on H ⊗n, given by U(n)
π
h1 ⊗. . . ⊗hn = hπ(1) ⊗. . . ⊗hπ(n).
Writing Pq = L∞
n=0 P (n)
q
with P (n)
q
: H ⊗n →H ⊗n, the key idea of Bo˙zejko and Speicher was to
replace the (anti-)symmetrization step that would yield the two classical inner products by instead
“q-symmetrizing” as
P (n)
q
:=
X
π∈Sn
qinv(π) U(n)
π ,
(2)
where inv(π) gives the number of inversions in a permutation π (cf. Section 2). By showing that
Pq was indeed positive deﬁnite for |q| < 1 (or positive semi-deﬁnite for |q| ≤1) and completing
(and separating) F with respect to the resulting inner product ⟨, ⟩q, Bo˙zejko and Speicher thus
constructed and introduced the so-called q-Fock space Fq.
Following much interest over the course of the two subsequent decades, the q-Fock space is now
known to have a number of remarkable properties. Far from attempting to overview them all, we
now focus on the probabilistic aspects of the algebras of bounded linear operators and point out a
few key results. Namely, starting with the very motivation, it was shown in [2] that the deformed
ﬁeld operator sq(h) := aq(h)∗+ aq(h) is a natural deformation, in the setting of (q-CR), of the
Gaussian random variable. The corresponding analogues of the complex Gaussian random variable
were also constructed [10, 11]. More generally, an analogous formulation was found to give rise to a
q-deformation of the Brownian motion [2, 12] and, even more broadly, to a characterization of the
q-L´evy processes [13]. Yet, there is also much about the structure of the operator algebras on the
q-Fock spaces that remains mysterious and is object of current research. For example, remaining
in the probabilistic vein, it was very recently shown that the q-Gaussian random variables are
(somewhat unexpectedly) freely inﬁnitely divisible [14].
The goal of this paper is to introduce a second-parameter reﬁnement of the q-Fock space, for-
mulated as the (q, t)-Fock space Fq,t. The (q, t)-Fock Space is constructed via a direct reﬁnement
of Bo˙zejko and Speicher’s framework [2], yielding the q-Fock space when t = 1. Before overviewing
2In the sense that for any continuous function f supported on the spectrum of s1,
R
fdµ = ϕ(f(s1)) with dµ(x) =
(2π)−1/2e−x2/2dx. Equivalently, ϕ(sn
1 ) equals the nth moment of the standardized Gaussian random variable.
2
the details of the construction and the main results, we take a moment to point out why the present
reﬁnement is, in fact, particularly natural.
• Starting with the structural aspect and considering the combinatorial framework underly-
ing the q-Fock space, the notions of permutation inversions and crossings in pair partitions,
which play the key role in the original formulation, are now replaced by the joint statis-
tics given by permutation inversions and co-inversions and crossings and nestings in pair
partitions (cf. Section 2 and Section 4). In particular, while the permutation co-inversions
are the complements of the permutation inversions, a satisfying characterization of the joint
distribution of crossings and nestings of pair partitions is an open problem in combinatorics,
of relevance to broader combinatorial questions [15, 16, 17].
• Whereas the distribution of the q-Gaussian operator is the unique measure that orthogonal-
izes the q-Hermite orthogonal polynomials, given by the three-term recurrence zHn(z; q, t) =
Hn+1(z; q, t) + [n]qHn−1(z; q, t), the (q, t)-Gaussian orthogonalizes the (q, t)-Hermite or-
thogonal polynomials. The latter are given by the recurrence zHn(z; q, t) = Hn+1(z; q, t) +
[n]q,tHn−1(z; q, t). (cf. Deﬁnition/Theorem 3 below.)
• The q = 0 < t case corresponds to a new single-parameter deformation of the full Boltzmann
Fock space of free probability [18, 19] and of the corresponding semicircular operator. The
corresponding measure is encoded, in various forms, via the Rogers-Ramanujan continued
fraction (e.g. [20]), the Rogers-Ramanujan identities (e.g. [20]), the t-Airy function [21], the
t-Catalan numbers of Carlitz-Riordan [22, 23], and the ﬁrst-order statistics of the reduced
Wigner processes [24, 25].
At this point, it is also important to note that the (q, t)-deformed framework independently arises
in a more general asymptotic setting, through non-commutative central limit theorems and random
matrix models. This is the subject of the companion paper [26]. In particular, analogously to the
q-annihilation and creation operators which arise as weak limits in the Non-commutative Central
Limit Theorem introduced by Speicher [6], the (q, t)-annihilation and creation operators appear in
the general form of the theorem developed in [26]. In broad terms, this second-parameter reﬁnement
is a consequence of the passage from a commutation structure built around commutation signs,
taking values in {−1, 1}, to a more general structure based on commutation coeﬃcients taking
values in R.
However, at this point it should also be remarked that, despite many analogies with the original
formulation, the (q, t)-Fock space has a surprising property that distinguishes it from the q-Fock
space when t̸ = 1. Namely, the vacuum expectation state ϕ (cf. Section 3) is not tracial on the
∗-algebra generated by the ﬁeld operators {sq,t(h)}h∈H .
The following is an overview of the main results in this paper, encompassing an overview of the
(q, t)-Fock space construction.
Deﬁnition/Theorem 1. Let π 7→U(n)
π
denote the unitary representation of the symmetric group
Sn on H ⊗n given by U(n)
π
h1 ⊗. . . ⊗hn = hπ(1) ⊗. . . ⊗hπ(n) and, for every permutation π ∈Sn,
let inv(π) and cinv(π) respectively denote the inversions and co-inversions of a permutation (cf.
Section 2). Given the vector space F given in (1), consider the “projection” operator Pq,t : F →F
given by Pq,t = L∞
n=0 P (n)
q,t with P (n)
q,t : H ⊗n →H ⊗n, with
P (n)
q,t :=
X
π∈Sn
qinv(π)tcinv(π) U(n)
π .
(3)
Consider, further, the sesquilinear form ⟨, ⟩q,t on F given, via the usual inner product ⟨, ⟩0 on
the full Fock space (cf. Section 3), by ⟨η, ξ⟩q,t = ⟨ξ, Pq,t η⟩0
∀η, ξ ∈F.
3
Then, for all n ∈N, P (n)
q,t is strictly positive deﬁnite for all |q| < t, ⟨, ⟩q,t is an inner product,
and the (q, t)-Fock space is the completion of F with respect to the norm induced by ⟨, ⟩q,t.
Deﬁnition/Theorem 2. Given the (q, t)-Fock space Fq,t and the underlying real Hilbert space H ,
deﬁne the respective creation and annihilation operators aq,t(f)∗and aq,t(f) on Fq,t, for f ∈H
and |q| < t ≤1, by linear extension of:
aq,t(f)∗Ω= f,
aq,t(f)∗h1 ⊗. . . ⊗hn = f ⊗h1 ⊗. . . ⊗hn
(4)
and
aq,t(f)Ω= 0,
aq,t(f)h1 ⊗. . . ⊗hn =
n
X
k=1
qk−1tn−k⟨f, hk⟩H h1 ⊗. . . ⊗˘hk ⊗. . . ⊗hn.
(5)
Then, aq,t(f) and aq,t(f)∗are adjoints with respect to ⟨, ⟩q,t. Further, for all f, g ∈H , the
operators satisfy the (q, t)-commutation relation
aq,t(f)aq,t(g)∗−q aq,t(g)∗aq,t(f) = ⟨f, g⟩H tN,
((q, t)-CR)
where tN is the operator on Fq,t deﬁned by the linear extension of tNΩ= Ωand tNh1 ⊗. . . ⊗hn =
tnh1 ⊗. . . ⊗hn for all h1, . . . , hn ∈H . Moreover, for all n ∈N and ϵ(1), . . . , ϵ(2n) ∈{1, ∗}, the
corresponding mixed moment of the creation and annihilation operators on Fq,t is given by
ϕq,t(aq,t(h1)ϵ(1) . . . aq,t(h2n−1)ϵ(2n−1)) = 0
(6)
ϕq,t(aq,t(h1)ϵ(1) . . . aq,t(h2n)ϵ(2n)) =
X
V ∈P2(2n)
qcross(V )tnest(V )ϕ(aq,t(hw1)ϵ(w1)aq,t(hz1)ϵ(z1)) . . .
. . . ϕ(aq,t(hwn)ϵ(wn)aq,t(hzn)ϵ(zn)),
(7)
where P2(2n) is the collection of pair partitions of [2n] (cf. Section 2), each V ∈P2(2n) is (uniquely)
written as a collection of pairs {(w1, z1), . . . , (wn, zn)} with w1 < . . . < wn and wi < zi, with
cross(V ) and nest(V ) denoting the numbers of crossings and nestings, respectively, in V (cf. Sec-
tion 2). Finally, for any f ∈H , the operator aq,t(f) on Fq,t is bounded for 0 ≤|q| < t ≤1, with
norm given by
∥aq,t(f)∥= ∥aq,t(f)∗∥=













∥f∥H
0 ≤−q < t ≤1,
1
√1−q ∥f∥H
0 < q < t = 1
q
tn∗−qn∗
t−q
∥f∥H
0 < q < t < 1
,
(8)
for
n∗=
log (1 −q) −log (1 −t)
log (t) −log (q)

.
(9)
Deﬁnition/Theorem 3. For h ∈H , the (q, t)-Gaussian element sq,t(h) ∈B(Fq,t) is given by
sq,t(h) := aq,t(h) + aq,t(h)∗. The (q, t)-Gaussian is self-adjoint, with moments given by
ϕq,t(sq,t(h)2n−1)
=
0
(10)
ϕq,t(sq,t(h)2n)
=
∥h∥2n
H
X
V ∈P2(2n)
qcross(V ) tnest(V ) = ∥h∥2n
H [zn]
1
1 −
[1]q,tz
1 −
[2]q,tz
1 −[3]q,tz
. . .
,
(11)
4
where [zn](·) denotes the coeﬃcient of the zn term in the power series expansion of (·) and for all
n ∈N,
[n]q,t :=
n
X
i=1
qi−1tn−i = tn −qn
t −q .
(12)
Furthermore, the distribution of sq,t(e), with ∥e∥H = 1, is the unique real probability measure that
orthogonalizes the (q, t)-Hermite orthogonal polynomial sequence given by the recurrence
zHn(z; q, t) = Hn+1(z; q, t) + [n]q,tHn−1(z; q, t),
(13)
with H0(z; q, t) = 1, H1(z; q, t) = z.
Deﬁnition/Theorem 4. For q = 0 < t ≤1, B(F0,t) is given as the von Neumann algebra
generated by {aq,t(h)}h∈H . The t-semicircular element is the q = 0 < t ≤1 specialization of the
(q, t)-Gaussian element s0,t(h) ∈B(F0,t). The moments of the t-semicircular element are given by
ϕ0,t(s0,t(h)2n−1)
=
0
ϕ0,t(s0,t(h)2n)
=
∥h∥2n
H
X
V ∈NC2(2n)
tnest(V ) = ∥h∥2n
H C(t)
n
where NC2(2n) denotes the lattice of non-crossing pair-partitions and C(t)
n
are referred to as the
Carlitz-Riordan t-Catalan numbers [22, 23], given by the recurrence
C(t)
n
=
n
X
k=1
tk−1C(t)
k−1C(t)
n−k,
(14)
with C(t)
0
= 1. The moments of the normalized t-semicircular element s0,t := s0,t(e), for ∥e∥H = 1,
are encoded by the Rogers-Ramanujan continued fraction as
X
n≥0
ϕq,t(sq,t(h)n)zn =
1
1 −
t0 z
1 −
t1 z
1 −t2 z
. . .
.
(15)
Furthermore, the Cauchy transform of the corresponding normalized t-semicircular measure µ0,t is
given by
Z
R
1
z −η dµ0,t(η) = 1
z
P
n≥0(−1)n
tn2
(1−t)(1−t2)...(1−tn) z−n
P
n≥0(−1)n
tn(n−1)
(1−t)(1−t2)...(1−tn) z−n = 1
z
At(1/z)
At(1/(zt)),
(16)
where At denotes the t-Airy function of [21], given by
At(z) =
X
n≥0
tn2
(1 −t) . . . (1 −tn)(−z)n.
(17)
In particular, letting {zj}j∈N denote the sequence of zeros of the rescaled t-Airy function At(z/t),
the measure µ0,t is a discrete probability measure with atoms at
±
q
t/zj,
j ∈N
with corresponding mass
−
At(zj)
2 zj A′
t(zj/t),
where A′
t(z) := d
dzAt(z). The only accumulation point of µ0,t is the origin.
5
The normalized t-semicircular measure µ0,t is also the unique probability measure orthogonalizing
the t-Chebyshev II orthogonal polynomial sequence {Un(z; t)}n≥0, a specialization of the orthogonal
polynomials of Al-Salam and Ismail [27] and determined by the three-term recurrence
zUn(z; t) = Un+1(z; t) + tn−1Un−1(z; t),
with
U0(z; t) = 1, U1(z; t) = z.
Finally, t-semicircular measure µ0,t is, in a certain sense, the weak limit of the ﬁrst-order sta-
tistics of the reduced Wigner process [24, 25]. Speciﬁcally, for all ρ ∈[0, 1] and n ∈N,
lim
N→∞ϕN
WN,ρ(1)
N
WN,ρ(2)
N
. . . WN,ρ(n)
N

= ρn/2 ϕ0,t(sn
0,t)
for
t = ρ2,
(18)
where ϕN = 1
N Tr ⊗E and {WN,ρ(k)}k∈N is a sequence of Wigner matrices with correlations
E(wi,j(k)wi′,j′(k))
=

1,
(i, j) = (i′, j′) or (i, j) = (j′, i′)
0,
otherwise
(19)
E(wi,j(k)wi,j(m))
=
ρm−k
for m > k,
(20)
with wi,j(k) denoting the (i, j)th entry of WN,ρ(k).
Finally, recall that the crux of the companion paper [26] is the extension of Speicher’s Non-
commutative Central Limit Theorem [6], giving rise to an an asymptotic model for operators sat-
isfying the commutation relation (q, t)-CR. It should be emphasized that this asymptotic model
provides an existence proof, independent of the explicit construction of Section 3, and provides an
alternative reason for the fundamental ordering bound present throughout, namely |q| < t.
