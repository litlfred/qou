---
doc_id: arxiv-math-0601019v1
doc_title: "arXiv:math/0601019v1 [math.CO] 1 Jan 2006"
section_id: sec-036-front-matter-page-37
section_title: "Front matter (page 37)"
section_number: null
pages: 37-37
source_pdf: 0601019v1.pdf
source_sha256: c08f79d3b76a8398
toc_source: inferred
doc_brief: "arXiv:math/0601019v1 [math.CO] 1 Jan 2006 — Periodic Schur process is a generalization of the Schur proc ess intro- duced in [OR1] (math.CO/0107056)."
---
PERIODIC SCHUR PROCESS AND CYLINDRIC PARTITIONS 37
The function TPα,β,γ (u) is meromorphic in u, and it is holomorphic and nonzero
in a small enough neighborhood of the origin. In order to satisfy the convergence
conditions, see Remark 2.3, we will actually have to use only the specia lizations for
whichTPα,β,γ (u) is holomorphic and nonzero in a disc of radius greater than 1.
Let us call a specialization a of the algebra of symmetric functions admissible if
H(a;u) = TPα,β,γ (u) for certain parameters ( α,β,γ ) as above, and αi,βi < 1 for
all i ≥ 1.
We say that a specialization a is a union of specializations a(1),a (2),...,a (m) if
H(a;u) = H
(
a(1);u
)
H
(
a(2);u
)
· · ·H
(
a(m);u
)
.
Note that unions of admissible specializations are admissible. We will use the
notation a =⨄ m
k=1a(k).
Proposition 4.3. For any N ≥ 1 and any admissible specializations a[1],b [1],... ,
a[N ],b [N ] of Λ , denote
a(σ,τ ] =
τ⨄
k=σ+1
a[k], b (σ,τ ] =
τ⨄
k=σ+1
b[k], a =a(0,N ], b =b(0,N ].
Assume that a =b. Then for any C >0 there exists a unique random point process
on {1,...,N } × Z with determinantal correlation functions
ρn(τ1,x 1;... ;τn,xn) = det[ Kτi,τj (xi −xj)]n
i,j=1
(heren ≥ 1, τi ∈ {1,...,N }, xi ∈ Z are arbitrary), and the correlation kernel
Kσ,τ (d) =



1
2πi
∮
|z|=1
(
H(a(σ,τ ];ζ−1)H(b(σ,τ ];ζ)
)−1
1 +C (H(a;ζ−1)H(b;ζ))−1
dζ
ζd+1, σ ≤τ,
− 1
2πi
∮
|z|=1
H(a(τ,σ ];ζ−1)H(b(τ,σ ];ζ)
1 +C−1H(a;ζ−1)H(b;ζ)
dζ
ζd+1, σ >τ.
Proof. Consider the periodic Schur process with t ∈ (0, 1) and specializations
a[1],b [1],...,a [N ],b [N ] as in the hypothesis. By Theorem 4.2, all weights of this
measure on YN are nonnegative. Mapping YN to 2{1,...,N}×Z′
via
(λ(1),...,λ (N )) ↦→
({
λ(1)
i −i + 1
2
}
i≥1,...,
{
λ(N )
i −i + 1
2
}
i≥1
)
yields a random point process on {1,...,N } × Z′ whose correlation functions were
computed in §2. Shifting the space variable x ↦→[lnC/ lnt−1] +x + 1
2 and using
Theorem 3.1(ii) we see that the correlation functions of our proces s converge, as
t → 1−, to those given in the hypothesis above. Lemma 4.1 completes the pr oof. □
The main result of this section is the following statement.
