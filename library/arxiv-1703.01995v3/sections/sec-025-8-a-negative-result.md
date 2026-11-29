---
doc_id: arxiv-1703.01995v3
doc_title: "TRANSSERIES AS GERMS OF SURREAL FUNCTIONS"
section_id: sec-025-8-a-negative-result
section_title: "A negative result"
section_number: 8
pages: 33-35
source_pdf: 1703.01995v3.pdf
source_sha256: e18a00c3f58c395a
toc_source: outline
doc_brief: "TRANSSERIES AS GERMS OF SURREAL FUNCTIONS — We show that Écalle’s transseries and their variants (LE and EL- series) can be interpreted as functions from positive inﬁnite surreal numbers to surreal"
---
The interaction between the unique composition ◦on R⟪ω⟫and the unique
transserial derivation on R⟪ω⟫suggests looking for compositions that are compat-
ible with a transserial derivation.
Deﬁnition 8.1. Given a transserial subﬁeld T ⊆No, a transserial derivation
∂: T →T , and a composition ◦: T × No>R →No, we say that ∂and ◦are
compatible if the following holds:
(1) if ∂f = 0, then f ◦x = f for every x;
(2) ∂f > 0 =⇒f ◦x < f ◦y whenever x < y;
(3) ∂(f ◦g) = (∂f ◦g) · ∂g.
Theorem 8.2. The unique surreal derivation ∂on R⟪ω⟫is compatible with the
unique composition on R⟪ω⟫.
Proof. Condition (1) follow at once from ker(∂) = R.
For condition (2), let f ∈R⟪ω⟫. We reason by induction on ER∆(f), where
∆= {logi(ω) : i ∈N}. If ER∆(f) = 0, then the conclusion is easy: for instance if
f = logi(ω), then f ◦g = logi(g) and the chain rule in (3) can be veriﬁed as in the
classical case, recalling also Corollary 7.6. Now suppose that ER∆(f) > 0. Write
f = P
i<α rieγi, where ER∆(γi) < ER∆(f) for all i < α. Suppose that f ◦x ≥f ◦y
for some x < y. Since the maps g 7→g ◦x, g 7→g ◦y are substitutions, they
34
ALESSANDRO BERARDUCCI AND VINCENZO MANTOVA
preserve the relation ⪯(Proposition 5.3), so we must have (r0eγ0) ◦x ≥(r0eγ0) ◦y,
so r0eγ0◦x ≥r0eγ0◦y.
Without loss of generality, we may assume that γ0̸ = 0 (by replacing f with
f −r0) and that r0 > 0 (by replacing f with −f). Under these assumptions, we
must have γ0 ◦x ≥γ0 ◦y, so by inductive hypothesis ∂γ0 ≤0. Note moreover that
since γ0 ∈J̸=0, we must have ∂γ0̸ = 0. In turn, since ∂f ∼r0eγ0∂γ0, it follows that
∂f ≥0, as desired.
Point (3) is Corollary 7.7.
□
Question 8.3. We do not know whether there is a composition and a compatible
transserial derivation (possibly with ker(∂) bigger than R) on the whole of No.
Note that the present notion of compatibility is rather weak, and for instance
it does not require the conclusion of Theorem 7.14 to hold, or even just Theorem
7.5. However, even such a weak notion does not allow the “simplest” derivation
∂: No →No of [BM] to be compatible with a composition.
Theorem 8.4. The “simplest” surreal derivation ∂: No →No in [BM] cannot be
compatible with a composition ◦: No × No>R →No.
Proof. Let y ∈No, and observe that the rules of transserial derivations yield
∂(logn(y)) =
1
Q
i<n logi(y).
Taking y = ω we obtain ∂(λ−n) =
1
Q
i<n λ−i , where
λ−n = logn(ω). Now let ∂: No →No be the “simplest derivation” in [BM]. In
that paper we showed that ∂is surjective, so in particular there is an anti-derivative
of
1
Q
n∈N λ−n . In fact we proved that there is a log-atomic number λ−ω ∈L such
that ∂(λ−ω) =
1
Q
n∈N λ−n . With a suggestive notation λ−ω is denoted logω(ω) in
[ADH], suggesting that it should be considered as an inﬁnite compositional iterate
of log(ω). In [BM] we showed that, if λ is a log-atomic number bigger than expn(ω)
for every n ∈N, then
∂(λ) =
Y
n∈N
logn(λ).
Note that there is a proper class of log-atomic numbers λ satisfying λ > expn(ω)
for all n ∈N, so the above diﬀerential equation has a proper class of solutions. Now
ﬁx such a solution λ and suppose for a contradiction that ∂is compatible with a
composition on the whole of No. By the rules for ∂and ◦we obtain
∂(λ−ω ◦λ) = (∂(λ−ω) ◦λ) · ∂(λ)
=

1
Q
n logn(ω) ◦λ

· ∂(λ)
=

1
Q
n logn(λ)

· ∂(λ) = 1.
Since ∂(λ−ω) > 0, by the compatibility conditions the function x 7→λ−ω ◦x is
strictly increasing, so there is a proper class of elements of the form λ−ω ◦x with
derivative 1. This however contradicts the fact that ker(∂) = R is a set.
□
Remark 8.5. The above result can be interpreted in diﬀerent ways. The ﬁrst is
that there could be no reasonable composition on the whole of No. The second
is that, despite the positive results in [ADH, BM], the simplest derivation in [BM]
may have some shortcomings. It is conceivable that, in order to be able to give
positive solution to Question 8.3, we should allow a proper class as the kernel of ∂.
TRANSSERIES AS GERMS OF SURREAL FUNCTIONS
