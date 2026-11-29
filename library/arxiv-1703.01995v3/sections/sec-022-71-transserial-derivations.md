---
doc_id: arxiv-1703.01995v3
doc_title: "TRANSSERIES AS GERMS OF SURREAL FUNCTIONS"
section_id: sec-022-71-transserial-derivations
section_title: "Transserial derivations"
section_number: 7.1
pages: 28-29
source_pdf: 1703.01995v3.pdf
source_sha256: e18a00c3f58c395a
toc_source: outline
doc_brief: "TRANSSERIES AS GERMS OF SURREAL FUNCTIONS — We show that Écalle’s transseries and their variants (LE and EL- series) can be interpreted as functions from positive inﬁnite surreal numbers to surreal"
---
Deﬁnition 7.1. Given a ﬁeld T , we recall that a map ∂: T →T is a derivation if
it is additive (∂(x+y) = ∂x+∂y) and satisﬁes the Leibniz rule (∂(xy) = x·∂y+∂x·y).
If T is a ﬁeld of transseries we say that ∂: T →T is a transserial derivation if
it is a derivation satisfying the following additional properties:
(1) ∂is strongly additive;
(2) ∂ex = ex · ∂x;
(3) ∂ω = 1;
TRANSSERIES AS GERMS OF SURREAL FUNCTIONS
29
(4) ∂r = 0 if r ∈R.
As in [BM], we call surreal derivation a transserial derivation with ker ∂= R.
In [BM], the authors proved that there exist surreal derivations on No, and in
fact several of them. However, just like we proved that there is a unique composition
on R⟪ω⟫, we can easily verify that there exists a unique transserial derivation on
R⟪ω⟫.
Proposition 7.2. The ﬁeld of omega-series admits a unique transserial derivation
∂: R⟪ω⟫→R⟪ω⟫, which is in fact a surreal derivation.
Proof. Suppose ﬁrst that there exists a transserial derivation ∂: R⟪ω⟫→R⟪ω⟫.
Since ∂ω = 1, an easy induction on ER∆shows that in fact the values of ∂are
uniquely determined, and that ker(∂) = R. Therefore, if there is one such deriva-
tion, it is unique, and it is a surreal derivation.
For the existence, let ∂be any surreal derivation, which exists by the results of
[BM]. By the same argument as above, since ∂ω = 1 ∈R⟪ω⟫, an easy induction
on ER∆shows that ∂(R⟪ω⟫) ⊆R⟪ω⟫. Therefore, the restriction of ∂to R⟪ω⟫is
the unique transserial derivation on R⟪ω⟫.
□
Remark 7.3. Unlike the subﬁeld R((ω))LE, but like R((ω))EL, the ﬁeld of omega-
series R⟪ω⟫is not closed under anti-derivatives. For instance, it contains no integral
for the monomial exp(−P
n∈N logn(ω)).
