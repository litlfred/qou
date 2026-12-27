---
doc_id: arxiv-math-0601019v1
doc_title: "arXiv:math/0601019v1 [math.CO] 1 Jan 2006"
section_id: sec-030-front-matter-page-31
section_title: "Front matter (page 31)"
section_number: null
pages: 31-31
source_pdf: 0601019v1.pdf
source_sha256: c08f79d3b76a8398
toc_source: inferred
doc_brief: "arXiv:math/0601019v1 [math.CO] 1 Jan 2006 — Periodic Schur process is a generalization of the Schur proc ess intro- duced in [OR1] (math.CO/0107056)."
---
PERIODIC SCHUR PROCESS AND CYLINDRIC PARTITIONS 31
The integral over the second part, by virtue of the boundedness of the same
factors and the asymptotics of f (ξ) from Proposition 3.1(i), is bounded by (recall
the notation v = 1
2πi lnξ)
const
r
∫
v+ i ln(1±ǫ)
2π ∈(−δ,− α
2π ]∪[ α
2π,δ )
⏐⏐⏐⏐⏐
e
2πi ln(z)v
r
e
−2π2v
r −e
2π2v
r
⏐⏐⏐⏐⏐dv.
Introducing a new variable ˆv = 2π2r−1v, we can rewrite this expression as
const
∫
ˆv+ ir ln(1±ǫ)
4π2 ∈(− 2π2δ
r ,− πα
r ]∪[ πα
r , 2π2 δ
r )
⏐⏐⏐⏐⏐
e
i ln(z)ˆv
π
e−ˆv −eˆv
⏐⏐⏐⏐⏐dˆv,
which tends to 0 as r → 0 as long as | argz|<π , ǫr → 0, and α/r → ∞.
The only nonzero contribution comes from the third part. Using the variable
ˆv = 2π2r−1v = −iπr−1 lnξ, the estimates for the ratio F (σ,ζ)
F (τ,ζξ −1) obtained above,
and Proposition 3.1(i), we can write the integral over the third part | argξ|<α in
the form (note that dξ = irξ
π dˆv)
exp
∑
n≥1
(
ζ−n
σ∑
k=1
an[k] −ζ−n
τ∑
k=1
an[k] −ζn
N∑
k=σ+1
bn[k] +ζn
N∑
k=τ +1
bn[k]
)
× 1
iπ
∫
ˆv+ ir ln(1±ǫ)
4π2 ∈(− πα
r , πα
r )
e
iˆv
π
(
ln(z)−γ+∑
n≥1
(
Anζn+Anζ−n
))
eˆv −e−ˆv (1 +G0(ˆv))dˆv,
where the function G0(ˆv) uniformly converges to 0 as t → 1, and the derivative
G′
0(ˆv) remains uniformly bounded. The statement of Theorem 3.1(i) is a co rollary
of this formula, the above estimates, and the following lemma.
Lemma 3.3. For any a ∈ C such that |ℑa|< 1 the following limit relation holds:
lim
ε→0+
∫ +∞±iε
−∞±iε
eiax
ex −e−x (1 +g(ε,x ))dx = ∓iπ
1 +e±πa ,
where we assume that the function g(ε,x ) on R ±iε uniformly tends to 0 as ε →
0+, while its derivative d
dxg(ε,x ) remains uniformly bounded. The convergence is
uniform in a varying over any compact subset of C with max |ℑa|< 1.
Proof. The results with x ∈ R +iε andx ∈ R −iε are obtained from each other by
the change of sign of the integration variable. Hence, we may assum e that x varies
over R −iε.
Let us handle the term with g(ε,x ) ﬁrst. Split the integral into three parts:
∫ ∞−iε
−∞−iε
eiaxg(x,ε )dx
ex −e−x =
∫ −x0−iε
−∞−iǫ
+
∫ x0−iε
−x0−iǫ
+
∫ +∞−iε
x0−iǫ
