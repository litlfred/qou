---
doc_id: arxiv-math-0601019v1
doc_title: "arXiv:math/0601019v1 [math.CO] 1 Jan 2006"
section_id: sec-022-front-matter-page-23
section_title: "Front matter (page 23)"
section_number: null
pages: 23-23
source_pdf: 0601019v1.pdf
source_sha256: c08f79d3b76a8398
toc_source: inferred
doc_brief: "arXiv:math/0601019v1 [math.CO] 1 Jan 2006 — Periodic Schur process is a generalization of the Schur proc ess intro- duced in [OR1] (math.CO/0107056)."
---
PERIODIC SCHUR PROCESS AND CYLINDRIC PARTITIONS 23
• The lowest degree of the weights of pairs ( λ,S ) not covered by this map goes
to inﬁnity as m → ∞.
Since all the weights add up to 1 in both the L(m)-ensemble and the shift-mixed
periodic Schur process, the existence of such a map implies that the degree ofCm −1
goes to inﬁnity as m → ∞, and the needed convergence of the correlation functions
readily follows.
Observe that if a set X ⊂ X(m) has a nonzero weight in the L(m)-ensemble (i.e.,
detL(m)
X ⁄= 0) then its intersections with all N + 1 copies of Z′(m) in X(m) must
have the same cardinality because of the speciﬁc block structure o f L(m), and its
intersections with the ﬁrst and the last copies of Z′(m) must coincide because the
matrix Q is diagonal. Thus, without loss of generality we may assume that
X = {x(0)
1 ,...,x (0)
l } ⊔ {x(1)
1 ,...,x (1)
l } ⊔ {x(2)
1 ,...,x (2)
l } ⊔ · · · ⊔ {x(N )
1 ,...,x (N )
l }
for some l ≤ 2m, where x(0)
i = x(N )
i for all 1 ≤ i ≤ l. Our notation for X means
that the ﬁrst group of points lies in the ﬁrst copy of Z′(m), the second one lies in
the second copy of Z′(m) and so on.
The element (λ(1),...,λ (N );S) of the shift-mixed process corresponding to such
X is deﬁned as follows: S =l −m and
{
S +λ(τ )
i −i + 1
2
}
i≥1 = {x(τ )
1 ,...,x (τ )
l } ∪
{
−m − 1
2, −m − 3
2, −m − 5
2,...
}
for any τ = 1,...,N . It is readily seen that this formula correctly deﬁnes the
partitions λ(τ ). Note that ℓ(λ(τ )) ≤l for all τ .
The pair ( λ(1),...,λ (N );S) is not covered by this map if and only if for some
τ the point conﬁguration
{
S +λ(τ )
i −i + 1
2
}
i≥1 either does not contain the set
Z′
<−m or has a nonzero intersection with Z′
>m. In the latter case we must have
λ(τ )
1 +S ≥m + 1 and in the former case we must have ( λ(τ ))′
1 −S ≥m + 1. This
means that either |S| or |λ(τ )| is ≥ m
2 .
The deﬁnition of the shift-mixed process implies that the weight of ( λ,S ) has
degree at least
S2
2 +
⏐⏐|λ(1)| − |λ(2)|
⏐⏐+ · · · +
⏐⏐|λ(N−1)| − |λ(N )|
⏐⏐+ |λ(N )| ≤ S2
2 + max
1≤τ≤N
|λ(τ )|.
Therefore, the pairs ( λ,S ) not in the image of our map have weights of degrees
uniformly going to inﬁnity as m → ∞.
It remains to compare the weights of a point conﬁguration X ⊂ X(m) in the
L(m)-ensemble and of its image in the shift-mixed process.
Using Lemma 2.11(i) we obtain that the weight det L(m)
X /det(1 +L(m)) of X
equals
const ·z−mt
m2
2 det
[
(L[1])x(1)
i ,x(0)
j
]l
i,j=1 · · · det
[
(L[N ])x(N )
i ,x(N −1)
j
]l
i,j=1
l∏
i=1
ztx(N )
i .
with const = 1 + O(1). Collecting the powers of z and t yields
zl−mt
m2
2 +(S+ 1
2 )l+∑ l
i=1(λ(N )
i −i)
=zl−mt
m2
2 +(l−m+ 1
2 )l− l(l+1)
2 +∑ l
i=1λ(N )
i =zSt
S2
2 +|λ(N )|
