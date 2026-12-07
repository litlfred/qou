---
doc_id: arxiv-1504.00792v2
doc_title: "TheZ-invariant massive Laplacian on isoradial graphs"
section_id: sec-020-52-quasiperiodic-functions-characteristic-polyno
section_title: "Quasiperiodic functions, characteristic polynomial"
section_number: 5.2
pages: 30-33
source_pdf: arxiv-1504.00792v2.pdf
source_sha256: 349ccc47386dea85
toc_source: outline
---
Deﬁne~γx and~γy to be closed paths on G∗
1, obtained from γx and γy as follows: replace any
sequence of steps x∗→ y→ z∗ of dual, primal, dual vertices visited by γx (resp. γy) by a
30
γx
γx
e
c
b
a
e
c
e
c
d
c
b
a
e
e
d
γy
e
γy
de
c
a,b
ab
c
d
e
Figure 9: Left: a set of non-trivial cycles on the torus with the minimum number of intersec-
tions. Middle: the diamond graph of an isoradial graph on the torus, whose train-tracks have
the same combinatorics as cycles on the left. Right: cyclic ordering of the homology class of
the train-tracks and of the corresponding angles, represented on the trigonometric circle.
sequencex∗ =x∗
0→x∗
1→···→ x∗
n =z∗ of dual vertices around y, “bouncing” overy on top
of γx (resp. on the right of γy), and remove backtracking steps if necessary. In other words,
~γx goes around every vertex of G1 visited by γx in the clockwise order, see Figure 10.
The cycles~γx and~γy delimit a fundamental domain of G. To simplify notation, we will write
~γx and~γy for the cycles and their lifts in G, and write G1 = (V1, E1) for the toroidal graph
and the fundamental domain.
For (m,n ) in Z2, and x a vertex of G (resp. G⋄, resp. G∗), denote by x + (m,n ) the vertex
x +m~γx +n~γy. For (z,w )∈ C2, deﬁne CV
(z,w) to be the space of functions f on vertices of G
which are (z,w )-quasiperiodic:
∀x∈ V, ∀ (m,n )∈ Z2, f (x + (m,n )) =z−mw−nf(x).
The vector space CV
(z,w) is ﬁnite dimensional, isomorphic to CV1, since quasiperiodic functions
are completely determined by their values in the fundamental domain V1. For every vertex x
of G1, deﬁne δx(z,w ) to be the (z,w )-quasiperiodic function equal to zero on vertices which
are not translates of x, and equal to 1 at x. Then the collection {δx(z,w )}x∈V1 is a natural
basis for CV
(z,w).
Since ∆m is periodic, the vector space CV
(z,w) is invariant under the action of this operator.
We denote by ∆m(z,w ) the matrix of the restriction of ∆ m to the space CV
(z,w) in the basis
(δx(z,w ))x. The matrix ∆ m(z,w ) can be seen as the matrix of the massive Laplacian on G1
with extra weight z±1 (resp. w±1) for edges crossing 1~γx (resp.~γy), the sign of the exponent
1An oriented edge crossing ~γy gets the extra weight z if it goes from a vertex in one fundamental domain
31
˜γy
˜γx
γy
γx
Figure 10: The paths ~γx and~γy (in dashed lines) constructed from γx andγy (in plain lines)
delimiting the fundamental domain G1. Edges crossing the dashed path ~γx (resp. ~γy) get an
extra weight z,z−1 (resp. w,w−1) in ∆m(z,w ).
depending on the orientation of the edge with respect to ~γx or ~γy. By construction, these
edges with extra weight z (resp. w) are connected to vertices of G1 visited by γy (resp. γx).
The characteristic polynomial of the massive Laplacian on G is the bivariate Laurent poly-
nomial P∆m(z,w ) equal to the determinant of the matrix ∆ m(z,w ). The Newton polygon of
P∆m is the convex hull of the exponents ( i,j )∈ Z2 of the monomials ziwj of P∆m(z,w ).
The characteristic polynomial plays an important role in understanding the massive Laplacian
on periodic isoradial graphs. We now study some of its properties.
Lemma 19.
• The polynomial P∆m is reciprocal: ∀ (z,w )∈ C2, P∆m(z,w ) =P∆m(z−1,w−1).
• The Newton polygon of P∆m is contained in a rectangle [−py,py]× [−px,px], where px
(resp. py) is the number of vertices of G∗ on γx (resp.γy).
Proof. The operator ∆m is symmetric, thus ∆ m(z,w )T = ∆m(z−1,w−1), which implies the
ﬁrst part. For the second part, let us ﬁrst prove that the Newton polygon is contained in a
vertical strip [−py,py]× R. Since P∆m is reciprocal, it is enough to show that the degree of
z in any monomial of P∆m cannot exceed py.
The determinant of ∆m(z,w ) can be expanded as a sum over permutations σ of the vertices
of G1. In this sum, the monomials with highest degree in z come from bijections σ where as
many vertices v as possible are connected to σ(v) with an edge crossing the path ~γy, hence
to a vertex in the fundamental domain on the right of ~γy, and z−1 otherwise. An oriented edge crossing ~γx
gets the extra weight w if it goes from a vertex in one fundamental domain to a vertex in the fundamental
domain above, i.e., on the left of ~γx.
32
having an extra weight z in ∆m(z,w ). However, there are at most py vertices with this
property, since they must be chosen among the py vertices visited by γy.
The fact that the Newton polygon is also contained in a horizontal strip R× [−px,px] follows
from the same argument, by exchanging the role of z and w.
The conﬁnement result for the Newton polygon in the previous lemma is highly dependent on
the homology class of the cyclesγx andγy. If instead we use paths
¯
γx,
¯
γy representing another
basis of the ﬁrst homology group H1(T, Z2), then we obtain that the Newton polygon is
included in another parallelogram. More precisely, suppose that the paths
¯
γx,
¯
γy are oriented
so that [
¯
γx] =a[γx] +b[γy], and [
¯
γy] =c[γx] +d[γy], where M =
(a b
c d
)
∈SL2(Z). Deﬁne also
¯z =zawb, and ¯w =zcwd. Then we can do the same construction as above with the variables
¯z and ¯w across the paths
¯
γy and
¯
γx, to get a new polynomial ¯P∆m(¯z, ¯w). The polynomials
¯P∆m and P∆m are related by the formula:
P∆m(z,w ) = ¯P∆m(zawb,zcwd) = ¯P∆m(¯z, ¯w).
The Newton polygon of P∆m (in the (z,w ) variables) is obtained as the image of that of ¯P∆m
(in the (¯z, ¯w) variables) by the linear map M.
We can apply the previous lemma to ¯P∆m, and get that its Newton polygon is included in a
rectangle. The Newton polygon of P∆m is therefore included in the parallelogram, obtained
as the image by M of that rectangle. In particular, it bounds the width of the Newton
polygon of P∆m between two parallel lines with any rational slope, this width being related
to the number of edges of the minimal paths with a certain homology.
Of particular interest is the case where ( ¯z, ¯w) = (z,w/z ), i.e., where M =
( 1−1
0 1
)
. Indeed,
the horizontal width of the Newton polygon of the polynomial ¯P∆m is directly related to the
degree of P∆m, computed as the sum of the degrees in z and w.
Corollary 20. Let γ be a minimal closed path on G1 such that [γ] =−[γx] + [γy], visiting
p vertices of G1 (and having 2p edges). Then, the Newton polygon of P∆m is contained in a
band delimited by the straight lines: y +x±p = 0. In particular, the highest (resp. lowest)
degree of a monomial of P∆m is not greater than p (resp. not less than −p).
