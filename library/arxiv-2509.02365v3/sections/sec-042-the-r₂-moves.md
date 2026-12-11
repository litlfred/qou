---
doc_id: arxiv-2509.02365v3
doc_title: "A quantization of the SL 2 ( C ) Chern-Simons invariant of tangle exteriors"
section_id: sec-042-the-r₂-moves
section_title: "The R₂ moves"
section_number: null
pages: 64-65
source_pdf: 2509.02365v3.pdf
source_sha256: a6ec49b1d8cc3b2e
toc_source: outline
doc_brief: "A quantization of the SL 2 ( C ) Chern-Simons invariant of tangle exteriors — We deﬁne a sequence of invariants Zψ N of tangles with ﬂat sl2 connections (i.e."
---
Recall the diagram Ra
2 of Figure 7. Our goal is to show that, for any admissible coloring (ρ, u) of
Ra
2 and any log-decoration µ,
Zψ
N(Ra
2, ρ, u, µ) = id .
This will also show Zψ
N

Rb
2

= id because the right inverse of a square matrix is also a left inverse.
Any shadow coloring of Ra
2 is as below:
(9.1)
(g2, [v2])
(g−1
1 g2g1, [v2g1])
(g1, [v1])
(g1, [v1])
(g2, [v2])
(g1, [v1])
u
g1u
g1u
g−1
1 g2g1u
g2g1u
We can compute the segment parameters using equation (2.9). Label them as
b2
b1
b4
b3
b2
b1
Assume that the crossing is not pinched; the pinched case follows by taking a limit. Write µ1, µ2
for the log-meridian of the top and bottom strands, respectively. Choosing logarithms βi of the
9. Zψ
N is a model
64
segment parameters, the operator Z = Zψ
N(Ra
2, ρ, µ, u) has
Z(|β1⟩⊗|β2⟩) =
1
N 2
N−1
X
n3,n4=0
φ(β4 + n4 −β1) φ(β2 −β3 −n3 + µ2 −µ1)
φ(β4 −β3 + n4 −n3 + µ2) eφ(β2 −β1 −µ1)
× ωµ1(β3+n3−β1)+µ2(β2−β4−n4)−µ1µ2
× eφ(−β5 + β6 −µ1) φ(−β3 −n3 + β4 + n4 + µ2)
eφ(−β5 + β4 + n4) eφ(−β3 −n3 + β6 + µ2 −µ1)
× ωµ2(β4+n4−β6)+µ1(β5−β3−n3)+µ1µ2 |β5⟩⊗|β6⟩
where β5 is the logarithm of b1 associated to the outgoing segment and similarly for β6. Note that
β5 ≡β1, β6 ≡β1 (mod NZ). After applying the obvious cancellations we have
Z(|β1⟩⊗|β2⟩) =
1
N 2
φ(β6 −β5 −µ1)
eφ(β2 −β1 −µ1)
N−1
X
n3=0
φ(β2 −β3 −n3 + µ2 −µ1)
eφ(β6 −β3 −n3 + µ2 −µ1)
×
N−1
X
n4=0
φ(β4 −β1 + n4)
eφ(β4 −β5 + n4) |β5⟩⊗|β6⟩
Applying equation (A.12) twice and using equation (5.11) gives
Z(|β1⟩⊗|β2⟩) = eφ(β6 −β5 −µ1)
eφ(β2 −β1 −µ1)δN(β6 −β2) δN(β5 −β1)
× (1 −b2m2/b3m1)(β6−β2)/N(1 −b4/b1)(β5−β1)/N |β5⟩⊗|β6⟩
In particular if n1, n2 ∈{0, . . . , N −1} we have
⟨β1 + n1| ⊗⟨β2 + n2| Z(|β1⟩⊗|β2⟩) =
(
1
n1 = n2 = 0
0
otherwise
which shows that Z is the identity operator as claimed.
