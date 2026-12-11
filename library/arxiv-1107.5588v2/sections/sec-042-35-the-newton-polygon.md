---
doc_id: arxiv-1107.5588v2
doc_title: "Dimers and cluster integrable systems"
section_id: sec-042-35-the-newton-polygon
section_title: "The Newton polygon"
section_number: 3.5
pages: 34-34
source_pdf: arxiv-1107.5588v2.pdf
source_sha256: 7117944a18d0e833
toc_source: outline
doc_brief: "Dimers and cluster integrable systems — We show that the dimer model on a bipartite graph Γ on a torus gi ves rise to a quantum integrable system of special type, which we call a cluster integrable"
---
Theorem 3.12. Let Γ be a minimal bipartite graph with polygon N. Then the Newton
polygon of the partition function Pα(z1,z 2) for Γ is N (up to translation).
Proof. Set ω0 = Φ α. The Newton polygon of Pα(z1,z 2) is a translate of π[Ω]. Indeed, by
deﬁnition the coeﬃcient in P of zi1
1 zi2
2 is the sum of weights of dimer covers M of Γ for
which the homology class [ M]− Φα satisﬁes [M]− Φα =i1[z1] +i2[z2].
We can deﬁne the intersection pairing of a chain with a zig-zag path Z as follows. If
C =∑
ECE[E] is a chain, the intersection pairing of C with Z is⟨C, [Z]⟩ =∑
E∈Z±CE
where the sign is alternating, and depends to whether the orientat ion of the edge of Z
agrees with the white-to-black orientation or disagrees with it. In o ther words, this is the
intersection pairing of C with the strand corresponding to Z.
We deﬁne another polygon NΓ⊂H1(T, R) by a set of inequalities
NΓ :=
{
γ∈H1(T, R)|⟨γ, [Z]⟩≤ l(Z)
2 −⟨ [ω0], [Z]⟩ for every zig-zag path Z
}
. (26)
We claim that N, NΓ and π[Ω] are translates of each other.
We ﬁrst show that π[Ω] ⊂ NΓ . Let ω∈ Ω. The sum of ω(E) over the edges E in
a zig-zag path Z is at most equal to l(Z)/2, since this is the number of white vertices
adjacent to Z (each white vertex adjacent to Z has total ﬂow at most 1 across Z). Thus
⟨[ω−ω0], [Z]⟩ =⟨[ω], [Z]⟩−⟨ [ω0], [Z]⟩≤ l(Z)
2 −⟨ [ω0], [Z]⟩
which implies that π[Ω]⊂NΓ .
We now show that the edges ofN andNΓ coincide. Take γi = [ω(αi)−ω0]. This satisﬁes
the inequalities (26) and two of these are equalities: those for Zi and Zi+1, because in αi
every white vertex adjacent to Zi is matched to a black vertex on the other side of Zi,
and similarly for Zi+1. Note moreover that γi+1 =γi + [Zi] so we see that [ Zi] = ei is an
edge of NΓ . Thus NΓ has sides consisting of the ei in order, which proves that N andNΓ
are translates. Note moreover that each corner of NΓ is in the image of π[Ω] (in fact in
the image of π[Ω 0]). Thus π[Ω] = NΓ .
