---
doc_id: arxiv-2509.02365v3
doc_title: "A quantization of the SL 2 ( C ) Chern-Simons invariant of tangle exteriors"
section_id: sec-030-crossings
section_title: "Crossings"
section_number: null
pages: 40-43
source_pdf: 2509.02365v3.pdf
source_sha256: a6ec49b1d8cc3b2e
toc_source: outline
doc_brief: "A quantization of the SL 2 ( C ) Chern-Simons invariant of tangle exteriors — We deﬁne a sequence of invariants Zψ N of tangles with ﬂat sl2 connections (i.e."
---
It is frequently said that Uq is a quasi-triangular Hopf algebra but strictly speaking this is false.
The problem is that the universal R-matrix R is not an element of Uq ⊗Uq, but instead of an
appropriate ℏ-adic completion Uℏb⊗Uℏat q = eℏ. Despite this, when q is not a root of unity the
action of R converges and gives Uq -mod the structure of a braided category. The key algebraic
fact is that the generators E, F ∈Uq act nilpotently on ﬁnite-dimensional modules.
When q = ω is a root of unity this is no longer the case: there are now cyclic modules where E
and F act invertibly. The action of R on such modules may fail to converge, and indeed Uω -mod
is not a braided category in the usual sense. Kashaev and Reshetikhin [KR04] showed to how work
around this and still extract a braiding from R. The conjugation action of R on U⊗2
ℏ
gives an outer
automorphism that still makes sense when specializing ℏ, even if R does not. This gives an outer
R-matrix, an algebra morphism
R : U⊗2
ω
→U⊗2
ω [W −1]
where W ∈U⊗2
ω
is central. The fact that R intertwines the coproduct and opposite coproduct
and satisﬁes braid relations19 immediately implies the same for R, so we have a braiding on the
algebra Uω.
To deﬁne link invariants we want to understand the action of the braiding not on Uω but on
Uω-modules. Suppose we have an R-matrix
R : V1 ⊗V2 →V3 ⊗V4
intertwining R.20 Because R acts nontrivially on the center of U⊗2
ω
the module V3 will in general
not be isomorphic to V1, nor V4 to V2. We must specify the Uω-module structures on the codomain
as part of the data. This means a braiding is really a family of braidings parametrized by geometric
data, or in the language of [KR05; Bla+20; MR25] a holonomy braiding. It requires specifying both
a family of modules χi 7→V (χi) and a family of braidings between them, or in other words
a bundle of Uω-modules over the representation variety of a point and compatible bundles of
5. The quantum invariant Zψ
N
40
21 When they are Uω-modules arising from
W-modules as in Section 5.2 the Z(Uω)-
characters come from pulling back the Z(W)-
characters to Z(Uω). This is discussed in detail
in [MR25].
22 Speciﬁcally, the segment log-parameters βi
are chosen as part of the basis of the modules
ΓN(χi). The region log-parameters αj are
eliminated by choosing a diﬀerent normaliza-
tion of the braiding; this causes a trivial change
to the normalization of our tangle invariants
that cancels out for any link.
Uω-intertwiners over the representation variety of a crossing. In our language we call this a model
of T.
Next we precisely describe the intertwining property. Let V1, V2 be weight modules (Deﬁni-
tion 5.2) for Uω. The action of the center Z(Uω) ⊂Uω deﬁnes characters χ1, χ2 : Z(Uω) →C
for each.21 A braiding is a map
c : V1 ⊗V2 →V4 ⊗V3
intertwining the outer R-matrix R in the sense that
(5.9)
ˇR(u) · c(v) = c(u · v) for u ∈U⊗2
ω , v ∈V1 ⊗V2
where ˇR = τR for τ(x ⊗y) = y ⊗x. The image modules V3 and V4 have characters χ3, χ4
deﬁned by
(5.10)
(χ3 ⊗χ4)R = χ1 ⊗χ2.
Because R takes values in a localization U⊗2
ω [W −1] the new characters χ3 and χ4 are not always
well-deﬁned, and we say V1, V2 are admissible if they are. When the χi are determined by a shadow
coloring of the crossing this condition is equivalent to admissibility of the shadow coloring.
Lemma 5.9 ([MR25, Theorem 3.8]). For any pair of admissible modules ΓN(χ1) , ΓN(χ2) the space
of braidings is 1-dimensional. More formally, if
c, c′ : ΓN(χ1) ⊗ΓN(χ2) →ΓN(χ4) ⊗ΓN(χ3)
are two braidings satisfying (5.9) then there is a nonzero scalar Υ with c′ = Υc.
⌟
Proof. Write Vi = ΓN(χi). Because the Vi are simple W-modules ˇR induces an isomorphism
EndC(V1 ⊗V2) →EndC(V2′ ⊗V1′)
of matrix algebras. Any such isomorphism is inner, given by conjugation by a map c : V1 ⊗V2 →
V2′ ⊗V1′. Such a map is the braiding, so it is nonzero and unique up to a scalar.
In [MR25] the author and Reshetikhin used the Weyl modules ΓN(χ) to explicitly solve equa-
tion (5.9) for the matrix coeﬃcients of the braiding. Because these coeﬃcients were computed
using the basis (5.2) they depend on choices of logarithms α, β of the parameters a, b. These can
be understood as a choice of local coordinates on the vector bundle χ 7→ΓN(χ). One must
understand how the braiding depends on these choices to make sure it is well-deﬁned.
Here we take a somewhat diﬀerent approach. By using a diﬀerent description of the modules
ΓN(χ) and changing the normalization of the braiding we obtain a manifestly well-deﬁned map.
This greatly simpliﬁes the description of our tangle invariants: a choice of log-coloring as in [MR25,
Deﬁnition 4.2] is now built into the choice of basis of the ΓN(χ).22
The matrix coeﬃcients of the braiding are deﬁned using the quantum dilogarithm φ discussed
in Appendix A. The most important property is the recurrence relation
(5.11)
φ(ζ + k) =
φ(ζ)
(1 −ωζ+1) · · · (1 −ωζ+k)
which shows that φ is a meromorphic function on C that satisﬁes the quasi-periodicity relation
(5.12)
φ(ζ + N) =
φ(ζ)
1 −ωNζ .
5. The quantum invariant Zψ
N
41
We abbreviate
(5.13)
eφ(ζ) := φ(ζ + N −1) ω(N−1)ζ
The braiding kernels are the meromorphic functions of six variables µ = (µ1, µ2) and β =
(β1, β2, β3, β4) deﬁned by
Ω+
N(µ|β) := 1
N
φ(β4 −β1) φ(β2 −β3 + µ2 −µ1)
φ(β4 −β3 + µ2) eφ(β2 −β1 −µ1)ωµ1(β3−β1)+µ2(β2−β4)−µ1µ2
(5.14)
Ω−
N(µ|β) := 1
N
eφ(β3 −β4 −µ2) φ(β1 −β2 + µ1)
eφ(β1 −β4) eφ(β3 −β2 + µ1 −µ2)ωµ1(β1−β3)+µ2(β4−β2)+µ1µ2
(5.15)
Let X be a colored crossing of sign ϵ oriented from left to right. Write χi for the central
W-characters associated to its segments as in Section 5.2. Deﬁne linear maps
(5.16)
Zψ
N(X) : Zψ
N(χ1) ⊗Zψ
N(χ2) →Zψ
N(χ4) ⊗Zψ
N(χ3)
|β1⟩⊗|β2⟩7→
N−1
X
n3,n4=0
Ωϵ
N(µ1, µ2|β1, β2, β3 + n3, β4 + n4) |β4⟩⊗|β3⟩
It is not clear that this is well-deﬁned at a pinched crossing because the braiding kernels could have
poles. We establish that it is and give explicit formulas for the matrix coeﬃcients in Section 7.
Theorem 5.10. Equation (5.16) gives a braiding: for any positive colored crossing X,
(a) Zψ
N(X) is a well-deﬁned morphism of Uω-modules,
(b) it intertwines ˇR as in equation (5.9), and
(c) it is invertible, with inverse given by a negative crossing with the appropriate coloring.
⌟
Proof. (a) The matrix coeﬃcients (5.14) of Zψ
N(X) are meromorphic functions. Their poles occur
when the arguments of the quantum dilogarithms φ are integers, hence when X is pinched. In
Section 7 we show that at any coloring coming from a pinched crossing the poles cancel and
Zψ
N(X) still makes sense. We also give an explicit formula for the coeﬃcients.
To obtain a well-deﬁned linear map between the spaces ΓN(χi) we need to make sure (5.16)
respects the quasi-periodicity conditions. This follows from quasi-periodicity relations on the
braiding kernel Ω+
N. For example, the left-hand side of (5.16) is independent of β4 by deﬁnition.
For the right-hand side |β4 + n4 + N⟩= a−1
4
|β4 + n4⟩and
Ω+
N(µ|β1, β2, β3 + n3, β4 + n4 + N) = 1 −b4/b3m2
1 −b4/b1
m−1
2
using (5.12). By Corollary 2.14
1 −b4/b3m2
1 −b4/b1
m−1
2
= aE
aN
= a4
so the right-hand side is independent of β4 as well. The other relations of Corollary 2.14 and
similar computations give the relations for the remaining parameters.
(b) This is the ﬁrst main result of [MR25]. The central characters at the crossing are compat-
ible with ˇR by Lemma 2.15. Repeating the computation in [MR25, Section 4.1] using the bases
{|β + n⟩| n = 0, . . . , N −1} and applying (5.12) shows that Zψ
N(X) satisﬁes equation (5.9).
(c) Zψ
N(X) is invertible by Lemma 5.9. We check that the negative braiding matrix deﬁned here
is its inverse in Section 9.2.
5. The quantum invariant Zψ
N
42
[FT18] S. Fomin and D. Thurston, Cluster alge-
bras and triangulated surfaces. II: Lambda lengths.
arXiv doi
23 One also interprets N →∞as the semi-
classical limit. It again recovers Iψ but in a
much more complicated way: this is what the
Volume Conjecture and Conjecture 1 are about.
One interpretation of Theorem 5.10(a) is that, while Ω+
N depends on the choice of logarithms
βi (not just the segment parameters bi ) this dependence is purely local and can be built into the
deﬁnition of the modules assigned to points. Understanding the dependence on the log-meridians
µi is more complicated. Recall from Section 5.2 that we can eliminate the explicit µ dependence of
Zψ
N(·) by deﬁning
Zψ
N(g, [v]) :=
N−1
M
n=0
Zψ
N(g, [v], µ + n)
so that Zψ
N(·) is a bundle of Uω-modules over A(·), the space of admissible shadow colorings of
a (positively-oriented) point. There is a similar vector bundle of Uω-morphisms over the space
A(X) of admissible colorings of a crossing: the ﬁber over a coloring is the space of morphisms
between the modules assigned to the boundary points. We can then view Zψ
N(X) as as section
of this bundle: choosing µi picks out submodules and Zψ
N(X) acts as deﬁned in (5.16). However,
because the braiding depends nontrivially on the log-meridians one needs to deﬁne this vector
bundle in terms of quasi-periodic functions of the µi similar to the modules ΓN(χ). Concretely,
we have
Lemma 5.11. Let X = (X, ρ, u) be an admissible shadow-colored crossing with log-meridians
µ1, µ2. Then for any other log-meridians µ′
i = kiN + µi
Zψ
N(X, µ′
1, µ′
2) = ℓ−2k1
1
(X)ℓ−2k2
2
(X)Zψ
N(X, µ1, µ2)
in terms of the squared longitudes of Section 2.5.
⌟
Proof. The hypothesis that µ′
i −µi ∈NZ ensures that Zψ
N(X, µ′
1, µ′
2) and Zψ
N(X, µ1, µ2) are
maps between the same modules. The result follows from similar computations as Theorem 5.10(b).
For example, at a positive crossing we have
Ω+
N(µ1, µ2 + Nk2|β) = Ω+
N(µ1, µ2|β)
1 −b2/b1m1
1 −b2m2/b3m1
b3
b1
= aW
aS
b3
b1
= ℓ−2
1 (X)
by Corollary 2.14.
Remark 5.12. Another perspective is to introduce an action of another Weyl algebra M generated
by z, w with zw = ωwz. In terms of basis vectors |β, µ⟩∈Zψ
N(g, [v], µ) of Zψ
N(g, [v]) the
generators act by
z · |β, µ⟩= ωµ |β, µ⟩
w · |β, µ⟩= |β, µ + 1⟩
While Zψ
N(X) intertwines the Uω-action the µi-dependence means that two copies of M (one
for each component) act nontrivally on Zψ
N(X). It is not yet clear what algebraic structure best
describes this behavior, but it might be explained by a quantization of non-normalized cluster
algebras [FT18].
