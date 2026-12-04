---
doc_id: arxiv-1302.6298v3
doc_title: "A Common Structure in PBW Bases of the Nilpotent Subalgebra of Uq(g) and Quantized Algebra of Functions ⋆"
section_id: sec-017-52-proof-of-theorem-5-for-rank-2-cases
section_title: "Proof of Theorem 5 for rank 2 cases"
section_number: 5.2
pages: 14-16
source_pdf: arxiv-1302.6298v3.pdf
source_sha256: ea50f3161eece08c
toc_source: outline
doc_brief: "A Common Structure in PBW Bases of the Nilpotent Subalgebra of Uq(g) and Quantized Algebra of Functions ⋆ — For a finite-dimensional simple Lie algebra g, let U + q (g) be the positive part of the"
---
In the rank 2 cases, there are two reduced expressions si1··· sil for the longest element of the
Weyl group. Denote the associated sequences i = (i1,...,i l) by 1, 2 and set 1′ = 2, 2′ = 1.
Concretely, we take them as
A2 : 1 = (1, 2, 1), 2 = (2, 1, 2), (q1,q 2) = (q,q ),
C2 : 1 = (1, 2, 1, 2), 2 = (2, 1, 2, 1), (q1,q 2) =
(
q,q 2)
,
G2 : 1 = (1, 2, 1, 2, 1, 2), 2 = (2, 1, 2, 1, 2, 1), (q1,q 2) =
(
q,q 3)
,
where qi defined after (4) is also recalled. In order to simplify the formulae in Section 5.3, we
use the PBW bases and the Fock states in yet another normalization as follows:
˜EA
i := ([a1]i1!··· [al]il!)EA
i =ea1
β1··· eal
βl
,
|A⟩⟩:=di1,a1··· dil,al|A⟩, d i,a =q−a(a−1)/2
i λa
i, λ i =
(
1−q2
i
)−1, (32)
where A = (a1,...,a l). See after (4) for the symbol [ a]i!. eβr is defined in (5). Accordingly we
introduce the matrix elements ˜γA
B and ˜ΦA
B by
˜EA
i =
∑
B
˜γA
B ˜EB
i′, Φ|B⟩⟩=
∑
A
˜ΦA
B|A⟩⟩, i = 1, 2.
PBW Bases and Quantized Algebra of Functions 15
It follows that γA
B = ˜γA
B
l∏
k=1
([bk]ik!/[ak]ik!) and ΦA
B = ˜ΦA
B
l∏
k=1
(dik,ak/dik,bk) for B = (b1,...,b l).
On the other hand, we know ΦA
B = ΦB
A
l∏
k=1
((q2
ik)bk/(q2
ik)ak) from (21), (25) and (30). Due to the
identity (q2
i )mdi,m = [m]i!, the assertion γA
B = ΦA
B of Theorem 5 is equivalent to
˜γA
B = ˜ΦB
A. (33)
Let ρi(x) = (ρi(x)AB) be the matrix for the left multiplication of x∈U +
q (g):
x· ˜EA
i =
∑
B
˜EB
i ρi(x)BA. (34)
Let further πi(g) = (πi(g)AB) be the representation matrix of g∈Aq(g):
πi(g)|A⟩⟩=
∑
B
|B⟩⟩πi(g)BA. (35)
The following element in the right quotient ring Aq(g)S will play a key role in our proof.
ξi =λi(σiei)/σi, i = 1, 2. (36)
See Definition 1 for σi and (39), (41), (42) for the concrete forms in rank 2 cases. In Section 5.3
we will check the following statement case by case.
Proposition 2. For g of rank 2, πi(σi) is invertible and the following equality is valid:
ρi(ei)AB =πi(ξi)AB, i = 1, 2, (37)
where the right-hand side means λiπi(σiei)πi(σi)−1.
Proof of Theorem 5 for rank 2 case. We write the both sides of (37) as Mi
AB and the one
for i′ instead of i as M′i
AB. From
∑
B,C
˜EC
i′M′i
CB ˜γA
B =ei
∑
B
˜EB
i′ ˜γA
B =ei ˜EA
i =
∑
B
˜EB
i Mi
BA =
∑
B,C
˜EC
i′ ˜γB
CMi
BA
we have ∑
BM′i
CB ˜γA
B = ∑
B ˜γB
CMi
BA. On the other hand, the action of the two sides of (31)
with g =ξi and j = i′ are calculated as
πi′(ξi)◦ Φ|A⟩⟩=πi′(ξi)
∑
B
|B⟩⟩˜ΦB
A =
∑
B,C
|C⟩⟩M′i
CB ˜ΦB
A
and
Φ◦πi(ξi)|A⟩⟩= Φ
∑
B
|B⟩⟩Mi
BA =
∑
B,C
|C⟩⟩˜ΦC
BMi
BA.
Hence∑
BM′i
CB ˜ΦB
A =∑
B ˜ΦC
BMi
BA. Thus ˜γA
B and ˜ΦB
A satisfy the same relation. Moreover the
maps πi and ρi are both homomorphism, i.e., πi(gh) = πi(g)πi(h) and ρi(xy) = ρi(x)ρi(y). We
know that Φ is the intertwiner of the irreducible Aq(g) modules and (33) obviously holds as
1 = 1 at A =B = (0,..., 0). Thus it is valid for arbitrary A and B. ■
Conjecture 1. The equality (37) is valid for any g.
16 A. Kuniba, M. Okado and Y. Yamada
