---
doc_id: arxiv-1203.1256v1
doc_title: "The Laplacian on planar graphs and graphs on surfaces R. Kenyon ∗"
section_id: sec-042-62-cylinder-example
section_title: "Cylinder example"
section_number: 6.2
pages: 52-53
source_pdf: arxiv-1203.1256v1.pdf
source_sha256: 12517b72c995e96b
toc_source: outline
doc_brief: "The Laplacian on planar graphs and graphs on surfaces R. Kenyon ∗ — 54 sections: Front matter; Introduction; Background"
---
Let us compute, for a rectangular cylinder, det ∆ for the ﬂat line bu ndle with
monodromyz. This will allow us to compute the corresponding distribution
of cycles in a uniform random essential CRSF. Let Hm,n be the square grid
network on a cylinder, obtained from the n ×m square grid by adding edges
from (n,i ) to (0 ,i ) for each i ∈ [1,m ]. Hm,n is a “product” of an m-vertex
linear network Gm and a circular network Zn of length n. We put a ﬂat
line bundle structure on Hm,n by putting parallel transport z on the edges
(n,i )(0,i ) and 1 on all other edges.
The eigenvalues of the Laplacian ∆ Gm on the linear network are 2 −2 coskπ
m
for k = 1, 2,...,m (the corresponding eigenvectors are fk(x) = cos πk(x+1/2)
m
for x = 0, 1, 2,...,m − 1).
The eigenvalues of the line-bundle Laplacian ∆ Zn on Zn with monodromy
z are 2 −ζ −1/ζ whereζ is an nth root of z. (The corresponding eigenvectors
are gk(x) = ζx.) The eigenvectors on Hm,n are the products fkgℓ for (k,ℓ ) ∈
[1,m ] × [0,n − 1].
We then have
det ∆ Φ =
∏
ζ n=z
m∏
k=1
4 − 2 coskπ
m −ζ − 1
ζ.
52
Use the identity ∏
ζ n=z
R −ζ − 1
ζ = Chn(R)
where Chn is deﬁned by Ch n(α + 1
α ) = αn +α−n (a variant of the Chebychev
polynomial).
This leads to
det ∆ = (2 −z −z−1)
m∏
k=1
(Chn(4 − 2 coskπ
m ) −z − 1
z )
=w
m∏
k=1
w + Chn(4 − 2 coskπ
m ) − 2
where w = 2 −z − 1
z . If we let Q(w) be this polynomial then Q(w)/Q(1)
is the probability generating function of the number of cycles in a unif orm
random essential CRSF.
It is interesting to consider what happens to this distribution for a la rge
annulus, when m,n → ∞ with m/n converging to a ﬁxed quantity τ . For
largen, Chn(4−2 coskπ
m ) is large unless k is near 0. Thus only values of k near
0 aﬀect the limiting distribution. We have 4 − 2 cos kπ
m = 2 + π2k2
m2 +O(k
m)4 =
αk + 1/αk where αk = 1 + πk
m +O(k
m)2. Thus in the limit m,n → ∞ with
m/n →τ we have Chn(4 − 2 coskπ
m ) = 2 cosh πk
τ +o(1). The limit probability
generating function for the number of cycles is then
Q(w)/Q(1) = w
∞∏
k=1
(
w + 2 cosh πk
τ − 2
2 cosh πk
τ − 1
)
.
See Figure 18.
