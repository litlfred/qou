---
doc_id: arxiv-1504.00792v2
doc_title: "TheZ-invariant massive Laplacian on isoradial graphs"
section_id: sec-036-643-z-invariance-of-the-rooted-spanning-forests
section_title: "Z-invariance of the rooted spanning forests model"
section_number: 6.4.3
pages: 58-59
source_pdf: arxiv-1504.00792v2.pdf
source_sha256: 349ccc47386dea85
toc_source: outline
---
The next theorem proves that, with the choice of conductances and masses of Equations (11)
and (12), the rooted spanning forest model is Z-invariant.
Theorem 41. Let k ∈ [0, 1). Suppose that conductances assigned to edges, and masses
assigned to vertices are given by Equations (11) and (12). Then, the model of rooted spanning
forests is Z-invariant with constant C(k) =k′ sc(θ1) sc(θ2) sc(θ3).
Remark 42. We conjecture that the conductances and masses from Equations (11) and (12)
provide a complete parametrization of the Yang-Baxter equations of rooted spanning forests.
Remark 43. In the actual state of knowledge, Z-invariance does not provide a way of ﬁnding
local expressions, but it gives a framework for choosing the parameters of the model. In some
cases (not including ours), there are some elements in that direction though in the work by
[ABS03] through the link between 3-dimensional consistency of some classes of equations on
isoradial graphs, and existence of solutions of these equations with a product structure.
58
Proof. Let us ﬁrst suppose thatZ-invariance is proved and compute the constant C(k). From
Equations (49) and (50), we know that C(k) = ∑3
𝓁=1ρ(θ𝓁) +m2(x0). Using Equation (71),
we deduce that C(k) =k′∏3
𝓁=1 sc(θ𝓁).
Using Remark 39, proving Z-invariance is equivalent to proving invariance of the probabil-
ity measure under star-triangle transformations. Using the transfer-impedance theorem 33
[BP93] it suﬃces to show that the Green functions Gm
G∆(x,y ) and Gm
GY(x,y ) are equal on all
common vertices (that is diﬀerent than x0). Let us ﬁx x, then Gm
G∆(x,·) is harmonic every-
where except at x. By Proposition 8, there is a unique way of extending Gm
G∆(x,·) to GY in
such a way that its massive Laplacian takes the same value at every vertices other than x0,
and is equal to 0 at x0. This new function is massive harmonic everywhere except at x, it is
thus equal to Gm
GY(x,·). By construction it is equal to Gm
G∆(x,·) on all common vertices thus
concluding the proof.
