---
doc_id: arxiv-1503.00315v3
doc_title: "SURREAL NUMBERS, DERIVATIONS AND TRANSSERIES"
section_id: sec-025-9-pre-derivations
section_title: "Pre-derivations"
section_number: 9
pages: 44-46
source_pdf: 1503.00315v3.pdf
source_sha256: d0593b1df8e4ffd3
toc_source: outline
doc_brief: "SURREAL NUMBERS, DERIVATIONS AND TRANSSERIES — Several authors have conjectured that Conway’s ﬁeld of surreal numbers, equipped with the exponential function of Kruskal and Gonshor, can be described"
---
The purpose of this section is to show that ∂L (Deﬁnition 6.7) is the simplest
function (in the sense of 9.6) with positive values satisfying the inequalities of
Proposition 6.5. As anticipated in the introduction, we call such functions “pre-
derivations”.
Deﬁnition 9.1. A pre-derivation is a map DL : L →R>0M such that
log (DL(λ)) −log (DL(µ)) ≺max {λ, µ}
and DL(exp(λ)) = exp(λ)DL(λ) for all λ, µ ∈L.
By Theorem 6.32, any pre-derivation can be extended to a surreal derivation.
We shall verify that ∂L has an inductive deﬁnition that involves a variant of the
inequalities of Deﬁnition 9.1. As a corollary, ∂L is the simplest pre-derivation. We
ﬁrst observe that pre-derivations must satisfy the following condition.
Proposition 9.2. If DL is a pre-derivation, then
log
 
DL(λ)
Ql−1
i=0 logi(λ)
!
−log
 
DL(µ)
Qm−1
i=0 logi(µ)
!
≺max {logl(λ), logm(µ)}
for all λ, µ ∈L and l, m ∈N.
Proof. The conclusion follows trivially from
log(DL(logl(λ))) −log(DL(logm(µ))) ≺max {logl(λ), logm(µ)}
since
DL(λ)
Ql−1
i=0 logi(λ) = DL(logl(λ)) and
DL(µ)
Qm−1
i=0
logi(µ) = DL(logm(µ)).
□
We now use the above inequalities to give an inductive deﬁnition for ∂L.
Lemma 9.3. Let x ∈No be such that x > N. If α ∈On is the minimum ordinal
such that κ−α ⪯K x, then κ−α ≤s x.
Proof. Let z ∈No be the unique number such that x ≍K κ−z. It follows that
κ−z ≤s x. Therefore, α ∈On is the minimum ordinal such that −α ≤−z. Since
the representation −α = ∅| {−β : β < α} is simple, and −z < −β for all β < α,
we have −α ≤s −z. It follows that κ−α ≤s κ−z ≤s x, as desired.
□
Lemma 9.4. For all λ ∈L, ∂L(λ) is the simplest number x ∈No>0 such that
log
 
x
Ql−1
i=0 logi(λ)
!
−log
 
∂L(µ)
Qm−1
i=0 logi(µ)
!
≺max {logl(λ), logm(µ)}
for all µ ∈L such that µ <s λ and for all l, m ∈N.
Proof. Let λ ∈L and let x ∈No>0 be a number satisfying the above inequalities.
We need to prove that ∂L(λ) ≤s x. If λ = ω, then ∂L(λ) = 1, and we already know
that 1 ≤s x since x > 0. For arbitrary λ, we claim that log(∂L(λ)) ⊴log(x). When
λ̸ = ω, this clearly implies that ∂L(λ) −◭x, hence ∂L(λ) ≤s x by Theorem 4.26.
Since ∂L is a pre-derivation, we have
log
 
∂L(λ)
Ql−1
i=0 logi(λ)
!
−log
 
∂L(µ)
Qm−1
i=0 logi(µ)
!
≺max {logl(λ), logm(µ)}
SURREAL NUMBERS, DERIVATIONS AND TRANSSERIES
45
for all l, m ∈N and µ ∈L. It follows that
log
 
x
Ql−1
i=0 logi(λ)
!
−log
 
∂L(λ)
Ql−1
i=0 logi(λ)
!
≺max {logl(λ), logm(µ)}
for all l, m ∈N and µ <s λ. Expanding the two logarithms, we get
(9.1)
log(x) −log(∂L(λ)) ≺max {logl(λ), logm(µ)}
for all l, m ∈N and µ <s λ.
In order to prove log(∂L(λ)) ⊴log(x), let m be a monomial in the support of
log(∂L(λ)). We need to prove that
log(x) −log(∂L(λ)) ≺m.
Let α be the minimum ordinal such that κ−α ⪯K λ. By Lemma 9.3, we have
κ−α ≤s λ. Note moreover that κ−α ⪯K λ ≺K κ−β for all β < α. We distinguish
two cases.
If λ = κ−α, then log(∂L(λ)) = −P
β<α
P∞
i=1 logi(κ−β). Therefore, m is of the
form logi(κ−β) for some β < α and i ∈N.
Note that κ−β <s κ−α = λ and
κ−β ≻K κ−α. It follows that logl(λ) < logi(κ−β) for all l ∈N. Taking µ = κ−β and
m = i in (9.1), we get log(x) −log(∂L(λ)) ≺logi(κ−β) = m, as desired.
If λ̸ = κ−α, then log(∂L(λ)) = −P
κ−β⪰Kλ
P∞
i=1 logi(κ−β) + P∞
i=1 logi(λ), and
κ−α <s λ. By the choice of α we also have κ−α ⪯K λ, which means that for all
l ∈N there exists m ∈N such that logm(κ−α) < logl(λ). Since κ−α <s λ, we can
take µ = κ−α in (9.1) and deduce that for all l ∈N we have
log(x) −log(∂L(λ)) ≺logl(λ).
If m = logl(λ) for some l ∈N, we are done. If m = logi(κ−β) for some i ∈N and
some κ−β ⪰K λ, then there exists l such that logl(λ) < logi(κ−β), and therefore
log(x) −log(∂L(λ)) ≺logl(λ) ≺logi(κ−β) = m,
as desired.
□
Remark 9.5. Lemma 9.4 shows that one can deﬁne inductively ∂L(λ) as the simplest
x ∈No>0 satisfying the inequalities of the lemma. However, the fact that x is the
simplest such number is not essential, and other choices of x ∈R∗M satisfying the
same inequalities are possible and lead to other surreal derivations.
Theorem 9.6. Let DL : L →No>0 be a pre-derivation. If λ ∈L is a number of
minimal simplicity such that DL(λ)̸ = ∂L(λ), then ∂L(λ) <s DL(λ).
Proof. Let λ ∈L is a number of minimal simplicity such that DL(λ)̸ = ∂L(λ).
By assumption, DL(µ) = ∂L(µ) for all µ <s λ. Since DL is a pre-derivation, by
Proposition 9.2 it follows that for all µ <s λ and l, m ∈N we have
log
 
DL(λ)
Ql−1
i=0 logi(λ)
!
−log
 
∂L(µ)
Qm−1
i=0 logi(µ)
!
≺max {logl(λ), logm(µ)} .
By Lemma 9.4, this implies that ∂L(λ) <s DL(λ), as desired.
□
46
ALESSANDRO BERARDUCCI AND VINCENZO MANTOVA
Remark 9.7. A similar argument can be applied to the function ∂′
L of Deﬁnition 6.6
to prove that for all λ ∈L, ∂′
L(λ) is the simplest inﬁnite number x ∈No>0 such
that for all µ <s λ and l, m ∈N we have
log
 
x
Ql−1
i=0 logi(λ)
!
−log
 
∂′
L(µ)
Qm−1
i=0 logi(µ)
!
≺max {logl(λ), logm(µ)} .
In particular, ∂′
L is the simplest pre-derivation with only inﬁnite values.
