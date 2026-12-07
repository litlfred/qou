---
doc_id: arxiv-1107.5588v2
doc_title: "Dimers and cluster integrable systems"
section_id: sec-082-82-the-global-pairing
section_title: "The global pairing"
section_number: 8.2
pages: 69-71
source_pdf: arxiv-1107.5588v2.pdf
source_sha256: 7117944a18d0e833
toc_source: outline
doc_brief: "Dimers and cluster integrable systems — We show that the dimer model on a bipartite graph Γ on a torus gi ves rise to a quantum integrable system of special type, which we call a cluster integrable"
---
Let L1,L 2 be two oriented paths on Γ. Let v be a vertex shared by them. Each path Li
gives rise to an oriented path at the star of v, providing an element li∈ Av. Let εv(L1,L 2)
be the value of the local pairing δv on l1∧l2.
Deﬁnition 8.2. LetL1,L 2 be two oriented loops on a bipartite surface graph Γ . Then
ε(L1,L 2) :=
∑
v
sgn(v)εv(L1,L 2),
where the sum is over all vertices v shared by L1 and L2, and sgn(v) = 1 for the white
vertex v, and−1 for the black vertex.
γ
γ
3
4
γ
γ
1
2
Figure 39: One has ε(γ1,γ 2) =−1, ε(γ3,γ 4) = 0.
69
γ
γ1
2
γ1
γ2
γ
γ
3
4
Figure 40: One has ε(γ1,γ 2) = 1, ε(γ3,γ 4) = 0.
Proposition 8.3. The bilinear form ε(L1,L 2) from Deﬁnition 8.2 coincides with the
bilinear form deﬁned using the conjugated graph ˆΓ in Section 1.1.1
Proof. It is suﬃcient to show that in the examples on Figures 39 and 40 the su m of
the local contributions coincides with the local intersection number of the corresponding
paths on the conjugated graph. The latter clearly gives the result s presented on Figures
39 and 40. So one needs to show that the former gives the same res ult. For example, to
check thatε(γ1,γ 2) = 1 for the left picture on Figure 40, notice that on Figure 41 we hav e
δv(γ1,γ 3) =−1
2, δ v(γ1,γ 2 +γ3) = 1
2.
3
2
γ2
γ
γ11γ
γ
γ2
γ1
+ γ3
γ1
γ1 γ1
γ3
Figure 41: Proving ε(γ1,γ 2) = 1.
Example. The face orientation provides the counterclockwise orientation of the
boundary of the face. Given two diﬀerent faces F1,F 2, and an edge E, we calculate
that
δE;F1,F2 :=



0 if E⁄∈∂(F1)∩∂(F2),
+1 if the “black to white” orientation of E
is the same as the orientation induced
by the orientation of the face F1,
−1 otherwise.
(66)
Taking now the sum over all edges E, we get
ε(F1,F 2) := ε(∂(F1),∂ (F2)) =
∑
E
δE;F1,F2.
70
Example. Given a face F and an oriented loop L on Γ, let us calculate ε(F,L ).
Denote by Or E the “black to white” orientation of the edge E. The orientation of L
induces an orientation Or E,L of any edge E of L. Set
δE,L =−OrE,L/OrE∈{± 1}. (67)
So if the orientation of L is opposite to the canonical orientation of E, then δE,L = 1.
Otherwise δE,L =−1. Then it follows from Figure 39 that we have
ε(F,L ) =
∑
E∈L∩∂(F )
δE,L. (68)
Here the sum is over all edges E shared by the face F and the loop L.
Changing the orientation of the surface amounts to changing the s ign of the Poisson
bracket. Interchanging black and white we change the sign of the P oisson bracket.
