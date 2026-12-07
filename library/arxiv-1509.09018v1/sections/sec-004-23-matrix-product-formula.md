---
doc_id: arxiv-1509.09018v1
doc_title: "MULTISPECIES TASEP AND THE TETRAHEDRON EQUATION"
section_id: sec-004-23-matrix-product-formula
section_title: "Matrix product formula"
section_number: 2.3
pages: 3-4
source_pdf: arxiv-1509.09018v1.pdf
source_sha256: bc43f190e332f638
toc_source: outline
---
| ¯P (m)⟩ =
∑
σ ∈S(m)
P(σ )|σ⟩ (2.3)
and postulate that the steady state probability P(σ ) is expressed in the matrix product form
P(σ1, . . . , σ L) = Tr(Xσ 1··· Xσ L ) (2.4)
in terms of some operators X0, . . . , X n. Introduce the notations for the matrix elements of the
local Markov matrix (2.2) and the associated product of Xi’s as
h|α, β⟩ =
∑
γ,δ
hγ,δ
α,β |γ, δ⟩, (hXX )α,β :=
∑
γ,δ
hα,β
γ,δ Xγ Xδ. (2.5)
4 ATSUO KUNIBA, SHOUYA MARUYAMA, AND MASATO OKADO
Then we have
H| ¯P (m)⟩ =
∑
i∈ZL
∑
σ ∈S(m)
P(. . . , σ i, σ i+1, . . . )hi,i +1| . . . , σ i, σ i+1, . . . ⟩
=
∑
i∈ZL
∑
σ ∈S(m)
∑
σ ′
i,σ ′
i+1
Tr(··· Xσ iXσ i+1··· )h
σ ′
i,σ ′
i+1
σ i,σ i+1| . . . , σ ′
i, σ ′
i+1, . . . ⟩
=
∑
σ ∈S(m)
∑
i∈ZL
Tr(··· (hXX )σ i,σ i+1··· )| . . . , σ i, σ i+1, . . . ⟩.
Therefore if there are another set of operators ˆX0, . . . , ˆXn obeying the hat relation
(hXX )α,β = Xα ˆXβ− ˆXα Xβ , (2.6)
the vector (2.3) satisﬁes H| ¯P (m)⟩ = 0 thanks to the cyclicity of the trace (cf. [4]). Then (2.4), if
ﬁnite, must coincide with the actual steady state probability up to a n overall normalization due
to the uniqueness of the steady state. Note on the other hand th at ˆXi satisfying the hat relation
with a given Xi is not unique. For instance ˆXi→ ˆXi + cXi leaves (2.6) unchanged.
