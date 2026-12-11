---
doc_id: arxiv-1506.04490v3
doc_title: "MULTISPECIES TASEP AND COMBINATORIAL R"
section_id: sec-009-33-projection-from-multiline-process-to-n-tasep
section_title: "Projection from multiline process to n-TASEP"
section_number: 3.3
pages: 10-11
source_pdf: arxiv-1506.04490v3.pdf
source_sha256: 7b609a820af97cbd
toc_source: outline
---
explained around (3.6). Recall that the sector V (m) of the n-TASEP is deﬁned in (3.5) and the
set of states of multiline process is B(m) = Bl1 ⊗ · · · ⊗ Bln in (3.7). We introduce a map
πj : B(m) → Blj ; s = b1 ⊗ · · · ⊗ bn ↦→πj (s) (1 ≤ j ≤ n) (3.17)
by a composition of the combinatorial R. It is most easily grasped by the diagram
bj · · · ✲✻
bj+1
✻
bj+2
✻
bn
πj(s),
(3.18)
which is a composition of (2.13). Namely one lets the component Blj penetrate through its
right neighbor Blj+1 ⊗ · · · ⊗ Bln by successively applying the combinatorial R = Rlj ,l r for r =
j + 1, · · · , n. Note that πj (b1 ⊗ · · · ⊗bn) actually depends only on bj ⊗ · · · ⊗bn and in particular
πn(b1 ⊗ · · · ⊗ bn) = bn.
From l1 < · · · < l n (see around (3.6)) and (2.12), we have an increasing sequence π1(s) ≤
π2(s) ≤ · · · ≤ πn(s) of elements of the crystals Bl1 , Bl2, . . . , Bln . In fact one can check
π1(s) ⊗ · · · ⊗ πn(s) ∈ B +(m) (3.19)
for any s ∈ B (m). Sending this by ϕ−1 and applying (3.11), we are able to deﬁne a surjective map
π from the states B(m) (3.7) of the multiline process to the states S(m) (3.5) in the n-TASEP by
π : B(m) → S(m); π(s) = π1(s) + · · · + πn(s). (3.20)
The sequences above the tableaux in Example 3.3 show the images in S(3, 1, 1, 1) under π. By
comparing the NY-rule and the diagram (3.18) with Fig.2 and Fig 3 in [11] a nd noting Remark
2.7, it can be seen that the map π coincides with the Ferrari-Martin algorithm V (L) : X → V in
[11] upon conventional adjustment. This is our ﬁrst main observat ion in this paper.
As a consequence of this identiﬁcation, Theorem 4.1 and Theorem 2.2 in [11] lead to Proposition
3.4 and Proposition 3.5 given below.
Proposition 3.4. Let τi be the map on S(m) that changes the ith and (i+ 1)th components (σi, σi+1)
of σ ∈ S(m) into (min(σi, σi+1), max(σi, σi+1)). Then the following diagram is commutative:
B(m)
Ti
− − − − → B(m)
π
↓ π
↓
S(m)
τi
− − − − →S(m).
One can easily check the commutativity in Example 3.3. See Section 5.2 f or a crystal theoretical
generalization of Ti and τi.
Proposition 3.5. Up to a normalization, the steady state in the sector V (m) is given by
| ¯P (m)⟩ =
∑
s∈B(m)
|π(s)⟩ =
∑
σ =(σ 1,...,σ L)∈S(m)
P(σ )|σ ⟩,
P(σ ) = # {s ∈ B (m) | π(s) = σ }. (3.21)
MULTISPECIES TASEP 11
The last condition is equivalent to ϕ−1(π1(s) ⊗ · · · ⊗ πn(s)) = σ due to (3.11) and (3.20). By
taking ϕ further and using (3.9) we ﬁnd
P(σ ) = # {s ∈ B (m) | πk(s) = ϕk(σ ) (1 ≤ k ≤ n)}. (3.22)
