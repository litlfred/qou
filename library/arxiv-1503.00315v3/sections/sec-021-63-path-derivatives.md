---
doc_id: arxiv-1503.00315v3
doc_title: "SURREAL NUMBERS, DERIVATIONS AND TRANSSERIES"
section_id: sec-021-63-path-derivatives
section_title: "Path-derivatives"
section_number: 6.3
pages: 33-35
source_pdf: 1503.00315v3.pdf
source_sha256: d0593b1df8e4ffd3
toc_source: outline
doc_brief: "SURREAL NUMBERS, DERIVATIONS AND TRANSSERIES — Several authors have conjectured that Conway’s ﬁeld of surreal numbers, equipped with the exponential function of Kruskal and Gonshor, can be described"
---
Deﬁnition 6.11. We call path a sequence of terms P : N →R∗M such that
P(i + 1) is a term of ℓ(P(i)) for all i ∈N. We call P(x) the set of paths such that
P(0) is a term of x.
Note that P(0) /∈R (as otherwise there would be no possible value for P(1)) and
P(i + 1) ∈R∗M>1 for every i (because J ∩R∗M = R∗M>1).
Remark 6.12. If λ ∈L there exists a unique path P such that P(0) = λ, and for
that path P(i) = logi(λ) ∈L for all i.
Deﬁnition 6.13. Given a path P : N →R∗M we deﬁne its path-derivative
∂(P) ∈RM as follows:
(1) if there is k ∈N such that P(k) ∈L, we let ∂(P) := Q
i<k P(i) · ∂L(P(k));
(2) if P(i) /∈L for all i ∈N, then ∂(P) := 0.
The value of ∂(P) does not depend on the choice of k in (1), since ∂L(P(i)) =
P(i)·∂L(P(i+1)) whenever P(i) ∈L, thanks to the fact that ∂L is compatible with
exp. Therefore, if P(i) ∈L, then for every k ≥i we have
∂(P) = P(0) · P(1) · . . . · P(k −1) · ∂L(P(k)).
We now wish to deﬁne ∂(x) as the sum of all the path-derivatives of the paths in
P(x). Indeed, we can prove that the family (∂(P) : P ∈P(x)) is summable.
Lemma 6.14. If P is a path, then 1 ≺P(i + 1) ⪯log(|P(i)|) ≺P(i) for all i > 0.
Proof. Trivial, since P(i) ∈J∗for all i > 0.
□
Lemma 6.15. If t ⪯u are in R∗M, and t′ is a term of ℓ(t) but not of ℓ(u), then
(t′)n ≺u
t for all n ∈N.
Proof. We need to prove n · ℓ(t′) < ℓ(u) −ℓ(t). The hypothesis on t′ implies that
ℓ(u)̸ = ℓ(t) and that r · t′ is a term of ℓ(u) −ℓ(t) for some r ∈R∗. In particular,
t′ ⪯ℓ(u) −ℓ(t). Now observe that ℓ(u) −ℓ(t) is positive and belongs to J, hence
ℓ(u) −ℓ(t) > N. Since exp(x) > xn for all x > N and n ∈N, we have
(t′)n ⪯(ℓ(u) −ℓ(t))n ≺exp(ℓ(u) −ℓ(t)) ≍u
t
for all n ∈N, as desired.
□
34
ALESSANDRO BERARDUCCI AND VINCENZO MANTOVA
Lemma 6.16. Let P, Q be two paths such that ∂(P), ∂(Q)̸ = 0.
If P(0) ⪯Q(0) and P(1)n ≺Q(0)
P (0) for all n ∈N, then ∂(P) ≺∂(Q).
More generally, suppose that there exists i such that
(1) for all j ≤i, P(j) ⪯Q(j);
(2) P(i + 1)n ≺Q(i)
P (i) for all n ∈N.
Then ∂(P) ≺∂(Q).
Proof. We prove the ﬁrst part, as the second then follows easily.
For the sake of notation, write xj := P(j) and yj := Q(j). Let k > 1 be such
that xk, yk ∈L. We need to prove that
∂(P) = x0 · x1 · . . . · xk−1 · ∂L(xk) ≺y0 · y1 · . . . · yk−1 · ∂L(yk) = ∂(Q).
We observe that y2, . . . , yk−1 ∈J are inﬁnite. Therefore, it suﬃces to prove the
stronger inequality
x0 · x1 · . . . · xk−1 · ∂L(xk) ≺y0 · y1 · ∂L(yk),
or equivalently,
x1 · . . . · xk−1 · ∂L(xk)
∂L(yk) ≺y0y1
x0
.
By Lemma 6.14, 1 ≺xk ≺. . . ≺x2 ⪯log |x1| ≺x1, and similarly yk ⪯log |y1| ≺
y1. By Proposition 6.9 we have
log(∂L(xk)) −log(∂L(yk)) ≺max {xk, yk} ⪯max{log |x1|, log |y1|}.
In particular, ∂L(xk)
∂L(yk) ≤max{|x1|, |y1|}. By the hypothesis on x1 = P(1) we get

x1 · . . . · xk−1 · ∂L(xk)
∂L(yk)

 ≤|x1|k−1 · max {|x1|, |y1|} ≤|x1|k · |y1| ≺y0y1
x0
,
reaching the desired conclusion.
□
Corollary 6.17. Let P, Q be two paths such that ∂(P), ∂(Q)̸ = 0. Suppose that
there exists i ∈N such that:
(1) for all j ≤i, P(j) ⪯Q(j);
(2) P(i + 1) is not a term of ℓ(Q(i)).
Then ∂(P) ≺∂(Q).
Proof. By Lemma 6.15 we have P(i+ 1)n ≺Q(i)
P (i) for all n ∈N. It then follows from
Lemma 6.16 that ∂(P) ≺∂(Q), as desired.
□
Lemma 6.18. Given P ∈P(x), we have NR(P(0)) ≤NR(x), and if the equality
holds, then the support of x has a minimum m and P(0) = rm for some r ∈R∗.
Similarly, for all i ∈N we have NR(P(i + 1)) ≤NR(P(i)), and if the equality
holds, then the support of ℓ(P(i)) has a minimum m and P(i + 1) = rm for some
r ∈R∗.
Proof. Immediate by Proposition 4.30.
□
Corollary 6.19. For all x ∈No, there is at most one path P ∈P(x) such that
NR(P(i)) = NR(x) for all i ∈N.
Proposition 6.20. For all x ∈No, the family (∂(P) : P ∈P(x)) is summable.
SURREAL NUMBERS, DERIVATIONS AND TRANSSERIES
35
Proof. Since ∂(P) ∈RM for all P ∈P(x), we just need to prove that no sequence
of distinct paths (Pj)j∈N in P(x) is such that ∂(P0) ⪯∂(P1) ⪯. . ..
Suppose
by contradiction that such a sequence exists. Since the paths are distinct, there
exists a minimum integer m such that Pj(m)̸ = Pk(m) for some j, k, and clearly
Pj(i) = P0(i) for all i < m and j.
Let α := NR(x). We work by primary induction on α and secondary induction
on m to reach a contradiction. Let r exp(γ) be the term of maximum ℓ-value among
{Pj(0) : j ∈N}.
If NR(γ) = α, then by Lemma 6.18 r exp(γ) is also the term of minimum ℓ-value,
hence Pj(0) = P0(0) for all j, and therefore m > 0.
If NR(γ) < α, after extracting a subsequence, we may assume that r exp(γ) =
P0(0) ⪰P1(0) ⪰. . . (possibly changing the value of m, which however will not be
relevant in this case).
Now, if Pj(1) is not a term of γ = ℓ(P0(0)) for some j ∈N, then by Corollary
6.17 we get ∂(P0) ≻∂(Pj), a contradiction. Therefore, Pj(1) is a term of γ for all
j ∈N. Consider the paths P ′
j deﬁned by P ′
j(i) := Pj(i + 1) for i ∈N and let m′ be
the minimum integer such that P ′
j(m′)̸ = P ′
k(m′) for some j, k. Clearly, in the case
NR(γ) = α we have m′ = m −1. Moreover, P ′
j ∈P(γ) for all j ∈N.
By the equality
∂(Pj) = Pj(0) · ∂(P ′
j)
and P0(0) ⪰P1(0) ⪰. . ., it follows that ∂(P ′
0) ⪯∂(P ′
1) ⪯. . .. Since we have either
NR(γ) < α, or NR(γ) = α and m′ < m, this contradicts the inductive hypothesis
that no such sequence may exist in P(γ).
Therefore, (∂(P) : P ∈P(x)) is summable, as desired.
□
