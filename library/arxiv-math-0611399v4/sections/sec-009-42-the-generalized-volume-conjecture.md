---
doc_id: arxiv-math-0611399v4
doc_title: "6j-SYMBOLS, HYPERBOLIC STRUCTURES AND THE VOLUME CONJECTURE"
section_id: sec-009-42-the-generalized-volume-conjecture
section_title: "The Generalized Volume Conjecture"
section_number: 4.2
pages: 14-16
source_pdf: arxiv-math-0611399v4.pdf
source_sha256: 591ec433e81b4746
toc_source: outline
doc_brief: "6j-SYMBOLS, HYPERBOLIC STRUCTURES AND THE VOLUME CONJECTURE — W e compute the asymptotical growth rate of a large family of Uq(sl2) 6j-symbols and we interpret our results in geometric terms by"
---
ization of the Volume Conjecture for hyperbolic knots in S3:
Conjecture 4.3. Let k be a hyperbolic knot in S3 and let J ′
n−1
2
(q) be the nth-colored Jones poly-
nomial of k normalized so that its value for the unknot is 1 ([n]J ′
n−1
2
= J n−1
2
). There exists a
neighborhood U of 0 ∈ R such that for each a ∈ U ∩ ((R \ Q) ∪ 0) the following holds:
lim
n→∞
2π(1 + a)
n Log(|J ′
n−1
2
(e
2πi (1+a)
n )|) = V ola(k)
where V ola(k) is the volume of the (non-complete) hyperbolic structure on S3 − k such that the
holonomy around the meridian of k is conjugated to a matrix whose eigenvalues are e±(πia).
In the same paper the conjecture was proved for the Figure Eight knot; in [21] Murakamy and
Yokota provided a more general conjecture and proved it for the case of torus knots; no other proofs
are known to us at present. Remark that the above conjecture u ses the deformation parameter
in order to change the point where the Jones polynomials are to be ev aluated. This causes, in
particular, that it is hard to imagine how to extend the above conjec ture for the case of links. To
do this, we propose a diﬀerent approach to the problem of deformin g the evaluation and ask a
question which is strictly related to Gukov’s conjecture.
Let us perform a small digression about the use of evn in the statement of the conjecture. If f
and g are meromorphic functions, then evx(f g) = evx(f )evx(g), hence if one restates the Volume
Conjectures in terms of the evaluations evn he does no longer have to bother about the correct
normalization for the Jones polynomials. Indeed all the normalization s used in the various forms of
6j-SYMBOLS, HYPERBOLIC STRUCTURES AND THE VOLUME CONJECTURE 15
the conjecture are of the form [ n]k (for suitable ﬁxed k) and since lim n→∞ n−1Log(|evn([n]k)|) = 0,
they are not relevant in the limit. As a consequence, using evn, the volume conjecture makes sense
even for split links and, for these, it is implied by the volume conjectur e for their single components.
It then become interesting to ask the following:
Question 4.4. Let N be S3 or a connected sum of copies of S2 × S1 and L ⊂ N be a link; for each
n ≥ 2, let Jn be its unnormalized nth colored Jones polynomial. What is the asymptotical behavio r
of leading order in the Laurent series expansion of Jn(L) around qn = Exp( 2π√−1
n )? Does it have
any topological meaning?
It is well known that if L is a knot in S3 then the order is at least 1 for each n since Jn is
divisible by [ n]. More in general, one could expect the above limit to be related to the presence of
essential spheres in the link complement; for instance, in [5], we prov ed that if L is a fundamental
shadow link in # kS2 × S1, the leading order is 1 − k for every n.
We stop our digression and set the following:
Deﬁnition 4.5. Let L ⊂ N = # k<S 2 × S1>, k ≥ 0 be a hyperbolic link with r components
L1, . . . Lr, and let mi, i = 1 . . . r be oriented meridians of L and let ⃗ a∈ Rr. We denote by ( N \ L)a
the hyperbolic manifold obtained by equipping N \ L with the structure such that the holonomy
around mi is conjugated to an upper triangular matrix whose eigenvalues are e±πiaj .
Question 4.6. Let L be a hyperbolic link as above. Is it true that there exists a ne ighborhood U
of ⃗0 ∈ Rr such that for every ⃗ a∈ U ∩ Rr and for each sequence ⃗bn ∈ Nr, limn→∞
⃗bn
n = ⃗1+⃗ a
2 , the
following holds?
lim
n→∞
2π
n Log(|evn(J⃗bn )|) = V ol((N \ L)a)
(In the above espression, we denoted ⃗1 ∈ Rr the vector whose entries are all 1).
I am indebted with Stavros Garoufalidis for the following argument sh owing that the answer to
Question 4.6 is “no” if L is a knot in S3.
The symmetry principle for the normalized colored Jones polynomial s tates that if k ⊂ S3 is a
knot, then for all n > m > 0 it holds:
Jn±m(e2πi/n) = Jm(e2πi/n)
Then, if one ﬁxes a = p/m ∼ 1 and lets N = np, K = 1/nm, N ′ = n|m − p|, it holds:
JN (e2πiK ) = JN ′ (e2πiK )
Looking at the right hand side of the above equality, one sees that N ′K = 1 − a ∼ 0 and as proved
by Garoufalidis and Le (Theorem 4, [9], stated below in a simpliﬁed form) , the following holds:
Theorem 4.7. For every knot in S3 there exists a compact neighborhood U of 0 ∈ C such that
limn→∞Jn(e2πis/n) = 1
∆( e2πis ) uniformly on s ∈ U , where ∆( z) is the Alexander polynomial of the
knot normalized so that ∆( z) = ∆( z−1) and ∆(1) = 1 .
Theorem 4.7 is a reﬁnement of the Melvin-Morton-Rozansky Conjec ture, and its proof uses in
a crucial way the integrality properties of the cyclotomic function o f a knot, developed by Habiro.
Together with the above identity derived from the symmetry princip le, it implies that JN (e2πi/K )
is not exponentially growing. These arguments apply to the normalize d Jones polynomial but,
when the unnormalized form is considered, the correction is given by the polynomial factor [ N ]
which cannot inﬂuence the asymptotical behavior, so the answer t o Question 4.6 is “no” for knots
in S3.
16 F. COSTANTINO
On contrast, for other knotted objects (such as knots in # kS2 × S1, or knotted trivalent graphs)
one does not have a symmetry principle, a Melvin-Morton-Rozansky Conjecture, nor a cyclotomic
function with integrality properties. Thus, the above arguments d o not apply to these cases and
there is no evident obstruction for a positive answer to Question 4.6 .
Indeed, the following result shows that the answer is “yes” at least for all the fundamental
shadow links (all of which live in # kS2 × S1, k ≥ 2).
Theorem 4.8. The answer to Question 4.6 is “yes” for all the fundamental sh adow links. More
explicitly, let L = L1 ∪ . . . ∪ Lr be a fundamental shadow link in N = #k <S 2 × S1>; there exists
a neighborhood U of 0 ∈ Rr such that for every ⃗ a∈ U , and for every sequence ⃗bn ∈ Nr such that
limn→∞
⃗bn
n = ⃗1+⃗ a
2 , the following holds:
lim
n→∞
2π
n Log(|evn(J⃗bn )|) = V ol((N \ L)a)
Proof of 4.8. Let G be a 4-valent graph used to construct L containing g vertices. Let for each
n ∈ N, let bn
j (i), j = 0 , . . . ,5 i = 1 , . . . , g be the colors of the six strands passing through the ith
vertex so that bn
j (i) and bn
j+3(i) correspond to opposite strands around the vertex (see Figure 2)
and let also ⃗ u(i) ∈ R6, i = 1, . . . , g be the vector whose components are
u(i)j = lim
n→∞
4π(
⃗bn
j (i)
n − 1
2 ), j = 0, . . .5
Remark that since by hypothesis ⃗bn ∈ N, the 6-tuples bn
j (i), j = 0, . . . ,5 i = 1, . . . , g always satisfy
condition 2) of Deﬁnition 3.1; moreover, for n large enough and ⃗ asuﬃciently near to ⃗0 ∈ Rr, they
also satisfy condition 1). Now, by Proposition 4.1, it holds:
lim
n→∞
2π
n Log(|evn(J⃗bn )|) =
g∑
i=1
lim
n→∞
2π
n Log(evn(
( bn
0 (i) bn
1 (i) bn
2 (i)
bn
3 (i) bn
4 (i) bn
5 (i)
)
)) =
g∑
i=1
V ol(D(⃗ u(i))) = V ol((N \ L)⃗ a)
where the second equality follows from Theorem 3.9 and the last equa lity comes from the fact
that the geometric structure of ( N \ L)a is obtained by gluing the D(⃗ u(i))-blocks as explained in
Proposition 2.8. 4.8
