---
doc_id: arxiv-2007.08280v4
doc_title: "EXPONENTIAL PERIODS AND O-MINIMALITY"
section_id: sec-042-102-a-comparison-of-homology
section_title: "A comparison of homology"
section_number: 10.2
pages: 58-59
source_pdf: 2007.08280v4.pdf
source_sha256: c482d3abac6921cb
toc_source: outline
---
alternative description of rapid decay homology using B♯(X,f ) rather than
B◦(X,f ). Let us motivate why this is needed. We are going to represen t ho-
mology classes by k0-semi-algebraic sets G such that ¯G⊂B◦¯X(X,f ). Hence
f(G)⊂B◦ as in the deﬁnition of a generalised naive exponential period. The
proposition will allow us to even choose ¯G⊂ B♯
¯X(X,f ). Hence f(G)⊂ B♯
and the data deﬁnes a naive exponential period. Indeed, the c losure of the
strip
Sr,s ={z∈ C|ℜ (z)>r,|ℑ(z)|<s}
inside ˜P1 is contained in B♯ (see Section 1.4). Actually, we can only ap-
ply this argument in the case of smooth X, but see Section 10.3 for the
reduction.
Proposition 10.4. Let V be a smooth variety, f∈O (V ), ¯V a good com-
pactiﬁcation relative f , n≥ 0. Then the natural map
Hn(B♯
¯V (V,f ),∂B ♯
¯V (V,f ); Z)→Hn(B◦¯V (V,f ),∂B ◦¯V (V,f ); Z)
is an isomorphism.
Proof. We are going to show the equivalent statement on cohomology. The
spaces are paracompact Haussdorﬀ and locally contractible , hence we may
compute singular cohomology as sheaf cohomology. We abbreviateB◦(V ) =
B◦¯V (V,f ) and B♯(V ) = B♯
¯V (V,f ). Let j◦ : V an → B◦(V ) and j♯ : V an →
B♯(V ) be the open immersions. Our relative cohomology groups are com-
puted by applying RΓ to j◦
! Z and j♯
! Z, respectively.
We compare their higher direct images on a subset of ¯V an. As in the
deﬁnition of B◦(V ) let ¯V /integerdivideV = D0∪D∞ such that D∞⊂ ¯f −1(∞) and
¯f is rational on D0, i.e., it is not the constant function ∞ on any of the
components of D0. Furthermore let p◦ : B◦(V ) → ¯V an /integerdivideDan
0 and p♯ :
B♯(V )→ ¯V an /integerdivideDan
0 be the projections. We consider the natural map
Rp◦
∗j◦
! Z→Rp♯
∗j♯
! Z
and claim that it is a quasi-isomorphism.
We compute its stalks. For x∈ V an, both sides are simply equal to Z
concentrated in degree 0. Let x∈ Dan
∞ /integerdivideDan
0 . The stalk of Rip♯
∗j♯
! Z at
x is given by the limit of Hi(p♯−1(U),p♯−1(U)∩∂B♯(V ); Z) for U running
through the system of neighbourhoods of x. The analogous formula hold for
p◦. Hence it suﬃces to show that
Hi(p♯−1(U),p♯−1(U)∩∂B♯(V ); Z)→Hi(p◦−1(U),p ◦−1(U)∩∂B ◦(V ); Z)
is an isomorphism for all U suﬃciently small. This is a local question
on ¯V . We choose local coordinates z1,...,z n on ¯V centered at x such that
¯f(z1,...,z n) = z−d1
1 ··· z−dm
m , where m is the number of components of D0
passing through x. Let Uǫ be the polydisc of radius ǫ around the origin. On
Uǫ the real oriented blow-up is given by
{(z1,...,z n,w 1,...,w m)∈Bǫ(0)n× (S1)m|ziw−1
i ∈ R≥0}.
EXPONENTIAL PERIODS AND O-MINIMALITY 59
We make a change of coordinates by writingzi =riwi withri∈ [0,ǫ ). Hence
overUǫ the real oriented blow-up is given by
(r1,...,r m,w 1,...,w m,zm+1,...,z n)∈ [0,ǫ )m× (S1)m×Bǫ(0)n−m.
In it ∂B♯(V ) is the subset of points with r1··· rm = 0, wd1
1 ··· wdm
m = 1 and
∂B ◦(V ) is the subset of points with r1··· rm = 0 andℜ(wd1
1 ··· wdm
m )> 0.
We apply the long exact sequence for relative cohomology. He nce it suf-
ﬁces to compare the cohomology of p♯−1(Uǫ) and p◦−1(Uǫ) and their bound-
aries separately. Both p♯−1(Uǫ) and p◦−1(Uǫ) are homotopy equivalent to
their intersection with V an, hence they have the same cohomology.
We now concentrate on the boundary. In both cases they are ﬁbre bundles
over
{(r1,...,r m,w 1,...,w m−1,zm+1,...,z n)∈
[0,ǫ )m× (S1)m−1×Bǫ(0)n−m|r1··· rm = 0}.
In the case of∂B♯(V ), the ﬁbre consists ofdm points, the solutions ofwdm
m =
(wd1
1 ...w dm−1
m−1 )−1. In the case of ∂B ◦(V ), the ﬁbre consist of dm open circle
arcs centered around these points. In particular, the inclu sion p♯−1(Uǫ)∩
∂B♯→p◦−1(Uǫ)∩∂B ◦ is ﬁbrewise a homotopy equivalence, hence it induces
an isomorphism on cohomology. □
The goal of this whole section is to expressα as a naive exponential period.
In order to ﬁnd the set G as in the deﬁnition of a naive exponential period,
we are going to choose a k0-semi-algebraic triangulation of B♯(V,f ) that is
globally of class C 1 (see Deﬁnition 7.1), and with V as in the setting of the
preceding proposition. Our next goal is therefore to constr uct a suitable
smooth V from the log-pair (X,Y ).
