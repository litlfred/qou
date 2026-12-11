---
doc_id: arxiv-1703.01995v3
doc_title: "TRANSSERIES AS GERMS OF SURREAL FUNCTIONS"
section_id: sec-003-22-surreal-numbers
section_title: "Surreal numbers"
section_number: 2.2
pages: 6-8
source_pdf: 1703.01995v3.pdf
source_sha256: e18a00c3f58c395a
toc_source: outline
doc_brief: "TRANSSERIES AS GERMS OF SURREAL FUNCTIONS — We show that Écalle’s transseries and their variants (LE and EL- series) can be interpreted as functions from positive inﬁnite surreal numbers to surreal"
---
[Con76, Gon86]. A minimal introduction to No, containing all the prerequisites
for this paper, is contained in [BM]. However, there is no need to assume a prior
knowledge of the surreal numbers (the deﬁnition itself will not be needed), if one is
willing to take for granted the following fact.
Fact 2.7. We have:
(1) No is an ordered real closed ﬁeld equipped with an exponential function
exp : No →No, x 7→ex := exp(x), making it into an elementary extension
of (R, <, +, ·, exp) [DE01a]; in particular, exp : No →No is an increasing
isomorphism from the additive to the positive multiplicative group.
(2) No contains an isomorphic copy of the ordered class On of all ordinal
numbers (hence No is a proper class). The addition and multiplication
restricted to On coincide with the Hessenberg sum and product.
(3) There is a representation of surreal numbers as binary sequences of any
ordinal length. The relation of being an initial segment, called simplicity,
is well founded and makes No into a binary tree. This gives us a canonical
choice for a group M ⊆No>0 of monomials: the monomials are the
simplest positive representatives of the Archimedean classes (they form a
proper class).
(4) The ordinal ω belongs to M (it will later play the role of a formal variable
with derivative 1). If 1 ≺m ∈M, then em ∈M. In particular eω and e−ω
are monomials, but e1/ω is not.
(5) There is a canonical isomorphism (written as an identiﬁcation)
No = R((M))small ⊂R((M)).
(6) A surreal number P
m∈M xmm is purely inﬁnite if all the monomials m
in its support are inﬁnite, namely m ≻1. Letting J ⊆No be the class of
all purely inﬁnite surreal numbers, there is a direct sum decomposition of
R-vector spaces
No = J ⊕R ⊕o(1).
(7) We have M = exp(J) = {eγ : γ ∈J}, so we can write
No = R((eJ))small.
In other words, every surreal number x ∈No can be uniquely written in
the form
x =
X
i<α
rieγi
TRANSSERIES AS GERMS OF SURREAL FUNCTIONS
7
where α ∈On, ri ∈R∗, and (γi)i<α is a decreasing sequence in J indexed
by an ordinal α ∈On. We call this the Ressayre normal form of x.
(8) The exponential function on o(1) can be calculated using the Taylor series
of exp, namely
exp(ε) =
∞
X
n=0
εn
n!
for all ε ∈o(1) (see Subsection 2.3 for the meaning of the above inﬁnite
sum). Likewise, the inverse log satisﬁes
log(1 + ε) =
∞
X
n=1
(−1)n+1 εn
n .
Remark 2.8. For inﬁnite x, the equality exp(x) = P∞
n=0
xn
n! does not hold. In fact,
the right-hand side does not even represent a surreal number (see Subsection 2.3).
Likewise for log(1 + x).
Deﬁnition 2.9. By the decomposition No = J⊕R⊕o(1), for every surreal number
x ∈No we can write uniquely
x = x↑+ x= + x↓
where x↑∈J, x= ∈R and x↓≺1. We also write x↑= for x↑+ x=.
Deﬁnition 2.10. Thanks to Fact 2.7(5) we can apply to No the deﬁnitions already
introduced for Hahn ﬁelds (support, leading term, etc.).
In particular, if x =
P
i<α rieγi is in normal form, its leading monomial is eγ0 and its leading term is
r0eγ0; in this case we deﬁne
log↑(x) := γ0.
Note that log↑(x) = log(x)↑, as in fact log(x) = log(r0eγ0(1+ε)) = γ0+log(r0)+
P∞
n=1(−1)n+1 εn
n where ε ≺1. Moreover, x ≺y if and only if log↑(x) < log↑(y) (so
−log↑is a Krull valuation).
Deﬁnition 2.11. If x = P
i<α rieγi and β ≤α, the number P
i<β rieγi is called a
truncation of x. A subclass A ⊆No is truncation closed if for every x in A, all
truncations of x are also in A.
Note that x↑is a truncation of x and it coincides with the sum of all the terms
rieγi of x with γi > 0 (if there are no such terms, then x↑= 0).
Notation 2.12. Given A, B ⊆No we shall use some self-explanatory notations like
the following:
• A>0 is the set of positive elements of A;
• A≻1 is the set of elements a ∈A satisfying a ≻1;
• A < B means a < b for all a ∈A and b ∈B;
• exp(A) := {exp(x) : x ∈A} and log(A) := {log(x) : x ∈A>0}, where
log : No>0 →No is the inverse of exp.
Example 2.13. Since M = exp(J), we have M≻1 = exp(J>0) and M≺1 =
exp(J<0).
8
ALESSANDRO BERARDUCCI AND VINCENZO MANTOVA
