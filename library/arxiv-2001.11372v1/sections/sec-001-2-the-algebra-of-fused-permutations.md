---
doc_id: arxiv-2001.11372v1
doc_title: "Fused braids and centralisers of tensor representations of Uq(glN )"
section_id: sec-001-2-the-algebra-of-fused-permutations
section_title: "The algebra of fused permutations"
section_number: 2
pages: 5-9
source_pdf: 2001.11372v1.pdf
source_sha256: f2b775d5b8e853a1
toc_source: outline
doc_brief: "Fused braids and centralisers of tensor representations of Uq(glN ) — We present in this paper the algebra of fused permutations and its d eformation the fused Hecke algebra."
---
3 F used braids and the fused Hecke algebra 9
4 Classical Schur–W eyl duality 16
5 Generalisation of Schur–W eyl duality for symmetric powers 22
6 Representation theory and Bratteli diagram of {Hk,n(q)}n≥0 24
7 Hk−1,n(q) as a subalgebra and as a quotient of Hk,n(q) 32
8 Representation theory and Bratteli diagrams for H
N
k,n 35
9 Algebraic description of the centralisers H
N
k,n(q) 40
A Artin–W edderburn decompositions and Bratteli diagrams 45
B Examples 49
2 The algebra of fused permutations
Let k = (k1, k2, ...)∈ Z∞
≥0 be an inﬁnite sequence of non-negative integers, and let n∈ Z>0 .
2.1 Deﬁnition of the algebra Hk,n(1) of fused permutations
Objects. We consider diagrams as follows. We place two (horizontal) r ows of n ellipses (drawn as small
black-ﬁlled ellipses), one on top of another and we connect t op ellipses with bottom ellipses with edges. We
require the following: for each a∈{ 1, . . . , n}, there are ka edges which start from the a-th top ellipse and
there are ka edges which arrive at the a-th bottom ellipse. The total number of edges is then k1 +··· + kn.
Now take a diagram as above and let a∈{ 1, . . . , n}. There are ka edges starting from the a-th top ellipse,
so denote Ia the multiset{i1, . . . , ika} indicating the bottom ellipses reached by these edges. This is indeed a
multiset, meaning that repetitions are allowed since sever al of these edges can reach the same bottom ellipse.
Finally, we consider two diagrams as above equivalent if the ir sequences of multisets ( I1, . . . , In) coincide.
Diagrammatically, this simply means that the only informat ion that matters is of the form: which ellipse is
connected to which ones and by how many edges.
Deﬁnition 2.1. A fused permutation is an equivalence class of diagrams as ex plained above. We denote Dk,n
the set of fused permutations associated to k and n.
We will simply say fused permutation instead of a more precis e terminology for elements of Dk,n (such
that for example ( k, n)-fused permutations). From now on, we will almost always id entify a fused permutation
with a diagram representing it.
Remark 2.2. • By deﬁnition, the set of fused permutations Dk,n is in bijection with the set of sequences
(I1, . . . , In) of multisets consisting of elements of {1, . . . , n} such that: for each a∈ {1, . . . , n}, the
number of entries in Ia is equal to ka and the number of occurrences of a in the multisets I1, . . . , In is
also equal to ka.
5
• The set Dk,n is also in bijection with the set of n by n matrices with entries in Z≥0 such that: the sum
of the entries in the a-th row is equal to ka and the sum of the entries in the a-th column is also equal
to ka. The bijection is such that the entry in position (a, b) of a matrix indicates how many times the
a-th top ellipse is connected to the b-th bottom ellipse.
Examples. • If k = (1, 1, 1, . . .) consists only of 1’s then the set of fused permutations Dk,n coincides with
the set of permutations of {1, . . . , n}.
• Let n = 3 and take k1 = 2 and k2 = k3 = 1. There are 7 distinct fused permutations in Dk,3 and here is
an example (we give a diagram and the corresponding sequence of multisets):
({1, 3},{1},{2})
• Let n = 2 and take k1 = k2 = 2. We give below the three distinct fused permutations of Dk,3 (for each,
we give a diagram and the corresponding sequence of multiset s):
({1, 1},{2, 2}) ({1, 2},{1, 2}) ({2, 2},{1, 1})
• Let n = 3 and take k1 = k2 = k3 = 2. There are 21 distinct fused permutations in Dk,3 and here are
three examples (for each, we give a diagram and the correspon ding sequence of multisets):
({2, 2},{1, 3},{1, 3}) ({1, 2},{1, 3},{2, 3}) ({3, 3},{1, 1},{2, 2})
Multiplication. We deﬁne the associative C-algebra Hk,n(1) as the C-vector space with basis indexed by
the fused permutations in Dk,n, and with the multiplication given as follows. Let d, d′∈D k,n and we identify
d, respectively, d′, with a diagram representing it.
• (Concatenation) We place the diagram of d on top of the diagram of d′ by identifying the bottom ellipses
of d with the top ellipses of d′.
• (Removal of middle ellipses) For each a∈{ 1, . . . , n}, there are ka edges arriving and ka edges leaving
the a-th ellipse in the middle row. So for each a∈{ 1, . . . , n}, we delete the a-th ellipse in the middle
row and sum over all possibilities of connecting the ka edges arriving at it to the ka edges leaving from
it (at the a-th edge, there are thus ka! possibilities).
• (Normalisation) We divide the resulting sum by k1! . . . kn!.
6
At the end of the procedure described above, we obtain a sum of diagrams representing a sum of fused
permutations (with rational coeﬃcients). This is what we de ﬁne to be dd′ in Hk,n(1). This diagrammatic
multiplication is well-deﬁned since the result clearly dep ends only on the equivalences classes of the diagrams.
The algebra Hk,n(1) is an associative algebra with unit, the unit element is t he fused permutation corre-
sponding to the diagram with only vertical edges (all the edg es starting from the a-th top ellipse go the a-th
bottom ellipse).
Remark 2.3. The algebra Hk,n(1) can be deﬁned over any ring in which k1! . . . kn! is invertible.
Examples. • If k = (1 , 1, 1, . . .) consists only of 1’s then the algebra Hk,n(1) obviously coincides with the
complex group algebra CSn of the symmetric group Sn on n letters.
• Here is an example of a product of two elements of Hk,2(1) with k1 = k2 = 2:
. = = 1
4
(
+ + +
)
= 1
4 + 1
2 + 1
4
• Here is an example of a product in Hk,3(1) with k1 = 2 and k2 = k3 = 1:
· = = 1
2
(
+
)
2.2 Double cosets and standard basis of Hk,n(1)
Algebra of double cosets. We consider the following subgroup of the symmetric group Sk1+···+kn:
Sk,n = Sk1×···× Skn ,
where Sk1 is embedded as the subgroup permuting the letters 1 , . . . , k1, Sk2 is embedded as the subgroup
permuting letters k1 + 1, . . . , k1 + k2, and so on. We denote Sk,n\Sk1+···+kn/Sk,n the set of double cosets of
Sk1+···+kn with respect of Sk,n.
We deﬁne the following element in the group algebra CSk1+···+kn:
Pk,n = 1
k1! . . . kn!
∑
w∈Sk,n
w .
This element Pk,n is an idempotent which satisﬁes wPk,n = Pk,nw = Pk,n for any w∈ Sk,n. Then the subset
Pk,nCSk1+···+knPk,n ={Pk,nxPk,n| x∈ CSk1+···+kn} is an algebra with unit Pk,n.
7
Proposition 2.4. The algebra Hk,n(1) is isomorphic to Pk,nCSk1+···+knPk,n.
Proof. For w∈ Sk1+···+kn, we see w as a diagram made of two rows of k1 +··· + kn dots connected by edges
according to the permutation w (the i-th top dot is connected to the w(i)-th bottom dot). The multiplication
in Sk1+···+kn is then simply the concatenation of diagrams.
Then, in the diagram of w∈ Sk1+···+kn, in each of the two rows of dots, we glue the k1 ﬁrst dots into
an ellipse, and the k2 next dots into an ellipse and so on. We obtain thus a diagram as in the preceding
subsection. We denote [ w] the corresponding fused permutation in Dk,n (that is, the equivalence class of the
diagram).
First, it is immediate that any fused permutation in Dk,n can be written as [ w] for some w∈ Sk1+···+kn.
Moreover, we claim that, for w1, w2∈ Sk1+···+kn, we have
[w1] = [ w2] ⇔ w1 and w2 are in the same double coset in Sk,n\Sk1+···+kn/Sk,n.
To prove the claim, then note ﬁrst that if w1 = xw2y with x, y∈ Sk,n then it is clear that [ w1] = [ w2] since
the gluing of dots into ellipses will make trivial the eﬀect of x and y.
Reciprocally, assume that [ w1] = [ w2]. Up to top concatenation by elements of Sk,n, we can assume that,
for a = 1, . . . , n, we have
w(k1 +··· + ka−1 + 1) < w (k1 +··· + ka−1 + 2) <··· < w (k1 +··· + ka)
and similarly for w2. Then [ w1] = [ w2] means that w1 and w2 diﬀers only by a bottom concatenation with a
element of Sk,n. This proves that w1 and w2 diﬀers only by left and right multiplication by elements of Sk,n.
Now choose a set C⊂ Sk1+···+kn of representatives for the double cosets Sk,n\Sk1+···+kn/Sk,n. From the
previous claim, we have that the set {[w]| w∈C} is a basis of Hk,n(1), while on the other hand, the set
{Pk,nwPk,n| w∈C} is clearly a basis of Pk,nCSk1+···+knPk,n.
We conclude that the linear map deﬁned by [ w]→ Pk,nwPk,n is the desired isomorphism of algebras since
the multiplication of diagrams [ w].[w′] corresponds by construction to the multiplication Pk,nwPk,nw′Pk,n in
Pk,nCSk1+···+knPk,n.
Remark 2.5. The algebra Pk,nCSk1+···+knPk,n∼= Hk,n(1) is an example of a Hecke algebras, see e.g. [3,
§11D]. More precisely here, it is the algebra of functions on t he space Sk,n\Sk1+···+kn/Sk,n of double cosets
(the multiplication corresponds to the natural convolutio n product). Thus Hk,n(1) can also be seen as the
endomorphism algebra End Sk1+···+kn (Mk), where Mk is the permutation module associated to the composition
(k1, . . . , kn), that is, the module induced form the trivial representatio n of Sk,n. In this paper, we will reserve
the name Hecke algebra for the deformation of the symmetric g roup.
Standard basis. The subgroup Sk,n is a parabolic subgroup of Sk1+···+kn, and as such it enjoys special
properties. We refer to [4, §2.1].
For any π∈ Sk1+···+kn there exist unique elements w∈ Sk1+···+kn and π1∈ Sk,n such that π = wπ1 and
ℓ(π) = ℓ(w) + ℓ(π1), where ℓ is the usual length function on Sk1+···+kn. The element w is the unique element
of minimal length in the left coset πSk,n.
The set formed by the elements of minimal length in their left coset is a set of representatives for
Sk1+···+kn/Sk,n, called the set of distinguished left coset representative s. Denote it by Xk,n.
Further, for any π∈ Sk1+···+kn there exists a unique element w∈ Sk1+···+kn such that π = π1wπ2 with
π1, π2∈ Sk,n and ℓ(π) = ℓ(π1) + ℓ(w) + ℓ(π2). The element w is the unique element of minimal length in the
double coset of π.
8
The set formed by the elements of minimal length in their doub le coset is a set of representatives for
Sk,n\Sk1+···+kn/Sk,n, called the set of distinguished double coset representati ves. Besides, this set is equal
to Xk,n∩ X −1
k,n.
It is then easy to see that w∈ Sk1+···+kn is a distinguished double coset representatives if and only if we
have:
w(k1 +··· + ka−1 + 1) < w (k1 +··· + ka−1 + 2) <··· < w (k1 +··· + ka) ,
w−1(k1 +··· + ka−1 + 1) < w −1(k1 +··· + ka−1 + 2) <··· < w −1(k1 +··· + ka) ,
∀a = 1, . . . , n .
From now on, for brevity, we will simply say w∈ Sk,n\Sk1+···+kn/Sk,n to indicate that w is one of these
distinguished double coset representatives. Morever, we w ill denote by fw the fused permutation in Dk,n
corresponding to w and will refer to the set
{fw| w∈ Sk,n\Sk1+···+kn/Sk,n} (2)
as the standard basis of Hk,n(1).
In the diagrammatic point of view, the choice of distinguish ed double coset representatives reﬂects the
following fact: we can assume that the ka edges leaving the a-th top ellipse do not cross and similarly for the
ka edges arriving at the a-th bottom ellipse (this for a = 1 , . . . , n). All the diagrams of fused permutations
drawn above were drawn like this.
