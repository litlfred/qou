---
doc_id: arxiv-1504.00792v2
doc_title: "TheZ-invariant massive Laplacian on isoradial graphs"
section_id: sec-015-4-massive-green-function-on-isoradial-graphs
section_title: "Massive Green function on isoradial graphs"
section_number: 4
pages: 19-20
source_pdf: arxiv-1504.00792v2.pdf
source_sha256: 349ccc47386dea85
toc_source: outline
---
In the whole of this section, we let G be an inﬁnite isoradial graph, and ﬁx an elliptic
modulus k∈ (0, 1). We consider the inverse Gm(k) of the massive Laplacian operator ∆ m(k),
that is the massive Green function, whose deﬁnition we recall in Section 4.1. In Theorem 12
of Section 4.2, we prove an explicit local formula for the massive Green function. Then,
in Theorem 14 of Section 4.3, using a saddle-point analysis, we prove explicit asymptotic
exponential decay of the Green function.
4.1 Deﬁnition
The space of functions on V with ﬁnite support is endowed with a natural scalar product:
⟨f,g⟩ =∑
x∈Vf(x)g(x), which can be completed into the Hilbert space L2(V).
The operator (∆m(k)), deﬁnes a symmetric bilinear form on L2(V), called the energy form or
Dirichlet form E(·,·|k):
E(f,g|k) = 1
2⟨f, (∆m(k))g⟩ = 1
2
∑
x∈V
m2(x|k)f(x)g(x)+
∑
y∼x
ρ(θxy|k)(f(x)−f(y))(g(x)−g(y)).
19
Note that the condition imposed on rhombus half-angles, namely that they are in (ε, π
2−ε) for
someε> 0, implies that the degree of vertices is uniformly bounded, and that conductances
(ρ(θe)) are uniformly bounded away from 0 and inﬁnity. Moreover, since k > 0, masses
(m2(x)) are also uniformly bounded. Therefore, there exist two constants c,C > 0 such that
for all f∈L2(V),
c⟨f,f⟩⩽⟨f, (∆m(k))f⟩⩽C⟨f,f⟩.
As a consequence, the inverse of ∆ m(k), called the massive Green function and denoted by
Gm(k), is well deﬁned, and can be expressed from the semigroup ( e−t∆m(k)
)t>0 as:
Gm(k) =
∫ ∞
0
e−t∆m(k)
dt.
For everyf∈L2(V), Gm(k)f∈L2(V), and Gm(k) is uniquely characterized by the fact that
for any functions f,g in L2(V),E(Gm(k)f,g|k) =⟨f,g⟩.
Like the massive Laplacian, the massive Green function can be seen as an inﬁnite symmetric
matrix with rows and columns indexed by vertices of G as follows:
∀x,y∈ V, G m(k)(x,y ) = (Gm(k)δy)(x).
Note that for any vertex y of G, x↦→Gm(k)(x,y ) belongs to L2(V). In particular,
lim
x→∞
Gm(k)(x,y ) = 0.
