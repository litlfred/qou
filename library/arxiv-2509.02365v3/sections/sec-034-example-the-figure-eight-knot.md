---
doc_id: arxiv-2509.02365v3
doc_title: "A quantization of the SL 2 ( C ) Chern-Simons invariant of tangle exteriors"
section_id: sec-034-example-the-figure-eight-knot
section_title: "Example: the figure-eight knot"
section_number: null
pages: 48-52
source_pdf: 2509.02365v3.pdf
source_sha256: a6ec49b1d8cc3b2e
toc_source: outline
doc_brief: "A quantization of the SL 2 ( C ) Chern-Simons invariant of tangle exteriors — We deﬁne a sequence of invariants Zψ N of tangles with ﬂat sl2 connections (i.e."
---
For small values of N we numerically compute the value of Zψ
N(41, ρ, µ) for the ﬁgure eight knot
41 and all boundary-parabolic representations ρ : π1(M41) →SL2(C). Our examples suggest that
Zψ
N depends nontrivially only on ρ as a PSL2(C) = Isom(H3) representation: the dependence on
the choice of lift to SL2(C) is trivial and there is only one class of log-meridians that give a nonzero
invariant. 26 These show exponential growth consistent with the standard volume conjectures for
quantum invariants.
To begin we ﬁnd all boundary-parabolic representations of M41. This computation is well-
known, but we repeat it here for completeness.
6. State-sum description of the invariant and examples
48
1
3
4
2
1′
Figure 12: A cut presentation of the ﬁgure eight knot with labeled arcs.
Proposition 6.4. Up to gauge equivalence there are two boundary-parabolic representations
˜ρ1, ˜ρ2 : π1(M41) →PSL2(C), with ˜ρ1 the holonomy of the complete hyperbolic structure. As
for any boundary-parabolic representations they each have a unique decoration. Each ρi lifts to
two SL2(C) representations ρi, ρ′
i with eigenvalues
ρ1
ρ2
ρ′
1
ρ′
2
m
1
1
−1
−1
ℓ
−1
−1
−1
−1
⌟
Proof. The tangle diagram D in Figure 12 is a cut presentation of the ﬁgure-eight knot. To determine
a representation ρ : π(D) →SL2(C) we need to ﬁnd matrices gi = ρ(xi) ∈SL2(C) for each
arc (with g1 = g1′ so the closure is deﬁned) satisfying the crossing relations
g4 = g3 ◁g1
g2 = g1 ◁g3
g2 = g3 ◁g4
g4 = g1 ◁g2
where x ◁y := y−1xy. Eliminating g2 and g4 reduces these to
(6.6)
g1 ◁g3 = g3 ◁(g3 ◁g1)
g3 ◁g1 = g1 ◁(g1 ◁g3)
For a boundary-parabolic representation all the gi have eigenvalues ±1. Consider the case
where the eigenvalues are 1. Since we only need to ﬁnd ρ up to conjugacy, we may assume
g1 =
1
0
1
1

and g3 =
1
−τ
0
1

for some τ ∈C. It is now elementary to show that our matrices satisfy the relations (6.6) if
and only if τ 2 + τ + 1 = 0. The representation ρ1 with τ = e2πi/3 is a lift of the complete
hyperbolic structure on S3 \ 41. Write ρ2 for the representation with τ = e4πi/3. Up to gauge
transformation these are the only boundary-parabolic representations of M41 with meridian
eigenvalue 1. However, we could equally well choose them to have meridian eigenvalue −1: we
write ρ′
1 and ρ′
2 for the representations with
g1 =

−1
0
−1
−1

and g3 =

−1
τ
0
−1

As for any boundary-parabolic representation the ρi and ρ′
i all have a unique decoration, and one
can check directly that they all have longitude eigenvalue −1. One way to do this is to compute
6. State-sum description of the invariant and examples
49
27 Speciﬁcally, the modiﬁed dimension relative
to the usual projective cover of the tensor unit.
that in the labeling of Figure 12 the blackboard-framed longitude commuting with the meridian
x1 is
(6.7)
x3x−1
4 x1x−1
2 .
It is not hard to check that
ρ′
i(x3x−1
4 x1x−1
2 ) = ρi(x3x−1
4 x1x−1
2 ) =

−1
0
2(τ −1)τ
−1

µ = k/2 is a log-meridian of ρi or ρ′
i depending on the parity of k, so we abuse notation and
write
(ρi, k/2) =
(
(ρi, k/2)
k even
(ρ′
i, k/2)
k odd
W can use the rules of Section 6.1 to compute Zψ
N by an explicit tensor contraction; we give some
details at the end of this section. Some values are given in Table 1.
Remark 6.5. Experimentally, for N = 2, . . . , 15 we see that |Zψ
N(41, ρj, k/2) | < 10−8 unless
k ≡−1 mod N and similarly that
|Zψ
N(41, ρi, −1/2) + Zψ
N(41, ρi, (N −1)/2) | < 10−8
Given this observation we only include Zψ
N(41, ρi, (N −1)/2) in Table 1, since the other choices
of log-meridian are trivial or diﬀer by a sign.
We also observe that | Im Zψ
N(41, ρj, k/2) | < 10−8 in the tested range, so we only report the
real parts. As discussed in Remark 6.6 the same thing happens for Iψ where it is a consequence of
the amphichirality of 41.
Conjecture 3. Let K be a knot, ˜ρ : π1(MK) →PSL2(C) a boundary-parabolic representation,
and µ ∈1
2Z a log-meridian specifying a lift ρ of ˜ρ to SL2(C) as above. Then
(a) there is an invertible (Deﬁnition 3.15) link invariant η that takes values in {1, −1} so that
Zψ
N(K, ρ, µ + N/2) = η(K)Zψ
N(K, ρ, µ)
(b) and Zψ
N(K, ρ, µ) = 0 unless 2µ ≡−1 (mod N).
Similar things should hold for links with boundary-parabolic representations.
⌟
(a) should be related to the 1-dimensional Uω-module Π deﬁned by
K · 1 = −1, E · 1 = F · 1 = 0.
Since the Casimir has Ω· 1 = −ω1/2 −ω−1/2 = ω(N−1)/2 + ω−(N−1)/2 we can think of Π as
having log-meridian µ = N/2, and in the notation of the previous paragraph Vµ ⊗Π ∼= Vµ+N/2
as Uω-modules. I expect that η is the (ordinary, not holonomy) Reshetikhin-Turaev invariant
associated to Π.
(b) appears to be related to the vanishing of modiﬁed dimensions. Let Vµ = Zψ
N(g, u, µ) for a
parabolic decorated matrix g. The Hopf link computations in Section 6.3 show that the modiﬁed
dimension27 of Vµ is only well-deﬁned if 2µ ≡−1 (mod N). Speciﬁcally, as µ →k/2 for
k̸ ≡−1/2,
d(µ) =
N

µ + 1
2
	
ω
= N
ωµ+1/2 −ω−µ−1/2
ωN(µ+1/2) −ω−N(µ+1/2) →1
0
6. State-sum description of the invariant and examples
50
N
Zψ
N(41, ρ1)
1
N log Zψ
N(41, ρ1)
Zψ
N(41, ρ2)
1
N log Zψ
N(41, ρ2)
2
4.16824
0.713747
5.75783
0.875280
3
11.6551
0.818580
13.8995
0.877285
4
25.2731
0.807435
27.8557
0.831759
5
48.5023
0.776322
51.1679
0.787023
6
86.9050
0.744136
89.4770
0.748997
7
149.148
0.714991
151.518
0.717244
8
248.535
0.689448
250.647
0.690506
9
405.289
0.667178
407.126
0.667680
10
649.947
0.647689
651.512
0.647930
11
1028.35
0.630520
1029.67
0.630635
12
1609.03
0.615282
1610.12
0.615339
13
2493.97
0.601664
2494.86
0.601691
14
3834.41
0.589412
3835.13
0.589426
15
5853.94
0.578325
5854.52
0.578331
Table 1: Approximate values of the quantum invariant for (lifts of) the boundary-parabolic PSL2(C)
representations ρ1, ρ2 of the 41 knot exterior at the log-meridian µ = (N −1)/2. Here ρ1 is the
complete hyperbolic structure. Compare log Iψ(41, ρ1, 0) = Vol(41)/2π + 0i ≈0.323066.
On the other hand, computations for 41 suggest Zψ
N(K, ρ′, µ) →0 as (ρ′, µ) →(ρ, k/2). It may
be possible to interpret the limit
lim
µ→k/2 d(µ)Zψ
N(K, ρ′, µ)
as a nontrivial knot invariant.
Remark 6.6. Choosing the lift of ρ1 with trace 2 the classical Chern-Simons invariant of M41 is
log Iψ(41, ρ1, 0) = Vol(41)/2π + 0i ≈0.323066.
The imaginary part vanishes because 41 is amphichiral. The invariant can be computed by adapting
the procedure in Section 6.1 to Iψ. The geometric data is the same, but there are no state sums
because N = 1. The values in Table 1 support
1
N log Zψ
N(41, ρi, (N −1)/2) →log Iψ(41, ρ1, 0) as N →∞
for both boundary-parabolic representations as in Conjecture 1.
Details of the computation. To determine segment and region parameters we need to choose an
admissible shadow coloring. However, because the left eigenspace of g1 is spanned by (1, 0) there
is no such choice: the segment parameters (2.9) will always be 0. We can ﬁx this by taking a type
(A) gauge transformation, i.e. by simultaneously conjugating g1 and g3 by some matrix h. Any
h ∈SL2(C) that does not ﬁx (1, 0) will work, and the choice of h does not aﬀect the value of the
invariant. Similarly there are many possible choices of shadow color u for the topmost region.
Once it is chosen it determines shadow colors for the remaining regions, and a generic choice of u
will give an admissible shadow coloring (ρ, u) of D.
6. State-sum description of the invariant and examples
51
g1, [v]
g2, [v]
ρ
g1, [v]
g2, [w]
˜ρ
Figure 13: Two commuting matrices g1, g2 ∈SL2(C) give a representation of the Hopf link
exterior. Fixing the decoration of the open component there are two choices of decoration of the
closed component. (Here v, w are eigenvectors of g1 and g2.) We call the corresponding decorated
representations ρ and ˜ρ.
Choosing logarithms βi of the segment parameters Lemma 6.3 says that
Zψ
N(41, ρi, µ) =
N−1
X
n1,...,n7=0
Ω+
N(β0, β5 + n5, β1 + n1, β6 + n6)
× Ω+
N(β4 + n4 + 1 −N, β1 + n1, β5 + n5 + 1 −N, β2 + n2)
× Ω−
N(β3 + n3 + 1 −N, β6 + n6, β4 + n4 + 1 −N, β7 + n7)
× Ω−
N(β7 + n7, β2 + n2, β0, β3 + n3)
using the action functional of Example 6.2.
