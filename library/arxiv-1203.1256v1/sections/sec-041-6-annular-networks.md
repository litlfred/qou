---
doc_id: arxiv-1203.1256v1
doc_title: "The Laplacian on planar graphs and graphs on surfaces R. Kenyon ∗"
section_id: sec-041-6-annular-networks
section_title: "Annular networks"
section_number: 6
pages: 48-52
source_pdf: arxiv-1203.1256v1.pdf
source_sha256: 12517b72c995e96b
toc_source: outline
doc_brief: "The Laplacian on planar graphs and graphs on surfaces R. Kenyon ∗ — 54 sections: Front matter; Introduction; Background"
---
6.1 Laplacian determinant
Let G be a network with ﬂat C∗-connection on an annulus, and with no nodes.
Let z be the monodromy around a loop generating the homotopy group of
the annulus. Then any simple closed loop on G will have monodromy 1 if
contractible,z or z−1 if noncontractible.
As a consequence by Theorem 5.2 the Laplacian determinant is
det ∆ =
∞∑
k=1
Ck(2 −z − 1
z )k, (16)
where Ck is the weighted sum of CRSFs having k components.
Thus P (z) = det ∆ is a Laurent polynomial in z from which one can
extract the information about the number of loops in a random samp le of a
CRSF on G. For example substituting x = 2 −z−1/z we have thatP (x)/P (1)
is the probability generating function for the number of component s.
Independently of the conductances, P (z) contains topological information
about the graph G, for example the highest power of z is the maximum
number of disjoint loops which can be drawn on G, each winding around the
annulus. This is because any such set of loops can be completed to a g rove
by adding some edges.
There is a simple characterization of the roots of P . By (16) the roots
come in reciprocal pairs one of which is a double root at z = 1.
Theorem 6.1. P is reciprocal and the roots of P are real, positive, and
distinct except for a double root at z = 1.
Proof. Our ﬁrst goal is to minimize the graph so that it is a string of loops
as illustrated in Figure 15, each loop winding around the annulus.
48
As in the proof of Theorem 5.1 above, we use the curve-shortening ﬂow on
the medial strands until we have only a packet of strands winding ar ound the
core of the annulus as in Figure 13, left (but without the vertical st rands). In
the resulting network, choose vertices v1,v 2, one adjacent to each boundary
and temporarily consider these to be nodes. There is one strand wr apping
outside v1 and one wrapping outside v2. Break these strands so they have
two stubs near each of v1,v 2. Now continue to minimize the medial strands
as in the proof of Theorem 5.1. In the minimal network, the stubs fr om v1
must cross to the stubs of v2 (rather than to each other), since otherwise the
network would be disconnected. We can push all intersections of th e ﬁnite
strands (that is, those connecting stubs) to one side of the inter sections of the
stub/river strands, as described in Section 6.4.1 and Figure 20 below . The
network and medial graph now resemble that in Figure 16. The graph can
now easily be converted into a string of loops using the sequence of o perations
illustrated in Figure 17.
a1 a2 a3 a4 a5
b1 b2 b3 b4 b5 b6
Figure 15: Every graph on an annulus can be minimized to a string of loo ps.
Let a1,...,a n−1 be the conductances on the edges of the string and
b1,...,b n the conductances on the loops. Then the Laplacian is a tridiagonal
matrix (using X = 2 −z − 1/z)
∆ =


a1 +b1X −a1 0
−a1 a1 +a2 +b2X −a2 0
0 −a2
. . .
an−2 +an−1 +bn−1X −an−1
−an−1 an−1 +bnX.


We pre- and post-multiply by the diagonal matrix U whose diagonal entries
49
Figure 16: Intermediate stage in minimization of network on an annulu s.
(Medial strands dashed/red).
are b−1/2
i to get
U∆U =


a1
b1
+X −a1√b1b2
0
−a1√b1b2
a1
b2
+ a2
b2
+X −a2√b2b3
0 ...
0 . . .
an−2
bn−1
+ an−1
bn−1
+X −an−1√
bn−1bn
−an−1√
bn−1bn
an−1
bn
+X.


Thus we see that for each root z of P , −2 +z + 1
z is an eigenvalue of
M =


a1
b1
−a1√b1b2
0
−a1√b1b2
a1
b2
+ a2
b2
−a2√b2b3
0 ...
0 . . .
an−2
bn−1
+ an−1
bn−1
−an−1√
bn−1bn
−an−1√
bn−1bn
an−1
bn
.


.
This matrix M is symmetric and so has real eigenvalues, which are positive
by (16). Symmetry also implies that M has orthogonal eigenvectors. Thus if
50
Figure 17: Passing from the intermediate stage to the string of loop s: (1)
From the network in Figure 16, use Delta-Y moves on the upper row o f
triangles. (1)-(2) Flatten the degree-2 vertices on the upper ro w and use
Y-Deltas on the second row of vertices. (2)-(3) Use Delta-Ys on t he row of
triangles just above the squares. (3)-(4) Use Delta-Ys on the up per row of
triangles. (4)-(5) Y-Delta. (5)-(6) Flatten and then Delta-Y. (6 )-(7) Flatten.
51
−X is a multiple eigenvalue of M it has an eigenspace V−X of dimension ≥ 2.
This means there is a nonzero eigenvector of M with eigenvalue −X whose
ﬁrst coordinate is 0. But the coordinates of an eigenvector ( x1,x 2,...,x n)
satisfy a length-three linear recurrence:
λx1 = a1
b1
x1 − a1√b1b2
x2
and for i> 1
λxi = − ai−1√
bi−1bi
xi−1 + (ai−1
bi
+ ai
bi
)xi − ai√
bibi+1
xi+1.
Starting from x1 = 0 this implies (using that all ai ⁄= 0) that xi = 0 for
all i. This is a contradiction. We conclude that the eigenvalues of M, and
therefore the roots of P , are distinct.
