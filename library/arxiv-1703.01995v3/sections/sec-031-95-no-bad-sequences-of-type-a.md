---
doc_id: arxiv-1703.01995v3
doc_title: "TRANSSERIES AS GERMS OF SURREAL FUNCTIONS"
section_id: sec-031-95-no-bad-sequences-of-type-a
section_title: "No bad sequences of type (A)"
section_number: 9.5
pages: 39-40
source_pdf: 1703.01995v3.pdf
source_sha256: e18a00c3f58c395a
toc_source: outline
doc_brief: "TRANSSERIES AS GERMS OF SURREAL FUNCTIONS — We show that Écalle’s transseries and their variants (LE and EL- series) can be interpreted as functions from positive inﬁnite surreal numbers to surreal"
---
sequences of type (A) do not exist.
Proposition 9.13. Let x ∈∆α+1. Then A(x) contains no bad sequences of type
(A).
Proof. For a contradiction let (Ti)i∈N be a bad sequence in A(x) of type (A). By
Proposition 9.9 the sequence of terms (R(Ti) : i ∈N) cannot be constant, so by
40
ALESSANDRO BERARDUCCI AND VINCENZO MANTOVA
taking a subsequence we can assume that the terms R(Ti) are distinct, and since
they are all terms of x, we may also assume (taking another subsequence) that
R(T0) ≻R(T1) ≻R(T2) ≻. . .. By Proposition 9.3 it then follows that c(R(Tn)) ≻
c(R(Tn+1)) for every n ∈N.
Let i ∈N and write Ti = ⟨rieγi, ni, τi⟩. By assumption, for any child U = τi(j)
of Ti we have R(U) ≻γ0 −γi (this holds vacuously if Ti has no children). We
claim that for any such U we must have R(U) ∈Term(γ0). Indeed by construction
R(U) ∈Term(γi); therefore, if R(U) /∈Term(γ0), then R(U) would be a term of
the diﬀerence γ0 −γi, contradicting the assumption R(U) ≻γ0 −γi.
We have thus proved that all the roots of the children of the trees Ti are terms
of γ0 = log↑(R(T0)); hence, we can replace the root of each Ti with eγ0 obtaining a
new sequence T ′
i := ⟨eγ0, ni, τi⟩in A(eγ0). Since Ti and T ′
i have the same children,
by Lemma 9.4(2) we have:
c(Ti)
c(T ′
i) ≍c(R(Ti))
c(R(T ′
i)) ≍c(eγi)
c(eγ0).
By Proposition 5.17, the family (c(T ′) : T ′ ∈A(eγ0)) is summable. Therefore, after
extracting a subsequence we may assume that
c(T ′
i )
c(T ′
i+1) ⪰1 (note that the inequality
is not necessarily strict, because the trees T ′
i might not be distinct). It follows that
c(Ti)
c(Ti+1) ≍
c(R(Ti))
c(R(Ti+1)) ·
c(T ′
i)
c(T ′
i+1) ⪰
c(R(Ti))
c(R(Ti+1)) ≻1.
Therefore, (Ti)i∈N is not bad.
□
