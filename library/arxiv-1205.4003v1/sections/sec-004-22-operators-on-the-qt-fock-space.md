---
doc_id: arxiv-1205.4003v1
doc_title: "TWO-PARAMETER NON-COMMUTATIVE CENTRAL LIMIT THEOREM"
section_id: sec-004-22-operators-on-the-qt-fock-space
section_title: "Operators on the (q,t)-Fock space"
section_number: 2.2
pages: 6-7
source_pdf: arxiv-1205.4003v1.pdf
source_sha256: 2c7376be07762b15
toc_source: outline
doc_brief: "TWO-PARAMETER NON-COMMUTATIVE CENTRAL LIMIT THEOREM — The non-commutative Central Limit Theorem (CLT) introduced by Speicher in 1992 states that given a sequence (bi)i≥1 of non-commutative random"
---
parameter deformation of the classical Bosonic and Fermionic Fock spaces. Consider the tensor
algebra on the Hilbert space H (taken as real and separable) given by F(H ) := L
n≥0(C⊗H )⊗n,
with (C ⊗H )0 deﬁned as a complex vector space spanned by a real unit vector Ω̸ ∈H . The
algebra F(H ) is spanned by the pure tensors {h1 ⊗. . . ⊗hn | n ∈N, h1, . . . , hn ∈H } ∪{Ω}. The
completion of F(H ) with respect to the usual inner product, denoted ⟨, ⟩0 and given by ⟨Ω, Ω⟩0
and ⟨f1 . . . fn, h1 . . . hm⟩0 = δn,m⟨f1, h1⟩H . . . ⟨fn, hn⟩H , yields the full (Boltzmann) Fock space. In
the present scenario, it will be more interesting to complete with respect to the “(q, t)-symmetrized”
inner product ⟨, ⟩q,t given by ⟨Ω, Ω⟩q,t = 1 and
⟨f1 ⊗. . . ⊗fn, h1 ⊗. . . ⊗hm⟩q,t =
(
0,
n̸ = m
t(n
2) P
π∈Sn(qt−1)inv(π)⟨f1, hπ(1)⟩H . . . ⟨fn, hπ(n)⟩H ,
n = m (20)
where inv(π) denotes the number of inversions of the permutation π ∈Sn. The completion of
F(H ) with respect to ⟨, ⟩q,t yields the (q, t)-Fock space Fq,t(H ), where letting t = 1 recovers the
q-Fock space Fq(H ) of Bo˙zejko and Speicher [4].
The annihilation operators {aq,t(h)}h∈H on Fq,t(H ) and their adjoints (with respect to ⟨, ⟩q,t),
the creation operators {aq,t(h)∗}h∈H , are densely deﬁned on F(H ) by
aq,t(f)∗Ω= f,
aq,t(f)∗h1 ⊗. . . ⊗hn = f ⊗h1 ⊗. . . ⊗hn
(21)
aq,t(f)Ω= 0,
aq,t(f)h1 ⊗. . . ⊗hn =
n
X
k=1
qk−1tn−k⟨f, hk⟩H h1 ⊗. . . ⊗˘hk ⊗. . . ⊗hn, (22)
where the superscript ˘hk indicates that hk has been deleted from the product.
Letting tN be
the linear operator deﬁned by tNΩ= Ωand tNh1 ⊗. . . ⊗hn = tnh1 ⊗. . . ⊗hn, the creation
and annihilation operators are readily shown to satisfy the (q, t)-commutation relation (14). The
two-parameter family of the (self-adjoint) ﬁeld operators sq,t(h) := aq,t(h) + aq,t(h)∗, for h ∈H ,
is referred to as a (q, t)-Gaussian family. The moments of the creation, annihilation, and ﬁeld
operators are computed with respect to the vacuum expectation state ϕq,t : B(Fq,t(H )) →C,
6
ϕq,t(a) = ⟨a Ω, Ω⟩q,t. In particular, for every n ∈N and all ϵ(1), . . . , ϵ(2n) ∈{1, ∗},
ϕq,t(aq,t(h1)ϵ(1) . . . aq,t(h2n−1)ϵ(2n−1)) = 0,
(23)
ϕq,t(aq,t(h1)ϵ(1) . . . aq,t(h2n)ϵ(2n)) =
X
V ∈P2(2n)
qcross(V )tnest(V )
n
Y
i=1
ϕ(aq,t(hwi)ϵ(wi)aq,t(hzi)ϵ(zi)),
(24)
ϕq,t(sq,t(h)2n−1) = 0,
(25)
ϕq,t(sq,t(h)2n) = ∥h∥2n
H
X
V ∈P2(2n)
qcross(V ) tnest(V ),
(26)
where P2(2n) is again the collection of pair partitions of [2n] and each V ∈P2(2n) is (uniquely)
written as a collection of pairs {(w1, z1), . . . , (wn, zn)} with w1 < . . . < wn and wi < zi.
