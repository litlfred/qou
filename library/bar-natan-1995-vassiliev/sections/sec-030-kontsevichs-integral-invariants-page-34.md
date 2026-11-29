---
doc_id: bar-natan-1995-vassiliev
doc_title: "On the Vassiliev knot invariants"
section_id: sec-030-kontsevichs-integral-invariants-page-34
section_title: "Kontsevich’s integral invariants (page 34)"
section_number: null
pages: 34-34
source_pdf: bar-natan-1995-vassiliev.pdf
source_sha256: 16c9299481b99ed1
toc_source: inferred
doc_brief: "On the Vassiliev knot invariants — The theory of knot invariants of ﬁnite type (Vassiliev invariants) is described."
---
The idea is to allow an additional type of univalent vertices in Al and B, marked by elements
of g. Then mod out by a few more relations, and repeat essentially the same argument as
above. Notice that, by a small further modiﬁcation, this can be done even if the Lie algebra
g does not carry a metric.
5.3. Proof of part (2) of theorem 9.
Let K1 and K2 be knots, and let K1#K2 denote their connected sum.
Draw K1#K2 as on the right, and use the same argument as in the proof of
theorem 13 to show that Z(K1#K2) = Z(K1)Z(K2), and therefore, after
carefully counting critical points in K1#K2, ˜Z(K1#K2) = ˜Z(K1) ˜Z(K2).
If W is a primitive weight system, it satisﬁes ∆(W) = W ⊗ǫ + ǫ ⊗W,
and then by the deﬁnition of ∆on A∗we get:
2
1
K
K
V (W)(K1#K2)
=
W( ˜Z(K1#K2)) = W( ˜Z(K1) ˜Z(K2)) = ∆(W)( ˜Z(K1) ⊗˜Z(K2))
=
W( ˜Z(K1))ǫ( ˜Z(K2)) + ǫ( ˜Z(K1))W( ˜Z(K2))
=
V (W)(K1) + V (W)(K2).
□
6. How big are A, W and P?
6.1. Numerical results. 2, 106 lines of C++ code and about 10 days of CPU time yield
the following results for the dimensions of the various spaces involved [7]:
m
0
1
2
3
4
5
6
7
8
9
dim GmA
1
1
2
3
6
10
19
33
60
104
dim GmW
1
0
1
1
3
4
9
14
27
44
dim GmP
1
1
1
1
2
3
5
8
12
18
dim GmLie
1
1
2
3
6
10
19
33
60
104
diagrams
1
0
1
2
7
36
300
3, 218
42, 335
644, 808
relations
0
0
0
2
15
144
1, 645
21, 930
334, 908
5, 056, 798
Remark 6.1.
• The space GmLie is the subspace of (GmA)∗spanned by the Lie algebraic
weight systems of theorem 4.
In fact, I have only computed the weight systems
corresponding to the classical groups and their representations, and so the above
numbers also prove conjecture 2 up to degree 9.
• The numbers in the last two rows indicate the size of the matrices that had to be row
reduced in order to compute dim GmW. These numbers have no real signiﬁcance —
they somewhat depend on the details of the algorithm chosen — and are displayed
only so as to give an impression of the complexity of the problem.
• The dimensions of GmA and GmP were deduced from dim GmW using equation (5)
and theorem 9.
• I wish to thank V. I. Arnold for correcting an earlier mistake I made in computing
dim G8P.
• The problem is highly exponential and it is unlikely that it will be possible to use
the same techniques to compute dim G10A.
The last point makes it evident that a computer search is not the best way to generate
weight systems. In the next section, I will present a very general construction of weight
systems, which conceivably generates all of them.
34
