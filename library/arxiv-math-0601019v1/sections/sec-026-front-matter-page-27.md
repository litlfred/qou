---
doc_id: arxiv-math-0601019v1
doc_title: "arXiv:math/0601019v1 [math.CO] 1 Jan 2006"
section_id: sec-026-front-matter-page-27
section_title: "Front matter (page 27)"
section_number: null
pages: 27-27
source_pdf: 0601019v1.pdf
source_sha256: c08f79d3b76a8398
toc_source: inferred
doc_brief: "arXiv:math/0601019v1 [math.CO] 1 Jan 2006 — Periodic Schur process is a generalization of the Schur proc ess intro- duced in [OR1] (math.CO/0107056)."
---
PERIODIC SCHUR PROCESS AND CYLINDRIC PARTITIONS 27
where ǫ > 0 is much smaller then r, and we choose |ξ| = 1 + ǫ for σ ≤ τ and
|ξ| = 1 −ǫ for σ >τ . The next step is to ﬁx an arbitrary ζ on the unit circle and
to evaluate the asymptotics of the integral over ξ.
Proposition 3.2. (i) Assume that | argz|<π . Then, as t → 1, the function
f (ξ) = −
∏
n≥1(1 −tn)3θ3(zξ;t)
θ3(z;t)θ3(−ξt− 1
2 ;t)
on the circle |ξ| = 1 ±ǫ uniformly converges to 0 on the complement to any neigh-
borhood of the point ξ = 1 ±ǫ. On the other hand, there exists δ >0 such that for
| arg(ξ)|<δ
f (ξ) = 2πiξ− 1
2
r
e
ln(z) ln(ξ)
r
e
πi ln(ξ)
r −e− πi ln(ξ)
r
· (1 +f0(ξ))
wheref0(ξ) is an analytic function which, as t → 1, uniformly converges to 0 while
rf′
0(ξ) remains uniformly bounded. 12 All the estimates are uniform in z varying in
a compact set of the complex plane bounded away from the negat ive real semiaxis.
(ii) Assume that z lies on the unit circle |z| = 1. Then on the circle |ξ| = 1 ±ǫ,
as t → 1, we have the bound |f (ξ)| ≤ const ·ǫ−1 which is uniform in both z and ξ.
Proof. (i) Denote v = 1
2πi lnξ and w = 1
2πi lnz. Applying the imaginary Jacobi
transform, see e.g. [Er, 13.22(8)], we obtain
θ3(z;t) =
(2π
r
)1
2 e− 2π2 w2
r θ3
(
e
4π2 w
r ;e− 4π2
r
)
,
θ3(zξ;t) =
(2π
r
)1
2 e− 2π2 (v+w)2
r θ3
(
e
4π2(v+w)
r ;e− 4π2
r
)
,
θ3(−ξt− 1
2 ;t) =
(2π
r
)1
2 e−
2π2(v− ir
4π + 1
2 )2
r θ3
(
−e
4π2(v+ 1
2 )
r ;e− 4π2
r
)
.
Hence,
f (ξ) =
−
(r
2π
)1
2 ∏
n≥1
(1 −tn)3e− 2π2
r ((v+w)2−w2−(v− ir
4π + 1
2 )2)θ3
(
e
4π2(v+w)
r ;e− 4π2
r
)
θ3
(
e
4π2w
r ;e− 4π2
r
)
θ3
(
−e
4π2(v+ 1
2 )
r ;e− 4π2
r
) .
We have
e− 2π2
r ((v+w)2−w2−(v− ir
4π + 1
2 )2) = −ie
2π2
r ( 1
4 +v(1−2w))−πiv ·e− r
8 ,
lim
t→1
r
3
2e
π2
2r
(2π)
3
2
∏
n≥1
(1 −tn)3 = 1.
The last relation can be obtained, for example, from the imaginary Ja cobi transform
of θ1(x;t) because θ1(x;t) ∼ (x
1
2 −x− 1
2 ) (t;t)3
∞ as x → 1. Thus,
−
(r
2π
)1
2
∏
n≥1
(1 −tn)3e− 2π2
r ((v+w)2−w2−(v− ir
4π + 1
2 )2) = 2πie
2π2v(1−2w)
r −πiv (1 +o(1))
r .
12Here we use the principal branch of the logarithm function fo r both ln( z) and ln( ξ).
