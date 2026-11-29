---
doc_id: bar-natan-1997-non-associative-tangles
doc_title: "Non-associative tangles"
section_id: page-026
section_title: "Page 26"
section_number: null
pages: 26-26
source_pdf: bar-natan-1997-non-associative-tangles.pdf
source_sha256: e0dc094cec9aab7f
toc_source: undetermined
doc_brief: "Non-associative tangles — Following Drinfel’d, Kontsevich and Piunikhin, we study the iterated integral expression for the holonomy of the formal Knizhnik-Zamolodchikov con- nection, ﬁnding that by"
---
26
DROR BAR-NATAN
Start the induction with R1 = 1 +
/2 and Φ1 = 1. Then for an arbitrary m > 1
assume that a non-degenerate Φm−1 ∈FmAP3 and a symmetric non-degenerate
Rm−1 ∈FmAP2 solve
and
± up to and including degree m −1, that Rm−1 =
1 +
/2 mod RmAP2, and that
||Φm−1||2 = 1
mod RmAP3.
(9)
Set Rm,0 = Rm−1 and Φm,0 = Φm−1.
We will attempt to ‘improve’ (Rm,0, Φm,0)
via a ﬁve-step procedure, each time replacing (Rm,i−1, Φm,i−1) (i = 1, . . . , 5) by
(Rm,i, Φm,i), with each step bringing us closer to a solution of
and
± in all degrees
up to and including degree m. The result of the last step, (Rm,5, Φm,5), will actually
solve
and
± to the required degree, and will serve as the seed (Rm, Φm) for the
solution in the following degree.
Let µi ∈AP4 and ψ±,i ∈AP3 be the degree m ‘mistakes’ in
and
± when using
Rm,i and Φm,i:
1 + µi = Φ123
m,i · (1 ⊗∆⊗1)(Φm,i) · Φ234
m,i · (1 ⊗1 ⊗∆)(Φ−1
m,i) · (∆⊗1 ⊗1)(Φ−1
m,i)
(10)
1 + ψ±,i = (∆⊗1)(R∓1
m,i) · Φ123
m,i · (R±1
m,i)23 · (Φ−1
m,i)132 · (R±1
m,i)13 · Φ312
m,i
(11)
(both equations taken modulo RmAP).
Setting Rm,i = Rm,i−1 + ri and Φm,i = Φm,i−1 + ϕi, we will search for ri ∈GmAP2
and for ϕi ∈GmAP3 that will make the mistakes µi and ψ±,i be ‘simpler’ than their
predecessors µi−1 and ψ±,i−1. From (10) and (11) it is easy to read the following
formulas for the ‘new’ mistakes in terms of the ‘old’ mistakes and the correction
terms ϕi and ri:
(12)
µi = µi−1 + ϕ234
i
−(∆⊗1 ⊗1)(ϕi) + (1 ⊗∆⊗1)(ϕi) −(1 ⊗1 ⊗∆)(ϕi) + ϕ123
i
= µi−1 + dϕi,
ψ±,i = ψ±,i−1 +
h
ϕ123
i
−ϕ132
i
+ ϕ312
i
± (r23
i −(∆⊗1)(ri) + r13
i )
i
.
(13)
Setting ψi = (ψ+,i + ψ−,i)/2 and ψdiﬀ,i = (ψ+,i −ψ−,i)/2, we see that (13) is
equivalent to the following two equations:
ψi = ψi−1 + ∪∪21(ϕi);
ψdiﬀ,i = ψdiﬀ,i−1 + (d ⊗1)(ri).
(14)
We aim to ﬁnd ϕi and ri that will make the left hand sides of the above equations
as simple as possible, hopefully even vanishing. The ﬁrst step towards doing so is
to ﬁnd relations between the determined parts of the right hand sides of the above
equations, namely between µi−1 and ψ±,i−1.
