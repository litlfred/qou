---
doc_id: arxiv-2007.08280v4
doc_title: "EXPONENTIAL PERIODS AND O-MINIMALITY"
section_id: sec-018-51-examples-of-integrals
section_title: "Examples of integrals"
section_number: 5.1
pages: 29-30
source_pdf: 2007.08280v4.pdf
source_sha256: c482d3abac6921cb
toc_source: outline
---
Example 5.1. Let G = [1,∞)⊂ C, f = 1
z, ω = dz. Consider
∫
G
e−fω =
∫ ∞
1
e− 1
t dt =
∫ 0
1
−e−s 1
s2 ds.
It does not converge. Note that the image f(G) = (0, 1] is not closed, hence
f : G→ C is not proper. The properness condition in the deﬁnition of a
naive exponential period was added to exclude cases like thi s.
Example 5.2. Once again let G = [1,∞)⊂ C, f = 1
z , but ω = 1
z2 dz. As
in the previous example, the data do not satisfy the deﬁnitio n of a naive
exponential period because f : G→ C is not proper. However, this time
∫
G
e−fω =
∫ ∞
1
e− 1
t
1
t2 dt =−
∫ 0
1
e−s ds
converges. It can be understood as a naive exponential perio d with G′ =
[0, 1], f ′ =z, ω′ = dz.
Example 5.3. Let s∈S1 withℜ(s)> 0. Consider the half ray Gs ={rs|
r≥ 0}, f = z, ω = dz. If s⁄= 1, this data do not satisfy the deﬁnition
of a naive exponential period because f(Gs) = Gs does not have bounded
imaginary part. Nevertheless,∫
Gs
e−f dz =
∫ ∞
0
e−rss dr =−e−rs
⏐⏐⏐
∞
0
= 1
30 JOHAN COMMELIN, PHILIPP HABEGGER, AND ANNETTE HUBER
converges and is obviously an exponential period. Note thatit is independent
of s. Actually, Gs deﬁnes a class in H rd
1 (A1,{0}; Z), see Section 6.1 below,
because its closure in ˜P1 is contained in B◦ = B◦
P1(A1, id). The homology
class is independent of s (ﬁll in the triangle between G1 and Gs, the third
edge is in ∂B ◦). The period integral only depends on the homology class,
hence the independence follows from the abstract theory as w ell. We do
not allow Gs in our deﬁnition of a naive exponential period, but the same
number can be obtained as a naive exponential period for G1. This is a
general feature, see Proposition 10.4. In Deﬁnition 5.4 we w ill introduce the
notion of a generalised naive exponential period which allo ws all Gs.
