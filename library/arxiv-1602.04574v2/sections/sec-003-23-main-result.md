---
doc_id: arxiv-1602.04574v2
doc_title: "MULTISPECIES TOTALLY ASYMMETRIC ZERO RANGE PROCESS: II. HA T RELATION AND TETRAHEDRON EQUATION"
section_id: sec-003-23-main-result
section_title: "Main result"
section_number: 2.3
pages: 4-5
source_pdf: arxiv-1602.04574v2.pdf
source_sha256: 8d11e367a3ac9634
toc_source: outline
---
Theorem 2.3 (Hat relation) . For any α, β ∈ (Z≥0)n, the operators (2.6) satisfy
∑
γ,δ
hα,β
γ,δ XγXδ = ˆXαXβ − Xα ˆXβ,
where the sum extends over all the n-TAZRP local states γ, δ ∈ (Z≥0)n.
The left hand side is a ﬁnite sum due to (2.2). The proof will be achieved in the end of Section
5, where a Baxterization, i.e., spectral parameter dependent gen eralization (5.11) is obtained.
Corollary 2.4. The steady state probability of the n-TAZRP is expressed as
P(σ1, . . . , σL) = Tr(Xσ1 · · ·XσL ),
where the trace is taken over F ⊗n(n−1)/2.
4 In this paper we do not bother to write F ⊗ n(n− 1)/ 2[z, z − 1] etc.
5 W e shall never abbreviate Xα (z) to Xα , so the latter always means Xα (1).
MULTISPECIES TAZRP II 5
Proof. The convergence of the trace is guaranteed by the argument aft er [Part I, Th.5.8]. Thus we
are left to show HTAZRP
∑
σ =(σ1,...,σL)∈S(m) Tr(Xσ1 · · ·XσL )|σ ⟩ = 0. The left hand side is equal to
∑
i∈ZL
∑
σ ∈S(m)
∑
σ′
i,σ′
i+1
Tr(· · · XσiXσi+1 · · · )h
σ′
i,σ′
i+1
σi,σi+1 | . . . , σ′
i, σ′
i+1, . . .⟩
=
∑
σ ∈S(m)
∑
i∈ZL
Tr(· · · (hXX )σi,σi+1 · · ·)| . . . , σi, σi+1, . . .⟩,
where ( hXX )α,β denotes the left hand side of the hat relation in Theorem 2.3. After r eplacing it
with the right hand side, the sum ∑
i∈ZL vanishes thanks to the cyclicity of the trace. □
Example 2.5. For the 2-TAZRP on length 3 chain in the sector S(2, 1), we have
P(10, 10, 01) = Tr(X1,0X1,0X0,1) =
∑
i,j,k≥0
Tr
(
(a+)ik(a+)jk(a+)ka−)
= 1,
P(00, 20, 01) = Tr(X0,0X2,0X0,1) =
∑
i,j,k≥0
Tr
(
(a+)i(a+)j k(a+)ka−)
= 2,
reproducing the coeﬃcients of |1, 1, 2⟩ and |∅, 11, 2⟩ in |ξ3(2, 1)⟩ in [Part I, Ex. 2.1], respectively.
In the following sections, we will identify the operator Xα(z) (2.7) as a piece of the layer to
layer transfer matrix in a 3D system as in (5.3).
