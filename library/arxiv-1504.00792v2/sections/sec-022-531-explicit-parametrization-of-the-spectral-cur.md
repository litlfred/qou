---
doc_id: arxiv-1504.00792v2
doc_title: "TheZ-invariant massive Laplacian on isoradial graphs"
section_id: sec-022-531-explicit-parametrization-of-the-spectral-cur
section_title: "Explicit parametrization of the spectral curve"
section_number: 5.3.1
pages: 34-37
source_pdf: arxiv-1504.00792v2.pdf
source_sha256: 349ccc47386dea85
toc_source: outline
---
the amoebaAk, see Lemmas 23 and 27. We show that its complement has a single bounded
component and prove in Proposition 28 that its area is increasing as a function of the elliptic
modulus k.
Figure 11 shows the Newton polygon and the amoeba of the spectral curve of the massive
Laplacian of the graph depicted in Figure 9, for k2 = 0.8.
5.3.1 Explicit parametrization of the spectral curve
Foru in the torus T(k), deﬁne
z(u|k) =
∏
eiα∈γx
(
i
√
k′ sc(uα)
)
=
∏
T train-track in T
(
i
√
k′ sc(uαT )
)vT
,
w(u|k) =
∏
eiα∈γy
(
i
√
k′ sc(uα)
)
=
∏
T train-track in T
(
i
√
k′ sc(uαT )
)−hT
, (32)
where αT is the angle associated to the oriented train-track T , and [T ] = hT [γx] +vT [γy]
is its homology class in H1(T, Z2). There are 2 px (resp. 2py) terms in the product deﬁning
z(u|k) (resp. w(u|k)). Note that for every vertex x of G1, we have z(u|k) = e(x,x+(1,0))(u|k)
34
-15 -10 -5 5 10 15
-15
-10
-5
5
10
15
Figure 11: Left: the Newton polygon of the massive Laplacian of the graph pictured in
Figure 9. Right: the amoeba Ak of its spectral curve Ck, when k2 = 0.8.
and w(u|k) = e(x,x+(0,1))(u|k). Deﬁne ψ(·|k) to be the map:
ψ(·|k) : T(k) → C2
u ↦→ ψ(u|k) = (z(u|k),w (u|k)).
Proposition 21. The map ψ provides a complete parametrization of the spectral curve Ck
of the massive Laplacian. In particular, Ck is an irreducible curve with geometric genus 1.
Proof. For everyu∈ T(k), the function e(·,y)(u) is massive harmonic by Proposition 11; it is
(z(u),w (u))-quasiperiodic, since for every (m,n )∈ Z2 and every vertex x of G1,
e(x+(m,n),y)(u) = e(x+(m,n),x)(u) e(x,y)(u) =z(u)−mw(u)−n e(x,y)(u). (33)
As a consequence, for every u, the function e(·,y)(u) belongs to the kernel of ∆( z(u),w (u)),
and P∆m(z(u),w (u)) = 0.
The image of the application ψ is necessarily an irreducible component of the curve Ck,
corresponding to the zeros of an irreducible factor R ofP∆m. But from the deﬁnition (32) of
z(u), we see that it has order 2 px: it takes the value 0 (and thus any value) 2 px times. This
means for example that the degree of the polynomialR(1,w ) is 2px: indeed, if u1,...,u 2px are
the distinct values of u for which z(u) = 1, then w(u1),...,w (u2px) are the roots of R(1,w ).
But this degree is not greater than the height of the Newton polygon of R. Applying the
same argument to w(u), which has order 2py, we get that the smallest rectangle containing
the Newton polygon of R has height (resp. width) 2 px (resp. 2py). But if R is not reduced
35
to a monomial, then the Newton polygon of P∆m has width strictly larger than the one of R
and doesn’t ﬁt in a 2py× 2px rectangle, which is in contradiction with Lemma 19. Therefore
R and P∆m deﬁne the same curve in C2 and ψ parametrizes the whole spectral curve.
The application ψ is a birational map between T(k) and the spectral curve Ck. The torus
T(k) is thus the normalization of Ck, and these curves have the same geometric genus, equal
to 1.
The proof of Proposition 21 shows that the bound on the width and height of the Newton
polygon obtained in Lemma 19 is tight, and that the extension to other families of closed
paths allows one to completely reconstruct the Newton polygon of P∆m(k), as the intersection
of bands contained between lines ay−bx±p = 0.
The explicit parametrization ψ of the spectral curve Ck allows to show that it is maximal,
meaning that its real locus has the largest possible number of components, given by the
geometric genus of the curve plus 1. In our case, it is 1 + 1 = 2.
Lemma 22. The real locus of the spectral curveCk is the image by ψ of R/4KZ +{0, 2iK′};
it thus has two components, and the spectral curve is maximal. The connected component
with ordinate 0 is unbounded; the other one is bounded away from 0 and inﬁnity.
Proof. Since the number of factors in the products deﬁning z(u) and w(u) is even, and since
sc(u) = sc(u), the map ψ commutes with complex conjugation. As a consequence, the real
locus ofCk is the image byψ of the points of the torus T(k) invariant by complex conjugation:
this is exactly R/4KZ +{0, 2iK′}. The connected component with ordinate 0 is unbounded,
since it contains the zeros and poles of z(u) and w(u). On the other one, z(u) and w(u) are
bounded away from 0 and ∞.
The parametrization ψ also has consequences on the geometry of the amoeba Ak.
Lemma 23. For every train-track T of G1, the amoeba Ak has two tentacles, which are
symmetric with respect to the origin; their asymptote is orthogonal to the vector of coordinates
(hT,vT ) of the homology class [T ]. Moreover, every tentacle (counted with multiplicity) arises
from a train-track T of G1.
Proof. From the deﬁnition of the parametrization ψ, all the zeroes/poles of z(u) and w(u)
correspond to parameters of the train-tracks. Let T be a train-track. Choose an orientation,
ﬁxing the parameter αT∈ R/4KZ and the sign of the homology ( hT,vT ). When u is close
to αT , there are some non-zero constants c1 and c2 such that
z(u) =c1(u−αT )−vT (1 +o(1)), w (u) =c2(u−αT )hT (1 +o(1)),
so that log|z(u)| and log|w(u)| go to±∞ and
hT log|z(u)| +vT log|w(u)| =hT log|c1| +vT log|c2| +o(1),
which means exactly that for u close to αT , the unbounded component of the boundary has
an asymptote with a normal (hT,vT ).
36
Remark 24. Using Lemma 23 and the duality between the amoeba and the Newton polygon
mentioned in the beginning of Section 5.3, we know that the Newton polygon of P∆m(k) is
the only convex polygon centered at the origin whose boundary consists of the lattice vectors
representing the homology classes of all the oriented train-tracks of the graph G1, in cyclic
order. In particular, every vector comes with its opposite, corresponding to the same train-
track with reverse orientation. For example, the Newton polygon of Figure 11 (right) is
obtained from the homology classes of the train-tracks pictured in Figure 9 (top right).
