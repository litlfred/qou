---
doc_id: arxiv-1504.00792v2
doc_title: "TheZ-invariant massive Laplacian on isoradial graphs"
section_id: sec-023-532-spectral-curve-of-the-massive-laplacian-and
section_title: "Spectral curve of the massive Laplacian and genus 1 Harnack curves"
section_number: 5.3.2
pages: 37-38
source_pdf: arxiv-1504.00792v2.pdf
source_sha256: 349ccc47386dea85
toc_source: outline
---
A curve deﬁned as the zero set of a 2-variables complex polynomial with real coeﬃcients, is
said to be Harnack if it is maximal, and if only one of its real connected components meets
the coordinate axes (including the line at inﬁnity), and the intersections with diﬀerent axes
lie on disjoint arcs of that component [Vir02]. We now prove that the spectral curve Ck of
the massive Laplacian is Harnack and that every symmetric, genus 1 Harnack curve arises in
this way.
Theorem 25. The spectral curveCk of the massive Laplacian ∆m(k) is a Harnack curve.
Proof. The curveCk is maximal, by Lemma 22. To prove that it is Harnack it suﬃces to check,
by Theorem 10 of [Bru14], that when u runs through R/4KZ, (z(u),w (u)) visits the axes in
the right order, namely that when u increases, the slopes of the asymptotes of the tentacles
of the amoebaAk are also increasing in the counterclockwise order. But, by Lemma 23, the
slope of an asymptote at u = α is orthogonal to the homology class of a train-track with
angleα. Since the homology classes of the train-tracks and the angles associated to them are
in the same cyclic order, the property is thus satisﬁed.
Theorem 26. Every genus 1 Harnack curve with (z,w )↔ (z−1,w−1) symmetry arises as
the spectral curve of the characteristic polynomial of the massive Laplacian ∆m(k) on some
periodic isoradial graph for some k∈ (0, 1).
Proof. LetC be a Harnack curve with geometric genus 1 and (z,w )↔ (z−1,w−1) symmetry.
SinceC is a genus 1 maximal real curve, it can be parametrized by a torus of pure imaginary
modulus [Nat90, p. 59]. This torus, after maybe a dilation, is a T(k), for some k∈ (0, 1). Let
ψ be the birational map from T(k) toC. The symmetry ( z,w )↔ (z−1,w−1) preserves each
of the two components of the real locus of C, with their orientation. It is thus conjugated by
ψ to a real translation u↦→u +u0 on T(k). But since it is a non-trivial involution, then u0
is equal to 2K, the horizontal half-period of the torus T(k).
Let us denote by α1,...,α 2𝓁 the values of u∈ R/4KZ corresponding to a pole or a zero
of z(u) or w(u), ordered cyclically. For j∈{ 1,...,𝓁 }, denote by aj (resp. bj) the order of
αj in z(u) (resp. w(u)). Because of the symmetry of the curve, we have αj+𝓁 = αj, aj+𝓁 =
−aj,bj+𝓁 =−bj. Moreover,∑𝓁
j=1aj and∑𝓁
j=1bj are even.
37
Knowing the zeros and poles of z(u) is enough to reconstruct the whole function: z(u) and∏𝓁
j=1 sc(u−αj)aj are meromorphic functions on T(k) and have the same zeros and poles,
with the same multiplicities. Therefore they are equal up to a multiplicative constant. The
constant is determined by the symmetry z(u + 2K) =z(u)−1 and the identity (51) for sc; we
obtain
z(u) =
𝓁∏
i=1
(
i
√
k′ sc(u−αj)
)aj
.
The same argument for w(u) yields:
w(u) =
𝓁∏
i=1
(
i
√
k′ sc(u−αj)
)bj
.
We now want to construct a periodic isoradial graph G (or equivalently an isoradial graph G1
on the torus), on which the spectral curve of the massive Laplacian is C. First we construct
the graph of train-tracks G⋄
1
∗, as explained in Section 5.1, by drawing on the torus for every
j∈{ 1,...,𝓁 } a self-avoiding cycle with homology class (bj,−aj), such that the total number
of intersections is minimal. The arrangement of the train-tracks is not unique, but because of
3-dimensional consistency (Section 3.2), all of them should yield the same result. The graph
G⋄
1
∗ determines the graph structure of G1 once we decide which is the primal and the dual
graph. Now remains to determine the embedding, i.e., to attribute to every train-track a
direction for the common sides of the rhombi on the train-track.
Every value of αj corresponds to a tentacle of the amoeba of C, with an asymptotic slope
given by (aj,bj). Since the curve C is Harnack, the slopes of the tentacles are in the same
cyclic order as the αj. This implies that if we associate to every oriented train-track Tj with
homology (bj,−aj), the unit vectoreiαj, we can place a rhombus with the correct orientation
at each intersection of two train-tracks, so that we get a proper isoradial embedding of the
graph G. According to Proposition 21, the spectral curve of the massive Laplacian on G for
the value of k chosen above, is also parametrized by u↦→ (z(u),w (u)), and is therefore equal
toC.
