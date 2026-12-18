---
doc_id: arxiv-2001.11372v1
doc_title: "Fused braids and centralisers of tensor representations of Uq(glN )"
section_id: sec-008-9-algebraic-description-of-the-centralisers-hnkn
section_title: "Algebraic description of the centralisers HNk,n(q)"
section_number: 9
pages: 40-45
source_pdf: 2001.11372v1.pdf
source_sha256: f2b775d5b8e853a1
toc_source: outline
doc_brief: "Fused braids and centralisers of tensor representations of Uq(glN ) — We present in this paper the algebra of fused permutations and its d eformation the fused Hecke algebra."
---
N
k,n(q)
The centraliser H
N
k,n(q) is described as the quotient H
N
k,n(q) = Hk,n(q)/IN
k,n and the corresponding ideal I N
k,n
was described in the preceding section in terms of the repres entation theory of Hk,n(q). In this section, we
aim at an algebraic description of I N
k,n.
In this section, we assume that the sequence k = (k1, k2, . . .) does not contain 0, and that it is already in
decreasing order.
Generalisation of the q-antisymmetriser. We deﬁne an element Hk,n(q) by a simple diagrammatic
procedure. For convenience, we give ﬁrst the deﬁnition in th e situation q2 = 1 and then treat the general case
(examples are given below). We will give an equivalent more a lgebraic deﬁnition just after the examples.
Let w∈ Sn. We deﬁne a fused permutation denoted |w|k by the following procedure. Start from the
permutation diagram of w and add vertical edges (if necessary) at each ellipse to form the diagram of a
fused permutation corresponding to k. More precisely, for each a∈{ 1, . . . , n}, we add ka− 1 vertical edges
connecting the a-th top ellipse to the a-th bottom ellipse. Then we set:
ASk,n(1) =
∑
w∈Sn
(−1)ℓ(w)|w|k ∈ Hk,n(1) . (38)
Similarly, we deﬁne an element |σw|k∈ Hk,n(q) as follows. We start with the braid diagram of σw as
deﬁned in Section 3. We promote all dots into ellipses, and fo r each a∈{ 1, . . . , n}, we add ka− 1 vertical
edges connecting the a-th top ellipse to the a-th bottom ellipse. The rule is a follows: At each ellipse, th e
new strands are attached to the right of the one strand alread y present; the added strands do not cross each
other; the new strands are “above” the original ones forming σw (above in the natural sense, as shown in the
examples below). Then we set:
ASk,n(q) =
∑
w∈Sn
(−q−1)ℓ(w)|σw|k ∈ Hk,n(q) . (39)
Example 9.1. Let n = 3 and k = (2, 2, 2, . . . ). Here is depicted the procedure to obtain ASk,n(1):
− − + + −
ASk,n(1) = − − + + −
Here is depicted the procedure to obtain to obtain ASk,n(q):
−q−1 −q−1 +q−2 +q−2 −q−3
−q−1 −q−1 +q−3 +q−1 −q−3
40
Note that the added vertical strands are indeed above all oth ers. Initially, we attached them at each ellipse to
the right of the existing strands, but in the above picture, w e used some idempotent relations to suppress some
crossings near the ellipses. This accounts for the modiﬁcati ons in the powers of q. Note that, at the end, the
coeﬃcient is always equal to (−1)ℓ(w) times q−1 to the power the sum of the crossings in the diagram (counted
with signs).
Algebraic interpretation. Consider the following element of the usual Hecke algebra Hk1+···+kn(q):
Γ = σk1 . . . σ2· σk1+k2 . . . σ3· . . . . . .· σk1+···+kn−1 . . . σn , (40)
where the dots between σk1+···+ka−1 and σa indicate the product of the generators in decreasing order o f their
indices (note that Γ = 1 only if k = (1 , 1, 1, . . .)). Here is the diagrammatic representation of Γ (in the case
n = 3):
Γ =
k1
. . .
. . .
k2
. . .
. . .
k3
. . .
. . .
Let w∈ Sn. Under the isomorphism between Hk,n and Pk,nHk1+···+kn(q)Pk,n, we claim that the element
|σw|k corresponds to
Pk,nΓ σwΓ −1Pk,n ,
where σw is seen as an element of Hk1+···+kn(q) by the natural inclusion (it involves only the ﬁrst n strands).
To check this claim, we consider braid diagrams in Hk1+···+kn(q) and we see the lines of k1 +··· + kn dots
as n packets of k1, . . . , kn dots respectively (as shown in the above picture). Then, for each a∈{ 1, . . . , n},
the element σk1+···+ka−1 . . . σa does the following: it takes the ﬁrst strand of the a-th packet and move it in
position a by passing below the strands to its left. So after applicatio n of Γ the ﬁrst strands of the n packets
have become the n ﬁrst strands. On these n ﬁrst strands, we apply σw and then we move back these n strands
in their original position using Γ −1. We see that these n strands always stay below the other ones, and the
other strands never cross each other and end up being vertica l. So, gluing the packets of dots into ellipses,
we obtain exactly the element |σw|k in its diagrammatical deﬁnition.
9.1 Conjectural description of the ideal I N
k,n.
Now we are ready to present a conjectural description of the i deal I N
k,n resulting in an algebraic description
of the centralisers H
N
k,n(q). Recall that if n≤ N , there is nothing to do since H
N
k,n(q) simply coincides with
Hk,n(q).
We make the following two conjectures. They generalise for e xample the description of the Temperley–Lieb
algebra as a quotient of the Hecke algebra, see Example 4.8. B elow we see the element AS k,N +1(q) as an
element of Hk,n(q) for any n≥ N + 1, by the natural inclusion of algebras (namely, in Hk,n(q), the element
ASk,N +1(q) involves only the strands attached to the N + 1 ﬁrst ellipses).
41
Conjecture 9.2. Let n > N . The algebra H
N
k,n(q) is isomorphic to the quotient of the algebra Hk,n(q) over
the relation:
ASk,N +1(q) = 0 .
Conjecture 9.3. The element ASk,N +1(q) is central in Hk,N +1(q).
From our description of the representations of the chain of a lgebras H
N
k,n(q) in Theorem 8.3 (in particular,
item 3), we have that in order to prove Conjecture 9.2, we need only to prove that AS k,N +1(q) generates the
ideal I N
k,N +1 of Hk,N +1(q). In other words, we need only consider the case n = N + 1.
As a ﬁrst step towards Conjecture 9.2, we check that the eleme nt AS k,N +1(q) belongs to the correct ideal.
Proposition 9.4. If n > N , the element ASk,N +1(q) belongs to the ideal I N
k,n of Hk,n(q).
Proof. From the algebraic description of the elements |σw|k given above, we have that under the isomorphism
between Hk,n and Pk,nHk1+···+kn(q)Pk,n the element AS k,N +1(q) corresponds to
Pk,nΓ
( ∑
w∈SN+1
(−q−1)ℓ(w)σw
)
Γ −1Pk,n ,
where Γ was given above, see (40). The element in the middle is the q-antisymmetriser on N + 1 strands so,
as recalled in Section 4, it belongs to the kernel of the repre sentation of Hk1+···+kn(q) on the tensor power of
LN
(1). Thus, the element AS k,N +1(q) belongs to the kernel of the representation of Hk,n(q) on LN
(k1)⊗···⊗ LN
(kn)
given in Theorem 5.1 (see Formula (24)).
After this result, for Conjecture 9.2, it remains only to sho w that AS k,N +1(q) generates in Hk,N +1(q) an
ideal of the correct dimension. In fact, combining Theorem 8 .3, item 3, with Proposition 7.1, we must show
that the ideal generated by AS k,N +1(q) is at least of dimension dim
(
Hk−1,N +1(q)
)
.
At this point, by a deformation argument (see the proof of the special cases below), Conjecture 9.2 can be
reduced at least for generic q to the situation q2 = 1. The situation q2 = 1 can be attacked by a combinatorial
approach.
Both Conjectures are supported by their veriﬁcations in som e special cases below. Also, explicit (computer-
aided) calculations have allowed to check their validity fo r all k and N such that k1 +··· + kN +1≤ 7.
9.2 Veriﬁcation in some cases
In the statements below, by generic q we mean that the statement is valid in the situation where q is an
indeterminate (see Remark 3.3). One can also understand tha t it is valid for all but a ﬁnite number of values
of q.
Proposition 9.5.
1. If k = (k, 1, 1, 1, . . . ) with k arbitrary, then Conjectures 9.2-9.3 are true for any N .
2. If N = 2, then for any k Conjecture 9.2 is true for q2 = 1 and for q generic.
3. If k consists only of 1’s and 2’s, then Conjecture 9.2 is true for q2 = 1 and for q generic for any N .
4. If k consists only of 1’s and 2’s then Conjecture 9.3 is true for q2 = 1 for any N .
42
Proof. 1. If k = ( k, 1, 1, 1, . . .) then the ideal I N
k,N +1 is of dimension 1 (the dimension of Hk−1,n(q) for any
n≥ 0; one can also see easily that there is a single Young semista ndard tableau of size k + N ﬁlled with
1, . . . ,1(k times), 2, . . . , N + 1: the one of shape a hook with a ﬁrst line of k boxes). Thus there is nothing to
check for the generation of the ideal by ASk,N +1, and neither for the centrality of ASk,N +1 since a generator
of a one-dimensional ideal in a semisimple algebra must be a ( minimal) central idempotent.
2. In the situation of a generic q, the element ASk,N +1(q) specialises for q2 = 1 to the element ASk,N +1(1).
Moreover, in an irreducible representation of Hk,n(q) we can specialise q2 = 1 to obtain the corresponding
representation of Hk,n(1). More precisely, recall that the irreducible represent ations of Hk,n(q) are obtained
as Pk,n(V ) for some irreducible representations V of the Hecke algebra Hk1+···+kn(q). Using the explicit
realisation (the seminormal form) of representations of th e Hecke algebras given in Section 4, we see that we
can specialise q2 = 1.
So now assume that in some irreducible representation of Hk,n(q) the element ASk,N +1(q) is 0. By
specialisation, this implies that the element ASk,N +1(1) is 0 in the corresponding representation of ASk,N +1(1).
Therefore, identifying Hk,n(q) and Hk,n(1) through their Artin–Wedderburn decomposition, it mean s that the
ideal of Hk,n(q) generated by ASk,N +1(q) contains the ideal of Hk,n(1) generated by ASk,N +1(1). In particular,
for generic q, we have:
dim
(
Hk,n(q)ASk,N +1(q)Hk,n(q)
)
≥ dim
(
Hk,n(1)ASk,N +1(1)Hk,n(1)
)
.
Moreover, we explained after Proposition 9.4 that in order t o verify Conjecture 9.2, it remains to show that the
ideal generated by AS k,N +1(q) in Hk,N +1(q) is at least of dimension dim
(
Hk−1,N +1(q)
)
= dim
(
Hk−1,N +1(1)
)
.
So combining all this, we conclude that in order to prove item 2, we need now to check that
dim
(
Hk,N +1(1)ASk,N +1(1)Hk,N +1(1)
)
≥ dim
(
Hk−1,N +1(1)
)
. (41)
To prove this, we ﬁrst introduce some combinatorial deﬁniti ons and notations. Let x be a fused permuation
inDk−1,n (a basis element of Hk−1,n(1)). We deﬁne |x|k to be the fused permutation obtained by adding
a (vertical) edge connecting the a-th top ellipse to the a-th bottom ellipse for each a = 1 , . . . , n. So |x|k
is a fused permutation in Dk,n (a basis element of Hk−1,n(1)). Note that the notation is coherent since if
k = (2, 2, 2, ...) then x is a usual permutation and this deﬁnition coincides with the former deﬁnition of |x|k.
Recall that here N = 2. To prove (41), we are going to prove that the following set is linearly independent
in Hk,3(1):
{ASk,3(1)·| x|k , x ∈D k−1,3} . (42)
To do so, we use a total order on the set of fused permutations. Recall from Section 2 that a fused permutation
is associated (one to one) to a sequence of multisets ( I1, . . . , In) of elements of {1, . . . , n}. For two multisets
I ={i1, . . . , ik} and J ={j1, . . . , jk}, we write the elements in ascending order: i1≤···≤ ik and ji≤···≤ ik
and we consider the lexicographic order, that is:
I < J if i1 < j 1 or ( i1 = j1 and i2 < j 2) . . .
Then for two sequences of multisets, we set:
(I1, . . . , In) < (J1, . . . , Jn) if I1 < J 1 or ( I1 = J1 and I2 < J 2) . . .
Thus, we have a total order on Dbk,n. For usual permutation (when k = (1 , 1, 1, . . .)), we denote w0 the
largest element for this order: w0 is simply the usual longest element of Sn associated to the sequence
({n},{n− 1}, . . . ,{1}).
43
Finally, an element of X∈ Hk,n(1) being a linear combination of elements of Dk,n, we deﬁne the dominant
element of X:
Dom(X) = largest element of Dk,n appearing in X with non-zero coeﬃcient.
Note that ﬁnding the dominant element in a product x· x′ of two fused permutation is easy diagrammatically.
We follow the edge starting from the top ﬁrst ellipse and when arriving at a middle ellipse, we always choose
the edges going to the right most direction. Then we repeat th e procedure starting for the edges starting from
the top second ellipse, and so on.
The following lemma implies immediately that the set of elem ents Dom( X), when X runs over the set
(42), are diﬀerent and thereby we obtain the linear independe nce of the set (42) and conclude the veriﬁcation
of item 2.
Lemma 9.6. Let x, x′∈D k−1,3.
(i) We have Dom
(
|w|k·| x|k
)
≤ Dom
(
|w0|k·| x|k
)
for every w∈ S3.
(ii) We have Dom
(
|w0|k·| x|k
)
< Dom
(
|w0|k·| x′|k
)
if x < x ′.
Proof of the lemma. All the proof is better read while drawing diagram. Let x∈D k−1,3 and associate to it
the following sequence of multisets of elements of {1, 2, 3}:
x ↝ ({i2, . . . , ik1},{j2, . . . , jk2},{l2, . . . , lk3}) .
It is straightforward diagrammatically to see that the sequ ences of multisets associated to the following
elements are:
|x|k ↝ (E1, E2, E3) = ({1, i2, . . . , ik1},{2, j2, . . . , jk2},{3, l2, . . . , lk3})
Dom
(
|w0|k·| x|k
)
↝ (Em
1 , Em
2 , Em
3 ) = ({3, i2, . . . , ik1},{2, j2, . . . , jk2},{1, l2, . . . , lk3})
Item (ii) follows then immediately. For item (i), let w∈ S3 and denote ( E′
1, E′
2, E′
3) the sequence of multisets
associated to Dom
(
|w|k·| x|k
)
. Assume that ( E′
1, E′
2, E′
3) > (Em
1 , Em
2 , Em
3 ). We will obtain a contradiction.
• If w(1) = 1 then we have E′
1 = E1 < E m
1 which is a contradiction.
• If w(1) = 2 then E′
1 is formed by i2, . . . , ik1 together with a maximal element of {2, j2, . . . , jk2}. As
E′
1≥ Em
1 this element must be 3, so that 3 ∈{ j2, . . . , jk2}. Say jk2 = 3. So we have E′
1 = Em
1 . Next, E′
2 is
forced to contain {2, j2, . . . , jk2−1} and its additional element must be a 3 since E′
2≥ Em
2 and jk2 = 3. So we
have E′
2 = Em
2 and we are left, by collecting the remaining elements, with E′
3 ={1, l2, . . . , lk3} = Em
3 . So we
have (E′
1, E′
2, E′
3) = ( Em
1 , Em
2 , Em
3 ) which is a contradiction.
• If w(1) = 3. If w = w0 then ( E′
1, E′
2, E′
3) = ( Em
1 , Em
2 , Em
3 ) which is a contradiction. So we must have
w(2) = 1 and w(3) = 2. We have E′
1 ={i2, . . . , ik1, 3} = Em
1 where the last 3 comes from E3. As w(2) = 1 then
E′
2 must contain a 1 (from E1), and therefore, from E′
2≥ Em
2 we have that 1∈{ j2, . . . , jk2}, say j2 = 1. Then
we have E′
2 ={1, 2, j3, . . . , jk2} = Em
2 . By collecting the remaining elements, we have E′
3 ={j2, l2, . . . lk3}
which is equal to Em
3 since j2 = 1. So we again reach the contradiction ( E′
1, E′
2, E′
3) = ( Em
1 , Em
2 , Em
3 ).
3. Let ( k1, . . . , kN +1) = (2 , . . . ,2, 1, . . . ,1) consisting of L 2’s for some L∈{ 1, . . . , N + 1} (recall that
we assumed in this section that k is already in decreasing order). So here Hk−1,N +1(1) = CSL since a fused
pemutation of type (1 , . . . ,1, 0, . . . ,0) is a permutation in SL. With the same reasoning as in the beginning
of the proof of 2, we see that we are left to proving
dim
(
Hk,N +1(1)ASk,N +1(1)Hk,N +1(1)
)
≥ dim
(
Hk−1,N +1(1)
)
= L! . (43)
44
For w∈ SL we take its permutation diagram and we double all the edges. S o we have 2 lines of L ellipses
which are joined by double edges acccording to the permutati on w. Then we complete the lines of ellipses with
N + 1− L ellipses and we add a vertical edge for these last ellipses. S o at the end, we have a fused permutation
inDk,N +1 that we denote w(2)
k . We claim that the following set is linearly independent in Hk,N +1(1):
{ASk,N +1(1)· w(2)
k , w ∈ SL} . (44)
For π∈ SN +1 and w∈ SL it is easy to see that |π|k· w(2)
k is equal to a single element of Dk,N +1 (no sum is
involved) and is in fact just |π|k where the ﬁrst L ellipses of the bottom line have been permuted by w. Thus
we see readily that in the sum AS k,N +1(1)· w(2)
k there is a single element with only double edges on the ﬁrst L
ellipses, this is w(2)
k (the term obtained from |Id|k in AS k,N +1(1)). Thus, w(2)
k appears in AS k,N +1(1)· w(2)
k and
does not appear in AS k,N +1(1)· w′(2)
k if w′⁄= w. This shows that the set (44) is indeed lienarly independent
in Hk,N +1(1), concluding the proof of the inequality in (43).
4. We keep the notation of the preceding item. Let I ′ be the ideal such that the algebra Hk,N +1(1) is the
direct sum of I ′ and I N
k,N +1. We have seen that AS k,N +1(1) belongs to I N
k,N +1 so we have x′ASk,N +1(1) =
ASk,N +1(1)x′ = 0 for all x′∈ I ′. So to show that AS k,N +1(1) is central in Hk,N +1(1), we must show that
ASk,N +1(1) commutes with all elements in I N
k,N +1, which we have seen to be be spanned by elements in (44).
So ﬁnally, we must prove that AS k,N +1(1) commutes with all elements w(2)
k with w∈ SL.
We need one ﬁnal piece of notations. For w∈ SL and π∈ SN +1, we draw the edges of w and of π on
the same diagram, and we thus obtain a fused permutation of Dk,N +1 that we denote π⊙ w. For example,
we have|π|k = π⊙ IdL,where Id mn denotes the identity in Sn. We have also w(2)
k = w⊙ w (here and below
we see w both as an element of SL and of SN +1 by the standard inclusion). With these notations, it is easy
to check diagrammatically that we have:
|π|k· w(2)
k = πw⊙ w and w(2)
k ·| π|k = wπ⊙ w .
So we get ﬁnally
ASk,N +1(1)· w(2)
k =
∑
π∈SN+1
(−1)ℓ(π)πw⊙ w =
∑
π∈SN+1
(−1)ℓ(wπw −1)wπ⊙ w = w(2)
k · ASk,N +1(1) ,
using that the sign ( −1)ℓ(π) is multiplicative. The proof is concluded.
