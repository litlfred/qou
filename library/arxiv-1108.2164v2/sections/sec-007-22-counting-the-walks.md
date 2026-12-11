---
doc_id: arxiv-1108.2164v2
doc_title: "Lattice Green’s Functions of the Higher-Dimensional Face-Centered Cubic Lattices"
section_id: sec-007-22-counting-the-walks
section_title: "Counting the walks"
section_number: 2.2
pages: 7-8
source_pdf: arxiv-1108.2164v2.pdf
source_sha256: 7d04e08c5129d37a
toc_source: inferred
doc_brief: "Lattice Green’s Functions of the Higher-Dimensional Face-Centered Cubic Lattices — We study the face-centered cubic lattice (fcc) in up to six di mensions."
---
A diﬀerent way to crank out as many Taylor coeﬃcients of the LGF as necessary is
to explicitly count all possible excursions with a certain number of ste ps. Let an(x)
be the number of walks from 0 to x with n steps and let c denote the coordination
number of the lattice, then the lattice Green’s function P (0; z) = ∑ ∞
n=0 an(0)(z/c )n,
as we have already remarked earlier. The values of the ( d + 1)-dimensional sequence
(d again denotes the dimensionality of the lattice) can be computed with the re-
currence (6). To obtain the ﬁrst n Taylor coeﬃcients hence requires one to ﬁll the
(d + 1)-dimensional array
(
am(x)
)
0⩽ m,x 1,...,x d<n with values (by symmetry it suf-
ﬁces to consider the ﬁrst octant only, which again by symmetry can be restricted
to the wedge x1 /greaterorequalslantx2 /greaterorequalslant. . . /greaterorequalslantxd). Still, this has complexity O(nd+1). Further
optimizations consist in cutting oﬀ the regions where the sequence c an be predicted
7
to be zero (e.g. when xj > n for some j), and to truncate the xj-coordinates at
n/ 2 (since we are interested in excursions, points too far from the or igin 0 are not
relevant). Although the complexity is better than before, comput ing the full array
of values can be quite an eﬀort. Again, in the example of the 5D fcc lat tice, about
115 Taylor coeﬃcients are necessary to recover the recurrence for an(0) (which then
gives rise to the diﬀerential equation of P (0; z)), and hence the full array contains
about 115 · 585/ 5! ≈ 6. 3 · 108 values! Fortunately we can do better.
