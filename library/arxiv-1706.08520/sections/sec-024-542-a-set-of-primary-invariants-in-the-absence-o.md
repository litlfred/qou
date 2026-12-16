---
doc_id: arxiv-1706.08520v1
doc_title: "Typeset in JHEP format IPMU17-0083"
section_id: sec-024-542-a-set-of-primary-invariants-in-the-absence-o
section_title: "A set of primary invariants in the absence of Gram conditions"
section_number: 5.4.2
pages: 49-50
source_pdf: 1706.08520v1.pdf
source_sha256: e54cd4b54826eea8
toc_source: outline
---
WhenI = J, G = O(d)×Sn, and n ≤ d, determining the elements of MO(d)×Sn
n≤d,J =
C[sij]Sn = C[V(n)⊕V(n−1,1)⊕V(n−2,2)]Sn is equivalent to a graph isomorphism problem,
e.g. [68]. As a graph, we taken vertices so thatsij corresponds to an edge between vertices
i and j. Using intuition from the fundamental theorem of symmetric polynomials, [68]
conjectured the following to be a HSOP forC[sij]Sn:
X1 +··· +Xn, ..., X n
1 +··· +Xn
n, (5.39a)
s2
12 +··· +s2
n−1n, ..., sn(n−3)/2+1
12 +··· sn(n−3)/2+1
n−1n , (5.39b)
where we recall Xi ≡ ∑
j⁄=isij. Some evidence for this conjecture is that the Hilbert
series suggests a HSOP of minimal degree has degrees coinciding with the above. The
– 47 –
polynomials in eq. (5.39b) could also serve as a HSOP when theXi have been eliminated by
momentum conservation (i.e. whenI =K and we work withMO(d)×Sn
n≤d+1,K = C[V(n−2,2)]Sn).
The power sum polynomials in eq. (5.39b) are obviouslySn invariant: by construction,
they are invariant under the larger groupSn(n−1)/2 which permutes thesij as the deﬁning
representation.
Having knowledge of a HSOP helps to algorithmically construct the operator basis, see
subsection 5.6. Additionally, in the absence of Gram constraints, the above can serve as a
HSOP for some generalizations discussed below.
