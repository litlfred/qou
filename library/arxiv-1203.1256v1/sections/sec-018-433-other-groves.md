---
doc_id: arxiv-1203.1256v1
doc_title: "The Laplacian on planar graphs and graphs on surfaces R. Kenyon ∗"
section_id: sec-018-433-other-groves
section_title: "Other groves"
section_number: 4.3.3
pages: 20-22
source_pdf: arxiv-1203.1256v1.pdf
source_sha256: 12517b72c995e96b
toc_source: outline
doc_brief: "The Laplacian on planar graphs and graphs on surfaces R. Kenyon ∗ — 54 sections: Front matter; Introduction; Background"
---
Theorem 4.3 shows that, when divided by the factor Pr(unc) (the p robabil-
ity of the uncrossing) certain grove probabilities are given by nonint erlaced
minors of L: those groves which correspond to noninterlaced pairings, for
example.
Remarkably, one can give a similar expression for all grove types: see
Theorem 4.4 below.
For a partition τ of {1,...,n } (planar or not) we deﬁne
Lτ =
∑
F
∏
{i,j } ∈ F
Li,j, (14)
where the sum is over those spanning forests F of the complete graph on n
vertices 1,...,n for which the trees of F span the parts of τ . For example
we have
L(123|4) =L12L13 +L12L23 +L13L23
and
L(13|24) =L13L24.
Theorem 4.4 ([19]). For any planar partition σ we have
Pr(σ)
Pr(unc) =
∑
τ
Pσ,τLτ
where P is the integer matrix deﬁned below.
The rows of the matrix P are indexed by planar partitions, and the
columns are indexed by all partitions. In the case of n = 4 nodes, the
matrix P is
20
1|2|3|4
12|3|4
13|2|4
14|2|3
23|1|4
24|1|3
34|1|2
12|34
14|23
1|234
2|134
3|124
4|123
1234
13|24
1|2|3|4 1 0 0 0 0 0 0 0 0 0 0 0 0 0 0
12|3|4 0 1 0 0 0 0 0 0 0 0 0 0 0 0 0
13|2|4 0 0 1 0 0 0 0 0 0 0 0 0 0 0 0
14|2|3 0 0 0 1 0 0 0 0 0 0 0 0 0 0 0
23|1|4 0 0 0 0 1 0 0 0 0 0 0 0 0 0 0
24|1|3 0 0 0 0 0 1 0 0 0 0 0 0 0 0 0
34|1|2 0 0 0 0 0 0 1 0 0 0 0 0 0 0 0
12|34 0 0 0 0 0 0 0 1 0 0 0 0 0 0 −1
14|23 0 0 0 0 0 0 0 0 1 0 0 0 0 0 −1
1|234 0 0 0 0 0 0 0 0 0 1 0 0 0 0 1
2|134 0 0 0 0 0 0 0 0 0 0 1 0 0 0 1
3|124 0 0 0 0 0 0 0 0 0 0 0 1 0 0 1
4|123 0 0 0 0 0 0 0 0 0 0 0 0 1 0 1
1234 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0.
For example, the row for 1 |234 tells us
Pr(1|234)
Pr(1|2|3|4) =L(1|234) +L(13|24) =L2,3L3,4 +L2,3L2,4 +L2,4L3,4 +L1,3L2,4
and the row for 12 |34 tells us
Pr(12|34)
Pr(1|2|3|4) =L(12|34) −L(13|24) =L1,2L3,4 −L1,3L2,4.
We call this matrix P the projection matrix from partitions to pla-
nar partitions , since it can be interpreted as a map from the vector space
whose basis vectors are indexed by all partitions to the vector spa ce whose
basis vectors are indexed by planar partitions, and the map is the ide ntity
on planar partitions. For example, the column for 13 |24 tells us
13|24 projects to − 12|34 − 14|23 + 1|234 + 2|134 + 3|124 + 4|123.
The projection matrix may be computed using some simple combinator ial
transformations of partitions. Given a partition τ , the τ th column of P may
be computed by repeated application of the following transformatio n rule,
until the resulting formal linear combination of partitions only involve s planar
partitions. The rule is a generalization of the transformation
13|24 → −12|34 − 14|23 + 1|234 + 2|134 + 3|124 + 4|123
21
which can be represented as a sort of skein diagram:
/Plus /Plus /Plus /Plus /Plus/Equal
We generalize this rule to partitions τ containing additional items and parts
as follows. If partition τ is nonplanar, then there will exist items a < b <
c < dsuch that a and c belong to one part, and b and d belong to another
part. Arbitrarily subdivide the part containing a and c into two sets A and
C such that a ∈A and c ∈C, and similarly subdivide the part containing b
and d intoB ∋b and D ∋d. Let the remaining parts of partition τ (if any)
be denoted by “rest.” Then the transformation rule is
AC|BD| rest →A|BCD | rest +B|ACD | rest +C|ABD| rest +D|ABC | rest
− AB|CD | rest −AD|BC | rest. (Rule 1)
Theorem 4.5 ([19]). Any partition τ may be transformed into a formal
linear combination of planar partitions by repeated applic ation of Rule 1, and
the resulting linear combination does not depend on the choi ces made when
applying Rule 1, so that we may write
τ →
∑
planar partitions σ
Pσ,τσ.
