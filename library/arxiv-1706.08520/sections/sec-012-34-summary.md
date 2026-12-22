---
doc_id: arxiv-1706.08520v1
doc_title: "Typeset in JHEP format IPMU17-0083"
section_id: sec-012-34-summary
section_title: "Summary"
section_number: 3.4
pages: 24-25
source_pdf: 1706.08520v1.pdf
source_sha256: e54cd4b54826eea8
toc_source: outline
---
Conformal representations are labeled by their scaling dimension∆and spinl = (l1,··· ,lr).
In d≥ 2 dimensions, unitary irreps are inﬁnite dimensional. Structurally, they consist of a
primary operatorO∆,l of scaling dimension∆ and spinl together with an inﬁnite number
of descendants consisting of derivatives acting onO∆,l.
19This measure is normalized so that eq. (3.27) holds. Up to a proportionality constant it is just the
measure forSO(d + 2): dµ = (2r + 2)dµSO(d+2) for bothd = 2r and d = 2r + 1, withdµSO(d+2) given in
eqs. (B.14) and (B.16) (replacexr+1→q in these formulas to obtain eq. (3.28)).
– 22 –
A long irrep does not saturate a unitarity bound. Its character is given by
χ[∆;l](q,x ) =q∆χl(x)P (q;x), for ∆> ∆l, (3.30)
whereχl(x) are theSO(d) spin-l characters with detailed expressions given in appendix A,
and the momentum generating functionP (q;x) is
P (q;x)≡
∞∑
n=0
qnχsymn(□)(x) =



r∏
i=1
1
(1−qxi)(1−q/xi) d = 2r
1
1−q
r∏
i=1
1
(1−qxi)(1−q/xi) d = 2r + 1
. (3.31)
A short irrep saturates a unitarity bound,∆ = ∆l. In this case, some descendant state
becomes null; this state and its descendants are removed to form the short multiplet. The
general shortening rule is summarized in eq. (3.23), from which we readily see that the~χ
are linear combinations of theχ. Some explicit examples of this are given in eqs. (3.18),
(3.19), and (3.20); we reproduce the free scalar character here:
~χ[∆0;0] =χ[∆0;0]−χ[∆0+2;0] =q∆0(1−q2)P (q;x). (3.32)
In the free ﬁeld limit, where all scaling dimensions are positive half-integer, the charac-
tersχ[∆;l](q;x) are orthonormal with respect to an integration overSO(d+2), the maximal
compact subgroup ofSO(d + 2, C)
∫
dµχ∗
[∆;l]χ[∆′;l′] =δ∆∆′δll′, (3.33)
with the Haar measure given by eq. (3.28).
We frequently make use of symmetric and anti-symmetric products of representations.
The plethystic exponential serves as a generating function for them:
∞∑
n=0
unχsymn(V )(g) = 1
detV (1−ug) = PE [uχV (g)], (3.34a)
∞∑
n=0
unχ∧n(V )(g) = detV (1 +ug) = PEf [uχV (g)], (3.34b)
Finally, a comment on notation. In this section we have used a superscript to denote
what spacetime dimensionality functions are in, e.g. χ(d)
[∆;l](q;x) = q∆χ(d)
l (x)P (d)(q;x).
Such a notation is cumbersome. Since the meaning is generally clear in context, we will
typically drop the superscript, as we have done in this summary.
