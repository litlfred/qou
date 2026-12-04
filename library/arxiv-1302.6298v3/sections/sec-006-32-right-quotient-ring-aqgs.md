---
doc_id: arxiv-1302.6298v3
doc_title: "A Common Structure in PBW Bases of the Nilpotent Subalgebra of Uq(g) and Quantized Algebra of Functions ⋆"
section_id: sec-006-32-right-quotient-ring-aqgs
section_title: "Right quotient ring Aq(g)S"
section_number: 3.2
pages: 6-8
source_pdf: arxiv-1302.6298v3.pdf
source_sha256: ea50f3161eece08c
toc_source: outline
doc_brief: "A Common Structure in PBW Bases of the Nilpotent Subalgebra of Uq(g) and Quantized Algebra of Functions ⋆ — For a finite-dimensional simple Lie algebra g, let U + q (g) be the positive part of the"
---
For later use we require a certain right quotient ring of Aq(g) by a suitable multiplicatively
closed subsetS. We first review the general construction from [16, Chapter 2].
Let R be a noncommutative ring with 1 and S a multiplicatively closed subset of R. The
following condition is called the right Ore condition:
(Ore) For any r∈R, s∈S , rS∩ sR⁄= ∅.
Set
assS ={r∈R|rs = 0 for some s∈S} .
Then under the right Ore condition ass S turns out a two-sided ideal. Let : R→ R/assS
denote the canonical projection. Suppose
(reg) S consists of regular elements, namely, elementsx such that bothxr = 0 andrx = 0 imply
r = 0.
Then a theorem in [16, Chapter 2] states
Theorem 2 (Theorem 2.1.12 of [16]) . The right quotient ring RS exists, if and only if (Ore)
and (reg) are satisﬁed.
By passing to the images by , it suffices to consider the case when ass S = 0, and then
elements of RS are of the form r/s. For ri/si∈R/S (i = 1, 2) the addition and multiplication
formulae are given by
r1/s1 +r2/s2 = (r1u +r2u′)/(s1u), (r1/s1)(r2/s2) = (r1v′)/(s2v), (12)
where u, u′, v, v′ are so chosen that s1u =s2u′ (u∈S ,u′∈R), r2v =s1v′ (v∈S ,v′∈R).
Let us return to our case where R =Aq(g).
Deﬁnition 1. For anyi∈I, let uw0ϖi (resp. vϖi) be a lowest (resp. highest) weight vector of
V (ϖi) (resp. Vr(ϖi)). Set
σi = Ψϖi(vϖi⊗uw0ϖi).
The following proposition is proven in [9]. However, we dare to prove again, since conventions
might be different.
Proposition 1 (Corollary 9.1.4 of [9]) . Let ϕλµ be an element of Aq(g) such that kiϕλµ =
q⟨hi,µ⟩
i ϕλµ,ϕλµki =q⟨hi,λ⟩
i ϕλµ for any i∈I. Then the following commutation relation holds:
q(ϖi,λ)σiϕλµ =q(w0ϖi,µ)ϕλµσi.
In particular, σiσj =σjσi for any i, j.
PBW Bases and Quantized Algebra of Functions 7
Proof. Without loss of generality one can assume ϕλµ = Ψν(vλ⊗uµ) for some ν,vλ∈Vr(ν),
uµ∈V (ν) such that kiuµ =q⟨hi,µ⟩
i uµ, vλki =q⟨hi,λ⟩
i vλ. In view of (9), (10) we have
R(uw0ϖi⊗uµ) =q(w0ϖi,µ)uw0ϖi⊗uµ, (vϖi⊗vλ)R =q(ϖi,λ)vϖi⊗vλ.
Then (11) implies the commutation relation. The second relation follows from the first one,
since (ϖi,ϖi) = (w0ϖi,w 0ϖi). ■
Let n be the rank of g and define
S =
{
σm1
1 ··· σmn
n |m1,...,m n∈ Z≥0
}
,
which is obviously multiplicatively closed subset of Aq(g).
Lemma 1. Let s be a nonzero element in Im Ψλ satisfying fis =sfi = 0 for any i∈I. Then
s∈ Q(q)×σλ1
1 ··· σλn
n where Q(q)× = Q(q)\{ 0} and λi =⟨hi,λ⟩.
Proof. By (7), (8) fiσλ1
1 ··· σλn
n =σλ1
1 ··· σλn
n fi = 0 for any i andσλ1
1 ··· σλn
n belongs to Im Ψλ.
By Theorem 1 such an element is unique up to an element of Q(q)×. ■
In particular σi is characterized as the unique element (up to an overall constant) in Im Ψ ϖi
such that fjσi = σifj = 0 for all j∈ I. We remark that Theorem 1 implies that if a nonzero
elementϕλ,µ∈Aq(g) satisfies the assumption of Proposition 1 and fjϕλ,µ =ϕλ,µfj = 0 for allj,
then λ =w0µ must hold.
In [9] it is shown thatAq(g) is an integral domain (Lemma 9.1.9), hence (reg) is satisfied, and
that (Ore) is also satisfied (Lemma 9.1.10). Therefore we have the following theorem. (A proof
is attached for self-containedness.)
Theorem 3. The right quotient ring Aq(g)S exists.
Proof. In view of Theorem 2 it is enough to show that
(1) if ϕ⁄= 0, then ϕs⁄= 0 for any s∈S ,
(1′) if ϕ⁄= 0, then sϕ⁄= 0 for any s∈S , and
(2) the right Ore condition is satisfied,
since (1) implies assS = 0, then (1) and (1′) implyS =S consists of regular elements.
Let us prove (1). Let ϕ = ∑
jϕj be the two-sided weight decomposition. If ϕjs⁄= 0 for
some j, ϕs⁄= 0 since the weights of ϕjs are distinct. Hence we can reduce the claim when ϕ is
a weight vector. Suppose ϕ =∑
µϕµ, ϕµ∈ Im Ψµ and let λ be a maximal weight, with respect
to the standard ordering on weights, such thatϕλ⁄= 0. Choose sequences i1,...,i k andj1,...,j l
such that fik··· fi1ϕλfj1··· fjl turns out a left-lowest and right-highest weight vector. Then by
Lemma 1 it coincides with cs′ with some c∈ Q(q)×, s′∈S . Then
fik··· fi1(ϕs)fj1··· fjl =c′s′s +···
with another c′∈ Q(q)×. By the maximality of λ the remaining part + ··· in the right-hand
side does not contain the terms with the same two-sided weight. Hence ··· = 0. Therefore, the
left-hand side is not 0 and we conclude ϕs⁄= 0.
(1′) is similar. For (2) we can reduce the claim when ϕ is a weight vector, and in this case
the claim is clear from Proposition 1. ■
8 A. Kuniba, M. Okado and Y. Yamada
