---
doc_id: arxiv-1503.00315v3
doc_title: "SURREAL NUMBERS, DERIVATIONS AND TRANSSERIES"
section_id: sec-020-62-derivatives-of-log-atomic-numbers
section_title: "Derivatives of log-atomic numbers"
section_number: 6.2
pages: 31-33
source_pdf: 1503.00315v3.pdf
source_sha256: d0593b1df8e4ffd3
toc_source: outline
doc_brief: "SURREAL NUMBERS, DERIVATIONS AND TRANSSERIES — Several authors have conjectured that Conway’s ﬁeld of surreal numbers, equipped with the exponential function of Kruskal and Gonshor, can be described"
---
shall construct a surreal derivation by ﬁrst giving its values on the class L. Clearly,
if we want to take a function D : L →No and extend it to a surreal derivation,
it must at least satisfy the inequality of Proposition 6.5, and also D(λ) > 0 for all
λ ∈L.
With some heuristics, it is not diﬃcult to ﬁnd a map ∂′
L : L →No>0 satisfying
the inequalities of Proposition 6.5 and compatible with exp. If λ ∈L, we note that
we must have ∂′
L(λ) = λ·∂′
L(log λ). Iterating, we obtain ∂′
L(λ) = λ·log(λ)·log2(λ)·
. . .·logi−1(λ)·∂′
L(logi(λ)), or equivalently ∂′
L(λ) = exp(log(λ)+ log2(λ)+ log3(λ)+
. . . + logi(λ)) · ∂′
L(logi(λ)). This suggests the following deﬁnition.
Deﬁnition 6.6. If λ ∈L, we let
∂′
L(λ) := exp
 ∞
X
i=1
logi(λ)
!
.
32
ALESSANDRO BERARDUCCI AND VINCENZO MANTOVA
We remark that (logi(λ))∞
i=1 is a strictly decreasing sequence of monomials, hence
it is summable. It is an easy exercise to check that ∂′
L does satisfy the inequalities
of Proposition 6.5. It can be further shown that ∂′
L extends to a surreal derivation
∂′ : No →No (using Theorem 6.32). However, this derivation is not the “simplest”
possible one with respect to the simplicity relation, and moreover, its behavior is
not really nice; for instance, there is no x ∈No such that ∂′(x) = 1.
The simplest function ∂L : L →No>0 satisfying the inequalities of Proposition
6.5 is given by a similar but diﬀerent formula involving the subclass of the κ-
numbers (those with indexes of the form −α where α is an ordinal, see Deﬁnition
5.21 and Remark 5.25). We postpone to Section 9 the proof that ∂L is indeed the
simplest one.
Deﬁnition 6.7. If λ ∈L, we let
∂L(λ) := exp

−
X
κ−α⪰Kλ
∞
X
i=1
logi(κ−α) +
∞
X
i=1
logi(λ)


where α ranges in On.
Remark 6.8. The sequence (κ−α)α∈On is decreasing (see Remark 5.25), guarantee-
ing that the family (logi(κ−α)) in the deﬁnition of ∂L(λ) is summable. The largest
possible value of κ−α is κ0 = ω, which implies that if λ ≻K ω we have
∂L(λ) = exp
 ∞
X
i=1
logi(λ)
!
= ∂′
L(λ).
Another special case is when λ = κ−α for some α ∈On. In this case the terms
of the form logi(λ) cancel out and the formula specializes to:
∂L(κ−α) = exp

−
X
β<α
∞
X
i=1
logi(κ−β)


where β ranges in On. In particular, ∂L(ω) = ∂L(κ0) = 1.
In any case, we have ∂L(λ) ∈M for all λ ∈L.
Before proving that ∂L : L →No>0 extends to a surreal derivation ∂: No →No,
let us ﬁrst verify that the necessary condition given by Proposition 6.5 is met.
Proposition 6.9. For all λ, µ ∈L, log(∂L(λ)) −log(∂L(µ)) ≺max {λ, µ}.
Proof. Without loss of generality we may assume that µ < λ. Clearly, the inequality
κ−α ⪰K λ implies κ−α ⪰K µ, hence
log(∂L(λ)) −log(∂L(µ)) =
X
µ⪯Kκ−α≺Kλ
∞
X
i=1
logi(κ−α) +
∞
X
i=1
(logi(λ) −logi(µ)),
where α ranges in On. It follows that
log(∂L(λ)) −log(∂L(µ)) ⪯max
i≥1

logi(λ), logi(µ),
max
µ⪯Kκ−α≺Kλ {logi(κ−α)}

.
However, if κ−α ≺K λ, then logi(κ−α) ≺λ for all i ≥1, and moreover logi(µ) ≺
µ ≺λ and logi(λ) ≺λ for all i ≥1. Therefore, the right hand side of the above
inequality is ≺λ = max{λ, µ}, as desired.
□
SURREAL NUMBERS, DERIVATIONS AND TRANSSERIES
33
Proposition 6.10. For all λ ∈L, ∂L(exp(λ)) = exp(λ)∂L(λ).
Proof. Let λ ∈L. Clearly, κ−α ⪰K λ if and only if κ−α ⪰K exp(λ). Therefore,
∂L(exp(λ)) = exp

−
X
κ−α⪰Kexp(λ)
∞
X
i=1
logi(κ−α) +
∞
X
i=1
logi(exp(λ))

=
= exp

−
X
κ−α⪰Kλ
∞
X
i=1
logi(κ−α) +
∞
X
i=1
logi(λ) + λ

= exp(λ)∂L(λ).
□
The proof that ∂L extends to a surreal derivation is done by induction on the
rank NR, and uses ideas from [Sch01]. In the proof we shall not use the actual
deﬁnition of ∂L, but only the fact that ∂L satisﬁes the inequalities of Proposition
6.5, is compatible with exp, and takes values in R∗M.
