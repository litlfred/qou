---
doc_id: bar-natan-1995-vassiliev
doc_title: "On the Vassiliev knot invariants"
section_id: sec-034-kontsevichs-integral-invariants-page-38
section_title: "Kontsevich’s integral invariants (page 38)"
section_number: null
pages: 38-38
source_pdf: bar-natan-1995-vassiliev.pdf
source_sha256: 16c9299481b99ed1
toc_source: inferred
doc_brief: "On the Vassiliev knot invariants — The theory of knot invariants of ﬁnite type (Vassiliev invariants) is described."
---
A
B
C
Figure 16.
Thickening full lines. A shows how to thicken dashed-full vertices, in B the
resulting surface is a punctured sphere with three holes while in C it is a punctured torus. In
all cases a dotted line represents an ‘open end’ of the surface.
6.3.1. Chord diagrams in the N dimensional representation of so(N). For a start, let us
consider only chord diagrams. Let Λ1 be the deﬁning representation of so(N) for some N,
and let t be given by matrix trace in that representation12,
t(a, b) = trΛ1(a)Λ1(b).
The basic building block of chord diagrams is the tensor
T αγ
βδ = rα
bβ(t−1)abrγ
aδ =
α
β
δ
γ ∈((Λ1)∗)⊗2 ⊗(Λ1)⊗2,
where α and γ run over a basis of (Λ1)∗, β and δ run over a basis of Λ1, a and b run over
a basis of so(N), and rα
bβ and (t−1)ab are the tensors considered in section 2.4, expressed in
coordinates.
A convenient choice of generators for so(N) are the N × N matrices Mij (i < j), given by
(Mij)αβ = δiαδjβ −δiβδjα.
That is, the ij entry of Mij is +1, the ji entry of Mij is −1, and all other entries of Mij are
zero. The invariant bilinear form that we pick on so(N) is the matrix trace in the deﬁning
representation, and so
t(ij)(kl)
def
= tr (MijMkl) = −2δikδjl.
Inverting the N(N−1)
2
× N(N−1)
2
matrix t(ij)(kl) we get
(t−1)(ij)(kl) = −1
2δikδjl,
(27)
and so
T αγ
βδ =
X
i<j;k<l
(t−1)(ij)(kl)(Mij)αβ(Mij)γδ.
(28)
Using (27) and some algebraic manipulations we can simplify (28), and then represent it
by a diagram:
(28) = 1
2(δαδδβγ −δαγδβδ) = 1
2
α
β
δ
γ −
α
β
δ
γ

.
(29)
The last thing to note is that T (k disjoint circles) = Nk.
These rules are suﬃcient to
compute T (D) for any chord diagram D.
Example 6.16.
→1
4
−1
2
+ 1
4
→N
4 −N
2 + N2
4 = N(N −1)
4
.
12In a simple Lie algebra, an invariant metric is always a multiple of the Killing form. It is easy to check
that if t →κt, then T (D) →κ−deg DT (D), and so our choice of t is as good as any other choice.
38
