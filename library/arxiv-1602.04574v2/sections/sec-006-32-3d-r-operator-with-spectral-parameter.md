---
doc_id: arxiv-1602.04574v2
doc_title: "MULTISPECIES TOTALLY ASYMMETRIC ZERO RANGE PROCESS: II. HA T RELATION AND TETRAHEDRON EQUATION"
section_id: sec-006-32-3d-r-operator-with-spectral-parameter
section_title: "3D R-operator with spectral parameter"
section_number: 3.2
pages: 5-6
source_pdf: arxiv-1602.04574v2.pdf
source_sha256: 8d11e367a3ac9634
toc_source: outline
---
ij (z), ˆSab
ij (z) ∈ Aq de-
pending on the spectral parameter z by6
ˆRab
ij (z) = ˆSba
ji (z−1) = δa+b
i+j zj−b ∑
λ+µ=b
(−1)λqλ+µ2−ib
( i
µ
)
q2
( j
λ
)
q2
(a−)µ(a+)j−λki+λ−µ (3.3)
for a, b, i, j ∈ Z≥0. The sum extends over λ ∈ [0, j], µ ∈ [0, i] such that λ + µ = b, and
( m
j
)
q =
(q)m
(q)j (q)m−j
is the q-binomial coeﬃcient. We depict them as 3D vertices as follows:
ˆRab
ij (z) = ✛
✻
q
i
b
j
a
ˆSab
ij (z) = ✛
✻
q
i
b
j
a
(3.4)
The blue and green arrows are to be understood as the operators in Aq which act either on F or
F ∗. The two colors are used to distinguish ˆRab
ij (z) and ˆSab
ij (z). Although they are simply related
6 Likewise for F , we do not bother to write Aq[z, z − 1] etc. in this paper.
6 ATSUO KUNIBA, SHOUYA MARUYAMA, AND MASATO OKADO
by the interchange ( a, i, z) ↔ (b, j, z−1), keeping the both will turn out to be useful in our working
below. The z-dependence not exhibited in the diagrams will be speciﬁed whenever necessary.
By a direct calculation we ﬁnd
ˆRab
ij (z)|k⟩ = zj−b ∑
c
Rabc
ijk |c⟩, ⟨c| ˆRab
ij (z) = zj−b ∑
k
(q2)c
(q2)k
Rabc
ijk ⟨k|, (3.5)
ˆSab
ij (z)|k⟩ = zj−b ∑
c
Rbac
jik |c⟩, ⟨c|ˆSab
ij (z) = zj−b ∑
k
(q2)c
(q2)k
Rbac
jik ⟨k|. (3.6)
Here and in what follows, the sum like ∑
c means ∑
c∈Z≥0
unless otherwise stated. The coeﬃcient
Rabc
ijk is given by
Rabc
ijk = δa+b
i+j δb+c
j+k
∑
λ+µ=b
(−1)λqi(c−j)+(k+1)λ+µ(µ−k) (q2)c+µ
(q2)c
( i
µ
)
q2
( j
λ
)
q2
∈ Z[q] (3.7)
with the sum taken under the same condition as (3.3). Based on ˆRab
ij (z), ˆSab
ij (z) we introduce
R(z)|i, j, k⟩ =
∑
a,b
|a⟩ ⊗ |b⟩ ⊗ ˆRab
ij (z)|k⟩ =
∑
a,b,c
zj−bRabc
ijk |a, b, c⟩,
S(z)|i, j, k⟩ =
∑
a,b
|a⟩ ⊗ |b⟩ ⊗ ˆSab
ij (z)|k⟩ =
∑
a,b,c
zj−bRbac
jik |a, b, c⟩,
where |i, j, k⟩ = |i⟩ ⊗ |j⟩ ⊗ |k⟩ etc. We call R(z), S(z) ∈ End(F ⊗3) the 3D R-operators. Naturally
they are depicted by the corresponding diagrams in (3.4) with no spe ciﬁcation of the values a, b, i, j.
Set ⟨i, j, k| = ⟨i|⊗⟨j|⊗⟨k| similarly. Then the right action of R(z) on F ∗ is deﬁned as ⟨a, b, c|R(z) =∑
i,j,k zj−bRijk
abc⟨i, j, k| to be compatible with ( ⟨a, b, c|R(z))|i, j, k⟩ = ⟨a, b, c|(R(z)|i, j, k⟩) and the
rightmost relation in (3.10). We denote the constant 3D R-operator by 7
R = R(1).
The full 3D R-operators depending on the spectral parameter are recovere d from it by
R(z)123 = z−h2R123zh2 = zh1R123z−h1, S(z)123 = z−h2R213zh2 = zh1R213z−h1 (3.8)
in terms of the h acting on F and F ∗ by h|m⟩ = m|m⟩ and ⟨m|h = ⟨m|m. The indices 1 , 2, 3
specify the copies of F in
1
F ⊗
2
F ⊗
3
F on which these operators operators act.
