---
doc_id: arxiv-1503.00315v3
doc_title: "SURREAL NUMBERS, DERIVATIONS AND TRANSSERIES"
section_id: sec-009-32-ressayre-form
section_title: "Ressayre form"
section_number: 3.2
pages: 14-15
source_pdf: 1503.00315v3.pdf
source_sha256: d0593b1df8e4ffd3
toc_source: outline
doc_brief: "SURREAL NUMBERS, DERIVATIONS AND TRANSSERIES — Several authors have conjectured that Conway’s ﬁeld of surreal numbers, equipped with the exponential function of Kruskal and Gonshor, can be described"
---
under exp of the purely inﬁnite surreal numbers:
exp(J) = M = ωNo.
Since No = R((M)) = R((ωNo)), it then follows that No = R((exp(J))) as well,
namely every surreal number x ∈No can be written uniquely in the form
x =
X
γ∈J
rγ exp(γ)
where rγ̸ = 0 if and only if exp(γ) ∈S(x). We call this the Ressayre form of
x ∈No. We stress the fact that, unlike the case of normal form x = P
y∈No ayωy,
the summation is indexed by elements of J.
Deﬁnition 3.6. Given a non-zero number x = P
γ∈J rγ exp(γ) we deﬁne ℓ(x) ∈J
as the maximal γ such that rγ̸ = 0, or in other words, as the logarithm γ of the
largest monomial m = exp(γ) in its support.
It is easy to verify that ℓ: No \ {0} →J satisﬁes:
(1) ℓ(x + y) ≤max{ℓ(x), ℓ(y)}, with the equality holding if ℓ(x)̸ = ℓ(y);
(2) ℓ(xy) = ℓ(x) + ℓ(y).
This makes −ℓinto a Krull valuation. We call ℓ(x) the ℓ-value of x.
Remark 3.7. Given x, y ∈No∗we have
• x ⪯y if and only if ℓ(x) ≤ℓ(y),
• x ≺y if and only if ℓ(x) < ℓ(y),
• x ≍y if and only if ℓ(x) = ℓ(y),
SURREAL NUMBERS, DERIVATIONS AND TRANSSERIES
15
• x ∼y if and only if ℓ(x −y) < ℓ(x).
In particular, if x ≻1, then ℓ(x) > 0, hence ℓ(x) ≻1. We also observe that if x̸ ≍1,
then ℓ(x) ∼log(x).
