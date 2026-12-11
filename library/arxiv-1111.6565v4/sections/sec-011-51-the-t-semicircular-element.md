---
doc_id: arxiv-1111.6565v4
doc_title: "THE (q, t)-GAUSSIAN PROCESS"
section_id: sec-011-51-the-t-semicircular-element
section_title: "The t-semicircular element"
section_number: 5.1
pages: 23-26
source_pdf: arxiv-1111.6565v4.pdf
source_sha256: c4292535b5f29889
toc_source: outline
doc_brief: "THE (q, t)-GAUSSIAN PROCESS — The (q, t)-Fock space Fq,t(H ), introduced in this paper, is a deformation of the q-Fock space of Bo˙zejko and Speicher."
---
formed free probability, the t-semicircular element is a renaming of the (0, t)-Gaussian element
s0,t(h) ∈G0,t. Specializing accordingly the spectral properties derived in the previous section, the
t-semicircular element turns out to encode certain familiar objects in combinatorics and number
theory.
Lemma 13. The moments of the t-semicircular element s0,t(h) are given by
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
Carlitz-Riordan t-Catalan (or, rather, q-Catalan4) numbers[22, 23], given by the recurrence
C(t)
n
=
n
X
k=1
tk−1C(t)
k−1C(t)
n−k,
(33)
with C(t)
0
= 1.
Proof. The ﬁrst two equalities are obtained by Lemma 10, substituting q = 0. Next, set αn :=
P
V ∈NC2(2n) tnest(V ) and note that α0 = 1. For π ∈NC2(2n), consider the pair (1, β) ∈π and
note that, since π is non-crossing, (1) β is even, and (2) the remaining pairs either belong to the
interval I = {2, . . . , β −1} or to I′ = {β + 1, . . . , n}. Thus, given a nesting in π, either both
participating pairs belong to I or both belong to I′ or one of those pairs is in fact equal to {1, β}.
In the latter case, the nesting must be formed by drawing a second pair from I. Summing over all
π ∈NC2(2n) and conditioning on the choice of 2β ∈{1, 2, . . . , n} recovers the recurrence in (33).
The corresponding argument is illustrated in Figure 9.
□
4In keeping with the original objects in [23], the q-Catalan numbers of Carlitz-Riordan are more frequently given by
q−(n
2)C(1/q)
n
, i.e. with reversed coeﬃcients compared to the present deﬁnition.
23
...
n-k chords generating 
m'  nestings
Chord ( 1, 2k ) generating k-1 
additional nestings
k-1 chords generating 
m  nestings
2k
2n
Figure 9. Recurrence (33): given π ∈NC2(2n) with (1, 2k) ∈π such that the
chords contained in the interval I = {2, . . . , 2k −1} generate m nestings and those
contained in I′ = {2k + 1, . . . , n} generate m′ nestings, the total number of nestings
in π is given by m + m′ + k −1.
The ﬁrst few even moments of s0,t(h) are thus given by ϕq,t(sq,t(h)2) = ∥h∥2
H , ϕq,t(sq,t(h)4) =
∥h∥2
H (1 + t), ϕq,t(sq,t(h)6) = ∥h∥2
H (1 + 2t + t2 + t3). The deformed Catalan numbers of the above
lemma are known to be related to, among other statistics, inversions of Catalan words, Catalan
permutations, and area below lattice paths [22].
Rather than further considering individual moments, specializing to q = 0 the continued frac-
tion encoding of the (q, t)-Gaussian measure yields a more fascinating object still. Note that for
notational convenience, and without loss of generality, the remainder of the section considers the
normalized t-semicirculars canonically written as s0,t := s0,t(e), for some unit vector e ∈H .
Lemma 14. The moments of the normalized t-semicircular element s0,t are encoded by the Rogers-
Ramanujan continued fraction as
X
n≥0
ϕ0,t(s0,t(h)n)zn =
1
1 −
t0 z
1 −
t1 z
1 −t2 z
. . .
The Cauchy transform of the t-semicircular measure µ0,t associated with s0,t(e) is given by
Z
R
1
z −η dµ0,t(η) = z−1
P
n≥0(−1)n
tn2
(1−t)(1−t2)...(1−tn) z−n
P
n≥0(−1)n
tn(n−1)
(1−t)(1−t2)...(1−tn) z−n .
Proof. The continued fraction follows immediately from Lemma 10 by letting q = 0. Since s0,t(e)
is bounded, the measure µ0,t is compactly supported. Therefore, the Cauchy transform of µ0,t has
the power series expansion
Z
R
1
z −η dµ0,t(η) =
X
n≥0
ϕ0,t(sn
0,t)
zn+1
= 1
z M(1/z),
where M(z) = P
n≥0 ϕ0,t(sn
0,t)zn (e.g. [46]). It is well known (e.g. [20]) that the above Rogers-
Ramanujan continued-fraction can be written as
P
n≥0(−1)n
tn2
(1−t)(1−t2)...(1−tn) zn
P
n≥0(−1)n
tn(n−1)
(1−t)(1−t2)...(1−tn) zn .
Recalling that the continued fraction encodes M(z) and performing the required change of variable
yields the desired Cauchy transform.
□
24
In turn, the functions governing the numerator and denominator of the Cauchy-transform of µ0,t
turn out to have a fascinating interpretation as single-parameter deformations of the Airy function,
a fact discovered by Ismail [21]. Speciﬁcally, let the t-Airy function be given by
At(z) =
X
n≥0
tn2
(1 −t) . . . (1 −tn)(−z)n.
(34)
In other words:
Corollary 1.
Z
R
1
z −η dµ0,t(η) = 1
z
At(1/z)
At(1/(zt)).
Remark 7. While the function Aq(z) = P
n≥0
qn2
(1−q)...(1−qn)(−z)n features at various points in
Ramanujan’s work, the nomenclature is more recent. It was proposed by Ismail [21] upon discovering
the fact that, analogously to the Airy function in the classical case, the function Aq is involved in
the large degree Plancherel-Rotach-type asymptotics for the q-polynomials of the Askey-scheme.
Prior to seeking to further characterize the measure µ0,t, it is instructive to take a moment to
consider its associated orthogonal polynomial sequence. Since the moments of µ0,t are given by
t-deformed Catalan numbers, the q = 0 subfamily of the (q, t)-Hermite orthogonal polynomials
of Deﬁnition 5 can thus also be viewed as a t-deformed version of the Chebyshev II orthogonal
polynomials.
Deﬁnition 6. The t-Chebyshev II orthogonal polynomial sequence {Un(z; t)}n≥0 is determined by
the following three-term recurrence:
zUn(z; t) = Un+1(z; t) + tn−1Un−1(z; t),
with
U0(z; t) = 1, U1(z; t) = z.
Remark 8. The orthogonal polynomial sequence encoded by the generalized Rogers-Ramanujan
continued fraction was ﬁrst considered by Al-Salam and Ismail in [27], and the polynomial Un(z; t)
is the special case of their polynomial Un(z; a, b) for a = 0, b = t. Similarly to the previous section,
it again follows from the classical theory [47] that the t-semicircular measure µ0,t is the unique
positive measure on R orthogonalizing the t-Chebyshev II orthogonal polynomial sequence.
The elegant form of the Cauchy transform of the previous lemma provides means of describing
this measure via the zeros of the t-Airy function. This was indeed done in [27] and, adapted to the
present setting, is formulated as follows.
Lemma 15 (Corollary 4.5 in [27]). Let {zj}j∈N denote the sequence of zeros of the rescaled t-Airy
function At(z/t). The measure µ0,t is a discrete probability measure with atoms at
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
dzAt(z). The unique accumulation point of µ0,t is the origin.
25
