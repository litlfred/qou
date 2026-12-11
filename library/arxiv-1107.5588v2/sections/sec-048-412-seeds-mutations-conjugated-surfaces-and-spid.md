---
doc_id: arxiv-1107.5588v2
doc_title: "Dimers and cluster integrable systems"
section_id: sec-048-412-seeds-mutations-conjugated-surfaces-and-spid
section_title: "Seeds, mutations, conjugated surfaces and spider moves"
section_number: 4.1.2
pages: 38-39
source_pdf: arxiv-1107.5588v2.pdf
source_sha256: 7117944a18d0e833
toc_source: outline
doc_brief: "Dimers and cluster integrable systems — We show that the dimer model on a bipartite graph Γ on a torus gi ves rise to a quantum integrable system of special type, which we call a cluster integrable"
---
Deﬁnition 4.2. A seed s is a datum
(
Λ,{ei}, (∗,∗)
)
, where
• Λ is a lattice, i.e. a free abelian group, {ei} is a collection of non-zero vectors in Λ ;
• (∗,∗) a skew-symmetric Z-valued bilinear form on Λ .
Deﬁnition 4.3. A mutation of a seed s in the direction of a basis vector ek is a new seed
~s. The lattice and the form of the seed ~s are the same as of s. The collection of vectors
{~ei} of~s is deﬁned by applying a half reﬂection at ek map to the old one:
~ei :=
{ ei + (ei,ek)+ek if i⁄=k
−ek if i =k. a+ := max(a, 0). (31)
Deﬁnitions 4.2 and 4.3 generalize slightly the standard deﬁnitions of se eds and seed
mutations, see Sections 1.2.1-1.2.4 of [FG03b]. Unlike loc. cit , we do not demand neither
that the vectors ei are linearly independent, nor that they span the lattice Λ. 5
Here is our main example.
Deﬁnition 4.4. The seed sΓ assigned to a bipartite graph Γ on a genus g surfaceS is
sΓ := (Λ Γ, (∗,∗)ˆΓ,{γF}).
5We simplify the discussion by considering only the “simply-laced” case, with the “multipliers” di = 1.
38
1 2
3
4
1 2
4
3
Figure 20: Identifying the conjugated surfaces according to a sp ider move, shown in the
untwisted version.
Lemma 4.5. The spider move Γ−→ Γ ′ centered at a face F leads to a mutation of seeds
sΓ−→ sΓ ′ in the direction of the vector γF .
Proof. The only non-zero values ( γF,γG)ˆΓ are
(γF,γF1)ˆΓ = 1, (γF,γF2)ˆΓ =−1, (γF,γF3)ˆΓ = 1, (γF,γF4)ˆΓ =−1 (32)
Thus formalae (30) from Lemma 4.1 are just equivalent to the mutat ion formulae (31).
Therefore the geometric objects – the conjugated surfaces an d the spider moves – are
encoded, respectively, by the corresponding seeds and their mut ations.
