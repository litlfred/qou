---
doc_id: arxiv-math-0601019v1
doc_title: "arXiv:math/0601019v1 [math.CO] 1 Jan 2006"
section_id: sec-005-front-matter-page-6
section_title: "Front matter (page 6)"
section_number: null
pages: 6-6
source_pdf: 0601019v1.pdf
source_sha256: c08f79d3b76a8398
toc_source: inferred
doc_brief: "arXiv:math/0601019v1 [math.CO] 1 Jan 2006 — Periodic Schur process is a generalization of the Schur proc ess intro- duced in [OR1] (math.CO/0107056)."
---
6 ALEXEI BORODIN
Note that the limit correlation functions are invariant with respect t o simulta-
neous shifts of the “space variables” xi.
The assumption Am =Bm is crucial here; without this condition being satisﬁed
even the integrals above may become meaningless because the deno minators would
be allowed to vanish on the integration contours.
It is rather unusual that the limit can be computed in such generality .
Before proceeding to cylindric partitions, let us describe in more det ail the two
other applications of Theorems A and B mentioned earlier.
Recall that a classical theorem proved independently by Aissen–Ed rei–Schoen-
berg–Whitney in 1951 [AESW], [Ed], and by Thoma in 1964 [Th], states tha t a
sequence {cn}∞
n=0,c0 = 1, is totally positive 5 if and only if its generating series has
the form
∞∑
n=0
cnun =eγu
∏
i≥1(1 +βiu)∏
i≥1(1 −αiu) =:TPα,β,γ (u)
for certain nonnegative parameters {αi}, {βi} and γ such that ∑
i(αi +βi)< ∞.
Corollary 1. For any doubly inﬁnite sequences of totally positive parame ter sets
{(α(k),β (k),γ (k))}k∈Z and {(~α(k),~β(k),~γ(k))}k∈Z satisfying the additional conditions
α(k)
i , ~α(k)
i ≤ 1, β (k)
i , ~β(k)
i < 1, i ≥ 1, k ∈ Z,
and any c ∈ (0,π ), there exists a determinantal point process 6 on Z × Z with the
correlation kernel
K(σ,x ;τ,y ) =



1
2πi
eic
∫
e−ic
τ∏
k=σ+1
(
TPα(k),β(k),γ (k)(ζ)TP~α(k),~β(k),~γ(k)(ζ−1)
)−1 dζ
ζx−y+1
− 1
2πi
e−ic
∫
eic
σ∏
k=τ +1
(
TPα(k),β(k),γ (k) (ζ)TP~α(k),~β(k),~γ(k)(ζ−1)
) dζ
ζx−y+1
where the ﬁrst formula is used for σ ≤τ , the second formula is used for σ>τ , and
both integrals are taken over positively oriented arches of the unit circle.
The equal time values of the kernel above are exactly those of the discrete sine
kernel on Z: For any τ ∈ Z
K(τ,x ;τ,y ) = 1
2πi
∫ eic
e−ic
dζ
ζx−y+1 = sin(c(x −y))
π(x −y) , x,y ∈ Z.
Thus, the kernels K(σ,x ;τ,y ) are extensions of the discrete sine kernel.
The choice of α(k)
1 ≡ 1 and all other parameters being zero brings us to the
incomplete beta kernel of [OR1]. On the other hand, taking γ(k) =~γ(k) with all
other parameters being zero yields the extension of the discrete s ine kernel obtained
in [BO2, Theorem 4.2].
5By deﬁnition, this sequence is totally positive if all minor s of the matrix [ ci− j]i,j≥ 0 are
nonnegative.
6This time all the probabilities are nonnegative!
