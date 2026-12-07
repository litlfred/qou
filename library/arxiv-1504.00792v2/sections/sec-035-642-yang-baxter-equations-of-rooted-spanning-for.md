---
doc_id: arxiv-1504.00792v2
doc_title: "TheZ-invariant massive Laplacian on isoradial graphs"
section_id: sec-035-642-yang-baxter-equations-of-rooted-spanning-for
section_title: "Yang-Baxter equations of rooted spanning forests"
section_number: 6.4.2
pages: 55-58
source_pdf: arxiv-1504.00792v2.pdf
source_sha256: 349ccc47386dea85
toc_source: outline
---
Actually, Z(GY|~T) and Z(G∆|~T) only depend on the connection properties of ~T outside of
the star-triangle, so that we can partition ~T(G′) according to whether the conﬁguration ~T
satisﬁes:
• R{x1,x2,x3}: vertices x1,x 2,x 3 are connected to r,
55
• R{xi,xj}: vertices xi,xj are connected to r, xk is not; i⁄=j⁄=k,{i,j}⊂{ 1, 2, 3},
• R{xi}: the vertex xi is connected to r, xj,xk are not; i∈{ 1, 2, 3},
• R∅: none of the vertices x1,x 2,x 3 is connected to r.
Denote by R any condition above. With a slight abuse of notation, if ~T satisﬁes the condition
R, we will write Z(GY|R) for Z(GY|~T) and the same for G∆. The model is thus Z-invariant
if and only if, there exists a constant C, such that:
∀ condition R, Z(GY|R) = CZ(G∆|R) (Yang-Baxter equations). (48)
ClassicalyZ-invariance is proved by showing that the weights satisfy the Yang-Baxter equa-
tions. In this paper we provide an alternative, shorter proof, see Theorem 414, which does not
require making the equations explicit. We nevertheless write them down for three reasons:
ﬁrst, the ﬁrst equation allows to explicitly compute the constant C; second, they are not
present in the physics literature and might be of interest to this community; third, it is quite
remarkable that such rather complicated looking equations have a one-parameter family of
solutions.
Writing the Yang-Baxter equations amounts to making explicit the contributions Z(GY|R)
and Z(G∆|R) in the four cases above.
• Case R{x1,x2,x3} illustrated in Figure 13. If all the x𝓁’s are connected to r, then in Gr
∆, one
can add (exactly) one edge to connect x0 to r through one of the three vertices x𝓁, (and have
a weight ρ(θ𝓁)), or directly connect x0 to r through an edge with weight m2(x0). On Gr
∆,
there is nothing to do, so the total weight is 1. This yields the following identities
Z(GY|R{x1,x2,x3}) =
3∑
𝓁=1
ρ(θ𝓁) +m2(x0), (49)
Z(G∆|R{x1,x2,x3}) = 1. (50)
Similar considerations for the other three cases lead to the following expressions of Z(GY|R)
andZ(G∆|R). The expressions are longer because the number of possible situations increases.
• Case R{xi,xj}:
Z(GY|R{xi,xj}) = ρ(θk)
[∑
𝓁⁄=k
ρ(θ𝓁)
]
+m2(x0)ρ(θk) +m2(xk)
[ 3∑
𝓁=1
ρ(θ𝓁) +m2(x0)
]
,
Z(G∆|R{xi,xj}) =
∑
𝓁⁄=k
ρ(K−θ𝓁) +m′2(xk).
4A direct proof showing that our choice of weights satisfy the Yang-Baxter equations can be found on the
ﬁrst arXiv version of this paper.
56
ρ(θ1)
ρ(θ2)
m2(x0)
ρ(θ3)
m2(x0)
ρ(θ3)
ρ(K−θ1)
ρ(K−θ3)
ρ(K−θ2)
r
r
r
x1
x0
x3
x2
x1
x0
x3
x2
x1
x3
x2
m2(x3)
m2(x1) m2(x2)
m2(x3)
m2(x1) m2(x2)
m′ 2(x1) m′2(x2)
m′ 2(x3)
Figure 13: Left (with the analog containing either ρ(θ1) or ρ(θ2)) and center: possible con-
ﬁgurations for Z(GY|R{x1,x2,x3}). Right: possible conﬁguration for Z(G∆|R{x1,x2,x3}).
• Case R{xi}:
Z(GY|R{xi}) =
3∏
𝓁=1
ρ(θ𝓁) +m2(x0)
∏
𝓁⁄=i
ρ(θ𝓁) +
∑
𝓁⁄=i
m2(x𝓁)ρ(θ{i,𝓁}c)
[ ∑
𝓁′∈{i,𝓁}
ρ(θ𝓁′)
]
+m2(x0)[m2(xk)ρ(θj) +m2(xj)ρ(θk)] +
[∏
𝓁⁄=i
m2(x𝓁)
][ 3∑
𝓁=1
ρ(θ𝓁) +m2(x0)
]
,
Z(G∆|R{xi}) =
3∑
𝓁=1
∏
𝓁′⁄=𝓁
ρ(K−θ𝓁′) +
∑
𝓁⁄=i
m′2(x𝓁)
[ ∑
𝓁′∈{i,𝓁}
ρ(K−θ𝓁′)
]
+
∏
𝓁⁄=i
m′2(x𝓁).
Above,{i,𝓁}c denotes the complementary set of {i,𝓁}, i.e., the unique index k which is not
i and 𝓁.
57
• Case R∅:
Z(GY|R∅) =
[ 3∑
i=0
m2(xi)
][ 3∏
i=1
ρ(θi)
]
+m2(x0)
3∑
i=1
m2(xi)
∏
𝓁⁄=i
ρ(θ𝓁)
+
3∑
i=1
[∏
𝓁⁄=i
m2(x𝓁)
]
ρ(θi)
[∑
𝓁⁄=i
ρ(θ𝓁)
]
+m2(x0)
3∑
i=1
[∏
𝓁⁄=i
m2(x𝓁)
]
ρ(θi)
+
[ 3∏
i=1
m2(xi)
][ 3∑
i=1
ρ(θi) +m2(x0)
]
,
Z(G∆|R∅) =
[ 3∑
i=1
m′2(xi)
][ 3∑
i=1
∏
𝓁⁄=i
ρ(K−θ𝓁)
]
+
3∑
i=1
[∏
𝓁⁄=i
m′2(x𝓁)
][∑
𝓁⁄=i
ρ(K−θ𝓁)
]
+
3∏
i=1
m′2(xi).
Remark 40. When k = 0, the equations drastically simplify since all the masses are 0.
They are the Yang-Baxter equations of the spanning tree model, and reduce to the so-called
Kennelly’s theorem [Ken99], linking the conductances so that the electric networks GY and
G∆ are equivalent. When eliminating ρ(K−θi) from the equations, one is left with a single
equation:
ρ(θ1) +ρ(θ2) +ρ(θ3) =ρ(θ1)ρ(θ2)ρ(θ3), θ 1 +θ2 +θ3 =π,
which, when parametrized by takingρ(θ) = tan(θ) is the triple tangent identity. This expres-
sion for ρ(θ) coincides with the critical conductances for trees on isoradial graphs introduced
in [Ken02].
