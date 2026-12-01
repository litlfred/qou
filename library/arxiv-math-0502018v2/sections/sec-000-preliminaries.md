---
doc_id: arxiv-math-0502018v2
doc_title: "Ergodic coactions with large multiplicity and monoidal equivalence of quantum groups by Julien Bichon (a), An De Rijdt (b) and Stefaan V aes(b,c) (a) Laboratoire de Mathématiques A"
section_id: sec-000-preliminaries
section_title: "Preliminaries"
section_number: null
pages: 3-5
source_pdf: 0502018v2.pdf
source_sha256: 900aa4cd65121a23
toc_source: outline
---
Notation 1.1. Consider a subset S of a C ∗-algebra. We denote by ⟨S⟩ the linear span of S and by [S] the
closed linear span of S.
The symbol ⊗ denotes tensor products of Hilbert spaces, minimal tensor products of C ∗-algebras as well as
algebraic tensor products of ∗-algebras.
If A is a ∗-algebra and U ∈Mn1,n2(C) ⊗A, we denote by U the matrix Uij =U ∗
ij.
We make use of the leg numbering notation . For instance, if v ∈ A ⊗B, then v12 denotes the element in
A ⊗B ⊗C deﬁned by v12 =v ⊗ 1. We analogously use the notations v13, v23, etc.
Deﬁnition 1.2. A compact quantum group G = (A, ∆) consists of a unital C ∗-algebra A together with a
unital *-homomorphism ∆ : A →A ⊗A satisfying the coassociativity relation
(ι ⊗ ∆)∆ = (∆ ⊗ι)∆
and the cancellation properties
[∆( A)(A ⊗ 1)] = A ⊗A = [∆( A)(1 ⊗A)].
If G = (A, ∆) is a compact quantum group, there exists a unique state h on A which is invariant under the
comultiplication:
(ι ⊗h)∆( a) = (h ⊗ι)∆( a) = h(a)1
for all a ∈A. We call h the Haar state of G.
Deﬁnition 1.3. Let H be a Hilbert space. A unitary corepresentation v of G on H is a unitary element of
M(K(H) ⊗A) satisfying (ι ⊗ ∆)( v) = v12v13. The dimension of the underlying Hilbert space H is called the
dimension of v and denoted by dim v.
The tensor product of the unitary corepresentations v and w is deﬁned by
v T© w :=v13w23 .
Note that the corepresentations v T© w and w T© v are in general not unitarily equivalent. This is a crucial
feature of quantum groups.
3
Notation 1.4. Let G = (A, ∆) be a compact quantum group. Given two unitary corepresentat ions v ∈
M(K(H) ⊗A) and w ∈ M(K(K) ⊗A), we denote by Mor( v,w ) the intertwiners between v and w:
Mor(v,w ) = {S ∈ B(H,K ) | (S ⊗ 1)v =w(S ⊗ 1)}.
T erminology 1.5. A unitary corepresentation v ∈ M(K(H) ⊗A) is called irreducible if Mor(v,v ) = C1. A
unitary corepresentation w ∈ M(K(L) ⊗A) is called unitarily equivalent tov if Mor(v,w ) contains a unitary
operator.
In this paper, all corepresentations are assumed to be unitary. R ecall the following well known facts (see
[30]). Every irreducible corepresentation of a compact quantum gr oup is ﬁnite dimensional and every corep-
resentation decomposes as a direct sum of irreducible corepresen tations.
Notation 1.6. Let G = (A, ∆) be a compact quantum group. We denote by ˆG the set of equivalence classes
of irreducible corepresentations of G and we choose unitary representatives Ux ∈ B(Hx) ⊗A for all x ∈ ˆG.
We denote by ǫ the (class of the) trivial corepresentation 1 ∈A.
For every x ∈ ˆG, there is a unique x ∈ ˆG such that Mor(ǫ,x T© x) ⁄= 0. The irreducible corepresentation x is
called the adjoint of x. Take now t ∈ Mor(ǫ,x T© x), t ⁄= 0 and deﬁne the antilinear map
St :Hx →Hx :ξ ↦→(ξ∗ ⊗ 1)t.
Deﬁne Qx :=S∗
tSt and normalize t in such a way that Tr(Qx) = Tr(Q−1
x ). This uniquely determines Qx and
ﬁxes t up to a number of modulus 1. If we take the unique ˜t ∈ Mor(ǫ,x T© x) such that ( t∗ ⊗ 1)(1 ⊗ ˜t) = 1,
then S˜t =S−1
t and Qx = (StS∗
t )−1.
Notation 1.7. The quantum dimension of x ∈ ˆG is deﬁned as Tr( Qx) and denoted by dim q(x).
Observe that t∗t = dimq(x)1 and that dim q(x) = dimq(x) ≥ dim(x). The orthogonality relations can then
be written as follows (see [30]): for ξ ∈Hx,η ∈Hy,
(ι ⊗h)(Ux(ξη ∗ ⊗ 1)(Uy)∗) = δx,y1
dimq(x) ⟨Qxξ,η ⟩. (1.1)
Notation 1.8. Let G = (A, ∆) be a compact quantum group. We denote by A the set of coeﬃcients of
ﬁnite dimensional corepresentations of G. Hence,
A = ⟨(ωξ,η ⊗ι)(Ux) |x ∈ ˆG, ξ,η ∈Hx⟩
Then, A is a unital dense ∗-subalgebra of A. Restricting ∆ to A, A becomes a Hopf ∗-algebra.
T erminology 1.9. Let B be a unital ∗-algebra. A linear functional ω : B → C is said to be a faithful state
on B if ω(1) = 1 and if ω(aa∗) ≥ 0 for all a ∈ B , with equality holding if and only if a = 0.
Observe that the Haar state of a compact quantum group ( A, ∆) is a faithful state on the underlying Hopf
∗-algebra A.
The dual (discrete) quantum group of ( A, ∆), can be deﬁned as
ˆA =
⨁
x∈ˆ G
B(Hx) with ˆ∆( a)S =Sa for all a ∈ ˆA,S ∈ Mor(x,y T© z).
There is, of course, another way to deﬁne ( ˆA, ˆ∆), using the left regular corepresentation of ( A, ∆) and the
theory of multiplicative unitaries. We only need this in Section 4, see No tation 4.6.
4
