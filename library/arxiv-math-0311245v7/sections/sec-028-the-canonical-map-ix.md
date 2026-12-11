---
doc_id: arxiv-math-0311245v7
doc_title: "Cluster ensembles, quantization and the dilogarithm"
section_id: sec-028-the-canonical-map-ix
section_title: "The canonical map IX"
section_number: null
pages: 48-49
source_pdf: arxiv-math-0311245v7.pdf
source_sha256: 0a82a34efa08d4cb
toc_source: outline
doc_brief: "Cluster ensembles, quantization and the dilogarithm — 36 sections: Front matter; Introduction and main definitions ; Positive schemes and positive spac"
---
Any subset of vertices of a seed i provides us with a subseed j ⊂ i. Mutating the seed i at a vertex of j
we get a new seed with a subseed canonically identiﬁed with j. So we can mutate at its vertices, and so
on. The obtained this way collection of seeds is called the set of seeds j-equivalent to a seed i. We use
the notation i1 ∼j i2 for j-equivalent seeds.
Let l ∈ X (Zt). Let i be a non-negative seed for l, i.e. the x-coordinates of l in this seed are non-
negative. Let j(l) be the subseed of i determined by the zero x-coordinates of l, i.e. by the set of
coordinates xi such that xi(l) = 0. We call it the zero subseed for l.
Theorem 5.8 Let X be a ﬁnite type cluster X -variety, and l ∈ X (Zt). Let i be a non-negative seed for
l, and j(l) ⊂ i the zero subseed for l. Let i′ be another non-negative seed for l. Then the seeds i and i′
are j(l)-equivalent.
Proof. Choose a cluster transformation c connecting the seeds i and i′. Among the sequences of
mutations realising c, choose the subset of sequences maximizing the minimal valu e of Ps(l), and in this
subset choose a sequence where this minimum is attained mini mal number of times. Due to the ﬁnite
type assumption, the number of possible values is ﬁnite, so s uch a subset exists. Our goal is to show that
for any such a sequence the x-coordinates of all mutating vertices are zero. Let i = s0, s1,..., sg = i′ be
our sequence of seeds
Consider the ﬁrst seed sr where the minimum of Psr (l) is attained for the ﬁrst time. Suppose that
we come to this seed by a mutation µj at the vertex j and leave it by a mutaion µi at the vertex i. Recall
that if the pair ( i,j ) generates the standard ( h + 2)-gon, i.e. (16) holds, then the cluster transformation
µjµi equals to the one given by a sequence µiµj... of length h, where h + 2 is the period of the sequence
µjµi... , times σij in the A2 case. We shall show that if we replace the subsequence of muta tions µiµj
in our cluster transformation by the sequence µjµi... of length h, then in the new sequence either the
minimum of Psi(l) will be bigger or it will be attained smaller number of times , contradicting to our
assumption.
To show this it is suﬃcient to prove the following
Lemma 5.9 For the exchange functions εij corresponding to Dynkin diagrams A1 ×A1,A 2,B 2,G 2, the
values Ps(l),Pµj s(l),Pµiµj s(l),... change growth to decay only once per period.
To prove this we will show that in this sequence the x-coordinates at the mutated vertices change
their signs only once per period, and then use Proposition 5. 3.
The claim we have to prove is an immediate corollary of the fol lowing observation. Recall the
mutations µ (types A2 and A1 ×A1) or µ± (types B2 and G2). Consider the action of the sequence
of cluster transformations µ, µ2, µ3 ... or, respectively, µ±, µ∓µ±, , µ±µ∓µ±, ... on the tropical plane
(x1,x 2). The sequence of x1-coordinates of the points on the orbit of a point is the set we were looking
for. Now Lemmas 2.17, 2.19 and 2.20 imply that the x1-coordinate changes the sign just once per
period. The Theorem is proved.
By the Laurent Phenomenon Theorem [FZ3], IX (l) is a universally Laurent polynomial.
Conjecture 5.10 Theorem 5.8 is valid for an arbitrary cluster X -variety.
Theorems 5.2 and 5.8 tell that the space X (Rt) has a canonical decomposition into cones. The cones
are parametrised by the cluster X -coordinate systems. Namely, such a cone is given by the set o f all
points with non-negative coordinates in a given cluster coo rdinate system.
Proposition 5.11 The decomposition of X (Rt) is dual to the generalized associahedron.
Proof. Follows immediately from the combinatorial description o f the n −k-dimensional faces of
the cones implied by Theorem 5.8: the cones are parametrised by the j-equivalence classes of seeds,
where |j| =k. Furthermore, the subcones of a given cone are parametrised by the subseeds j′ squeezed
between j and i.
Conjecture 5.12 In any cluster coordinate system the decomposition of X (Rt) is a decomposition into
convex cones.
Construction of the canonical map IX for ﬁnite type cluster ensembles. It is provided by
Theorems 5.2 and 5.8 as follows. Given l ∈ X (Zt), Theorem 5.2 tells that there exists a seed i such that
all coordinates (x1,...,x n) of l for this seed are non-negative. Set
IX (l) := Ax1
1 ...Axn
n (89)
where (A1,...,A n) are the A-coordinates for the Langlands dual seed i∨. Such a seed i may not be
unique. However Theorem 5.8 guaranties that expression (89 ) does not depend on the choice of i.
Indeed, it tells that any other seed i′ is j(l)-equivalent to i, and hence the expression (89) for i′ is the
same as for i. So IX (l) is well deﬁned.
