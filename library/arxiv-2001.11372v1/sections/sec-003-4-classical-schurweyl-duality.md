---
doc_id: arxiv-2001.11372v1
doc_title: "Fused braids and centralisers of tensor representations of Uq(glN )"
section_id: sec-003-4-classical-schurweyl-duality
section_title: "Classical Schur–Weyl duality"
section_number: 4
pages: 16-22
source_pdf: 2001.11372v1.pdf
source_sha256: f2b775d5b8e853a1
toc_source: outline
doc_brief: "Fused braids and centralisers of tensor representations of Uq(glN ) — We present in this paper the algebra of fused permutations and its d eformation the fused Hecke algebra."
---
Our goal in this section is to recall the well-known Schur–We yl duality between Uq(glN ) and the Hecke algebra.
The classical results presented in this section will serve a s a model for the formulation of the subsequent results.
Moreover they will also be used in most of our proofs. We refer to [5, Chap. 9] for the classical Schur–Weyl
duality for U (glN ) and to [12, §8.6] for its standard analogue for Uq(glN ) and the relevant deﬁnitions.
Recall that for a representation ρ : Uq(glN )→ End(V ) on a vector space V , what we call the centraliser
of the action of Uq(glN ) on V is the following subalgebra of End( V ):
EndUq(glN )(V ) ={φ∈ End(V )| φ◦ ρ(x) = ρ(x)◦ φ ,∀x∈ Uq(glN )}.
Representations of Uq(glN ). Let N > 1 and denote glN the Lie algebra of N× N matrices and slN the
Lie subalgebra of traceless matrices. Let Uq(glN ) (respectively, Uq(slN )) denote the standard deformation
of the universal enveloping algebra U (glN ) of glN (respectively, of slN ). If q = 1, U1(glN ) = U (glN ) and
U1(slN ) = U (slN ).
Let λ be a partition with a number of non-zero parts less or equal to N , that is, let λ = ( λ1, . . . , λN )
with λ1 ≥ ··· ≥λN ≥ 0. We denote LN
λ the irreducible highest-weight representation of Uq(glN ) with
highest-weight corresponding to λ.
Remark 4.1. We formulate all the results in this paper for Uq(glN ). Nevertheless, one can replace every-
where glN by slN without further modiﬁcation. We recall for convenience of t he reader the following facts.
The restriction of LN
λ to Uq(slN ) remains an irreducible highest-weight representation. We still denote its
restriction LN
λ . Then, for a partition λ = (λ1, . . . , λN ), the associated highest-weight of slN corresponds to the
consecutive diﬀerences λi− λi+1, for i = 1, . . . , N− 1, and the associated representation LN
λ of Uq(slN ) only
depends on these diﬀerences. In particular, if λN > 0 the representation LN
λ is equivalent to the representation
LN
λ′, where λ′ = (λ1− 1, . . . , λN− 1). In terms of Young diagrams (their deﬁnition will be recalled later), this
corresponds to the possibility of deleting columns of lengt h N . This is valid only for Uq(slN ) and therefore we
will never apply it in this paper.
16
Example 4.2. • Let λ be the partition (1). The representation LN
(1) is the vector representation of Uq(glN )
of dimension N (the deformation of the natural representation of U (glN ) by N× N matrices).
• If λ = ( k) is the partition consisting of a single integer k > 0 then LN
(k) is the deformation of the k-th
symmetric tensor power of the vector representation LN
(1).
• If N = 2 and λ = ( k), then L2
(k) is an irreducible representation of Uq(gl2) of dimension k + 1. Its
restriction to Uq(sl2) is the unique irreducible representation of Uq(sl2) of dimension k + 1. It is the
so-called “spin k
2 ” representation of Uq(sl2).
4.1 Classical Schur–Weyl duality for Uq(glN )
Let n > 0. We consider the representation of Uq(glN ) on the tensor power ( LN
(1))⊗n. The assertions concerning
this representation of Uq(glN ) and its centraliser, commonly referred as the (quantum) Sc hur–Weyl duality,
can be summarised as follows.
First, for any ﬁnite-dimensional vector space V , there is a representation of the Hecke algebra Hn(q) on
V ⊗n. To give the action, let ( e1, . . . , ed) be a basis of V and deﬁne the linear operator ˇR∈ End(V⊗ V ) by
ˇR(ei⊗ ej) :=



q ei⊗ ej if i = j,
ej⊗ ei + (q− q−1) ei⊗ ej if i < j ,
ej⊗ ei if i > j .
where i, j = 1, . . . , d. (12)
Then the following map from the set of generators of Hn(q) to End( V ⊗n):
σi↦→ˇRi,i+1 for i = 1, . . . , n− 1 , (13)
extends to an algebra homomorphism (where ˇRi,i+1 is the operator Id V ⊗i−1⊗ ˇR⊗ IdV ⊗n−i−1).
We apply this construction for V = LN
(1) carrying a realisation of the vector representation of Uq(glN ) (see
for example [18] for the conventions and normalisations we a re using here about Uq(glN ), its action on LN
(1)
and its coproduct).
Deﬁnition 4.3. We denote by H
N
n (q) the image of the map Hn(q)→ End
(
(LN
(1))⊗n)
and by I N
n its kernel.
In the theorem below, λ⊢ n means that λ is a partition of n, that is, λ = (λ1, . . . , λl) is a family of integers
such that λ1≥ λ2≥···≥ λl≥ 0 and λ1 +··· + λl = n. The number l(λ) is the number of non-zero parts of
λ.
Theorem 4.4 (Schur–Weyl duality). The algebra H
N
n (q) coincides with the centraliser of the action of Uq(glN )
on (LN
(1))⊗n. Moreover, as a Uq(glN )⊗ Hn(q)-module, the space (LN
(1))⊗n decomposes as follows:
(LN
(1))⊗n =
⨁
λ⊢n
l(λ)≤N
LN
λ ⊗ Vλ , (14)
where the Vλ’s are pairwise non-equivalent irreducible representatio ns of Hn(q).
17
A construction of the representations Vλ of Hn(q) for λ⊢ n will be recalled in the next subsection.
In particular, the Schur–Weyl duality provides a descripti on of the decomposition of the tensor product
(LN
(1))⊗n into a direct sum of irreducible Uq(glN )-modules:
(LN
(1))⊗n =
⨁
λ⊢n
l(λ)≤N
(LN
λ )⊕ dim(Vλ ) ,
or, in words, the multiplicity of the Uq(glN )-module LN
λ in the decomposition is equal to the dimension of the
Hn(q)-module Vλ if λ⊢ n and is 0 otherwise.
Concerning a description of the centraliser of the action of Uq(glN ) on ( LN
(1))⊗n, the preceding theorem
expresses it as an homomorphic image of the Hecke algebra Hn(q). So a more precise understanding of this
centraliser will be obtained through a description of the ke rnel I N
n of the action of Hn(q). In order to give
such a description (and also for further use), we need to reca ll the semisimple representation theory of Hecke
algebras.
4.2 Representation theory of the chain of Hecke algebras Hn(q)
Let n≥ 0. We recall the well-known representation theory of the Hec ke algebras Hn(q) in a form that we will
use to study the representation theory of the algebras Hk,n(q). We refer to, e.g., [4,§10] or [11, §5].
Combinatorics of partitions. Let λ⊢ n be a partition of n, that is, λ = (λ1, . . . , λl) is a family of integers
such that λ1≥ λ2≥···≥ λl≥ 0 and λ1 +··· + λl = n. We say that λ is a partition of size n and set|λ| := n.
The number l(λ) of non-zero parts is called the length of λ. By deﬁnition, the empty partition λ =∅ is a
partition of size 0 and of length 0.
A pair ( x, y) ∈ Z2 is called a node. For a node θ = ( x, y), the classical content of θ is denoted by
cc(θ) and is deﬁned by cc( θ) := y− x . The q-content, or simply the content, of the node θ = ( x, y) is
c(θ) := q2cc(θ) = q2(y−x).
The Young diagram of λ = (λ1, . . . , λl) is the set of nodes ( x, y) such that x∈{ 1, . . . , l} and y∈{ 1, . . . , λx}.
The Young diagram of λ will be seen as a left-justiﬁed array of l rows such that the j-th row contains λj nodes
for all j = 1, . . . , l (a node will be pictured by an empty box). We number the rows fr om top to bottom.
A skew partition consists of two partitions µ, λ such that, as sets of nodes, µ⊂ λ. It is commonly denoted
by λ/µ. The Young diagram of λ/µ consists of the sets of nodes which are in λ and not in µ. The size |λ/µ|
of a skew partition λ/µ is|λ|−| µ| and it is the number of nodes in the Young diagram. As an exampl e,
· · ·
· ·
is the Young diagram corresponding to λ = (4 , 4, 3, 2) and µ = (3 , 2). We will make no distinction between
a skew partition and its Young diagram; this will not cause an y confusion here. We will say that ( x, y) is a
node of λ/µ, or ( x, y)∈ λ/µ, if ( x, y) is a node in the Young diagram of λ/µ.
A Young tableau of shape λ/µ is a map from the set of nodes of λ/µ to Z≥1. It is represented by ﬁlling
the nodes of the λ/µ by numbers in Z≥1. The size of a Young tableau is the size of its shape.
A Young tableau of size n is called standard if the map from the set of nodes is a bijecti on with{1, . . . , n}
and if moreover the numbers are strictly ascending along row s and down columns of the Young diagram. We
set
STab(λ/µ) :={standard Young tableaux of shape λ/µ} .
18
Let t be a standard Young tableau of size n and let θi be the node of t with number i. We set cc i(t) := cc( θi)
and c i(t) := c( θi) for i = 1 , . . . , n. Here are two examples of standard Young tableaux of size 4 wi th their
sequence of contents (the shape of the second one is a skew par tition):
t = 1 2 4
3 : c 1(t) = 1 , c2(t) = q2 , c3(t) = q−2 , c4(t) = q4 .
t = · 2 4
1 3 : c 1(t) = q−2 , c2(t) = q2 , c3(t) = 1 , c4(t) = q4 .
Let t be a standard Young tableau of size n and i∈{ 1, . . . , n− 1}. We denote si(t) the Young tableau
obtained from t by exchanging i and i + 1 (note that si(t) is not necessarily standard). We record here a
fundamental fact concerning standard Young tableaux of a gi ven shape. This is surely well-known to experts,
however we provide a sketch of a proof for convenience of the r eader (see also [19, Proposition 6.5] for a slightly
diﬀerent formulation).
Lemma 4.5. Let λ/µ be a skew partition. Any two standard Young tableaux of shape λ/µ can be obtained one
from another by a sequence of elementary transpositions si1, . . . , sik such that the tableaux remain standard
after every step.
Proof. Let t and t′ be two standard Young tableaux of the same shape. We reason by induction on the size
n and we assume that n≥ 2 (if n = 1, there is nothing to prove). Denote θ (respectively, θ′) the node of t
(respectively, t′) containing n.
If θ = θ′ then we can use the induction hypothesis to obtain a desired s equence of elementary transpositions
acting only on {1, . . . , n− 1} and transforming t into t′.
If θ⁄= θ′ we note that since t and t′ are standard, then θ must be the rightmost node of its line and the
lowest node of its column, and similarly for θ′. In particular, θ and θ′ can not be in adjacent diagonals. It
follows that the following procedure in three steps is possi ble:
• First, we use the induction hypothesis to obtain a sequence o f elementary transpositions acting only on
{1, . . . , n− 1} and transforming t′ into a standard Young tableau with n− 1 in the node θ.
• Then we apply the elementary transposition ( n− 1, n) to obtain a standard Young tableau with n in θ.
• Finally, we use again the induction hypothesis to obtain a se quence of elementary transpositions acting
only on{1, . . . , n− 1}, which transforms this standard Young tableau into t.
Representations of Hn(q). We refer to [7, 20]. Let n≥ 1 and λ/µ be a skew partition of size n. Let Vλ/µ
be a C-vector space with a basis {vt}t∈STab(λ/µ) indexed by the standard Young tableaux of shape λ/µ. The
following formula for the generators σ1, . . . , σn−1 deﬁnes a representation of the Hecke algebra Hn(q) on the
space Vλ/µ (this can be checked with a straightforward veriﬁcation of t he deﬁning formulas of Hn(q)):
σi(vt) = (q− q−1)ci+1(t)
ci+1(t)− ci(t) vt + q ci+1(t)− q−1ci(t)
ci+1(t)− ci(t) vsi(t) , for i∈{ 1, . . . , n− 1}. (15)
where si(t) is the Young tableau obtained from t by exchanging i and i+1 and where we deﬁne vt′ := 0 for any
non-standard Young tableau t′. Note that c i(t)⁄= c i+1(t) for any t∈ STab(λ/µ). The basis {vt}t∈STab(λ/µ) is
sometimes called the seminormal basis of the representatio n Vλ/µ.
If we denote by di,j(t) := cc j(t)− cci(t) the axial distance between the nodes with number j and i in the
Young tableau t, then Formula (15) can be written in terms of q-numbers deﬁned in (6) as follows:
σi(vt) = qdi,i +1(t)
[di,i+1(t)]q
vt + [di,i+1(t) + 1]q
[di,i+1(t)]q
vsi(t) , for i∈{ 1, . . . , n− 1}. (16)
These formulas can be specialised for q2 = 1 and provide representations of the symmetric group Sn.
19
Irreducible representations Vλ. If λ is a partition of n then the representation Vλ is irreducible. Moreover,
as λ runs over the set of partitions of n, the representations Vλ are pairwise non-isomorphic and exhaust the
set of irreducible representations of Hn(q) up to isomorphism. The irreducible representations Vλ are the ones
appearing in the Schur–Weyl duality in Theorem 4.4.
We note that if λ = (n) (a line of n boxes) then the representation V(n) is the one-dimensional representation
given by σi↦→q for i = 1 , . . . , n− 1. Its associated minimal central idempotent (in the sense d escribed in
Appendix A.2) is what we called the q-symmetriser and denoted Pn.
We note also that if λ = (1 , . . . ,1) (a column of n boxes) then the representation V(1,...,1) is the one-
dimensional representation given by σi↦→−q−1 for i = 1, . . . , n−1. Its associated minimal central idempotent
will be given later and is called the q-antisymmetriser.
Branching rules. From Formulas (15), the branching rules for the chain of alge bras{Hn(q)}n≥0 are almost
immediate to obtain. Indeed let λ⊢ n and let µ⊢ n− 1 be a subpartition of λ, that is, µ is obtained from λ
by deleting one node, say θ. Then consider the subset Iµ of STab(λ) consisting of standard Young tableaux
of shape λ containing n in the node θ. The set Iµ is clearly in bijection with STab( µ) and it is immediate
from (15) to see that the subspace of Vλ generated by Iµ is a representation of Hn−1(q) isomorphic to Vµ. We
conclude then that if λ is a partition of n then the restriction of Vλ to Hn−1(q) decomposes into irreducible
as follows:
ResHn−1(q)(Vλ)∼=
⨁
µ ⊢n−1
µ⊂λ
Vµ . (17)
The ﬁrst levels of the Bratteli diagram (see Appendix A.3 for deﬁnitions) for the chain {Hn(q)}n≥0 are shown
in Appendix B.1.
4.3 Identiﬁcation of the kernel in the classical Schur–Weyl duality
Let N≥ 2. We recall that the centraliser of the action of Uq(glN ) on ( LN
(1))⊗n was denoted H
N
n (q) and that
it is obtained as the quotient of Hn(q) by a certain ideal I N
n , see Deﬁnition 4.3.
4.3.1 Representation-theoretic description of the kernel
In Appendix, we ﬁx the terminology and notations for quotien ts of semisimple algebras and quotients of
Bratteli diagrams.
The result in the following proposition is a well-known cons equence of the Schur–Weyl duality. The ﬁrst
item follows quite immediately from the statements in Theor em 4.4. For the second item, one has to notice
that a partition λ is such that l(λ) > N if and only if its Young diagram contains a column of size N + 1, if
and only if there is a path in the Bratteli diagram from (1 , 1, . . . ,1)⊢ N + 1 to λ. We indicate that the chain
structure on the quotients is explicited in a more general si tuation later in Section 8.
Proposition 4.6. 1. For n≥ 0, the ideal I N
n of Hn(q) corresponds to the following subset of partitions:
{ λ⊢ n| l(λ) > N } ;
2. The Bratteli diagram of the chain {H
N
n (q)}n≥0 is the quotient of the Bratteli diagram of the chain
{Hn(q)}n≥0 generated by:
Smin :={(1, 1, . . . ,1)⊢ N + 1} (the one-column partition of size N + 1) .
20
We note the following immediate consequence:
H
N
n (q) = Hn(q) ⇔ N≥ n . (18)
4.3.2 Algebraic description of the kernel
Proposition 4.6 describes the ideal I N
n of Hn(q) on the side of representations. From this, one can easily ob tain
an algebraic description of this ideal I N
n and thus of the quotient H
N
n (q).
The q-antisymmetriser. Let m > 0 and deﬁne the following element of Hm(q):
P ′
m :=
∑
w∈Sm(−q−1)ℓ(w)σw
∑
w∈Sm q−2ℓ(w) =
∑
w∈Sm(−q−1)ℓ(w)σw
q−n(n−1){m}q! = qn(n−1)/2
∑
w∈Sm(−q−1)ℓ(w)σw
[m]q! . (19)
It is well-known that the element P ′
m is a minimal central idempotent in Hm(q) projecting on the one-
dimensional representation given by σi↦→−q−1 for i = 1, . . . , m− 1. In particular, we have
(P ′
m)2 = P ′
m and σiP ′
m = P ′
mσi =−q−1P ′
m , i = 1, . . . , m− 1.
If q = 1, the projector P ′
m is the antisymmetriser of CSm projecting on the sign representation of Sm.
From Proposition 4.6 and using the general facts presented i n Appendix A.4, we obtain:
Proposition 4.7. If n≤ N then the centraliser H
N
n (q) coincides with Hn(q). If n > N then the centraliser
H
N
n (q) is the quotient of Hn(q) over the relation:
∑
w∈SN+1
(−q−1)ℓ(w)σw = 0 ,
In words, to obtain H
N
n (q), we cancel the q-antisymmetriser on N +1 letters. Note that σw when w∈ SN +1
is a word in the generators σ1, . . . , σN and as such can be seen as an element of Hn(q) if n > N (this is a
convenient slight abuse of notation).
Example 4.8 (Temperley–Lieb algebra). Let N = 2 and n≥ 3. What the preceding proposition states is that
the centraliser H
2
n(q) is the quotient of the Hecke algebra over the relation:
σ1σ2σ1− q(σ1σ2 + σ2σ1) + q2(σ1 + σ2)− q3 = 0 .
This centraliser H
2
n(q) is called the Temperley–Lieb algebra. It is easy to see using th e braid relations that
conjugating this relation by σ1σ2σ3, one obtains the similar relation with indices 2,3, and henc e that the similar
relation with indices i, i+ 1 for all i = 1, . . . , n− 2 is implied. Then setting τi := σi− q, one recovers the other
standard presentation of the Temperley–Lieb algebra:
τ 2
i =−(q + q−1)τi , τ iτi+1τi = τi , τ i+1τiτi+1 = τi+1 and τiτj = τjτi if|i− j| > 1.
21
