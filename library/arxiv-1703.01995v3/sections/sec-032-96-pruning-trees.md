---
doc_id: arxiv-1703.01995v3
doc_title: "TRANSSERIES AS GERMS OF SURREAL FUNCTIONS"
section_id: sec-032-96-pruning-trees
section_title: "Pruning trees"
section_number: 9.6
pages: 40-42
source_pdf: 1703.01995v3.pdf
source_sha256: e18a00c3f58c395a
toc_source: outline
doc_brief: "TRANSSERIES AS GERMS OF SURREAL FUNCTIONS — We show that Écalle’s transseries and their variants (LE and EL- series) can be interpreted as functions from positive inﬁnite surreal numbers to surreal"
---
We establish a procedure to “prune” a tree T , that is, to remove some descendants,
in such a way that its contribution c(T ) changes only by a small amount.
Deﬁnition 9.14. Let T = ⟨reγ, n, τ⟩be an admissible tree (i.e. T ∈A(reγ)), U be
a child of T (necessarily admissible), and U ′ be an admissible tree with the same
root as U. Let j be the minimum integer such that τ(j) = U.
(1) We deﬁne T [U ′/U] as T with U replaced by U ′. More precisely,
T [U ′/U] := ⟨reγ, n, τ ∗⟩
where τ ∗(i) := τ(i) for i̸ = j and τ ∗(j) := U ′. Note that if c(U ′) ≺1, then
T [U ′/U] is again an admissible tree.
(2) We deﬁne T \ U as the admissible tree obtained from T by removing the
child U. More precisely,
T \ U := ⟨reγ, n −1, τ ∗⟩
where τ ∗(i) := τ(i) for i < j and τ ∗(i) := τ(i + 1) for i ≥j.
Deﬁnition 9.15. Let T = ⟨reγ, n, τ⟩∈A(x) with size(T ) > 1. If L is a leaf of T ,
we deﬁne the minimal child of T with leaf L to be the child U = τ(j) of T such
that:
(1) L is a leaf of U (possibly L = U);
(2) among such children, R(U) is minimal with respect to ⪯;
(3) among such children, j is minimal.
TRANSSERIES AS GERMS OF SURREAL FUNCTIONS
41
Deﬁnition 9.16. Let T = ⟨reγ, n, τ⟩∈A(x) with size(T ) > 1 and let L be a leaf
of T . We deﬁne T L by induction on size(T ) as follows. Let U be the minimal child
of T with leaf L. We deﬁne:
(1) if size(U) = 1 (namely L = U), let T L := T \ L;
(2) if size(U) > 1 and c(U L) ≺1, let T L := T [U L/U];
(3) if size(U) > 1 and c(U L) ⪰1, let T L := T \ U.
Remark 9.17. Note that in all three cases, T L is still an admissible tree; in partic-
ular, in (2) this is guaranteed by the condition c(U L) ≺1, as for all children S of
an admissible tree the contribution c(S) must be inﬁnitesimal.
Lemma 9.18. Let L be a leaf in T ∈A(x), with size(T ) > 1, and let U be the
minimal child of T with leaf L. We have:
(1) size(T L) < size(T ) and R(T L) = R(T );
(2) T L ∈A(x);
(3) if T L = T \ U, then c(T ) ≍c(T L) · c(U);
(4) if T L := T [U L/U], then c(T ) = c(T L) ·
c(U)
c(UL);
(5) c(T L) ≻c(T );
Proof. We work by induction on size(T ). Point (1) is straightforward and point (2)
is Remark 9.17.
For (3), let T =: ⟨reγ, n, τ⟩and let j < n be minimal such that U = τ(j). By
deﬁnition we have
c(T ) = rec(γ)↑= · c(U) · 1
n!
Y
i<n
i̸=j
c(τ(i))
while
c(T \ U) = rec(γ)↑= ·
1
(n −1)! ·
Y
i<n
i̸=j
c(τ(i))
Thus clearly c(T \ U) ≍c(T )
c(U) and (3) follows.
A similar argument shows that if T L = T [U L/U], then c(T L) = c(T ) · c(UL)
c(U) and
we obtain (4).
For (5), just note that if T L = T \U, then c(T ) ≍c(T L)c(U), and since c(U) ≺1
we obtain c(T ) ≺c(T L); if instead T L = T [U L/U], by induction we have c(U) ≺
c(U L) and we reach the same conclusion using (4).
□
Lemma 9.19. Let T be an admissible tree and U be a proper descendant of T .
Then R(U) ≻1, and if U ′ is a proper descendant of U we have 1 ≺R(U ′)n ≺R(U)
for every n ∈N.
Proof. Suppose ﬁrst that U is a child of T . Write R(T ) = reγ, so that R(U) is a term
of γ = log↑(R(T )). Since γ ∈J, R(U) is of the form seδ with 0 < δ ∈J, so R(U) ≻1,
proving the ﬁrst conclusion. Moreover, it follows that δn ≺eδ ≍R(U) for all n ∈N.
If now U ′ is a child of U, then R(U ′) is a term of δ, so R(U ′)n ⪯δn ≺R(U), while
by the previous argument R(U ′) ≻1. The general conclusion with U a descendant
of T and U ′ a descendant of U now follows by transitivity of ⪯.
□
Proposition 9.20. Let L be a leaf in a tree T of size > 1 and let U be the minimal
child of T with leaf L. Then
c(T ) ≍c(T L) · c(L) · t
where
1 ⪯t ⪯c(R(U))2.
42
ALESSANDRO BERARDUCCI AND VINCENZO MANTOVA
Proof. We work by induction on size(T ).
Case 1. If size(U) = 1 (namely U = L), then T L = T \L and c(T ) ≍c(T L)·c(L),
so it suﬃces to take t = 1.
Case 2. Assume size(U) > 1 and c(U L) ⪰1. Then T L = T \ U, and therefore
c(T ) ≍c(T L) · c(U). We may assume by induction that c(U) ≍c(U L) · c(L) · u,
where 1 ⪯u ⪯c(R(U ′))2 and U ′ is the minimal child of U with leaf L. Substituting
we obtain
c(T ) ≍c(T L) · c(L) · c(U L) · u.
By Lemma 9.4 we have c(U L) ⪯c(R(U L)) = c(R(U)), and by Lemma 9.19 u ⪯
c(R(U ′))2 ≺c(R(U)), hence we can take t := c(U L) · u.
Case 3. Finally, assume size(U) > 1 and c(U L) ≺1. Then T L = T [U L/U],
and by Lemma 9.18 we have c(T ) = c(T L) ·
c(U)
c(UL). By inductive hypothesis we
have c(U) ≍c(U L) · c(L) · u, where reasoning as above we have 1 ⪯u ≺c(R(U)).
Substituting we get
c(T ) ≍c(T L) · c(L) · u,
hence we can take t = u.
□
