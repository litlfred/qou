---
doc_id: arxiv-math-0312084v1
doc_title: "Noncommutative Hypergeometry"
section_id: sec-008-9-yang-baxterization
section_title: "Yang-Baxterization"
section_number: 9
pages: 12-13
source_pdf: 0312084.pdf
source_sha256: c075407b261434de
toc_source: outline
doc_brief: "Noncommutative Hypergeometry — A certain special function of the generalized hypergeometric vari- ety is shown to fulﬁll a host of useful noncommutative identities."
---
The bottom line so far is that we have obtained every operator interpretation
of the tau-binomial theorem (7) I know of. It only remains, then, to do the same
to the ultimate integral identity (11). Unfortunately, due to the greater number of
variables involved, there are more such interpretations than would be appropriate
in an introductory article. We will, therefore, leave Theorem 3 for another time
and limit ourselves to generalization of Theorem 1 and Lemma 4. Here it is.
Theorem 5. For all λ, µ ∈R there hold quasi-Yang-Baxter equations
(27)
γ(p)γ(λ −p)γ(µ + p −q)γ(λ −p + q)γ(q)γ(µ −q)
= γ(µ −q)γ(q)γ(p + q)γ(λ + µ −p −q)γ(p)γ(λ −p)
(28)
γ(−q)
γ(λ −q)
γ(p)
γ(λ + µ + p)
γ(q)
γ(µ + q) =
γ(p)
γ(µ + p)
γ(−q)γ(q)
γ(λ −q)γ(µ + q)
γ(p)
γ(λ + p)
and the true Yang-Baxter equation
(29)
σ1(λ) σ2(λ + µ) σ1(µ) = σ2(µ) σ1(λ + µ) σ2(λ) ,
where σ(λ) is Fateev-Zamolodchikov’s R-matrix:15
σ1(λ) =
σ1
γ( λ
2 + q)γ( λ
2 −q)
and
σ2(λ) =
σ2
γ( λ
2 + p)γ( λ
2 −p) .
Proof. With some patience, all three identities could be derived starting from the
ultimate integral identity (11) and following the guidelines of Section 6, which is
left as another exercise. This would not quite prove the theorem though, for, as
we remember, the said integral identity has not been actually veriﬁed. We need,
therefore, some kind of a direct ‘noncommutative’ proof, and this is where the
techniques shown in the previous section come into their own.
15It is called that after its ﬁnite-dimensional relative from (Fateev Zamolodchikov 1982).
NONCOMMUTATIVE HYPERGEOMETRY
13
Apply the pentagon identity to the underlined pieces either as is or in a suitable
unitary equivalent form:
γ(p)γ(λ −p)γ(µ + p −q)γ(λ −p + q)γ(q)γ(µ −q)
= γ(p)γ(µ + p −q)γ(λ + µ −q)γ(λ −p)γ(λ −p + q)γ(q)γ(µ −q)
= γ(p)γ(µ + p −q)γ(λ + µ −q)γ(q)γ(λ −p)γ(µ −q)
= γ(p)γ(µ + p −q)γ(µ −q)γ(q)γ(λ + µ −q)γ(λ + µ −p −q)γ(λ −p)
= γ(µ −q)γ(p)γ(q)γ(λ + µ −q)γ(λ + µ −p −q)γ(λ −p)
= γ(µ −q)γ(q)γ(p + q)γ(p)γ(λ + µ −q)γ(λ + µ −p −q)γ(λ −p)
= γ(µ −q)γ(q)γ(p + q)γ(λ + µ −p −q)γ(p)γ(λ −p) .
This settles (27), and then (28) follows in exactly the same way as in the last
section the 3 = 4 followed from the pentagon identity, that is by ‘dividing’ Artin’s
relation (26) by (27).
In its turn, the Yang-Baxter equation emerges if (26) is
divided, instead of (27), by its unitary equivalent variant
γ( λ
2 + p)γ( λ
2 −p)γ( λ+µ
2
+ p −q)γ( λ+µ
2
−p + q)γ( µ
2 + q)γ( µ
2 −q)
= γ( µ
2 −q)γ( µ
2 + q)γ( λ+µ
2
+ p + q)γ( λ+µ
2
−p −q)γ( λ
2 + p)γ( λ
2 −p) .
And ﬁnally, if you have done the exercise suggested at the beginning of the proof,
you can reverse it and thus settle (11).
□
To conclude, I want to thank R. Kashaev, I. Loris, V. Matveev, Yu. Melnikov,
M. Semenov-Tian-Shansky and S. Shkarin for helpful discussion, A. Alekseev and
F. Lambert for support, and L. Faddeev for patience.
