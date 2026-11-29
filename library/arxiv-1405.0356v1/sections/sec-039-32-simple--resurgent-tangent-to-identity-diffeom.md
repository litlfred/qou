---
doc_id: arxiv-1405.0356v1
doc_title: "Introduction to 1 -summability and resurgence"
section_id: sec-039-32-simple--resurgent-tangent-to-identity-diffeom
section_title: "Simple -resurgent tangent-to-identity diffeomorphisms"
section_number: 32
pages: 109-110
source_pdf: 1405.0356v1.pdf
source_sha256: 7b317d0f45080113
toc_source: outline
doc_brief: "Introduction to 1 -summability and resurgence — This text is about the mathematical use of certain divergent power series. The ﬁrst part is an introduction to 1-summability."
---
Let us give ourselves a non-empty closed discrete subset Ωof C which is stable under addition.
Recall that, according to Section 22, Ω-resurgent tangent-to-identity diﬀeomorphisms form a
group ˜
G RES(Ω) for composition (subgroup of the group ˜
G = id +C[[z−1]] of all formal tangent-
to-identity diﬀeomorphisms at ∞).
Deﬁnition 32.1. We call simple Ω-resurgent tangent-to-identity diﬀeomorphism any ˜f = id + ˜ϕ ∈
˜
G RES where ˜ϕ is a simple Ω-resurgent series. We use the notations
˜
G simp(Ω) := { ˜f = id + ˜ϕ | ˜ϕ ∈˜
Rsimp
Ω
},
˜
G simp
σ
(Ω) := ˜
G simp(Ω) ∩˜
Gσ for σ ∈C.
We deﬁne ∆ω :
˜
G simp(Ω) →˜
Rsimp
−ω+Ωfor any ω ∈Ωby setting
∆ω(id + ˜ϕ) := ∆ω ˜ϕ.
Recall that, in Section 15, ∂˜f was deﬁned as the invertible formal series 1 + ∂˜ϕ for any
˜f = id + ˜ϕ ∈˜
G . Clearly ˜f ∈˜
G simp(Ω) =⇒∂˜f ∈˜
G simp(Ω).
Theorem 32.2. The set
˜
G simp(Ω) is a subgroup of
˜
G RES(Ω), the set
˜
G simp
0
(Ω) is a subgroup
of ˜
G RES
0
(Ω). For any ˜f, ˜g ∈˜
G simp(Ω) and ω ∈Ω, we have
∆ω(˜g ◦˜f) = (∂˜g) ◦˜f · ∆ω ˜f + e−ω( ˜f−id) · (∆ωg) ◦˜f,
(206)
˜h = ˜f◦(−1)
=⇒
∆ω˜h = −e−ω(˜h−id) · (∆ω ˜f) ◦˜h · ∂˜h.
(207)
Proof. The stability under group composition stems from Theorem 30.9, since (id + ˜ψ)◦(id + ˜ϕ) =
id + ˜ϕ + ˜ψ ◦(id + ˜ϕ). The stability under group inversion is proved from Lagrange reversion for-
mula as in the proof of Theorem 22.4, adapting the arguments of the proof of Theorem 30.9.
Formula (206) results from (185), and formula (207) follows by choosing g = f◦(−1).
109
