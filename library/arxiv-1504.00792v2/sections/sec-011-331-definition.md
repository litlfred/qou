---
doc_id: arxiv-1504.00792v2
doc_title: "TheZ-invariant massive Laplacian on isoradial graphs"
section_id: sec-011-331-definition
section_title: "Definition"
section_number: 3.3.1
pages: 17-18
source_pdf: arxiv-1504.00792v2.pdf
source_sha256: 349ccc47386dea85
toc_source: outline
---
Deﬁnition 3.3. The discretek-massive exponential function or simply massive exponential
function, denoted e(·,·)(·|k), is a function from V⋄× V⋄× C to C. Consider a pair of vertices
x,y of G⋄, and an edge-path x = x1,...,x n = y of the diamond-graph G⋄ from x to y; let
eiαj be the vector corresponding to the edge xjxj+1, see Figure 7. Then e(x,y)(·|k) is deﬁned
inductively along the edges of the path as follows. For every u∈ C,
e(xj,xj+1)(u|k) =i
√
k′ sc(uαj|k), e(x,y)(u|k) =
n−1∏
j=1
e(xj,xj+1)(u|k), (15)
where uα = u−α
2 , and recall that αj =αj 2K
π .
Note that whenk = 0, one recovers the discrete exponential function of [Mer04], see also [Ken02]
after the change of variable z =eiu.
xj+1
xj
xj+1
xj
ei¯αjei¯αj
y y
x x
Figure 7: Examples of paths of G⋄ from x to y used to compute the discrete massive expo-
nential function e(x,y)(·|k). The path on the right is minimal, whereas the one on the left is
not.
Lemma 9. The discrete k-massive exponential function is well deﬁned, that is, for every
pair of vertices x,y of G⋄, and for every u∈ C, e(x,y)(u|k) is independent of the choice of
edge-path fromx to y.
Proof. If (x,y ) is an edge of G⋄ corresponding to a vectoreiα, then the edge (y,x ) corresponds
to the vector eiα+π =eiα+2K. Observing that uα+2K =uα−K, we deduce by (51):
e(y,x)(u|k) =i
√
k′ sc(uα+2K|k) =i
√
k′× −1
k′ sc(uα|k) = e(x,y)(u|k)−1.
17
This implies that the product of the local factors around any rhombus is equal to 1. Indeed,
the contribution of a side of the rhombus comes with its inverse, which is the contribution of
the opposite side. Therefore, the product of every closed path in G⋄ is equal to 1.
Remark 10. A consequence of Deﬁnition 3.3 and Lemma 9 is that the zeros (resp. poles) of
e(x,y)(·|k) are encoded by the steps of a minimal path from x toy. Speciﬁcally, if the steps of
a minimal path fromx toy are{eiα𝓁}𝓁, then the zeros (resp. poles) are{α𝓁}𝓁 and{α𝓁+4iK′}𝓁
(resp.{α𝓁 + 2K}𝓁 and{α𝓁 + 2K + 4iK′}𝓁).
The construction of a discrete massive harmonic function from a starting point, by successive
multiplication by local factors along any path is called adiscrete zero curvature representation
of the solutions of the equation ∆m(k)f = 0, see [BS08, Chapter 6] for analogous constructions.
This property, together with 3-dimensional consistency proved in Proposition 8, means that
the massive Laplacian ∆m(k) is discrete integrable.
