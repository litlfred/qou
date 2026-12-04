---
doc_id: arxiv-1302.6298v3
doc_title: "A Common Structure in PBW Bases of the Nilpotent Subalgebra of Uq(g) and Quantized Algebra of Functions ⋆"
section_id: sec-019-531-a2-case
section_title: "A2 case"
section_number: 5.3.1
pages: 16-17
source_pdf: arxiv-1302.6298v3.pdf
source_sha256: ea50f3161eece08c
toc_source: outline
doc_brief: "A Common Structure in PBW Bases of the Nilpotent Subalgebra of Uq(g) and Quantized Algebra of Functions ⋆ — For a finite-dimensional simple Lie algebra g, let U + q (g) be the positive part of the"
---
5.3.1 A2 case
The q-Serre relations are
e2
1e2− [2]1e1e2e1 +e2e2
1 = 0, e 2
2e1− [2]1e2e1e2 +e1e2
2 = 0,
where [m]1 =⟨m⟩/⟨1⟩. Let b1,b2,b3 be the generator for positive roots:b1 =e2,b2 =e1e2−qe2e1
and b3 = e1. In the notation of Section 2.2, they are the root vectors bi = eβi associated with
the reduced expression w0 = s2s1s2 for 2 = (2, 1, 2). The corresponding positive roots are
(β1,β 2,β 3) = (α2,α 1 +α2,α 1). In particular, b2 = T2(e1). Their commutation relations are
b2b1 =q−1b1b2, b3b1 =b2 +qb1b3, b3b2 =q−1b2b3.
Lemma 2. For ˜Ea,b,c
2 =ba
1bb
2bc
3, we have
˜Ea,b,c
2 ·e1 = ˜Ea,b,c+1
2 ,
˜Ea,b,c
2 ·e2 =qc−b ˜Ea+1,b,c
2 + [c]1 ˜Ea,b+1,c−1
2 ,
e1· ˜Ea,b,c
2 =qa−b ˜Ea,b,c+1
2 + [a]1 ˜Ea−1,b+1,c
2 ,
e2· ˜Ea,b,c
2 = ˜Ea+1,b,c
2 .
Proof. By induction, we have
b3bn
1 =qnbn
1b3 + [n]1bn−1
1 b2, b 3bn
2 =q−nbn
2b3,
bn
3b1 =qnb1bn
3 + [n]1b2bn−1
3 , b n
2b1 =q−nb1bn
2.
The lemma is a direct consequence of these formulae. ■
Set ˜Ea,b,c
1 = χ( ˜Ec,b,a
2 ) = χ(ba
3)χ(bb
2)χ(bc
1) = ba
3b′b
2bc
1, where b′
2 := χ(b2) = e2e1−qe1e2. By
applying χ to the first two relations in Lemma 2, we get
e1· ˜Ea,b,c
1 = ˜Ea+1,b,c
1 , e 2· ˜Ea,b,c
1 =qa−bEa,b,c+1
1 + [a]1 ˜Ea−1,b+1,c
1 . (38)
Thus we find ρi′(ei) =ρi(e3−i). This property is only valid for A2 and not in C2 and G2.
Let us turn to the representations πi ofAq(A2). The elements σi in Definition 1 and σiei are
given by
σ1 =t13, σ 2 =t12t23−qt22t13, σ 1e1 =t23, σ 2e2 =t12t33−qt32t13. (39)
See the exposition at the end of Section 3.3.1 and the remark after Lemma 1.
PBW Bases and Quantized Algebra of Functions 17
From (14) and (19) with αi =µi = 1, we find
π1(σ1) = k1k2, π 1(σ1e1) = a+
1 k2, π 1(σ2) = k2k3, π 1(σ2e2) = a−
1 a+
2 k3 + k1a+
3,
where the notation like k1a+
3 = k⊗ 1⊗ a+ has been used. Since k∈ End(Fq) is invertible, so
is πi(σi) and we may write
π1(ξ1) =λ1a+
1 k−1
1 , π 1(ξ2) =λ2(a−
1 a+
2 k−1
2 + k1k−1
2 a+
3 k−1
3 ),
where λ1 =λ2 = (1−q2)−1. The action of each component on the ket vector |m⟩⟩:=di,m|m⟩∈
Fqi (cf. (32)) takes the form
a+|m⟩⟩=λ−1
i qm
i |m + 1⟩⟩, a−|m⟩⟩= [m]i|m− 1⟩⟩, k|m⟩⟩=qm
i |m⟩⟩, (40)
due to (17). (The formula (40) is valid also forC2 andG2 provided that a+, a−, k are interpreted
as A+, A−, K for i = 2.) Thus one has
π1(ξ1)|a,b,c⟩⟩=|a + 1,b,c⟩⟩, π 1(ξ2)|a,b,c⟩⟩= [a]1|a− 1,b + 1,c⟩⟩+qa−b|a,b,c + 1⟩⟩.
This agrees with (38) thereby proving (37) for i = 1. The other case i = 2 also holds due to the
symmetry π2(ξi) =π1(ξ3−i). Thus Proposition 2 is established for A2.
In terms of the checked intertwiner R in Section 4.2, Theorem 5 implies
Ea,b,c
i =
∑
i,j,k
Rabc
ijkEk,j,i
i′ .
This is valid either for i = 1 or 2 thanks to the middle property in (21). This relation connecting
the PBW bases with the solution of the tetrahedron equation is due to [20].
