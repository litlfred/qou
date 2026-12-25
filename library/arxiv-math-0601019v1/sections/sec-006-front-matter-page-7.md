---
doc_id: arxiv-math-0601019v1
doc_title: "arXiv:math/0601019v1 [math.CO] 1 Jan 2006"
section_id: sec-006-front-matter-page-7
section_title: "Front matter (page 7)"
section_number: null
pages: 7-7
source_pdf: 0601019v1.pdf
source_sha256: c08f79d3b76a8398
toc_source: inferred
doc_brief: "arXiv:math/0601019v1 [math.CO] 1 Jan 2006 — Periodic Schur process is a generalization of the Schur proc ess intro- duced in [OR1] (math.CO/0107056)."
---
PERIODIC SCHUR PROCESS AND CYLINDRIC PARTITIONS 7
As for the second application, we consider a probability measure on t he set of
all partitions given by the formula, see [NO, §6.2],
Mµ,t(λ) =
∏
n≥1
(1 −tn)1−µ2
·t|λ| ∏
□∈λ
h(□ )2 −µ2
h(□ )2 , λ ∈ Y.
Here µ ∈ iR and t ∈ (0, 1) are the parameters, the product is taken over all
boxes of the Young diagram λ, and h(□ ) denotes the length of the hook rooted at
the box □ .
One remarkable feature of this measure is that it interpolates betw een the uni-
form measure on partitions, which appears at µ = 0, and the (poissonized) Plancherel
measure on partitions (see, e.g., [BOO]), which is obtained from Mµ,t by the limit
transition t → 0, µ → ±i∞,t|µ|2 →θ> 0.
The measures Mµ,t may be viewed as special cases of the periodic Schur process
with period N = 1, and Theorem B leads to the following statement.
Corollary 2. As t → 1, the correlation functions of Mµ,t have the following limit:
Choosex1(t),...,x n(t) ∈ Z′ as in Theorem B. Then the correlation functions con-
verge to determinants of the limit correlation kernel
K(γ,µ)(x,y ) = 1
2πi
∮
|ζ=1|
1
1 +eγ(1 −ζ)−µ(1 −ζ−1)µ
dζ
ζx−y+1 , x,y ∈ Z.
Now let us return to cylindric partitions.
It is convenient for us to represent cylindric partitions as periodic s equences of
ordinary partitions by reading the ﬁlling numbers along the diagonal r ays which
form 45◦ angle with grid lines. For example, the visible part of the cylindric par-
tition represented by the picture in the beginning of this introductio n gives the
sequence of partitions
... (3) ⊃ (1) ⊂ (5, 1) ⊃ (2) ⊂ (7, 2) ⊃ (3, 1) ⊂ (4, 1) ⊃ (1) ⊂ (2, 1) ⊃ (2) ⊂ (7)...
The condition of ﬁlling numbers not increasing along the grid lines is equiv alent
to neighboring partitions in such a sequence having interlacing parts . It is also
equivalent to saying that the Young diagrams of any pair of neighbor ing partitions
are diﬀerent by either adding or removing a horizontal strip. Such a relation be-
tween two partitions ( κ,ν ) is denoted as κ ≻ ν or κ ≺ ν, depending on which of
these two partitions is larger.
The choice of ≻’s and ≺’s between neighboring partitions is exactly the choice
of the boundary proﬁle of our cylindric partition near the cut of the cylinder. We
will ﬁx such a proﬁle by providing two periodic sequences {A[k]} and {B[k]} of 0’s
and 1’s such that A[k] +B[k] ≡ 1; the ≻’s correspond to A[k] = 1 and B[k] = 0,
and ≺’s correspond to A[k] = 0, B[k] = 1. The ratio κ of the total number of ≺’s
in a period over the total number of ≻’s in a period will be called the slope of the
proﬁle. The slope depends only on the angle between the grid lines and the axis of
the cylinder. The case κ = 1 corresponds to the diagonal rays being parallel to the
cylinder axis.
The following picture represents a cylindric partition with slope κ< 1, and the
visible part of the boundary proﬁle corresponds to the sequences
{A[k]} = (..., 1, 0, 1, 1, 1, 1, 1, 0, 1,... ),
{B[k]} = (..., 0, 1, 0, 0, 0, 0, 0, 1, 0,... ).
