---
doc_id: arxiv-1108.2164v2
doc_title: "Lattice Green’s Functions of the Higher-Dimensional Face-Centered Cubic Lattices"
section_id: sec-008-23-multi-step-guessing
section_title: "Multi-Step guessing"
section_number: 2.3
pages: 8-9
source_pdf: arxiv-1108.2164v2.pdf
source_sha256: 7d04e08c5129d37a
toc_source: inferred
doc_brief: "Lattice Green’s Functions of the Higher-Dimensional Face-Centered Cubic Lattices — We study the face-centered cubic lattice (fcc) in up to six di mensions."
---
How can the recurrence for an(0) be computed without calculating all the values of the
multivariate sequence an(x) in the box [0 , n ]d+1 (or some slightly optimized version of
it)? In the previous section, we ﬁrst computed lots of data, then t hrew away most of
it, and did a single guessing step. But the guessing can be done in seve ral steps which
we call multi-step guessing . The method is illustrated on the 5D fcc example. As
before, we start with the recurrence (6) to crank out a moderat e number of values for
the six-dimensional sequence an(x1, . . . , x 5), namely in the box [0 , 15]6, which takes
about 30 seconds only. From this array, we pick the values of an(x1, x 2, x 3, 0, 0) which
constitute a four-dimensional sequence that we denote with bn(x1, x 2, x 3). The data
is now used to guess recurrences for this new function b. One of these recurrences is
(n + 1)bn(x1, x 2 + 3, x 3 + 1) − (n + 1)bn(x1, x 2 + 1, x 3 + 3) +
(n + 1)bn(x1 + 1, x 2, x 3 + 3) − (n + 1)bn(x1 + 1, x 2 + 3, x 3) +
(n + 1)bn(x1 + 1, x 2 + 3, x 3 + 4) − (n + 1)bn(x1 + 1, x 2 + 4, x 3 + 3) −
(n + 1)bn(x1 + 3, x 2, x 3 + 1) + (n + 1)bn(x1 + 3, x 2 + 1, x 3) −
(n + 1)bn(x1 + 3, x 2 + 1, x 3 + 4) + (n + 1)bn(x1 + 3, x 2 + 4, x 3 + 1) +
(n + 1)bn(x1 + 4, x 2 + 1, x 3 + 3) − (n + 1)bn(x1 + 4, x 2 + 3, x 3 + 1) +
(x2 + 2)bn+1(x1 + 1, x 2 + 2, x 3 + 3) − (x3 + 2)bn+1(x1 + 1, x 2 + 3, x 3 + 2) −
(x1 + 2)bn+1(x1 + 2, x 2 + 1, x 3 + 3) + (x1 + 2)bn+1(x1 + 2, x 2 + 3, x 3 + 1) +
(x3 + 2)bn+1(x1 + 3, x 2 + 1, x 3 + 2) − (x2 + 2)bn+1(x1 + 3, x 2 + 2, x 3 + 1) = 0
which has the disadvantage that it does not allow us to compute the v alues bn(0, 0, 0)
since the leading coeﬃcient vanishes; unfortunately this phenomen on occurs fre-
quently in this context. An additional recurrence that does not su ﬀer from this
handicap is much larger and therefore not reproduced here. Anyw ay, guessing these
recurrences can be done in less than a minute.
Now these recurrences can be used to compute more values for th e sequence
bn(x1, x 2, x 3) (in 30 seconds one can now go up to n = 30) which in turn are used
to guess recurrences for bn(x1, x 2, 0). These latter recurrences allow to compute
an(0) = bn(0, 0, 0) for 0 ⩽ n ⩽ 115 in about 2 . 5 minutes. Voil` a! The whole compu-
tation takes less than 5 minutes on a modest laptop. Of course it is a m atter of trial
and error to determine how many coordinates are set to 0 in each st ep (in the above
example, we did 2 in the ﬁrst step, 1 in the second, and again 2 in the th ird step).
8
