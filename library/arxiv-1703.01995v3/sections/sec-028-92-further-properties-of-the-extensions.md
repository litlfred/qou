---
doc_id: arxiv-1703.01995v3
doc_title: "TRANSSERIES AS GERMS OF SURREAL FUNCTIONS"
section_id: sec-028-92-further-properties-of-the-extensions
section_title: "Further properties of the extensions"
section_number: 9.2
pages: 36-37
source_pdf: 1703.01995v3.pdf
source_sha256: e18a00c3f58c395a
toc_source: outline
doc_brief: "TRANSSERIES AS GERMS OF SURREAL FUNCTIONS — We show that Écalle’s transseries and their variants (LE and EL- series) can be interpreted as functions from positive inﬁnite surreal numbers to surreal"
---
∆α →No is a substitution when α ≥3 (Corollary 5.20). In particular, c preserves
the ordering and the dominance relation ≺by Proposition 5.3. We observe that
I(α) implies similar monotonicity properties for α < 3, and also for terms in ∆α+1.
Proposition 9.3. For all x, y ∈∆α, and for all x, y ∈∆α+1 ∩R∗M, we have
x < y →c(x) < c(y) and x ≺y →c(x) ≺c(y).
TRANSSERIES AS GERMS OF SURREAL FUNCTIONS
37
Proof. If α is 0 or 1, then for all x, y ∈∆α we have x < y →c(x) < c(y) and
x ≺y →c(x) ≺c(y) by deﬁnition of pre-substitution.
The same conclusion
holds for α ≥3 by Corollary 5.19 and Proposition 5.3. For α = 2, note that by
Proposition 5.18, if we expand some x ∈∆2 \ R as x = r0eλ0 + P
1≤i<β rieλi + s
(where ri, s ∈R, λi ∈∆, and λi > λj for all i ≤j < β), we have
c(x) = r0ec0(λ0) +
X
1≤i<β
riec0(λi) + s,
while c(r) = r for all r ∈R by Proposition 5.16. By deﬁnition of pre-substitution,
it follows at once that c(x) ∼r0ec0(λ0), and in turn, that c(x) > 0 if and only if
x > 0 (and obviously c(r) > 0 if and only if r > 0). Since ∆2 is an additive group,
we have x < y →c(x) < c(y) for all x, y ∈∆2. By the same argument, it also
follows that x ≺y →c(x) ≺c(y) for all x, y ∈∆2.
Now take some x, y ∈∆α+1 ∩R∗M. Write x = reγ, y = seδ, with r, s ∈R∗
and γ, δ ∈J. By Proposition 5.17, c(reγ) and c(seδ) are well deﬁned and equal
to respectively rec(γ), sec(δ). We observe that if γ < δ, then c(γ) < c(δ), and if
moreover 0 < γ, then 0 < c(γ) and γ ≺δ, so c(γ) ≺c(δ). This easily implies that
x < y →c(x) < c(y) and x ≺y →c(x) ≺c(y).
□
We also need the following properties of admissible trees.
Lemma 9.4. Let x ∈∆α+1 and T = ⟨reγ, n, τ⟩∈A(x). We have:
(1) rec(γ)↑= ≍rec(γ) = c(reγ) = c(R(T ));
(2) if reγ = R(T ) /∈∆, then c(T ) ≍c(R(T )) · Q
i<n c(τ(i));
(3) if U = τ(i) is a child of T , then c(U) is inﬁnitesimal;
(4) if U is a proper descendant of T , then c(U) is inﬁnitesimal;
(5) c(T ) ⪯c(R(T ));
(6) if size(T ) > 1, then all the leaves of T have root in ∆.
Proof. (1) follows from Proposition 5.17.
(2), (3), (4) follow at once from the deﬁnitions and (1).
(5) If λ = R(T ) ∈∆, then c(T ) ∈Term(c0(λ)), so c(T ) ⪯c0(λ) = c(R(T ))
as desired. If R(T ) /∈∆, then c(T ) ≍c(R(T )) · Q
i<n c(τ(i)) by (2), and since
c(τ(i)) ≺1 for each i < n by (3), we reach the same conclusion.
(6) Assume size(T ) > 1, and let L be a leaf of T . Then L is a leaf of some child of
T . Reasoning by induction, we may directly assume, without loss of generality, that
L is a child of T . Write L = ⟨seδ, 0, σ⟩. Note that seδ is a term of γ = log↑(R(T )) ∈
J, so R(L) = seδ ≻1. By Proposition 9.3, it follows that c(R(L)) ≻1. Now suppose
by contradiction that seδ /∈∆. Then (2) implies that c(L) ≍c(R(T )) ≻1, but by
(4) we must have c(L) ≺1. Therefore, seδ ∈∆, as desired.
□
