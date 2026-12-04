---
doc_id: arxiv-1208.1586v4
doc_title: "TETRAHEDRON AND 3D REFLECTION EQUATIONS FROM QUANTIZED ALGEBRA OF FUNCTIONS"
section_id: sec-014-appendix-b-proof-of-theorem-34
section_title: "Appendix B. Proof of Theorem 3.4"
section_number: null
pages: 22-23
source_pdf: arxiv-1208.1586v4.pdf
source_sha256: 489a020274ec1316
toc_source: outline
doc_brief: "TETRAHEDRON AND 3D REFLECTION EQUATIONS FROM QUANTIZED ALGEBRA OF FUNCTIONS — Soibelman’s theory of quantized function algebra Aq(SLn) provides a representation theoretical scheme to construct a"
---
Let ⟨rs⟩ be the intertwining relation for the matrix elements Kcmdn
a i b j as explained in Appendix
A. The equations ⟨25⟩ and ⟨52⟩ give (q2b+i+j − q2d+m+n)Kcmdn
a i b j = 0. Note also that Kcmdn
a i b j = 0
unless a, b, c, d, i, j, m, n≥ 0. Applying these properties and the normalization K0000
0000 = 1 to the
rest of ⟨rs⟩, one can deduce the conservation law implied by the factor δc+m+d,a+i+bδd+n−c,b+j−a
in (3.27).
First we reduce Kcmdn
a i b j to b = 0 case by means of ⟨55⟩:
Kcmdn
a i b j = q−i−j−1
(
−Kc,m−1,d,n−1
a,i,b−1,j + Kc,m,d,n
a,i+1,b−1,j+1 + qm+n+1Kc,m,d−1,n
a,i,b−1,j
)
, (B.1)
which is valid for b ≥ 1 and a, c, d, m, n, i, j ≥ 0. This can be ﬁtted to a recursion relation of
q2-trinomial coeﬃcients. The solution reads
Kcmdn
a i b j =δc+m+d,a+i+bδd+n−c,b+j−a
∑
α,β
{ b
α, β, b − α − β
}
(−1)α
× q(α+β−b)(α+β+b−1)+(m+n−2α+1)β−(i+j+1)bKc,m−α,d−β,n−α
a,i+b−α−β,0,j+b−α−β,
(B.2)
where the sum is over α, β ∈ Z≥0, which is actually ﬁnite.
Second we reduce d by means of ⟨22⟩|b=0:
Kcmdn
a i 0 j = q−m−n−1
1 − q4d
(
−(1 − q2i)(1 − q2j)Kc,m,d−1,n
a,i−1,0,j−1 + (1 − q2m+2)(1 − q2n+2)Kc,m+1,d−1,n+1
a,i,0,j
)
,
which is valid for d ≥ 1. By considering the combination (q4)d(q2)m(q2)n
(q2)i(q2)j
Kcmdn
a i 0 j , this is ﬁtted
with a recursion relation of q2-binomial coeﬃcients. The solution reads
Kcmdn
a i 0 j = δc+m+d,a+iδd+n−c,j−a
q−(m+n+1)d
(q4)d
{ i, j
m, n
} ∑
γ
{ d, m + d − γ, n + d − γ
γ, d − γ, i − γ, j − γ
}
(−1)γ
× q(γ−d)(γ+d−1)Kc,m+d−γ,0,n+d−γ
a,i−γ,0,j−γ ,
(B.3)
where the sum over γ ∈ Z≥0 is ﬁnite. Combining (B.2) and (B.3), we obtain
Kcmdn
a i b j = δc+m+d,a+i+bδd+n−c,b+j−a
∑
α,β,γ
(−1)α+γ
(q4)d−β
qφ1 Kc,m+d−α−β−γ,0,n+d−α−β−γ
a,i+b−α−β−γ,0,j+b−α−β−γ
×
{ b, d − β, i + b − α − β, j + b − α − β, m + d − α − β − γ, n + d − α − β − γ
α, β, γ, m − α, n − α, b − α − β, d − β − γ, i + b − α − β − γ, j + b − α − β − γ
}
, (B.4)
where φ1 is given in (3.27).
Next we reduce n and j in Kcm0n
a i 0 j to 0 keeping d = b = 0. Such recursion relations are
available from ⟨24⟩|b=d=0 and ⟨35⟩|b=d=0:
Kcm0n
a i 0 j = 1
1 − q2n
(
q2a+i−m(1 − q2j)Kc,m,0,n−1
a,i,0,j−1 + qj−m(1 − q2i)Kc,m,0,n−1
a+1,i−1,0,j
)
, (B.5)
Kcm0n
a i 0 j = q2c−i+mKc,m,0,n−1
a,i,0,j−1 + qn−i(1 − q4c+4)Kc+1,m−1,0,n
a,i,0,j−1 , (B.6)
which hold for n ≥ 1 and j ≥ 1, respectively. Note that either (B.5) |j=0 or (B.6) |n=0 leads to
Kai00
ai00 = (−1)iq2(a+1)i
TETRAHEDRON AND 3D REFLECTION EQUATIONS 23
with the help of the conservation law (3.29) and K0000
0000 = 1. It is easy to solve (B.5) and (B.6)
with the above initial condition. The solution is given by (3.28). It fulﬁlls the symmetry
Kcm0n
a i 0 j = (q4)a
(q4)c
{ i, j
m, n
}
Ka i 0 j
cm0n (B.7)
in accordance with (3.25). This is seen by replacing λ with a − c + λ in (3.28). Finally (3.27)
is obtained by applying (B.7) to (B.4).
