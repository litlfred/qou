---
doc_id: leitner2005-thesis
doc_title: "Deformation Theory of Non-Commutative Formal Groups in Positive Characteristic"
section_id: sec-007-32-pbw-for-ug
section_title: "PBW for Ug"
section_number: 3.2
pages: 24-30
source_pdf: leitner2005-thesis.pdf
source_sha256: 26365162cfb7f939
toc_source: inferred
doc_brief: "Deformation Theory of Non-Commutative Formal Groups in Positive Characteristic — 22 sections: Front matter; Abstract; Introduction"
---
PBW for Ug
We now illustrate the connection between Gr¨obner-Shirshov bases and the Jacobi
identity (c.f. [21]). For this section, we shall assume that k is a ﬁeld of zero charac-
teristic. Again, all algebras are associative with unity.
Proposition 3.2.1. Let g be a free module over k, a commutative ring with unity,
and assume that g has a skew-symmetric pairing:
[ , ] : g⊗g→g
Choose a basis g = k⟨xα⟩α∈A and suppose that A is well ordered by <. Let J be the
two sided-ideal of Tg:
J := (xy −yx −[x, y] | x, y ∈g)
and impose a graded lexicographic ordering on Tg via < with deg(xα) = 1 for α ∈A.
Identifying g with its image in Tg, the set:
G := {gα,β := xαxβ −xβxα −[xα, xβ] | α, β ∈A
α > β}
is a Gr¨obner-Shirshov basis for J if and only if [ , ] satisﬁes the Jacobi identity.
24
Proof. We note that by (Rmk. 3.1.4) if k is not a ﬁeld then gα,β is unital Gr¨obner-
Shirshov as LC (gα,β) = 1. By Buchberger’s Theorem, G is a Gr¨obner-Shirshov basis
if and only if the S-polynomials vanish. We see that we only need to ensure the
vanishing of the following S polynomial:
S
=
xkgj,i −gk,jxi
k > j > i
=
−xkxixj −xk[xj, xi] + xjxkxi + [xk, xj]xi
=
−(xixk + [xk, xi])xk −xk[xj, xi] + xj(xixk + [xk, xi])
+[xk, xj]xi
=
−xi(xjxk + [xk, xj]) −[xk, xi]xj −xk[xj, xi]
+(xixj + [xj, xi])xk + xj[xk, xi] + [xk, xj]xi
=
[[xk, xj], xi] + [xj, [xk, xi]] + [[xj, xi], xk]
=
[[xk, xj], xi] + [[xi, xk], xj] + [[xj, xi], xk]
REQ
=
0
which is the Jacobi identity.
Corollary 3.2.2. [PBW] Let g be a free module over a commutative ring with unity
k equipped with a k-linear Lie bracket [ , ]. Let {xα}α∈A be an ordered k-basis for
g.
Then the universal enveloping algebra Ug has a k-basis of ﬁnite length words
w = w1w2 · · · wn with wi ≤wi+1 and wi ∈{xα}α∈A. In particular, Ug is isomorphic
as a k-module to Sg.
Proof. Apply (Prop. 3.2.1) and (Thm. 3.1.2).
Let g be a free module over a commutative ring with unity k with a k-linear Lie
bracket [ , ]. Denote by gλ the k[λ]-module gλ := g⊗k[λ]. Then gλ has a k[λ]-linear
Lie bracket given by [ , ]λ := λ[ , ]. Denote by Tgλ, the free associative k[λ]-algebra
on gλ, and form the quotient k[λ]-algebra:
Ugλ := Tgλ/(xy −yx −[x, y]λ|x, y ∈gλ)
If we choose an ordered basis {xα}α∈A for g, and assign deg(xα) = 1, then by the
(Cor. 3.2.2) we see that Ugλ has a basis as a k[λ]-module consisting of ﬁnite length
words w = w1w2 · · · wn with wi ≤wi+1. In particular we have:
Ugλ = k[λ]⟨xI⟩
Here I = (Iα)α∈A ranges over all (ﬁnite) multi-indices in A. If we denote by:
supp(I) := {α ∈A | Iα̸ = 0}
25
Then we have #supp(I) < ∞and we may write:
supp(I) = {αi ∈A | 1 ≤i ≤#supp(I) αi < αi+1}
Then xI denotes the (ﬁnite) ordered product:
xI = x
Iα1
α1 x
Iα2
α2 · · · x
Iα#supp(I)
α#supp(I)
Let us denote by · the multiplication of Sgλ, the free commutative k[λ]-algebra
over gλ. Then Sgλ has a k[λ]-basis:
Sgλ = k[λ]⟨xI⟩
which satisﬁes xI · xJ = xI+J.
Proposition 3.2.3. The multiplication ⋆λ of Ugλ satisﬁes:
xI ⋆λ xJ ≡xI · xJ + λπ<(xI, xJ)
(mod λ2)
(3.2.3.1)
where π< is as in (Eqn. 2.2.2).
Proof. We ﬁrst recall (Prop. 2.2.3) that π< is a bi-derivation. We prove the validity
of (Eqn. 3.2.3.1) by induction on m = len(I)+len(J) where for a multi-index I with
ﬁnite support supp(I), we have (Rmk. 3.1.4) that:
len(I) =
X
α∈supp(I)
Iα
It is clear that (Eqn. 3.2.3.1) is true for 0 ≤m ≤2. Let us suppose that (Eqn.
3.2.3.1) holds for len(I) + len(J) ≤m and suppose that we have two multi-indices R
and S such that len(R)+len(S) = m+1. If either len(R) = m+1 or len(S) = m+1
one veriﬁes immediately the validity of (Eqn. 3.2.3.1). Let us suppose len(R) ≤m.
Then we may write S = S′ + ϵα where if β ∈supp(S′) then β ≤α.
Then, as
len(S′) + len(ϵα) = len(S) ≤m we have by our induction hypothesis:
xS′ ⋆λ xϵα
≡
xS′ · xϵα + λ · π<(xS′, xϵα)
≡
xS′+ϵα + λ · 0
≡
xS
(mod λ2)
26
Now,
xR ⋆λ xS
≡
xR ⋆λ

xS′ ⋆λ xϵα
≡

xR ⋆λ xS′
⋆λ xϵα
≡

xR · xS′ + λπ<(xR, xS′)

⋆λ xϵα
≡
(xR · xS′) · xϵα +
λ

π<(xR, xS′) · xϵα + π<(xR · xS′, xϵα)

≡
xR · xS +
λ

π<(xR, xS′) · xϵα + xR · π<(xS′, xϵα) + xS′ · π<(xR, xϵα)

≡
xR · xS +
λ

π<(xR, xS′) · xϵα + xS′ · π<(xR, xϵα)

≡
xR · xS + λπ<(xR, xS′ · xϵα)
≡
xR · xS + λπ<(xR, xS)
(mod λ2)
We will make use of the following:
Deﬁnition 3.2.4.
Let k be a commutative ring with unity. Let A be an associative k-algebra
with an increasing ﬁltration F•. Suppose that ⋆1 : A⊗A→A gives inﬁnitesimal
deformation data or weak inﬁntesimla deformation data.
3.2.4.1 We say that ⋆1 is ﬁltered if:
⋆1(FiA, FjA) ⊆Fi+j−1A
3.2.4.2 Suppose that A is a commutative algebra.
Suppose that ⋆1 is a bi-
derivation.
If A is generated by a set X, we say that ⋆1 is strictly non-
commutative with respect to X
⋆1(a, b) = ⋆1(b, a) =⇒a = b
for all a, b ∈X. Note that in particular ⋆1 = 0 is strictly non-commutative.
3.2.4.3 Suppose that A is generated as a k-algebra by commutative k-sub-
algebras Ai. We say that ⋆1 has internal symmetry with respect to the Ai’s
if:
⋆1(Ai, Ai) = 0
27
3.2.4.4 Suppose that A is a commutative k-algebra with multiplication ·. Sup-
pose further that A is a k-co-algebra with co-multiplication ∆. Then we say
that ⋆1 is strongly multiplicative if:
∆◦⋆1
REQ
= (⋆1⊗· + · ⊗⋆1 + ⋆1 ⊗⋆1) ◦(1⊗τ⊗1) ◦∆⊗∆
where τ : A⊗A→A⊗A is the transposition map τ(a⊗b) = b⊗a for a, b ∈A.
3.2.4.5 Assume that A is commutative and is generated by a set {aλ}λ∈Λ for
some indexing set Λ. Suppose that we have chosen an ordering < on Λ, and
thus {aλ}λ∈Λ. We say that ⋆1 is skewed (with respect to (Λ, <)) if:
aλ < aλ′ =⇒⋆1(aλ, aλ′) = 0
Remark 3.2.5.
Let g be a ﬁnite dimensional lie algebra over a ﬁeld of characteristic not equal
to two. Choose an ordered k-basis g = k⟨x1 < · · · < xn⟩and consider on Sg
the structure π< as in (Eqn. 2.2.2).
3.2.5.1. The fact that ﬁrst order deformation data π< is ﬁltered follows imme-
diately from the fact that pi< is a bi-derivation and π<(g, g) ⊆g. The fact that
π< is strictly non-commutative and skewed with respect to {x1 < · · · < xn}
follows readily from the deﬁnition of π<.
3.2.5.2. Let Ai be the k-subalgebra of Sg generated by xi. Then π< has inter-
nal symmetry with respect to the Ai: This follows at once from the fact that
π<(xi, xi) = 0 and π< is a bi-derivation.
3.2.5.3. We now show that π< is strongly multiplicative: Take xi ≤xj. First,
we have on the one hand:
∆◦π<(xi, xj) = ∆(0) = 0
while on the other hand we have:
(π<⊗· + · ⊗π< + π<⊗π<) ◦(1⊗τ⊗1) ◦∆⊗∆(xi, xj)
=
(π<⊗· + · ⊗π< + π<⊗π<) ◦(1⊗τ⊗1) ((xi⊗1 + 1⊗xi)⊗(xj⊗1 + 1⊗xj))
=
π<(xi, 1)⊗1 · xj + xi · 1⊗π<(1, xj) + π<(xi, 1)⊗π<(1, xj)
+π<(xi, xj)⊗1 · 1 + xi · xj⊗π<(1, 1) + π<(xi, xj)⊗π<(1, 1)
+π<(1, xj)⊗xi · 1 + 1 · xj⊗π<(xi, 1) + π<(1, xj)⊗π<(xi, 1)
+π<(1, 1)⊗xi · xj + 1 · 1⊗π<(xi, xj) + π<(1, 1)⊗π<(xi, xj)
=
0
28
Second, we have:
∆◦π<(xj, xi) = ∆([xj, xi]) = [xj, xi]⊗1 + 1⊗[xj, xi]
while on the other hand we have:
(π<⊗· + · ⊗π< + π<⊗π<) ◦(1⊗τ⊗1) ◦∆⊗∆(xj, xi)
=
(π<⊗· + · ⊗π< + π<⊗π<) ◦(1⊗τ⊗1)(xj⊗1 + 1⊗xj)⊗(xi⊗1 + ⊗xi)
=
π<(xj, 1)⊗1 · xi + xj · 1⊗π<(1, xi) + π<(xj, 1)⊗π<(1, xi)
+π<(xj, xj)⊗1 · 1 + xj · xi⊗π<(1, 1) + π<(xj, xi)⊗π<(1, 1)
+π<(1, xi)⊗xj · 1 + 1 · xi⊗π<(xj, 1) + π<(1, xi)⊗π<(xj, 1)
+π<(1, 1)⊗xj · xi + 1 · 1⊗π<(xj, xi) + π<(1, 1)⊗π<(xj, xi)
=
[xj, xi]⊗1 + 1⊗[xj, xi]
29
