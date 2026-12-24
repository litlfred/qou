---
doc_id: arxiv-math-0601019v1
doc_title: "arXiv:math/0601019v1 [math.CO] 1 Jan 2006"
section_id: sec-008-front-matter-page-9
section_title: "Front matter (page 9)"
section_number: null
pages: 9-9
source_pdf: 0601019v1.pdf
source_sha256: c08f79d3b76a8398
toc_source: inferred
doc_brief: "arXiv:math/0601019v1 [math.CO] 1 Jan 2006 — Periodic Schur process is a generalization of the Schur proc ess intro- duced in [OR1] (math.CO/0107056)."
---
PERIODIC SCHUR PROCESS AND CYLINDRIC PARTITIONS 9
Theorem C. In the limit s → 1, the correlation functions of the uniform measure
on cylindric partitions with a given proﬁle {A[k],B [k]}N
k=1 have a limit in the follow-
ing sense: Choose x1(s),...,x n(s) ∈ Z + 1
2 such that as s → 1, N | lns| ·xk(s) →γ
for all k = 1,...,n and some γ ∈ R, and all pairwise distances xi −xj are inde-
pendent of s. Then for any τ1,...,τ n ∈ {1,...,N }
lim
s→1−
ρn(τ1,x 1(s);...,τ n,xn(s)) = det
[
K(γ)
τi,τj (xi −xj)
]n
i,j=1
where the correlation kernel has the form
K(γ)
σ,τ (d) =



1
2πi
∫
Γ κ
(1 −ζ)B(σ,τ ](1 −ζ−1)A(σ,τ ]
1 +eγ(1 −ζ)B(0,N ](1 −ζ−1)A(0,N ]
dζ
ζd+1 , σ ≤τ,
− 1
2πi
∫
Γ κ
(1 −ζ)−B(τ,σ](1 −ζ−1)−A(τ,σ]
1 +e−γ(1 −ζ)−B(0,N ](1 −ζ−1)−A(0,N ]
dζ
ζd+1 , σ>τ.
The function (1 −ζ)B(0,N ](1 −ζ−1)A(0,N ] takes nonnegative values on Γ κ , and
thus the integrals are correctly deﬁned.
The limit density function K(γ)
τ,τ (0) does not depend on τ , which means that it
is invariant with respect to rotations of the cylindric partitions. Not e also that
it depends on the proﬁle only through A(0,N ] and B(0,N ], or, in other words,
through the period N and the slope κ.
Interestingly enough, a formal application of Theorem B to the cas e of cylindric
partitions may produce an incorrect answer if κ ⁄= 1. This happens because for
κ ⁄= 1 the condition Am = Bm of Theorem B is violated, and we need to deform
the integration contours in order to perform the asymptotic analy sis.
In Theorem C we kept the period N ﬁnite while sending s to 1. The next level
of diﬃculty is to consider the case of periods growing together with | lns|−1.
If the growth of the period is slow in the sense that N | lns| still tends to 0,
then we prove that the limit behavior of the correlation functions ca n be read oﬀ
Theorem C above by taking the limit N → ∞ and keeping the slope κ ﬁxed. In
the limit one sees extensions of the discrete sine kernel as in Corollar y 1 above with
the parameters α(k)
1 or~α(k)
1 taking values between 0 and 1 and all other parameters
being zero. Details can be found in §6.
The case of the period N growing in such a way that the product N | lns| has a
ﬁnite limit, is substantially more complicated. The reason is simple – the lim iting
behavior depends on the details of the proﬁle rather than just on it s slope. In this
paper we only consider the case of the slope being equal to 1, and we prove two
results.
First, we show that if the proﬁle sequences {A[k]} and {B[k]} are periodic with
a ﬁnite period (in addition to being periodic with the growing period N ) then the
limit behavior is just the same as in the case of the slowly growing period s.
Second, we consider the corner-like proﬁles with {A[k]} and {B[k]} consisting
of one block of 0’s and one block of 1’s. We compute the limit of the corr elation
functions near two “corners”, where the partitions are the large st and the smallest.
The results in both cases are governed by the incomplete beta kern el with the
density functions given by certain analytic expressions involving ellipt ic functions.
Details can be found in §7.
