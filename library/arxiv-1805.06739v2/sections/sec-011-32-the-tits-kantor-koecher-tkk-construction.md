---
doc_id: arxiv-1805.06739v2
doc_title: "Octonions, exceptional Jordan algebra, and the role of the group F4 in particle physics 1"
section_id: sec-011-32-the-tits-kantor-koecher-tkk-construction
section_title: "The Tits-Kantor-Koecher (TKK) construction"
section_number: 3.2
pages: 25-27
source_pdf: arxiv-1805.06739v2.pdf
source_sha256: 7201a60bfd1117dc
toc_source: outline
---
The Tits-Kantor-Koecher (TKK) construction
The symmetrized product u ◦x (3.1) is not the only way to construct a
hermitean operator out of two such operators u and x. The quadratic in u
binary operation Pux = uxu also gives a hermitean result whenever u and x
are hermitean. Its expression in terms of the Jordan product looks somewhat
clumsy:
Pu = 2L2
u −Lu2,
−i.e.
Pux = u ◦(u ◦x) −u2 ◦x
(3.16)
but, as emphasized by McCrimmon [McC], it can be advantageously taken
as a basic notion deﬁned axiomatically. Introduce ﬁrst the polarized form of
P:
Suvw = 1
2(Pu+w−Pu−Pw)v = {uvw} := u◦(v◦w)+w◦(v◦u)−(u◦w)◦v = {wvu}.
(3.17)
A unital quadratic Jordan algebra is a space together with a distinguished
element 1 and a product Pu(x) linear in x and quadratic in u, which is unital
and satisﬁes the Commuting Formula and the Fundamental Formula:
P1 = 1,
PuSvu = SuvPu,
PPu(v) = PuPvPu.
(3.18)
The triple product {uvw} is symmetric (according to the last equation (3.17))
and obeys the 5-linear relation
{xy{uvw}} = {{xyu}vw} −{u{yxv}w} + {uv{xyw}}.
(3.19)
This identity can be read as a Lie algebra relation:
[Sxy, Suv] = S{xyu}v −Su{yxv}
(3.20)
applied to an arbitrary element w ∈V . It deﬁnes the structure Lie algebra str
of V . The generators Suv can be expressed in terms of the (left) multiplication
operators Lx as follows:
Su(= Su1) = Lu,
Suv = Luv + [Lu, Lv].
(3.21)
24
The derivation algebra der(V ) of V , spanned by the commutators [Lu, Lv],
appears as the maximal compact Lie subalgebra of str(V ).
The conformal algebra co(v) is an extension of str(V ) deﬁned, as a vector
space, as
co(v) = V ∔str(V ) ∔V ∗
(3.22)
with the natural TKK commutation relations (under the action of the struc-
ture algebra, u and v in Suv transforming as a vector and a covector, respec-
tively - see Theorem 3.1 of [M]). Here there are three relevant examples (the
reader can ﬁnd a complete list in [M]):
der(JSpinn)
=
so(n),
str(JSpinn) = so(n, 1) ⊕R,
co(JSpinn) = so(n + 1, 2)
der(Hn(C))
=
su(n),
str(Hn(C)) = sl(n, C) ⊕R,
co(Hn(C)) = su(n, n)
der(H3(O))
=
f4,
str(H3(O)) = e6(−26) ⊕R,
co(H3(O)) = e7(−25).
(3.23)
A Jordan triple system V with a triple product V ×3 →V, {uvw}, satisfy-
ing (i) {uvw} = {wvu} and (3.19) is a generalization of a Jordan algebra (as
every Jordan algebra generates a Jordan triple system). The same structure
arises5 in any 3-graded Lie algebra g = g−1 ∔g0 ∔g1 with an involution τ
exchanging g±1 (see [P]):
{uvw} = [[u, τ(v)], w], u, v, w ∈g1, τ(v) ∈g−1, [u, τ(v)] ∈g0.
(3.24)
Another important discovery, due to Koecher and his school, is the ex-
istence of a one-to-one correspondence between (simple) euclidean Jordan
algebras V and (irreducible) symmetric cones Ω(V ) (see[K], [FK]). To the
four matrix algebras correspond the cones of positive deﬁnite matrices Ωn(R),
Ωn(C), Ωn(H), Ω3(O) of rank ρ := tr∨(1) equal to n or 3, respectively. The
positive cone of JSpinn coincides with the forward light cone:
Ωn(JSpinn) = {(ξ, x) ∈JSpinn|ξ >
q
x2
1 + · · · + x2
n}.
(3.25)
In all cases Ω(V ) is spanned by (convex) linear combinations of squares of
elements x ∈V with positive coeﬃcients; equivalently, Ω(V ) is the connected
component of the unit element 1 ∈V of the invertible elements of V . The
5This fact has been discovered by Isaiah Kantor (1964) - see the emotional essay [Z] by
Eﬁm Zelmanov.
25
cones Ω(V ) are all selfdual and invariant under the structure group Str(V ).
The conformal group Co(V ) can be deﬁned as the automorphism group of
the tube domain:
Co(V ) = Aut{V + iΩ(V )}.
(3.26)
