---
doc_id: arxiv-1504.00792v2
doc_title: "TheZ-invariant massive Laplacian on isoradial graphs"
section_id: sec-030-61-rooted-spanning-forest-model-and-related-span
section_title: "Rooted spanning forest model and related spanning trees"
section_number: 6.1
pages: 45-47
source_pdf: arxiv-1504.00792v2.pdf
source_sha256: 349ccc47386dea85
toc_source: outline
---
Let G = (V, E) be a (not necessarily isoradial) graph. A tree of G is a connected subgraph of
G containing no cycle. A rooted tree is a tree with a distinguished vertex, known as the root.
The root of a generic tree T is denoted xT. A spanning tree is a tree spanning all vertices of
the graph.
A rooted spanning forest of G is a subgraph of G, spanning all vertices of the graph, such
that every connected component is a rooted tree. Let F(G) denote the set of rooted spanning
forests of the graph G.
Assume that edges of the graph G are assigned positive conductances (ρ(e))e∈E and that
vertices are assigned positive masses (m2(x))x∈V. This is equivalent to deﬁning a massive
Laplacian ∆m on G, through Equation (10).
Suppose now that G is a ﬁnite. Then we can deﬁne a model of statistical mechanics, by con-
structing the rooted spanning forest Boltzmann probability measure , denoted Pforest, deﬁned
by:
∀ F∈ F(G), Pforest(F) = 1
Zforest(G,ρ,m )
∏
T∈F
(
m2(xT)
∏
e∈T
ρ(e)
)
,
where the normalizing constant Zforest(G,ρ,m ) = ∑
F∈F(G)
∏
T∈F
(
m2(xT)∏
e∈Tρ(e)
)
is the
rooted spanning forest partition function.
There is a direct and useful bijection between weighted rooted spanning forests of G and
weighted spanning trees of the graph Gr, obtained from G by adding a vertex r, and by
joining every vertex of G to r. Given a spanning tree of Gr, removing every edge connecting
a vertex of G to the vertex r, and replacing it by a root, yields a rooted spanning forest of G.
This bijection is weight preserving if edges of Gr have conductances ρm deﬁned by:
ρm(e) =
{
ρ(e) if e is an edge of the graph G,
m2(x) if e =xr is an edge of Gr\ G connecting the vertex x to r. (37)
45
Let T(Gr) denote the set of spanning trees of the graph Gr. The spanning tree Boltzmann
probability measure on Gr, denoted Ptree, is deﬁned by:
∀ T∈ T(Gr), Ptree(T) = 1
Ztree(Gr,ρm)
∏
e∈T
ρm(e),
where Ztree(Gr,ρm) = ∑
T∈T(Gr)
∏
e∈Tρm(e) is the spanning tree partition function . Ptree is
the image measure of Pforest by the bijection above.
From the above bijection, we know that Zforest(G,ρ,m ) = Ztree(Gr,ρm), and also that Ptree
and Pforest are transported one into the other by the bijection.
By Kirchhoﬀ’s matrix-tree theorem [Kir47], there is an explicit expression of the spanning
tree partition function as a determinant, and by the work of Burton and Pemantle [BP93] (see
also [BLPS01]),under Ptree the edges of the random spanning tree on Gr form a determinantal
process. Restating these results from the point of view of spanning forests on G yields:
Theorem 32 (Matrix-Forest Theorem [Kir47]). The rooted spanning forest partition function
of the graph G is equal to:
Zforest(G,ρ,m ) = det(∆m).
With the same notation as before, we let Gm be the massive Green function on G, i.e., the
inverse of the massive Laplacian ∆m. Fix an arbitrary orientation of the edges of G, so that
every edge e = (e−,e +) is now oriented from one of its ends e− to the other one e+.
Theorem 33 (Transfer Impedance Theorem [BP93]) . For any distinct edges e1,...,e j and
vertices x1,...,x k of G, the probability that these edges belong to a random rooted spanning
forest and that these vertices are roots, is:
Pforest({e1,...,e k,x 1,...,x j}) = det
( (
Hk(ei,e𝓁)
)
1⩽i,𝓁⩽j
(
Hk(ei,x𝓁)
)
1⩽i⩽j,1⩽𝓁⩽k(
Hk(xi,e𝓁)
)
1⩽i⩽k,1⩽𝓁⩽j
(
Hk(xi,x𝓁)
)
1⩽i,𝓁⩽k
)
,
where
H(e,e′) =ρ(e′)(Gm(e−,e′
−)−Gm(e+,e′
−)−Gm(e−,e′
+) +Gm(e+,e′
+)),
H(e,x ) =m2(x)(Gm(e−,x )−Gm(e+,x )),
H(x,e ) =ρ(e′)(Gm(x,e−)−Gm(x,e +),
H(x,x′) =m2(x′)Gm(x,x′).
The quantity H(e,e′) is the transfer impedance through e′, with a source at the end points
of e. We extend the name transfer impedance to the whole of H, even when arguments are
possibly not edges, but vertices.
The derivation of Theorems 32 and 33 from their classical versions is detailed in Appendix D.3.
46
