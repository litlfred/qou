---
doc_id: arxiv-1503.00315v3
doc_title: "SURREAL NUMBERS, DERIVATIONS AND TRANSSERIES"
section_id: sec-014-43-the-nested-truncation-rank
section_title: "The nested truncation rank"
section_number: 4.3
pages: 24-25
source_pdf: 1503.00315v3.pdf
source_sha256: d0593b1df8e4ffd3
toc_source: outline
doc_brief: "SURREAL NUMBERS, DERIVATIONS AND TRANSSERIES — Several authors have conjectured that Conway’s ﬁeld of surreal numbers, equipped with the exponential function of Kruskal and Gonshor, can be described"
---
deﬁne an appropriate notion of rank with ordinal values. We shall see in Section 8
that the existence of this rank is essentially equivalent to saying that No is a ﬁeld
of transseries in the sense of Schmeling.
Deﬁnition 4.27. For all x ∈No∗, the nested truncation rank NR(x) of x is
the foundation rank of −◭, namely, NR(x) := sup {NR(y) + 1 : y ◭x} ∈On. We
also set NR(0) := 0.
Note that the real numbers have all rank zero, since they do not have proper
nested truncations. We shall describe in Corollary 5.10 all the other numbers of
rank zero. Note moreover that NR(x) = NR(−x) for all x ∈No by Remark 4.6.
Proposition 4.28. For all γ ∈J, NR(± exp(γ)) = NR(γ).
Proof. The conclusion is trivial if γ = 0. If γ̸ = 0, by deﬁnition x ◭exp(γ) if and
only if x = exp(δ) for some δ ∈J∗with δ ◭γ, and x ◭−exp(γ) if and only if
x = −exp(δ) for some δ ∈J∗with δ ◭γ. By Proposition 4.12, the only numbers
δ ∈No∗such that δ ◭γ are in J∗. It follows easily by induction on NR(γ) that
NR(± exp(γ)) = NR(γ).
□
Proposition 4.29. For all m ∈M̸=1 and r ∈R∗, if r̸ = ±1, then NR(rm) =
NR(m) + 1 > NR(m).
Proof. By deﬁnition, for all x ∈No∗, x ◭rm if and only if x = sign(r)m or
x ◭sign(r)m. It follows that NR(rm) = NR(m) + 1.
□
Proposition 4.30. Let x ∈No∗. If rm ∈R∗M is a term of x, then:
(1) NR(rm) ≤NR(x);
(2) if m is not minimal in S(x), then NR(rm) < NR(x).
Proof. We prove the conclusion by induction on α := NR(x).
If m is not minimal in S(x), then there exists y ∈No∗such that y ⊳x and rm
is a term of y. By deﬁnition of the rank, we have NR(y) < α, hence NR(rm) < α
by inductive hypothesis, proving (2).
Suppose now that m is minimal, which means that we can write x = z + rm in
standard form for some z ∈No. If m = 1, then clearly NR(rm) = 0 ≤NR(x), so
we may assume that m̸ = 1.
SURREAL NUMBERS, DERIVATIONS AND TRANSSERIES
25
If r̸ = ±1, since m̸ = 1 we have x′ := z + sign(r)m ◭x.
By deﬁnition, it
follows that NR(x′) < α, and by inductive hypothesis we must have NR(m) =
NR(sign(r)m) ≤NR(x′) < α. Therefore, by Proposition 4.29, NR(rm) = NR(m) +
1 ≤α.
If r = ±1, suppose by contradiction that NR(rm) ≥α + 1. Then there exists
y ◭rm such that NR(y) ≥α. By Remarks 4.6, 4.7, we must have y = rn for some
n ∈M. Let x′ := z + rn. We claim that x′ ◭x, hence NR(x′) < α. Granted
the claim, by inductive hypothesis we have NR(y) = NR(rn) ≤NR(x′) < α, a
contradiction.
To prove the claim, by Remark 4.5 we only have to prove that z+rn is in standard
form. Suppose by contradiction that this is not the case. Then z̸ = 0 and there is
a term so ∈R∗M of z such that n ≥o, while o > m since z + rm is in standard
form.
By Proposition 4.11 it follows that n −◭o, hence NR(o) ≥NR(n) ≥α.
On the other hand, z ◭x, hence NR(z) < α. By inductive hypothesis, we get
NR(o) ≤NR(so) ≤NR(z) < α, a contradiction.
□
