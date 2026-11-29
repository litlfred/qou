---
doc_id: leitner2005-thesis
doc_title: "Deformation Theory of Non-Commutative Formal Groups in Positive Characteristic"
section_id: sec-017-63-morphisms
section_title: "Morphisms"
section_number: 6.3
pages: 62-67
source_pdf: leitner2005-thesis.pdf
source_sha256: 26365162cfb7f939
toc_source: inferred
doc_brief: "Deformation Theory of Non-Commutative Formal Groups in Positive Characteristic — 22 sections: Front matter; Abstract; Introduction"
---
Morphisms
Suppose that G is a 1-geometric formal group with a generating family Hi,→G of
one-parameter subgroups. In the previous section, under the choice of a geometric
ordered coordinate system x< = {x1 < · · · < xn} for the Hi we showed that Dist(Hi)
has a skewed-Poisson structure π< which weakly integrates to Dist(G). Moreover,
the pair (Dist(Q
i Hi), π<) was an element of the category SPL1. We now show that
if y< = {y1 < · · · < yn} is another choice of a geometric ordered coordinate system,
with the same ordering then we have an isomorphism of SPL1. We will also discuss
morphisms and the eﬀect of choosing diﬀerent orderings.
62
Proposition 6.3.1. Let G be 1-geometric with a generating family (Hi,→G) of one
parameter subgroups. Let x and y be a choice of geometric coordinate systems for G
such that xi and yi are coordinates for Hi. Impose an ordering H1 < · · · < Hn on our
generating family of one parameter subgroups. We then have an induced ordering on
the coordinate systems x< = {x1 < · · · < xn} and y< = {y1 < · · · < yn}. Consider
the associated skew-Poisson structure πx< and πy< on Cx and Cy. Then there is an
induced isomorphism of k-DVPS-bialgebras:
f : Dist(Hx<)→Dist(Hy<)
which is skew-Poisson.
Proof. We have already discussed the isomorphism of Dist(Hx< and Dist(Hy<) as
DVPS-bialgebra in (Rmk. 6.2.3). As xi and yi are two choices of a coordinate for Hi
we may write:
yi = φi(xi) ∈k[[xi]]
Then f is obtained as the product of fi, the transpose of φi, so that on our usual
choice of generators δxpr
i
for Dist(Hx<) we may write:
f(δxpr
i )
=
fi(δxpr
i )
=
X
m≥0
⟨δxpr
i , φi(xm
i )⟩δϵim
y<
=
X
m≥0
ci,r
m δϵim
y<
Denote by ⋆the multiplication of Dist(G). For η > ζ ∈X we have:
πx<(η, ζ)
=
η ⋆ζ −ζ ⋆η
πx<(ζ, η)
=
0
so that:
f◦˜πx<(η, ζ)
≡
f(η ⋆ζ −ζ ⋆η)
≡
f(η)f(ζ) −f(ζ)f(η)
(mod I′)
f◦˜πx<(ζ, η)
≡
f(0) ≡0
(mod I′)
where I′ is the ideal (Gη,ζ, Fη | η > ζ ∈Y) as in (Lem. 6.2.6) for:
Y := {δypr
i
| 1 ≤i ≤n r ≥0}
Because the ordering < is preserved for both coordinate systems we may apply (Lem.
6.2.6) to obtain:
˜πy<(f(η), f(ζ))
≡
f(η)f(ζ) −f(ζ)f(η)
(mod I′)
˜πy<(f(η), f(ζ))
≡
0
(mod I′)
so that the induced map f is skew-Poisson.
63
Proposition 6.3.2. Let F : (Dist(Q
i Hi), x, π<)→(Dist(Q
j H′j), x′, π<′) be a mor-
phism of SPL1. Denote by G and G′ the formal groups obtained respectively by (Prop.
6.2.13). Then F induces a formal group homomorphism F : G→G′ such that:
F : (G, {Hi})→(G′, {H′
j})
is a morphism of FG1.
Proof. We take X and X ′ corresponding to x and x′ as usual. Then the map:
X  
/ Dist(Q
i Hi)
F
/ Dist(Q
j H′j) 
ι< / TX ′
induces a map ˜F : TX→TX ′. Let D (respectively D′) denote the quotient of TX
(respectively TX ′) as in (Prop. 6.2.13) by the ideal I (respectively I′). Then we need
to check that ˜F descends to D→D′ by checking that ˜F vanishes on Fη and Gη,ζ for
η > ζ ∈X. From the assumption that there exists ji such that the following diagram
commutes:
Q
i Hi
F
/ Q
j H′j
Hi
?
O
Fi
/ H′ji
?
O
it follows that ˜F(δxpr
i ) may be expressed as a sum of products of terms of the form
δx′ps
ji . Moreover, we have assumed the ability to choose the ji such that i < i′ implies
ji <′ ji′. Thus by (Lem. 6.2.6) we have that:
˜F(ηζ −ζη)
≡
˜F(η) ˜F(ζ) −˜F(ζ) ˜F(η)
≡
˜π<′( ˜F(η), ˜F(ζ))
(mod I′)
and by the assumption that F was skew-Poisson, we have:
˜F(ηζ −ζη)
≡
˜π<′(F(η), F(ζ))
≡
F◦˜π<(η, ζ)
(mod I′)
so that ˜F vanishes on Gη,ζ.
The vanishing of ˜F on Fη follows from the fact that ˜F(δxpr
i ) may be expressed as
a sum of products of terms of the form δx′ps
ji , so that ˜F restricts to:
˜F : Xi→X ′
ji
and
the
quotient
here
corresponds
to
the
morphism
of
bialgebras
Fi
:
Dist(Hi)→Dist(H′
ji).
64
Proposition 6.3.3. Let:
F : (G, {Hi})→(G′{H′
j})
be a morphism of FG1.
Let H1 < · · · < Hn and H′
1 <′ · · · <′ H′
n′ be a choice
of a compatible ordering relative to a choice of ji such that the following diagram
commutes:
G
F0
/ G′
Hi
Fi /
?
O
H′
ji
?
O
Let xi (respectively yj) be a choice of coordinates for the Hi (respectively H′
j). Then
we have an induced morphism of SPL1:
(Dist(
Y
i
Hi), x, π<)→(Dist(
Y
j
H′
j), y, π<′)
Proof. Denote:
X
=
{δxpr
i
| 1 ≤i ≤n r ≥0}
Xi
=
{δxps
i
| r ≥0}
Y
=
{δyps
j
| 1 ≤j ≤n s ≥0}
The maps:
Xi
Fi
/ Dist(H′
ji) 
/ Dist(G′)
ι<′
/ TY
/ SY
induce a map SX→SY. As the Fi are DVPS-bialgebra maps, this map descends to
a map F : Dist(Hx<)→Dist(Hy<′) in the notation of the preceding section. We just
need to verify that F is skew-Poisson. This follows by an argument analogous to that
of (Prop. 6.3.1) by virtue of (Lem. 6.2.6) and the fact that we have a compatible
ordering.
We now will discuss the eﬀect of the choice of the ordering <. Let us give the following
example:
Example 6.3.4. Let G be the (completion) of upper triangular 2 × 2 matrices of
determinant 1. Choose a generating family Gm,→G and Ga,→G of one parameter
subgroups corresponding to the diagonal and the upper right hand corner respectively.
Let us choose coordinates of the form:
 1 + x
y
0
(1 + x)−1

65
Then we have for gc:
 1 + x
y
0
1 + x

 (1 + x)−1
y
0
(1 + x)−1

x < y
x > y
Remark 6.3.5. Let G be 1-geometric formal group. Let Hi,→G be a generating
family of one-parameter subgroups with geometric coordinates xi corresponding to
Hi. We wish to discuss the eﬀect of the choice < and <′ of two orderings for x =
{x1, . . . , xn}.
As any ordering diﬀers from a given ordering by the action of the symmetric group
Σn, it is enough to give an isomorphism relation between π< and π<τ where <τ is the
ordering obtained from < via the adjacent transposition τ = (i , i + 1).
We recall that the inverse (or antipode) inv : Dist(G)→Dist(G) is an anti-algebra
automorphism:
inv(fg) = inv(g)inv(f)
f, g ∈Dist(G)
Deﬁne, as usual:
X = {δxpr
i
| 1 ≤i ≤n r ≥0} ⊆Dist(G)
Then for η = δxpr
i+1 > ζ = δxps
i ∈X we have:
˜π<(η, ζ)
=
π<(η, ζ) = ηζ −ζη
˜π<(ζ, η)
=
π<(ζ, η) = 0
Now η <τ ζ, and we recall that our coordinates xj were chosen to correspond to
subgroups Hj so that inv(δxpt
j ) is entirely expressible as sums of products of δxpu
j ’s. It
follows by (Lem. 6.2.6) that we have:
inv◦˜π<(η, ζ)
≡
inv(ηζ −ζη)
≡
inv(ζ)inv(η) −inv(η)inv(ζ)
≡
˜π<τ(inv(ζ), inv(η))
(mod I)
inv◦˜π<(ζ, η)
≡
inv(0) ≡0
≡
˜π<τ(inv(η), inv(ζ))
(mod I)
It follows that the morphism given by:
Dist(Q
i Hi)
/ Dist(Q
i Hi)
δxpr
j

/ inv(δxpr
j )
j ∈{i, i + 1}
δxpr
j
otherwise
is skew-Poisson. It only fails to be an isomorphism of SPL1 in that the orderings are
not preserved.
66
