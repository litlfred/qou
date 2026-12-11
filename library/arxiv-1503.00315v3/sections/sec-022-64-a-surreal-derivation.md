---
doc_id: arxiv-1503.00315v3
doc_title: "SURREAL NUMBERS, DERIVATIONS AND TRANSSERIES"
section_id: sec-022-64-a-surreal-derivation
section_title: "A surreal derivation"
section_number: 6.4
pages: 35-38
source_pdf: 1503.00315v3.pdf
source_sha256: d0593b1df8e4ffd3
toc_source: outline
doc_brief: "SURREAL NUMBERS, DERIVATIONS AND TRANSSERIES — Several authors have conjectured that Conway’s ﬁeld of surreal numbers, equipped with the exponential function of Kruskal and Gonshor, can be described"
---
∂: No →No by summing all the path-derivatives.
Deﬁnition 6.21. We deﬁne ∂: No →No by
∂(x) :=
X
P ∈P(x)
∂(P).
We claim that ∂: No →No is indeed a surreal derivation.
Deﬁnition 6.22. Given x ∈No \ R, its dominant path is the path Q ∈P(x)
such that Q(0) is the term of maximum non-zero ℓ-value of x and Q(i + 1) is the
leading term of ℓ(Q(i)) for all i ∈N.
Lemma 6.23. If x ∈No \ R and Q is the dominant path of x, then ∂(Q)̸ = 0 and
∂(Q) is the leading term of ∂(x).
Proof. Let Q ∈P(x) be the dominant path of x. Without loss of generality, we may
assume that x̸ ≍1 (if x ≍1, it suﬃces to subtract the leading real number), so that
Q(0) is the leading term of x, and Q(i + 1) is the leading term of ℓ(Q(i)). Letting
ℓi be the i-fold composition ℓ◦. . .◦ℓ, it follows that ℓ(Q(i)) = ℓi+1(x) for all i ∈N.
By Corollary 5.11, there exists k ∈N such that Q(k) ∈L, and therefore ∂(Q)̸ = 0.
Let P ∈P(x) be any other path diﬀerent from Q and such that ∂(P)̸ = 0.
We distinguish two cases. Suppose ﬁrst that P(i + 1) is a term of ℓ(Q(i)) for all
i. By deﬁnition of Q, this clearly implies that Q(i) ⪰P(i) for all i ∈N. Moreover,
we must have Q(i) = P(i) for all i > k. Since Q̸ = P, there must be an i ≤k such
that Q(i) ≻P(i), and it follows immediately that ∂(Q) ≻∂(P).
36
ALESSANDRO BERARDUCCI AND VINCENZO MANTOVA
In the other case, take the minimal j ∈N such that P(j + 1) is not a term
of ℓ(Q(j)). By deﬁnition of Q, we have Q(i) ⪰P(i) for all j ≤i. By Corollary
6.17, we have ∂(Q) ≻∂(P) in this case as well. Since ∂(x) = P
P ∈P(x) ∂(P) by
deﬁnition, we get that ∂(Q) is the leading term of ∂(x), as desired.
□
Corollary 6.24. For all x ∈No, ∂(x) = 0 if and only if x ∈R.
Proof. By Lemma 6.23, if x /∈R, then ∂(x)̸ = 0.
Conversely, if x ∈R, then
P(x) = ∅, whence ∂(x) = 0, as desired.
□
Corollary 6.25. If x > N, then ∂(x) > 0.
Proof. By Lemma 6.23, it suﬃces to prove that if x > N and P is the dominant
path of x, then ∂(P) > 0.
By deﬁnition, ∂(P) = P(0) · P(1) · . . . · P(k −1) · ∂L(P(k)), where k is such
that P(k) ∈L. We can easily prove by induction that P(i) > N for all i. Clearly
P(0) > N holds by assumption. If P(i) > N, then ℓ(P(i)) > 0; since P(i + 1) is
the leading term of ℓ(P(i)), we must have P(i + 1) > 0 as well. Since P(i + 1) ∈J,
it follows that P(i + 1) > N, concluding the induction. Moreover, ∂L(P(k)) > 0,
since ∂L takes only positive values. Therefore, ∂(P) > 0, as desired.
□
Proposition 6.26. The function ∂is strongly linear, hence strongly additive.
Proof. It suﬃces to observe that if x = P
m xmm, then
∂(x) =
X
P ∈P(x)
∂(P) =
X
m∈S(x)
X
P ∈P(m)
xm∂(P) =
X
m
xm∂(m).
By Remark 2.10 it follows that ∂is strongly additive.
□
Proposition 6.27. For all γ ∈J, ∂(exp(γ)) = exp(γ)∂(γ).
Proof. Let γ ∈J. Consider the bijection P(exp(γ)) →P(γ) sending P ∈P(exp(γ))
to the path P ′ ∈P(γ) deﬁned by P ′(i) := P(i + 1) for i ∈N. Recall that by
deﬁnition ∂(P) = exp(γ) · ∂(P ′). We thus obtain
∂(exp(γ)) =
X
P ∈P(exp(γ))
∂(P) = exp(γ)
X
P ∈P(γ)
∂(P) = exp(γ)∂(γ).
□
Proposition 6.28. For all x, y ∈No, ∂(xy) = x∂(y) + y∂(x).
Proof. We ﬁrst prove the conclusion on M. Let m, n ∈M and write m = exp(γ), n =
exp(δ) with γ, δ ∈J. By Proposition 6.27, we get ∂(m) = exp(γ)∂(γ), ∂(n) =
exp(δ)∂(δ) and ∂(mn) = exp(γ + δ)∂(γ + δ). By Proposition 6.26, we conclude
∂(mn) = m∂(n) + ∂(m)n.
For the general case, let x, y ∈No and write x = P
m xmm and y = P
n ynn. By
Proposition 6.26 again, ∂(xy) = ∂(P
m,n xmynmn) = P
m,n xmyn∂(mn) = P
m,n(xmm·
yn∂(n) + xm∂(m) · ynn) = x∂(y) + y∂(x), as desired.
□
Corollary 6.29. For all x ∈No, ∂(exp(x)) = exp(x)∂(x).
Proof. Let x ∈No. Write x = γ + r + ε with γ ∈J, r ∈R, ε ∈o(1). Since
ε is inﬁnitesimal, we can apply the strong additivity (Proposition 6.26) and the
Leibniz rule (Proposition 6.28) as in Remark 6.2 to obtain ∂(exp(ε)) = exp(ε)∂(ε).
Since γ ∈J, we have ∂(exp(γ)) = exp(γ)∂(γ) by Proposition 6.27. By Corollary
6.24, we also have ∂(exp(r)) = 0 = exp(r)∂(r). By Leibniz’ rule (Proposition 6.28)
SURREAL NUMBERS, DERIVATIONS AND TRANSSERIES
37
applied to the product exp(γ) exp(r) exp(ε) = exp(x) we conclude that ∂(exp(x)) =
exp(x)∂(x), as desired.
□
Therefore, ∂is a surreal derivation.
Theorem 6.30. The function ∂: No →No is a surreal derivation extending ∂L.
Proof. The function ∂satisﬁes Leibniz’ rule by Proposition 6.28, strong additivity
by Proposition 6.26, it is compatible with exponentiation by Corollary 6.29, its
kernel is R by Corollary 6.24, and it is an H-ﬁeld derivation by Corollary 6.25.
□
Remark 6.31. The restriction of ∂: No →No to L, namely the map ∂L, takes
values in the subﬁeld R⟨⟨L⟩⟩of No. Since ∂is calculated using ﬁnite products
and inﬁnite sums, we can easily verify that ∂(R⟨⟨L⟩⟩) ⊆R⟨⟨L⟩⟩. Therefore, the
restriction ∂↾R⟨⟨L⟩⟩induces a structure of H-ﬁeld on R⟨⟨L⟩⟩.
In more generality, with the same proof we obtain:
Theorem 6.32. Let D : L →No>0 be a map such that:
(1) for all λ, µ ∈L, log(D(λ)) −log(D(µ)) ≺max {λ, µ};
(2) for all λ ∈L, D(exp(λ)) = exp(λ)D(λ);
(3) D(L) ⊂R∗M.
Then D extends to a surreal derivation on No.
Once we have a derivation, we can apply Ax’s theorem to deduce some transcen-
dence results. If V is a Q-vector space and W is a subspace of V , we say that a set
H ⊂V is Q-linearly independent modulo W if its projection to the quotient V/W
is Q-linearly independent.
Theorem 6.33 ([Ax71]). Let (K, D) be a diﬀerential ﬁeld. If x1, . . . , xn, y1, . . . , yn
are such that D(xi) = D(yi)/yi for i = 1, . . . , n, and if x1, . . . , xn are Q-linearly
independent modulo ker(D), then
tr.deg.ker(D)(x1, . . . , xn, y1, . . . , yn) ≥n + 1.
In our case, it suﬃces to take (No, ∂) as diﬀerential ﬁeld and yi = exp(xi) to
deduce the following corollary.
Corollary 6.34. If x1, . . . , xn ∈No are Q-linearly independent modulo R, then
tr.deg.R(x1, . . . , xn, exp(x1), . . . , exp(xn)) ≥n + 1.
We remark that this is just a special case of a much more general statement
regarding all models of the theory of Rexp. We recall the general version for com-
pleteness.
Theorem 6.35 ([JW08], [Kir10]). Let RE be a model of the theory of Rexp. If
x1, . . . , xn ∈R are Q-linearly independent modulo dcl(∅), then
tr.deg.dcl(∅)(x1, . . . , xn, E(x1), . . . , E(xn)) ≥n + k
where k is the exponential transcendence degree of x1, . . . , xn over dcl(∅).
The above statement can be proved by noting that the deﬁnable closure operator
coincides with the exponential-algebraic closure [JW08, Thm. 4.2] and that the
above Schanuel type statement holds modulo the exponential-algebraic closure of
the empty set [Kir10, Thm. 1.2].
38
ALESSANDRO BERARDUCCI AND VINCENZO MANTOVA
