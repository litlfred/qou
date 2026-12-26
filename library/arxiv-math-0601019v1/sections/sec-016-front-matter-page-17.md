---
doc_id: arxiv-math-0601019v1
doc_title: "arXiv:math/0601019v1 [math.CO] 1 Jan 2006"
section_id: sec-016-front-matter-page-17
section_title: "Front matter (page 17)"
section_number: null
pages: 17-17
source_pdf: 0601019v1.pdf
source_sha256: c08f79d3b76a8398
toc_source: inferred
doc_brief: "arXiv:math/0601019v1 [math.CO] 1 Jan 2006 — Periodic Schur process is a generalization of the Schur proc ess intro- duced in [OR1] (math.CO/0107056)."
---
PERIODIC SCHUR PROCESS AND CYLINDRIC PARTITIONS 17
Corollary 2.6. The shift-mixed uniform measure on partitions is isomorphi c to
the product of independent Bernoulli random variables on {0, 1}Z′
= {(xm)m∈Z′}
with
Prob{xm = 1} = ztm
1 +ztm , m ∈ Z′,
in the following sense: Pairs (λ,S ) ∈ Y × Z are in one-to-one correspondence with
the sequences (xm) ∈ {0, 1}Z′
of nonzero weights via
xm =
{ 1, if m ∈ {S +λi −i + 1
2 },
0, otherwise,
and the weight of such a sequence is equal to
Prob{λ,S } = t|λ|+ S2
2 zS
∏
n= 1
2, 3
2,...(1 +tnz)(1 +tn/z).
Proof. Follows from the fact that for the trivial specializations a andb the periodic
Schur process turns into the uniform measure (see §1), the function F ( ·, · ) becomes
identically equal to 1, and the equal time values of the correlation ke rnel are readily
seen to be equal to
K(τ,x ;τ,y ) = ztx
1 +ztx δx,y. □
Remark 2.7. Corollary 2.6 is equivalent to [O1, (3.14)]. It is also fairly easy to
prove this statement independently by explicitly computing the weigh t of a sequence
in {0, 1}Z′
. This will essentially be done in the proof of Proposition 2.12 below.
Before proceeding to the proof of Theorem 2.2 let us draw one more corollary.
Proposition 2.1 explains that one can obtain the correlation function s of the periodic
Schur process by extracting the constant coeﬃcient in z from the determinantal
formula of Theorem 2.2. In fact, this extraction can be performed explicitly yielding
a multivariate integral representation. To state the result it is mor e convenient to
work with another Jacobi theta function θ1(x;t) deﬁned as follows, cf. [Er, 13.19]:
θ1(x;t) =
∞∑
n=−∞
(−1)nt
n(n+1)
2 xn+ 1
2 = (t,t )∞(x
1
2 −x− 1
2 ) (tx;t)∞(t/x;t)∞.
Since, as was mentioned above, θ3(x;t) = (t;t)∞(−
√
tx ;t)∞(−
√
t/x;t)∞, we have
θ1(x;t) = − 1√xθ3
(
− x√
t ;t
)
.
Corollary 2.8. The dynamical correlation functions of the periodic Schur p rocess
in the analytic setting can be written as
ρn(τ1,x 1;... ;τn.xn)
= (t;t)3n
∞
(2πi)2n
∮
· · ·
∮ ∏
1≤i<j≤nθ1(ζi/ζj;t)θ1(ηi/ηj;t)∏ n
i,j=1θ1(ζiηj;t)
n∏
i=1
F (τi,ζi)
F (τi,η−1
i )
dζidηi
(ζiηi)xi+1 ,
