---
doc_id: arxiv-1602.04574v2
doc_title: "MULTISPECIES TOTALLY ASYMMETRIC ZERO RANGE PROCESS: II. HA T RELATION AND TETRAHEDRON EQUATION"
section_id: sec-008-34-eigenvectors-of-the-3d-r-operator
section_title: "Eigenvectors of the 3D R-operator"
section_number: 3.4
pages: 7-7
source_pdf: arxiv-1602.04574v2.pdf
source_sha256: 8d11e367a3ac9634
toc_source: outline
---
|χ(z)⟩ =
∑
m≥0
χm(z)|m⟩ ∈ F, ⟨χ(z)| =
∑
m≥0
χm(z)⟨m| ∈ F ∗, (3.13)
χm(z) = χm zm, χ ′
m(z) = χ′
m zm, χ m = 1
(q)m
, χ ′
m = (q2)m
(q)m
. (3.14)
Lemma 3.2. ([18, Pro. 4.1]) The constant 3D R-operator has the eigenvectors as
R
(
|χ(x)⟩⊗|χ(xy)⟩⊗|χ(y)⟩
)
= |χ(x)⟩⊗|χ(xy)⟩⊗|χ(y)⟩,
(
⟨χ(x)| ⊗ ⟨χ(xy)| ⊗ ⟨χ(y)|
)
R = ⟨χ(x)| ⊗ ⟨χ(xy)| ⊗ ⟨χ(y)|.
We adapt it to the form applicable to our analysis in the next section.
Lemma 3.3. ∑
i,j
χi(λ)χj (µ)ˆSab
ij (z)|χ( λ
µz )⟩ = χa(λ)χb(µ)|χ( λ
µz )⟩, (3.15)
∑
a,b
χ′
a(λ)χ′
b(µ)⟨χ( λz
µ )|ˆSab
ij (z) = χ′
i(λ)χ′
j (µ)⟨χ( λz
µ )|. (3.16)
Proof. From χi(λ)χj (µ)ˆSab
ij (z) = λaµbχiχj ˆSab
ij ( µz
λ ) and χ′
a(λ)χ′
b(µ)ˆSab
ij (z) = λiµjχ′
aχ′
bˆSab
ij ( λz
µ ), the
proof reduces to the case λ = µ = 1. By the ﬁrst relation in Lemma 3.2 with x = y = 1 we
know χaχbχc = ∑
i,j,k χiχjχkRabc
ijk . Applying ∑
c z−c|c⟩ to this and noting that Rabc
ijk = 0 un-
less ( a + b, b + c) = ( i + j, j + k), we get χaχb|χ(z−1)⟩ = ∑
i,j χiχj
∑
k χkz−kzi−a ∑
c Rabc
ijk |c⟩ =∑
i,j χiχj
∑
k χkz−kˆSba
ji (z)|k⟩ = ∑
i,j χiχj ˆSba
ji (z)|χ(z−1)⟩. The relation (3.16) can be shown simi-
larly. □
