---
doc_id: arxiv-math-0611399v4
doc_title: "6j-SYMBOLS, HYPERBOLIC STRUCTURES AND THE VOLUME CONJECTURE"
section_id: sec-005-31-quantum-objects
section_title: "Quantum objects"
section_number: 3.1
pages: 7-8
source_pdf: arxiv-math-0611399v4.pdf
source_sha256: 591ec433e81b4746
toc_source: outline
doc_brief: "6j-SYMBOLS, HYPERBOLIC STRUCTURES AND THE VOLUME CONJECTURE — W e compute the asymptotical growth rate of a large family of Uq(sl2) 6j-symbols and we interpret our results in geometric terms by"
---
{n} = (−
√
−1)(q
n
2 − q− n
2 )
{n}! =
∏
1≤i≤n
{i}
[n] = {n}
{1}
[n]! =
∏
1≤i≤n
[i], [0]! = [1]! = 1
Deﬁnition 3.1. We say that a triple ( b0, b1, b2) of elements of N
2 is admissible if the following
conditions are satisﬁed:
(1) |b0 + b1| ≥ b2, |b0 + b2| ≥ b1, |b1 + b2| ≥ b0;
(2) b0 + b1 + b2 ∈ N.
A 6-tuple ( b0, b1, b2, b3, b4, b5) ∈ N
2
6
is admissible if each of the 3-tuples ( b0, b1, b2), ( b0, b4, b5),
(b3, b1, b5) and ( b3, b4, b2) is admissible.
For each admissible triple of elements of N
2 let
∆( b0, b1, b2) =
√
[b0 + b1 − b2]![b0 + b2 − b1]![b1 + b2 − b0]!
[b0 + b1 + b2 + 1]!
For each admissible 6-tuple ( b0, b1, b2, b3, b4, b5) ∈ N
2
6
, let T0 = b0 + b1 + b2, T 1 = b0 + b4 + b5, T 2 =
b3 +b1 +b5, T 3 = b3 +b4 +b2, Q 1 = b0 +b3 +b1+ b4, Q 2 = b0 +b3 +b2 +b5 and Q3 = b1 +b4 +b2 +b5;
then, we deﬁne its 6 j-symbol as follows:(
b0 b1 b2
b3 b4 b5
)
= ∆( b0, b1, b2)∆( b0, b4, b5)∆( b3, b1, b5)∆( b3, b4, b2)×
×
∑
z∈N
(√−1)−2(b0+b1+b2+b3+b4+b5)(−1)z[z + 1]!
[z− T0]![z− T1]![z− T2]![z− T3]![Q1 −z]![Q2 −z]![Q3 −z]!
where z ranges over the integers such that all the arguments of the quan tum factorials are non-
negative. Remark that the above functions are holomorphic in q
1
2 ; infact they are “almost” rational
functions of q
1
2 (they are not because of the square root in ∆( i, j, k)). Hence one can look at their
Laurent series expansion around each point of C.
Deﬁnition 3.2. Let ⃗θ be an element of [0 , 1]6.
(1) We say that ⃗θ is R-admissible if each of the following the 3-tuples
(θ0, θ1, θ2), (θ0, θ4, θ5), (θ3, θ2, θ5), (θ3, θ4, θ2)
satisﬁes inequality θi + θj > θ k and those obtained by permuting indices.
(2) We say that ⃗θ is of type Reshetikhin-Turaev if it is R-admissible and for each of the 4
R-admissible 3-tuples ( θi, θj, θk) the following is true:
8 F. COSTANTINO
• θi < 1
2 , ∀i;
• θi + θj + θk < 1.
(3) We say that ⃗θ is of hyperbolic type if it is R-admissible and, for each of the 4 R-admissible
3-tuples ( θi, θj, θk) it holds:
• 1 < θ i + θj + θk < 2;
• 0 < θ i + θj − θk < 1, and the same holds for each permutation of the indices.
Remark 3.3. If ⃗θ is of hyperbolic-type then it cannot be Reshetikhin-Turaev and vice -versa.
By multiplying an admissible 3-tuple by a factor r > 2 ∈ N and taking its integer part, one
gets an admissible 3-tuple for the level r Reshetikhin-Turaev invariants. On contrast, admissible
3-tuples of hyperbolic type appear while computing through shadow state-sums the colored Jones
invariants of links (see Subsection 4.1 for more details).
In what follows we will be interested in Question 1.1. For instance, if ⃗θ is of Reshetikhin-Turaev
type, then for each n ∈ N the 6 j-symbol corresponding to n⃗θ has no poles in q = Exp( 2π√−1
n ) and
hence the zeroth order is the ﬁrst one to be computed. Let ⃗θ be of Reshetikhin-Turaev type and
let ⃗bn = (bn
0 , bn
1 , bn
2 , bn
3 , bn
4 , bn
5 ), n ∈ N be a sequence of admissible 6-tuples of half integers such that
limn→∞
bn
i
n = θi:
Theorem 3.4 (Taylor and Woodward,[26]) . Let T (⃗θ) be the spherical tetrahedron whose edge
lengths are 2πθi, i = 0 . . .5. There exists a family of continuous functions fn deﬁned on the space
of isometry classes of non-degenerate spherical tetrahedr a such that the following holds:
( bn
0 bn
1 bn
2
bn
3 bn
4 bn
5
)
|q=Exp( 2π √−1
n ) ∼ fn(T (⃗θ))
where g ∼ h means that limn→∞ |g − h| = 0 point-wise.
Remark 3.5. We stated Taylor and Woodward’s result in a very simpliﬁed way and not in its
full generality: we strongly recommend the interested reader to r efer to their original paper for a
detailed statement.
It is worth remarking that a similar result for the asymptotical beha vior of classical 6 j-symbols
and euclidean tetrahedra has been proved by J. Roberts ([23]) us ing completely diﬀerent techniques.
Let us contrast Theorem 3.9 with 3.4: in 3.4, ⃗θ is assumed to be of Reshetikhin-Turaev type
whilst in 3.9 of hyperbolic type. In 3.4 the leading order of the 6 j-symbol associated to ⃗θ is 0 and
the asymptotical behavior is oscillating, whilst in 3.9 the leading order is −1 and the asymptotical
behavior is exponential. In 3.4 ⃗θ is associated to the edge lengths of a spherical tetrahedron whilst
in 3.9 to the dihedral angles of a hyperbolic truncated tetrahedron . Finally, as we shall brieﬂy
explain in Subsection 4.1, the 6 j as in 3.4 appear while computing Reshetikhin-Turaev invariants
through shadow state-sums, whilst those of 3.9 while computing the Kashaev invariants.
