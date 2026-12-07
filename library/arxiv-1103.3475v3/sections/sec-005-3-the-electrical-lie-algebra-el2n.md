---
doc_id: arxiv-1103.3475v3
doc_title: "ELECTRICAL NETWORKS AND LIE THEORY"
section_id: sec-005-3-the-electrical-lie-algebra-el2n
section_title: "The electrical Lie algebra el2n"
section_number: 3
pages: 5-6
source_pdf: arxiv-1103.3475v3.pdf
source_sha256: 1f702878e28472db
toc_source: outline
doc_brief: "ELECTRICAL NETWORKS AND LIE THEORY — We introduce a new class of “electrical” Lie groups."
---
Let el2n be the Lie algebra generated over R byei, i = 1,..., 2n subject to relations
• [ei,e j] = 0 for |i −j|> 1;
• [ei, [ei,e j]] = −2ei, |i −j| = 1.
Theorem 3.1. The Lie algebra el2n is isomorphic to the real symplectic Lie algebra sp2n.
Proof. We identify the symplectic algebra sp2n with the space of 2 n × 2n matrices which in
block form (
A B
C D
)
satisfyA = −DT ,B =BT andC =C T (see [FH, Lecture 16]). Note that the subLie algebra
consisting of the matrices where B =C = 0 is naturally isomorphic to gln.
Let εi ∈ Rn denote the standard basis column vector with a 1 in the i-th position. Let
a1 =ε1,a 2 =ε1 +ε2,a 3 =ε2 +ε3,...,a n =εn−1 +εn, and let b1 =ε1,b 2 =ε2,...,b n =εn.
For 1 ≤i ≤n, deﬁne elements of sp2n by the formulae
e2i−1 =
(
0 ai ·aT
i
0 0
)
e2i =
(
0 0
bi ·bT
i 0
)
.
We claim that this gives a symplectic representation φ of el2n which is an isomorphism
of el2n with sp2n. We ﬁrst check that the relations of el2n are satisﬁed. It is clear from the
block matrix form that [ e2i−1,e 2j−1] = 0 = [e2i,e 2j] for any i,j . Now,
[e2i−1,e 2j] =
( (ai ·aT
i )(bj ·bT
j ) 0
0 −(bj ·bT
j )(ai ·aT
i )
)
.
But by construction, bT
j ·ai = 0 = aT
i ·bj unless j =i, or j =i − 1. Thus [ ek,e l] = 0 unless
|k −l| = 1. Finally,
[e2i−1, [e2i−1,e 2i]] =
(
0 −2(ai ·aT
i )(bi ·bT
i )(ai ·aT
i )
0 0
)
=
(
0 −2ai ·aT
i
0 0
)
= −2e2i−1
using the fact that aT
i ·bi = 1 = bT
i ·ai. Similarly, one obtains [ ek, [ek,e k±1]] = −2ek. Thus
we have a symplectic representation φ : el2n → sp2n.
Now we show that this map is surjective. First we verify that the gln ⊂ φ(el2n). The
non-zero commutators [ ei,e j] gives matrices of the form
(
A 0
0 −AT
)
where A is a scalar
multiple of one of the matrices E1,1, or Ei,i +Ei+1,i or Ei+1,i +Ei+1,i+1. Here Ei,j denotes
the n ×n matrix with a single non-zero entry equal to one in the ( i,j )-th position. All
the matrices of the above form occur. It is easy to see that φ(el2n) must then contain the
matrices where A =Ei,i,Ei,i+1, or Ei+1,i for each i. But these matrices generate gln as a Lie
algebra. However, it is known [Hum, Proposition 8.4(d)] that for a s emisimple Lie algebra
L, one has [ Lα,L β] = Lα+β when α,β,α +β are all roots, and Lα denotes a root subspace.
It follows easily from the explicit description of the root system of sp2n and the deﬁnition of
ei that every root subspace of sp2n is contained in φ(el2n), completing the proof.
To see that the map φ : el2n → sp2n is injective, we note:
Lemma 3.2. The dimension of el2n is n(2n + 1).
5
Proof. According to Lemma 5.1 the dimension of el2n is at most n(2n + 1). On the other
hand, we just saw that the map el2n → sp2n is surjective. The statement follows. □
