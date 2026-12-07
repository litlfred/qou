---
doc_id: arxiv-1108.2164v2
doc_title: "Lattice Green’s Functions of the Higher-Dimensional Face-Centered Cubic Lattices"
section_id: sec-006-21-starting-from-the-integral-representation
section_title: "Starting from the Integral Representation"
section_number: 2.1
pages: 7-7
source_pdf: arxiv-1108.2164v2.pdf
source_sha256: 7d04e08c5129d37a
toc_source: inferred
doc_brief: "Lattice Green’s Functions of the Higher-Dimensional Face-Centered Cubic Lattices — We study the face-centered cubic lattice (fcc) in up to six di mensions."
---
In this section we brieﬂy recapitulate some previous work done by Br oadhurst and
Guttmann, who used the integral representation (3) of the LGF a s a starting point.
Guttmann computed a diﬀerential equation for the LGF of the four -dimensional
fcc lattice [2] (see also Theorem 1): for this purpose, the four-fo ld integral was rewrit-
ten as a double integral whose integrand was expanded as a power s eries. Term-by-
term integration yielded a truncated Taylor expansion of the LGF wh ich allowed him
to apply the method of guessing.
Recently, Broadhurst had obtained an ODE for the LGF of the ﬁve- dimensional
fcc lattice [3] (see also Theorem 3), a result that required several days of PARI
calculations. Broadhurst’s strategy consisted in expanding the int egrand in (3) as
a geometric series ∑ ∞
n=0 λ(k)nzn and in expanding λ(k)n using the multinomial
theorem (which gives a ( m − 1)-fold sum if m is the number of summands in λ(k)).
The inner terms can now be integrated using Wallis’ formula
∫ π
0
cos(x)2n dx = π
4n
( 2n
n
)
.
The structure function of the 5D fcc lattice consists of 10 summan ds. Thus the
computation of the n-th Taylor coeﬃcient of P (0; z) requires the evaluation of a
9-fold sum, or in other words, has complexity O(n9).
