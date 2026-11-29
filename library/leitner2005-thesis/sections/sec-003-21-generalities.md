---
doc_id: leitner2005-thesis
doc_title: "Deformation Theory of Non-Commutative Formal Groups in Positive Characteristic"
section_id: sec-003-21-generalities
section_title: "Generalities"
section_number: 2.1
pages: 15-18
source_pdf: leitner2005-thesis.pdf
source_sha256: 26365162cfb7f939
toc_source: inferred
doc_brief: "Deformation Theory of Non-Commutative Formal Groups in Positive Characteristic — 22 sections: Front matter; Abstract; Introduction"
---
Generalities
In this section we recall the language of deformation theory (c.f. [2], [8]). We will
always assume that k is a commutative ring with unity, and all tensor products are
over k unless otherwise indicated. All algebras are assumed to be associative with
unity.
Deﬁnition 2.1.1.
Assume that A is a k-algebra. Denote the multiplication of A by ·. Let n ∈Z≥1∪
{∞}, and denote k[λ]/λ∞:= k[[λ]]. Denote also A[λ]/λn+1 := A⊗kk[λ]/λn+1.
2.1.1.1 Suppose that for 1 ≤i < n + 1 there is a series ⋆i of k[λ]/λn+1-linear
maps
⋆i : A[λ]/λn+1⊗A[λ]/λn+1→A[λ]/λn+1
such that
⋆λ
:=
· + P
1≤i<n+1 λi⋆i
deﬁnes an (associative) unital k[λ]/λn+1 algebra structure on A[λ]/λn+1. Then
we say that ⋆λ is a deformation of order n of A. If if n = ∞, we also call ⋆λ a
formal deformation of A. Denoting ⋆0 := ·, we may write ⋆λ = P
i<n+1 λi⋆i.
2.1.1.2 If ⋆λ is a deformation of order n of A, then we refer to the ⋆1-term
as the inﬁnitesimal of the deformation. If n = 1, we call ⋆λ an inﬁnitesimal
deformation.
2.1.1.3 If the data ⋆1 is given and one can ﬁnd a deformation ⋆λ up to order
n ≥2, then we say that ⋆λ integrates · in the direction of ⋆1 to order n, or
that ⋆λ lifts ⋆1 to order n. In the case n = ∞one also calls ⋆λ a deformation
quantization of ⋆1.
2.1.1.4 Let ⋆λ and ˆ⋆λ be two deformations of A of order n. We say that ⋆λ and
ˆ⋆λ are equivalent if there is a k[λ]/λn+1-algebra isomorphism of the form:
f =
X
0≤i<n+1
λifi
fi : A→A
with f0 = idA such that:
f(a ⋆λ b) = f(a)ˆ⋆λf(b)
15
2.1.1.5 We say that the deformation is trivial if it is equivalent to the deforma-
tion with ⋆i ≡0 for i ≥1 and ⋆0 = ·.
The question of integrating an order n-deformation to an order n + 1 is measured by
Hochschild Cohomology.
Deﬁnition 2.1.2.
Let A be a k algebra. Denote by · the multiplication A⊗kA→A.
2.1.2.1 The n-Hochschild co-chains are given by:
Cn(A, A) := Homk(A⊗n, A)
for A⊗0 := k and A⊗n+1 := A⊗n⊗kA.
2.1.2.2 The co-boundary map δ· : Cn(A, A)→Cn+1(A, A) is given via · and the
Gerstenhaber bracket as:
δ· := [·, ]G
Remark 2.1.3.
2.1.3.1. We give explicitly the formula for the the co-boundary map for φ :
A⊗2→A as:
δ·φ(a, b, c) := a · φ(b, c) −φ(a · b, c) + φ(a, b · c) −φ(a, b) · b
In general for φ : A⊗n→A we have:
δ·φ(a1, a2, . . . , an+1)
:=
a·φ(a2, . . . , an+1) −φ(a1 · a2, a3, . . . , an+1)
+ · · · + (−1)n+1φ(a1, a2, . . . , an) · an+1
2.1.3.2. We denote the cohomology groups of this complex by HHn(A, A) and
one can identify the ﬁrst two as follows:
• HH0(A, A) : center of the algebra A with multiplication ·
• HH1(A, A) : derivations of A modulo inner derivations.
2.1.3.3. Let us assume that n < ∞. If we suppose that ⋆λ = P
0≤i≤n λi⋆i deﬁnes
a k[λ]/λn+1-algebra structure, asking that it integrates to order n + 1 is to ask
for a ⋆n+1 such that associativity holds modulo λn+2 for ⋆′
λ := ⋆λ + λn+1⋆n+1.
Collecting the λi-terms of:
a ⋆′
λ (b ⋆′
λ c) −(a ⋆′
λ b) ⋆′
λ c)
REQ
= 0
16
for 0 ≤i ≤n, we see that associativity of ⋆λ ensures their vanishing. Thus we
are only left to consider the λn+1 term, which we may write as
δ·⋆n+1 =
X
i+j=n+1
i,j≥1
⋆i¯◦⋆j
(2.1.3.3.1)
where f¯◦g(a, b, c) := f(g(a, b), c) −f(a, g(b, c)) for k-linear maps f, g : A→A.
We note that the right hand side of (Eqn. 2.1.3.3.1) is automatically a co-cycle
and it is a co-boundary if and only if ⋆′
λ is associative [10, Thm. 3].
2.1.3.4. Suppose that we have an inﬁnitesimal deformation · + λ⋆1. In order for
this deformation to lift to order 2 we have by (Eqn. 2.1.3.3.1) the requirement
that δ·⋆2 = ⋆1¯◦⋆1. Suppose now that ⋆λ = ·+λ⋆1 and ˆ⋆λ = ·+λˆ⋆1 are equivalent
inﬁnitesimal deformations with equivalence given by id + λf1. Collecting the λ
terms we have:
⋆1(a, b) + f1(a · b) = f1(a) · b + a · f1(b) + ˆ⋆1(a, b)
so that ⋆1 −ˆ⋆1 = δ·f1 is a co-boundary.
It follows that we may identify
HH2(A, A) with the inﬁnitesimal deformations modulo trivial inﬁnitesimal de-
formations.
In order to describe the algebras that we will encounter, we will make use of a
second notion, namely that of a “weak deformation”. An equivalent way of describing
an algebra B which is a formal deformation of the algebra A is to say that B is a ﬂat,
λ-adically complete, k[[λ]]-algebra such that B/λB ≃A (c.f. [24]). The notion of a
weak deformation essentially drops the ﬂatness requirement:
Deﬁnition 2.1.4. Let A be a commutative k-algebra. Suppose that A = {ai}i∈I is
a k-basis of A for some indexing set I. Suppose that ι : A→B is a k-module map.
We say that a k[[λ]]-algebra B is a weak formal deformation of A (with respect to A
and ι) if:
1. B/λB ≃A
2. B is spanned as a k[[λ]]-module by ι(ai)
3. If q : B→B/λB ≃A is the quotient map, then q◦ι = idA
If B is a weak formal deformation of A with respect to ι, then the ﬁrst and third
conditions of the deﬁnition along with the commutativity of A imply that ι(a1) ⋆
ι(a2) −ι(a2) ⋆ι(a1) ∈λB. This fact allows the following deﬁnition:
17
Deﬁnition 2.1.5. Let B be a weak deformation of A with respect to A. Denote the
multiplication of A by ·, and B by ⋆. We call, for a1, a2 ∈A:
πι(a1, a2) := q
1
λ (ι(a1) ⋆ι(a2) −ι(a2) ⋆(a1))

∈A
the ﬁrst order or weak deformation data of B.
We may also say that πι weakly
integrates to ⋆.
