---
doc_id: arxiv-1203.1256v1
doc_title: "The Laplacian on planar graphs and graphs on surfaces R. Kenyon ∗"
section_id: sec-049-72-ust-on-the-plane
section_title: "UST on the plane"
section_number: 7.2
pages: 61-62
source_pdf: arxiv-1203.1256v1.pdf
source_sha256: 12517b72c995e96b
toc_source: outline
doc_brief: "The Laplacian on planar graphs and graphs on surfaces R. Kenyon ∗ — 54 sections: Front matter; Introduction; Background"
---
Let us say brieﬂy a few words about the UST on the plane.
Let ˜G be the periodic planar graph which is the lift of G to R2. Pemantle
[28] showed that there is a UST measure on spanning trees of ˜G which is the
limit of the UST measure on larger and larger tori ˜Gn
def
= ˜G/nZ2.
The Free Energy of this measure is the limit
F = lim
n→∞
1
n2 logZn,
where Zn is the partition sum for spanning trees on ˜Gn.
There is a nice formula for F
F = 1
(2πi)2
∫
|z1|=1
∫
|z2|=1
logP (z1,z 2)dz1
z1
dz2
z2
which arises from the exact formula
Zn(z1,z 2) =
∏
ζ n
1 =z1
∏
ζ n
2 =z2
P (ζ1,ζ 2)
(obtained by Fourier analysis of ˜Gn) by taking logs and replacing the Riemann
sum with an integral.
One can analyze the limiting UST measure using the fact that edge pro -
cess is determinantal with kernel T given by the Transfer Current matrix:
T (e,e ′) is the current across e′ when one unit of current enters the graph at
e+ and exits at e−. In terms of the Greens function we can write
T (e,e ′) = G(e+,e ′
+) −G(e+,e ′
−) −G(e−,e ′
+) +G(e−,e ′
−).
The Green’s function G(v,v ′) on ˜G has a formula involving the Fourier
coeﬃcients of 1 /P (z1,z 2): more precisely, an integral over the unit torus
|z1| = |z2| = 1 of an expression zx
1zy
2Q(z1,z 2)/P (z1,z 2) where ( x,y ) is the
translation from v to v′ and Q is a polynomial depending on where v,v ′ sit
in their respective fundamental domains. In particular the transf er current
has an exact asymptotic expression.
61
