---
doc_id: arxiv-1703.01995v3
doc_title: "TRANSSERIES AS GERMS OF SURREAL FUNCTIONS"
section_id: sec-002-21-hahn-fields
section_title: "Hahn fields"
section_number: 2.1
pages: 5-6
source_pdf: 1703.01995v3.pdf
source_sha256: e18a00c3f58c395a
toc_source: outline
doc_brief: "TRANSSERIES AS GERMS OF SURREAL FUNCTIONS — We show that Écalle’s transseries and their variants (LE and EL- series) can be interpreted as functions from positive inﬁnite surreal numbers to surreal"
---
Deﬁnition 2.1. Let K be an ordered ﬁeld, R ⊆K a subﬁeld, and f, g ∈K. We
let:
(1) f ⪯R g, or f ∈OR(g), if there is c ∈R such that |f| ≤c|g|, and we say
that f is R-dominated by g;
(2) f ≺R g, or f ∈oR(g), if c|f| < |g| for every c ∈R, and we say that f is
R-strictly dominated by g;
(3) f is R-ﬁnite (or R-bounded) if f ⪯R 1;
(4) f is R-inﬁnitesimal if f ≺R 1;
(5) f ≍R g if f ⪯R g and g ⪯R f, namely f/g is R-ﬁnite and not R-
inﬁnitesimal, and we say that f is R-comparable to g;
(6) f ∼R g if f −g ≺R g, and we say that f is R-asymptotic to g.
When R ⊆R we suppress the “R”. For instance we write f ⪯g if there is c ∈Q
such |f| ≤c|g| and we say that f is dominated by g, or we write f ∈O(1) if
f is ﬁnite, namely f is dominated by 1. We say that f and g are in the same
Archimedean class if f ≍g, namely f ⪯g and g ⪯f.
Finally, we say that Γ ⊆K>0 is a group of monomials for K if it is a
multiplicative subgroup and for every x ∈K there is a unique m ∈Γ such that
x ≍m. It can be proved that any real closed ﬁeld admits a group of monomials.
Example 2.2. The ﬁeld of Laurent series R((xZ)) consists of all formal series of
the form P
n≥n0 anxn, where an ∈R and n0 ∈Z, ordered according to the sign of
the leading coeﬃcient an0. The multiplicative subgroup xZ := {xn : n ∈Z} is a
group of monomials for R((xZ)).
Remark 2.3. Given two monomials m, n, we have m < n if and only if m ≺n.
Deﬁnition 2.4. Let (Γ, ·, <) be an ordered abelian group written in multiplicative
notation. Let R be an ordered ﬁeld. The Hahn ﬁeld R((Γ)) consists of all formal
sums x = P
m∈Γ xmm with coeﬃcients xm ∈R, whose support Supp(x) := {m ∈
Γ : xm̸ = 0} is reverse well-ordered, namely every non-empty subset of the
support has a maximal element. If xm̸ = 0 we say that xmm is a term of x. We
denote by R((Γ))small ⊆R((Γ)) the subclass of all formal sums x = P
m∈Γ xmm
whose support is small (it coincides with R((Γ)) when Γ is small).
The addition in R((Γ)) is deﬁned component-wise and the multiplication is given
by the usual convolution formula: (P
m xmm) (P
n ynn) = (P
o zoo) where zo =
P
mn=o xmyn ∈R. The fact that the supports are reverse well-ordered ensures that
the latter sum is ﬁnite.
The leading monomial LM(x) of x is the maximal monomial in Supp(x). The
leading term LT(x) is the leading monomial multiplied by its coeﬃcient, and the
6
ALESSANDRO BERARDUCCI AND VINCENZO MANTOVA
leading coeﬃcient is the coeﬃcient of the leading monomial. R((Γ)) is ordered
as follows: x is positive if and only if its leading coeﬃcient is positive. We denote
by Term(x) := {xmm : m ∈Supp(x)} the class of the terms of x.
Fact 2.5. Both R((Γ)) and R((Γ))small are ordered ﬁelds.
Remark 2.6. Note that Γ is a multiplicative subgroup of R((Γ)), where we identify
m ∈Γ with 1m ∈R((Γ)). It follows from the deﬁnitions that Γ ⊆R((Γ)) contains
one and only one representative for each equivalence class modulo ≍R. In particular,
taking R = R, we have that Γ is a group of monomials for R((Γ)). The same is
true for R((Γ))small.
