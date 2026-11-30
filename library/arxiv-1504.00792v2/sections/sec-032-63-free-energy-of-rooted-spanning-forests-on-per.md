---
doc_id: arxiv-1504.00792v2
doc_title: "TheZ-invariant massive Laplacian on isoradial graphs"
section_id: sec-032-63-free-energy-of-rooted-spanning-forests-on-per
section_title: "Free energy of rooted spanning forests on periodic isoradial graphs"
section_number: 6.3
pages: 48-54
source_pdf: arxiv-1504.00792v2.pdf
source_sha256: 349ccc47386dea85
toc_source: outline
---
Suppose that the isoradial graph G is Z2-periodic and let ( Gn)n>1 be the natural exhaustion
by toroidal graphs: Gn = (Vn, En) := G/nZ2. Since conductances and masses only depend
on the elliptic modulus k, we denote by Zk
forest(Gn) the partition function of rooted spanning
forests of Gn.
Deﬁne the free energy of rooted spanning forests , denoted by Fk
forest, to be minus the expo-
nential growth rate of the rooted spanning forest partition functions of the graphs Gn.
Fk
forest =− lim
n→∞
1
n2 logZk
forest(Gn).
Then, we obtain the following result.
48
Theorem 36. For every k∈ (0, 1), the free energy of the rooted spanning forest model on G
admits the following formula in terms of the angles of the isoradial embedding:
Fk
forest =−|V1|
∫ K
0
4H′(2θ) log sc(θ)dθ−
∑
e∈E1
∫ θe
0
2H(2θ) sc′(θ)
sc(θ) dθ (40)
=−|V1|
∫ K
0
4H′(2θ) log sc(θ)dθ +
∑
e∈E1
(
−2H(2θe) log sc(θe) +
∫ θe
0
4H′(2θ) log sc(θ)dθ
)
,
whereH is the function deﬁned in Equation (9).
Proof. For everyn> 1, let ∆m
n be the massive Laplacian matrix of the graph Gn.
Using symmetries of the graph Gn under the group ( Z/nZ)2, the matrix ∆ m
n can be block
diagonalized, and by Theorem 32,
1
n2 logZforest(Gn,ρ,m 2) =− 1
n2 log det ∆m
n =− 1
n2
n−1∑
j,𝓁=0
logP∆m(e
2iπj
n ,e
2iπ𝓁
n ),
where P∆m(z,w ) = det ∆m(z,w ) is the characteristic polynomial, see Section 5.2. Since it
does not vanish on the torus T2, this quantity converges to
Fforest =−
∫∫
|z|=|w|=1
log det ∆m(z,w ) dz
2πiz
dw
2πiw.
This formula is true for any biperiodic weighted graphs, as long as the mass is strictly positive
at one vertex at least. When all the masses are zero, this expression is the free energy of the
spanning tree model of the graph.
When conductances become inﬁnite, the free energy blows up. A relevant, related quantity
is the entropy of the model:
Sforest =−Fforest−
∑
e∈E1
Pforest({e}) logρ(θe)−
∑
x∈V1
Pforest({x}) logm2(x).
Note that in a rooted spanning forest, the number of roots plus the number of edges is equal
to the number of vertices. Therefore,
∑
e∈E1
Pforest({e}) +
∑
x∈V1
Pforest({x}) =|V1|.
As a consequence, if we multiply all conductances and squared masses by the same factor
λ, Fforest gets an extra additive constant −|V1| logλ, whereas Sforest stays unchanged. In
particular, it always gives a ﬁnite result.
To ﬁnd the formula for the free energy, following ideas of [Ken02], we study its variation as
the embedding of the graph is modiﬁed by tilting the train-tracks, see Section 2.1.3.
49
Let us consider a smooth deformation of the isoradial graph G, i.e., a continuous family
of isoradial graphs ( G(t))t∈[0,1] obtained by varying the directions αT (t) of the train-tracks
smoothly with t, in such a way that G(1) = G and G(0) = Gﬂat, where Gﬂat is an isoradial
graph whose edges have half-angles equal to 3 0 or π
2 . More precisely, every vertex of Gﬂat
has two incident vertices with angleθe = π
2 and inﬁnite conductance (called the short edges),
the other incident edges (called the long edges ) having θe = 0, thus zero conductance. The
short edges form nontrivial disjoint cycles on the fundamental domain Gﬂat
1 . At a vertex x of
degree n of Gﬂat, the mass becomes:
m2(x) = lim
θi,θj→K
θk→0, k⁄=i,j
n∑
𝓁=1
(A(θ𝓁)− sc(θ𝓁)) = 0,
since the function A − sc vanishes at 0 and K, see the proof of Proposition 6. Let us ﬁrst
compute the entropy Sﬂat
forest, when the graph becomes ﬂat, by dividing all the conductances
and masses by the largest conductance. After this renormalization, all edge-weights and
masses on Gﬂat are zero, except for the short edges: the entropy we want to compute is thus
the entropy of the spanning tree model on the degenerate periodic graph only made of copies
of the short edges, forming inﬁnite lines. Since the number of spanning trees on a cycle does
not grow exponentially with its size, the number of spanning trees on Gﬂat
N does not grow
exponentially with N 2, and thus the entropy of the model on Gﬂat is equal to zero.
One could then follow the variation of the entropy along the deformation. However, it is
simpler to use a twisted deﬁnition of the entropy, which does not really have a physical
interpretation, but whose variation is easier to analyze. Let us deﬁne:
~Sforest =−Fforest−
∑
e∈E1
2H(2θe) logρ(θe) (41)
=Sforest +
∑
e∈E1
[Pforest({e})− 2H(2θe)] log sc(θe) +
∑
x∈V1
Pforest({x}) logm2(x).
As the graph becomes ﬂat, ~Sforest tends to zero, since its diﬀerence with Sforest becomes
negligible, as can be checked from Equations (38) and (39).
Denote by Fforest(t) and ~Sforest(t) the free energy and the twisted entropy for the rooted
spanning forest model on the graph G(t). As the angles of the train-tracks are supposed to
vary smoothly with t, one can write:
dFforest(t)
dt =−
∫∫
|z|=|w|=1
d
dt log det ∆m(z,w ) dz
2πiz
dw
2πiw
3This is in contradiction with our hypothesis that all the angles θe are bounded away from 0 and π
2 . We
can still make sense of it. In particular, we can suppose that the condition of bounded angles is true for G(ε),
as soon as ε> 0.
50
dFforest(t)
dt =−
∫∫
|z|=|w|=1
∑
x,y∈V1
∂ log det ∆m(z,w )
∂∆m(z,w )x,y
d∆m(z,w )x,y
dt
dz
2πiz
dw
2πiw
=−
∑
x,y∈V1
∫∫
|z|=|w|=1
(∆m(z,w )−1)y,x
d∆m(z,w )x,y
dt
dz
2πiz
dw
2πiw,
since for an invertible matrix M = (Mi,j), one has ∂ log detM
∂Mi,j
= (M−1)j,i.
By deﬁnition of the massive Laplacian matrix ∆ m, the nonzero contributions of the entries
of its Fourier transform ∆m(z,w )x,y can be split into two categories:
• If (x,y ) deﬁnes a directed edge e of G1, then ∆m(z,w )x,y has a term equal to −ρ(θe),
possibly multiplied by a nontrivial power of z and w if the lifts of x and y in G belong
to diﬀerent fundamental domains. In that case, if the contribution is −ρ(θe)ziwj, then
its derivative with respect to t is− dρ(θe)
dt ziwj.
• If x =y, there is also in ∆ m(z,w )x,x a term d(x), coming from the diagonal of ∆ m.
Note that in some cases, in particular for graphs G with a small fundamental domain, the
two types of contributions can appear on the diagonal. However, if that happens, the term
d(x) is the only one with no extra power of z or w. The other terms on the diagonal come
by pair with opposite exponents for z andw, corresponding to the two possible directions of
the edge crossing ~γx and/or~γy.
From Equation (36) and using also the symmetry of the Green function we thus obtain:
dFforest(t)
dt =−
∑
x∈V1
Gm(x,x )d(d(x))
dt + 2
∑
e=xy∈E1
Gm(x,y )dρ(θe)
dt .
Along the deformation, the graph G(t) stays isoradial, so the formulas for the conductances,
the diagonal term of the massive Laplacian and the Green function in terms of the elliptic
functions hold. Let us handle the ﬁrst term. The diagonal term d(x) by Equation (12) is:
d(x) =
∑
e∼x
A(θe).
Moreover, by Equation (70) of Appendix B, Gm(x,x ) = k′K′
π , which does not depend on x.
We can therefore rewrite the ﬁrst term as
∑
x∈V1
Gm(x,x )d(d(x))
dt = k′K′
π
∑
x∈V1
∑
e∼x
dA(θe)
dt = 2k′K′
π
∑
e∈E1
dA(θe)
dt
(64)
=
∑
e∈E1
2K′
π
dn2(θe)
cn2(θe)
dθe
dt .
(42)
We now handle the second term. By deﬁnition, ρ(θe) = sc( θe) and sc′ = dn· cn−2. By
Formula (c) of Lemma 46 proved in Appendix B, Gm(x,y ) = K′ dn(θe)
π − H(2θe)
sc(θe) . The second
term can therefore be rewritten as
2
∑
e=xy∈E1
Gm(x,y )dρ(θe)
dt = 2
∑
e∈E1
[K′ dn2(θe)
π cn2(θe) − H(2θe) dn(θe)
cn(θe) sn(θe)
] dθe
dt . (43)
51
Combining Equations (42) and (43), we deduce
dFforest(t)
dt =
∑
e∈E1
f(θe)dθe
dt , with f(θ) =−2H(2θ) dn(θ)
cn(θ) sn(θ) =−2H(2θ) sc′(θ)
sc(θ) . (44)
Similarly,
d~Sforest(t)
dt =
∑
e∈E1
~s(θe)dθe
dt , with ~s(θ) =−f(θ)− d
dθ2H(2θ) log sc(θ) =−4H′(2θ) log sc(θ).
Therefore to compute ~Sforest for the graph G, it suﬃces to integrate d ~Sforest
dt along the defor-
mation:
~Sforest = ~Sforest(1)−~Sforest(0) =
∫ 1
0
∑
e∈E1
~s(θe(t))dθe
dt dt =
∑
e∈E1
∫ θe
θﬂate
~s(θ)dθ.
Among the parameters ( θﬂat
e )e∈E1, exactly |V1| are equal to K, the others being 0. Using
moreover that ~Sforest(0) = ~Sﬂat
forest = 0, we then have:
~Sforest =
∑
e∈E1
∫ θe
0
~s(θ)dθ−| V1|
∫ K
0
~s(θ)dθ.
Finally, one can compute the free energy from (41):
Fforest =−~Sforest−
∑
e∈E1
2H(2θe) log sc(θe) =|V1|
∫ K
0
~s(θ)dθ +
∑
e∈E1
∫ θe
0
f(θ)dθ, (45)
which is exactly the expression given in Theorem 36. The equality between the two expres-
sions follows from an integration by parts.
Remark 37. Formulas (40) of Theorem 36 are a continuous expression of k. When k goes
to zero, H′ becomes constant, sc becomes tan, and the ﬁrst integral becomes up to some
multiplicative constant ∫ π
2
0
log tan(θ)dθ,
which is zero by antisymmetry. Splitting log tan θ = log sinθ− log cosθ in the remaining
integral of the second formula yields the following value: when k→ 0:
F 0
forest =−
∑
e∈E1
2
π (L(θe) +L(π/2−θe)) + 2θe
π log tanθe, (46)
whereL is the Lobachevsky function, i.e.,L(x) =−
∫x
0 log(2 sint)dt. This is up to a negative
sign, the logarithm of the normalized determinant of the Laplacian operator of [Ken02]. By
slightly adapting the proof above, one sees that (46) actually is the free energy of the spanning
tree model on G with conductances (tan(θe))e∈E.
52
The next result proves a second order phase transition at k = 0 in the rooted spanning
forest model. This shows that the spanning tree model with conductances (tan( θe))e∈E,
corresponding to the Laplacian introduced in [Ken02], is a critical model ; thus giving full
meaning to the terminology critical used in the paper [Ken02]. Note that the conductances
and masses behave smoothly in the neighborhood of k = 0, see Lemma 7.
Theorem 38. Let F 0
forest be the free energy of spanning trees with critical conductances
(tan(θe))e∈E. The free energy Fk
forest admits the following expansion around k = 0:
Fk
forest =F 0
forest−k2 logk−1|V1| +O(k2).
As a consequence the model of rooted spanning forests on G exhibits a phase transition of
order two at k = 0.
Proof. We start from the terms involvingf in the second equality of Equation (45), in which
we perform the change of variable from θ to θ = πθ
2K :
Fe :=
∫ θe
0
f(θ) dθ =−4K
π
∫ θe
0
H
(4Kθ
π
) dn
sn· cn
(2Kθ
π
)
dθ.
We use the expansion of H in terms of the nome q =e−πK′/K:
H
(4Kθ
π
)
= θ
π + 2K′
K
∞∑
s=1
qs
1−q2s sin(2sθ) = θ
π− 2
π logq
∞∑
s=1
qs
1−q2s sin(2sθ). (47)
In order to prove (47), we use the expression of H in terms of E, see (66), as well as the
expansion of E in terms of the nome, which can be obtained from [AS64, 17.4.28 and 17.4.38].
The following expansion near k = 0 holds (see [AS64, 17.3.14 and 17.3.21])
q = k2
16 + k4
32 +O(k6).
We obtain that
H
(4Kθ
π
)
= θ
π−k2 logk sin(2θ)
4π +O(k2).
We now multiply by dn
sn· cn( 2Kθ
π ), which is analytic in k2 and admits the expansion 1
sinθ cosθ +
O(k2), see [AS64, 16.13.1–16.13.3], and we integrate. In this way, we obtain
Fe =− 2
π
∫ θe
0
θ
sinθ cosθdθ +k2 logkθe
π +O(k2),
where we have made use of the standard identity sin 2θ = 2 sinθ cosθ. The constant coeﬃcient
of Fe is integrated by parts to get:
2
π
∫ θe
0
θ
sinθ cosθdθ = 2
π
(
L(θe) +L
(π
2−θe
))
− 2θe
π log tan(θe),
53
withL equal to the Lobachevsky function. Similar computations as above give that
∫K
0 ~s(θ)dθ
admits the following expansion when the parameter k goes to 0:
∫ K
0
~s(θ)dθ = k2 logk
2 +O(k2).
When summing all the contributions to the free energy, the constant coeﬃcient is exactly
F 0
forest from Equation (46), and the coeﬃcient in front of k2 logk is:
|V1|
2 + 1
π
∑
e∈E1
θe.
But since around every vertex of G1, the half-angles of the rhombi sum to π, we have:
1
π
∑
e∈E1
θe = 1
2π
∑
x∈V1
∑
e∼x
θe =|V1|
2 .
