---
doc_id: le-murakami-1996-universal-vassiliev-kontsevich
doc_title: "The universal Vassiliev-Kontsevich invariant for framed oriented links"
section_id: sec-002-91-other-realizations-of-p-n
section_title: "OTHER REALIZATIONS OF P n"
section_number: 9.1
pages: 16-19
source_pdf: le-murakami-1996-universal-vassiliev-kontsevich.pdf
source_sha256: 04b195a2ed9fd7be
toc_source: inferred
doc_brief: "The universal Vassiliev-Kontsevich invariant for framed oriented links — 8 sections: Front matter; Then; The Kontsevich integral"
---
A Chinese character ([Barl]) is a graph whose vertices are either trivalent and
oriented or univalent. Here an orientation of a trivalent vertex is just a cyclic
order of the three edges incident to this vertex. The trivalent vertices are called
internal, the univalent vertices are called external. The edges of the graph will
be represented by dashed lines on the plane. By convention all the orientations in
figures are counterclockwise for Chinese characters.
An n-marked Chinese character 03B6 is a Chinese character with at least one exter-
nal vertex in each connected component, where in addition the extemal vertices
are partitioned into n labeled sets 03981(03B6),..., 0398n(03B6).
Let 03B5n be the vector space over Q spanned by all n-marked Chinese characters
subject to the following identities (see also [Barl]):
(1) the antisymmetry of internal vertices: 03B61 + 03B62 = 0, for every two Chinese
characters 03B61 and 03B62 identical identical everywhere except for the orientation
at one internal vertex.
(2) the Jacobi identity: 03B61 = 03B62 + 03B63, for every three Chinese characters identical
outside a ball in which they differ as in Figure 5.
Let us define linear mappings Aç : 03B5n ~ 03B5n+1 and 03B5i:03B5n ~ En-1. Suppose the
set 0398i(03B6) of an n-marked Chinese character 03B6 E En contains exactly m vertices.
There are 2"L ways of partition 0398i(03B6) into an ordered pair of subsets. For each such
partition q let 03B6q be the (n + 1)-marked Chinese character with the same underlying
Chinese character as 03B6, 0398j(03B6q) = 0398j(03B6) if j  i, 8j(çq) = 8j-1(Ç) if j  i + 2,
while 0398i(03B6q), 0398i+1(03B6q) are two subsets of 8i(ç) corresponding to the partition q.
Define 0394i(03B6) as the sum of all 2m (n + 1 )-marked Chinese characters çq.
If 0398i(03B6) ~ 0 define 03B5i(03B6) = 0. Otherwise define éi(Ç) as the (n - l)-marked
Chinese character with the same underlying Chinese character and 0398j(03B5i(03B6)) =
0398j(03B6) if j  2, 0398j(03B5i(03B6)) = 0398j+1(03B6) if j  i.
56
Fig. 6.
The Zn-grading of an n-marked Chinese character 03B6 is the tuple (k 1, ..., kn) of
integers, where ki is the number of elements of 0i( ç). The number 03A3ni=1 ki is called
the Z-grading of 03B6. Note that all the mappings 03B4i, 03B5i respect the Z-grading.
We define the linear mapping d: 03B5n ~ 03B5n+1 by
Here 1 ~ 03B6 and 03B6 0 1 are the (n + 1 )-marked Chinese characters gotten from
modifying the marking on 03B6 by setting 03981(1 0 03B6) = ~, 0398j(1 0 03B6) = 03B8j-1(03B6) for
2  j  n + 1, 0398n+1(1 ~ 03B6) = ~, 0398j(1 ~ 03B6) = 0398j(03B6) for 1 j n.
Now we define a linear mapping x: în Pn as follows. First we define ~’(03B6)
for an n-marked Chinese character 03B6 of Zn-grading (k1,..., kn). There are ki! ways
to put vertices from 0398i(03B6) on the ith string and each of the k1! ... kn! possibilities
gives us an element of P n. Summing up all such elements, we get ~’(03B6).
Now we use the STU relation indicated in Figure 6 to convert every diagram
appearing in ~’(03B6) into a chord diagram, obtaining in total ~(03B6) from X’(03B6).
THEOREM 9. The linear mapping x is well-defined and is an isomorphism between
vector spa ces En and Pn commuting with all the operators 0394i, Et.
REMARK. x, however, does not preserve gradings.
The proof for the case n = 1 is presented in [Barl, Theorems 6 &#x26; 8]. This
proof does not concern the support of chord diagrams except for the first step of
the induction which is trivial in our case (see also [Bar2]).
Consider the following subspaces Yn of En 0 C, Yn = ~ni=1 ker(si). It can be
checked that d(Gn) C Gn+1. We will now study the homology of the following
chain complex:
Note that d preserves the Z-grading, hence it suffices to consider the part of Z-
grading m of the complex.
where 9;;: is the homogeneous part of Z-grading m of 9n. We will find a geometric
interpretation of this complex.
57
9.2. A SIMPLICIAL COMPLEX OF THE CUBE
Let lm be the m-dimensional cube,
where vl , ... , vm form a base of Jaem. We partition Im into m! m-simplexes: a
permutation ( i 1, ... , im ) of (1,..., m) gives rise to the m-simplex which is the
convex hull of m + 1 points 0, vi1, Vil + 
Vi2’ ... , vi + ··· + vim . This tums I "2 into
a simplicial complex, denoted by C(Im). The space Ck(lm) is the vector space
over C spanned by all the k-facets of all m! above m-simplexes. The boundary
~(Im) is a simplicial subcomplex. The space e k( 8( lm)) is spanned by all k-facets
which lie entirely in 8( lm).
Let Ck be the vector space over C spanned by all tuples (03B81,..., 03B8k) which are
partitions of the set {1, 2,..., m}, each 0, non-empty. Define 8: Ck ~ Ck- 1 by
Then the chain complex (C,,, 0) is isomorphic to the quotient complex
C(Im)/C(~(Im)). In fact, the mapping which sends (03B81,..., 0k ) to the k-simplex
with vertices 0, v03B81, v03B81 + V02’ ... , VOl + ··· + VO, is an isomorphism between these
two complexes, where v03B8 = ¿jEO Vj.
Let Em be the dual chain complex of (C*, 0), Em = (C*, d). Using the above
base of Ck, we can identify eZ with Ck with the same base. Then the co-boundary
d can be written explicitly as
where for a non-empty subset 0 of {1, 2,..., m} we set d(03B8) = 03A3(03B8’, 03B8"), the
summation is over all possible partitions of 0 into an ordered pair of non-empty
subsets.
PROPOSITION 4. The homology of the chain complex Em is given by Hm(Em) =
This follows from the fact that the homology of Em is the reduced cohomology
of Im/~(Im).
Since every tuple (03B81,..., 03B8k) ~ Ck is a partition of {1, 2,..., m}, the sym-
metric group Om acts naturally on C k. In the simplicial complex C(I"2) this
58
corresponds to the action:
(co)homology the action is trivial.
PROPOSITION 5. For every right 6m -module N
Proof. This result is well-known (it was used implicitly in [Drin1]). The proof
reduces to the cases of irreducible representations of Om.
Consider an irreducible representation N03BB of Om parametrized by a partition
À = (03BB1,..., 03BBk), 03BB1  ···  03BBk  0, 03A3ki=1 Ai = m. The symmetric group 6m
acts on the complex Em and this action is compatible with the chain map. So we can
split Em = ~03BBEm,03BB, where Em,a is isomorphic to a direct sum of several (say ma )
copies of Nf as a left 6m -module, where N* is the contragradient left 6m -module
of NA, given by the transpose matrices. Then, N03BB 06m Em EÉ Hom 6m(Nt, Em )
and so, by Schur’s lemma, N03BB 06m Em ~ N03BB 06m Em,03BB ~ Em,03BB/Om. Since
Om acts on H ( Em ) trivially, H(Em,03BB) = 0 if Nx is not the trivial module. Hence
H(N03BB 06m Em ) = 0 if N03BB is not the trivial module. If Na is the trivial module,
we have H(NA Q96m Eu) == H(Em).
