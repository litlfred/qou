---
doc_id: arxiv-math-0311245v7
doc_title: "Cluster ensembles, quantization and the dilogarithm"
section_id: sec-018-the-quantum-dilogarithm
section_title: "The quantum dilogarithm"
section_number: null
pages: 33-34
source_pdf: arxiv-math-0311245v7.pdf
source_sha256: 0a82a34efa08d4cb
toc_source: outline
doc_brief: "Cluster ensembles, quantization and the dilogarithm — 36 sections: Front matter; Introduction and main definitions ; Positive schemes and positive spac"
---
Consider the following formal power series, a version of the inverse of the Pochhammer symbol:
Ψ q(x) := 1
(−qx;q2)∞
=
∞∏
a=1
(1 +q2a−1x)−1 = 1
(1 +qx)(1 +q3x)(1 +q5x)(1 +q7x)... . (51)
It is a q-analog of the gamma function . It is characterized, up to a constant, by a diﬀerence relati on
Ψ q(q2x) = (1 + qx)Ψ q(x), or, equivalently, Ψ q(q−2x) = (1 + q−1x)−1Ψ q(x). (52)
It is also called the q-exponential. The name is justiﬁed by the power series expansion
Ψ q(x) =
∞∑
n=0
q− n(n−1)
2 xn
(q −q−1)(q2 −q−2)... (qn −q−n).
It is easily checked by using the diﬀerence relation. There i s a power series expansion of the inverse of
Ψ q(x):
Ψ q(x)−1 =
∞∑
n=0
qn2
xn
(1 −q2)(1 −q4)... (1 −q2n).
The diﬀerence relation immediately implies the following p roperty of the q-exponential power series:
Ψ q−1(x) = Ψ q(x)−1. (53)
Indeed, both parts of the equation satisfy the equivalent di ﬀerence relations (52).
Formal power series (51) are also known by the name the quantum dilogarithm power series . To
justify the name, recall a version of the classical dilogari thm function:
L2(x) :=
∫ x
0
log(1 +t)dt
t = −Li2(−x).
It has a q-deformation, called the q-dilogarithm power series , given by
L2(x;q) :=
∞∑
n=1
xn
n(qn −q−n).
One has the identity
log Ψ q(x) = L 2(x;q).
It is proved easily by using the diﬀerence relations (52) cha racterizing Ψ q(x).
The precise relation with the classical dilogarithm is the f ollowing. If |q|< 1 the power series Ψ q(x)−1
converge, providing an analytic function in x ∈ C. If in addition to this |x|< 1, the q-dilogarithm power
series also converge. There are asymptotic expansions when q → 1−:
L2(x;q) ∼ L2(x)
logq2, Ψ q(x) ∼ exp
(L2(x)
logq2
)
. (54)
