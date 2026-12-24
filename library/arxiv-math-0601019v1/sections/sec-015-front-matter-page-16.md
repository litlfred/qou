---
doc_id: arxiv-math-0601019v1
doc_title: "arXiv:math/0601019v1 [math.CO] 1 Jan 2006"
section_id: sec-015-front-matter-page-16
section_title: "Front matter (page 16)"
section_number: null
pages: 16-16
source_pdf: 0601019v1.pdf
source_sha256: c08f79d3b76a8398
toc_source: inferred
doc_brief: "arXiv:math/0601019v1 [math.CO] 1 Jan 2006 — Periodic Schur process is a generalization of the Schur proc ess intro- duced in [OR1] (math.CO/0107056)."
---
16 ALEXEI BORODIN
Remark 2.4. The extraction of coeﬃcients of the generating series can be per-
formed by computing the corresponding contour integrals. Also, b oth series in
the formula for the kernel above sum up to one and the same analyt ic function in
disjoint domains:
∏
n≥1
(1 −tn)3 −√yθ 3(yz;t)
θ3(−yt− 1
2 ;t)θ3(z;t)
=



∑
m∈Z′
ym
1 + (ztm)−1 , 1< |y|< |t|−1,
− ∑
m∈Z′
ym
1 +ztm , |t|< |y|< 1.
These are special cases of Ramanujan’s summation formula for 1ψ1-series, see e.g.
[GR, §5.2]. Indeed, the second sum equals
∑
m∈Z
ym+ 1
2
1 +ztm+ 1
2
=
√y
1 +zt
1
2
∑
m∈Z
(−zt
1
2 ;t)mym
(−zt
3
2 ;t)m
=
√y
1 +zt
1
2
1ψ1(−zt
1
2 ; −zt
3
2 ;t,y )
=
√y
1 +zt
1
2
(t,t, −t
1
2zy, −t
1
2/(zy);t)∞
(−t
3
2z, −t
1
2/z,y,t/y ;t)∞
= (t;t)3
∞
√yθ 3(yz;t)
θ3(−yt− 1
2 ;t)θ3(z;t)
where we use the conventional notation
(a;t)m =
m−1∏
n=0
(1 −atn), (a;t)∞ =
∞∏
n=0
(1 −atn),
The ﬁrst sum is obtained by the change ( y,z ) ↦→(y−1,z−1).
Hence, in the analytic setting the formula for the correlation kerne l above can
be rewritten as follows:
K(σ,x ;τ,y ) = −
∏
n≥1(1 −tn)3
θ3(z;t) (2πi)2
∮
ζ
∮
η
F (σ,ζ )
F (τ,η−1)
θ3(zζη ;t)
θ3(−ζηt− 1
2 ;t)
dζdη
ζx+ 1
2ηy+ 1
2
,
where both integration contours are simple loops going around the o rigin in pos-
itive direction such that R < |ζ|, |η| < R−1, and for σ ≤ τ we have 1 < |ζη | <
min{R−1, |t|−1}, while for σ>τ we have max {R, |t|}< |ζη |< 1.
Remark 2.5. In the limit t → 0 both the periodic Schur process and its shift-
mixed version turn into the conventional Schur process of [OR1]. Ac cordingly,
Theorem 2.2 yields a determinantal formula for the correlation func tions of the
Schur process derived in [OR1] (see also [J1] and [BR] for diﬀerent pr oofs). Note
that the summation formulas of Remark 2.4 just turn into geometric series
√y
y − 1 =



∑
m∈Z′
−
ym, |y|> 1,
− ∑
m∈Z′
+
ym, |y|< 1.
