---
doc_id: arxiv-1102.4148v4
doc_title: "On cluster theory and quantum dilogarithm identities"
section_id: sec-000-1-quantum-dilogarithm-identities-from-dynkin-qui
section_title: "Quantum dilogarithm identities from Dynkin quivers, after Reineke"
section_number: 1
pages: 3-8
source_pdf: arxiv-1102.4148v4.pdf
source_sha256: 9ea5263756e61a42
toc_source: outline
doc_brief: "On cluster theory and quantum dilogarithm identities — These are expanded notes from three survey lectures given at the 14th In- ternational Conference on Representations of Algebras (IC RA XIV) held"
---
ter Reineke
1.1. The pentagon identity . Let q1/ 2 be an indeterminate. We denote its
square by q. The quantum dilogarithm is the (logarithm of the) series
E(y) = 1 + q1/ 2
q− 1· y +··· + qn2/ 2yn
(qn− 1)(qn− q)··· (qn− qn−1) +··· (1.1)
considered as an element of the power series algebra Q(q1/ 2)[[y]]. Notice that the
denominator of its general coeﬃcient is the polynomial which comput es the order
of the general linear group over a ﬁnite ﬁeld with q elements. Let us deﬁne the
quantum exponential by
expq(y) =
∞∑
n=0
yn
[n]! ,
where [ n]! is the polynomial which computes the number of complete ﬂags in an
n-dimensional vector space over a ﬁeld with q elements. Then we have
E(y) = exp q( q1/ 2
q− 1· y) , (1.2)
which explains the choice of the notation E (for the mysterious scaling factor, cf.
Remark 3.3). The quantum dilogarithm has many remarkable propert ies ( cf. e.g.
[64] and the references given there), among which we single out the following.
4 Bernhard Keller
Theorem 1.2 (Sch¨ utzenberger [61], Faddeev-Volkov [15], Faddeev-Kashaev[16]).
For two indeterminates y1 and y2 which q-commute in the sense that
y1y2 = qy2y1 ,
we have the equality
E(y1)E(y2) = E(y2)E(q−1/ 2y1y2)E(y1). (1.3)
As shown in [16], this equality implies the classical ‘pentagon identity’ fo r
Rogers’ dilogarithm.
1.3. Reineke’s identities. Our aim in this section is to associate, following
Reineke [57], an identity analogous to (1.3) with each simply laced Dynkin diagram
so that the above identity corresponds to the diagram A2.
So let ∆ be a simply laced Dynkin diagram and let Q be a quiver (=oriented
graph) with underlying graph ∆. We will associate a whole family of quan tum
dilogarithm products with Q. All these products will be equal and among the re-
sulting equalities, we will obtain the required generalization of the pen tagon iden-
tity (1.3). The quantum dilogarithm products will be constructed fr om ‘stability
functions’ on the category of representations of Q.
We ﬁrst need to introduce some notation: Let k be a ﬁeld. Let A be the category
of representations of the opposite quiver Qop with values in the category of ﬁnite-
dimensional k-vector spaces (we refer to [59] [23] [4] [3] for quiver representa tions).
Let I ={1, . . . , n} be the set of vertices of Q. For each vertex i, let Si be the
simple representation whose value at i is k and whose value at all other vertices
is zero. Let K0(A) be the Grothendieck group of A. It is a ﬁnitely generated free
abelian group and admits the classes of the representations Si, i∈ I, as a basis.
A stability function on A is a group homomorphism
Z : K0(A)→ C
to the underlying abelian group of the ﬁeld of complex numbers such t hat for each
non zero object X ofA, the number Z(X) is non zero and its argument, called
the phase of X, lies in the interval [0 , π[, cf. ﬁgure 1. A non zero object X ofA
is semi-stable (respectively stable) if for each non zero proper subobject Y of X,
the phase of Y is less than or equal to the phase of X (respectively strictly less
than the phas of X). Sometimes, the homomorphism Z is called a central charge.
Since it is a group homomorphism, it is determined by the complex numbe rs Z(Si),
i∈ I. Notice that each simple object of A is stable (since it has no non zero proper
subobjects).
Proposition 1.4 (King [47]). Let Z : K0(A)→ C be a stability function. For
each real number µ, let Aµ be the full subcategory of A whose objects are the zero
object and the semistable objects of phase µ.
a) The subcategory Aµ ofA is stable under forming extensions, kernels and
cokernels inA. In particular, it is abelian and its inclusion into A is exact.
Its simple objects are precisely the stable objects of phase µ.
On cluster theory and quantum dilogarithm identities 5
phase of X
• /d47/d47
/d69/d69/d12/d12/d12/d12/d12/d12/d12/d12/d12/d12/d12/d12
Z(X)
/d79/d79
Figure 1. Image of a non zero object under the central charge
b) Each object X admits a unique ﬁltration
0 = X0⊂ X1⊂···⊂ Xs = X
whose subquotients are semistable with strictly decreasin g phases. It is called
the Harder-Narasimhan ﬁltration (or HN-ﬁltration) of X. Its subquotients
are the HN-subquotients of X.
Notice that by part a), all stable objects are indecomposable and t heir endo-
morphism algebras are (skew) ﬁelds.
Under the assumptions of the proposition, let A≥µ be the full subcategory
ofA formed by the objects X all of whose HN-subquotients have phase greater
than or equal to µ. Deﬁne the full subcategory A<µ analogously. Then the pair
(T ,F ) = (A≥µ ,A<µ ) is a torsion pair inA, i.e. for X inT and Y inF , we have
Hom(X, Y ) = 0 and for each object Z, there is an exact sequence
0 /d47/d47 X /d47/d47 Z /d47/d47 Y /d47/d47 0 ,
where X belongs to T and Y toF . Thus, each stability function Z determines
a decreasing chain (indexed by the real numbers) of torsion subca tegoriesA≥µ .
Below, instead of working with stability functions, we could work more generally
with decreasing chains of torsion subcategories (but stability func tions are more
pleasant to use).
As a ﬁrst example, let us consider the case where Q is the quiver
1 /d47/d47 2
of type A2. Its Auslander-Reiten quiver is
P2
/d33/d33/d66/d66/d66/d66/d66/d66/d66/d66
P1 = S1
/d59/d59/d118/d118/d118/d118/d118/d118/d118/d118/d118
S2 ,
where S1 and S2 are the simple representations associated with the vertices and
P2 the projective cover of S2 given by the identity map k← k (we consider rep-
resentations of Qop). In particular, the representation P2 is the only non simple
6 Bernhard Keller
•
Z(S1)•
Z(S2)•
Z(P2)◦
/d47/d47
/d79/d79
/d90/d90/d52 /d52 /d52 /d52 /d52 /d52
/d72/d72
/d60/d60/d121/d121/d121/d121/d121/d121/d121/d121/d121/d121/d121 •
Z(S2)• Z(S1)•
Z(P2)•
/d47/d47
/d79/d79
/d56/d56/d113/d113/d113/d113/d113/d113/d113/d113/d113/d113/d113/d113/d113/d113
/d73/d73/d19/d19/d19/d19/d19/d19/d19/d19/d19/d19/d19/d19/d19/d19/d19
/d95/d95/d63/d63/d63/d63/d63/d63/d63/d63/d63/d63
Figure 2. Two diﬀerent generic stability functions for A2
indecomposable object and it has S1 as its unique non zero proper subobject. If
we only consider generic stability functions (i.e. the central charge Z maps two
non zero classes into the same straight line of C only if they are Q-proportional),
there are essentially two possibilities: Either the phase of S1 is greater than that
of S2 or the phase of S1 is smaller than that of S2, cf. ﬁgure 2. Now the object P2,
whose class in K0(A) is the sum of those of S1 and S2, has the proper subobject
S1. In the ﬁrst case, S1 is of greater phase than P2 and so P2 is unstable. In the
second case, P2 is stable, since its only non zero proper subobject S1 has smaller
phase. Thus, in the ﬁrst case, we ﬁnd two stable objects and in the second case
three. Notice that these numbers agree with the numbers of factors in t he two
products appearing in the pentagon identity (1.3). In both cases, each semistable
object of given phase µ is a direct sum of copies of the unique stable object of
phase µ. Thus, these stability functions are discrete in the sense of the fo llowing
deﬁnition.
Deﬁnition 1.5. A stability function K0(A)→ C is discrete if, for each real num-
ber µ, the subcategory of semistable objects Aµ is zero or semisimple with a unique
simple object.
We will associate a product of quantum dilogarithms with each discret e stability
function. We ﬁrst need to deﬁne the algebra in which these product s will be
computed: Let n≥ 1 be an integer and Q a ﬁnite quiver whose vertex set is the set
of integers from 1 to n. For a kQ-module M , let the dimension vector dim M∈ Zn
have the components dim( M ei). The map dim induces an isomorphism from
K0(A) onto Zn. Deﬁne the Euler form⟨,⟩ : Zn× Zn→ Z by
⟨dim L, dim M⟩ = dim Hom(L, M)− dim Ext1(L, M).
Deﬁne λ : Zn× Zn→ Z to be opposite to the antisymmetrization of the Euler
form so that we have
λ(α, β) =⟨β, α⟩−⟨ α, β⟩.
for all α, β in Zn. Notice that λ(ei, ej) is the diﬀerence of the number of arrows
from i to j minus the number of arrows from j to i. The quantum aﬃne space
On cluster theory and quantum dilogarithm identities 7
AQ is the Q(q1/ 2)-algebra generated by the variables yα , α∈ Nn, subject to the
relations
yα yβ = q1/ 2 λ (α,β )yα +β
for all α and β in Nn. It is also generated by the variables yi = yei , 1 ≤ i≤ n,
subject to the relations
yiyj = qλ (ei,e j )yjyi
and admits the monomials yα , α ∈ Nn, as a basis over Q(q1/ 2). The formal
quantum aﬃne space ˆAQ is the completion of AQ with respect to the ideal generated
by the yi, i∈ I.
Theorem 1.6 (Reineke [57]). Let k be a ﬁeld, Q a Dynkin quiver and
Z : K0(mod kQ)→ C
a discrete stability function. Then the product computed in ˆAQ
EQ,Z =
↷∏
Mstable
E(ydim M ) , (1.4)
where the factors are in the order of decreasing phase, is ind ependent of the choice
of Z.
Recall that if Q is a quiver without oriented cycles, a source of Q is a vertex
without incoming arrows; a source sequence for Q is an enumeration i1, . . . , in
of the vertices of Q such that each ij is a source in the quiver obtained from Q
by removing the vertices i1, . . . , ij−1 and all arrows incident with one of these
vertices. If Q is a Dynkin quiver, by Gabriel’s theorem, each positive root α
of the corresponding root system is the dimension vector of an inde composable
representation V (α), unique up to isomorphism. We endow the set of positive
roots with the smallest order relation such that Hom(V (α), V (β)) ⁄= 0 implies
α≤ β.
Corollary 1.7. If Q is a Dynkin quiver, we have
E(yi1 ) . . .E(yin ) = E(yα 1 ) . . . E(yα N ) ,
where i1, . . . , in is a source sequence for Q and α1, . . . , αN are the dimension
vectors of the indecomposable representations enumerated in decreasing order with
respect to the above deﬁned order relation
Clearly, for the quiver Q : 1→ 2, the corollary specializes to Sch¨ utzenberger-
Faddeev-Kashaev’s theorem. In this case, we deduce it from the t heorem by com-
paring EQ,Z for the two generic stability functions considered above. To deduc e
the corollary from the theorem in the general case, we need to con struct stability
functions Z1 and Z2 such that
• for Z1, the only stable objects are the simples and Si1 , . . . , Sin have strictly
decreasing phases;
8 Bernhard Keller
• for Z2, the stable objects are precisely the indecomposable representa tions
and their phases increase from left to right in the Auslander-Reiten quiver.
The existence of Z1 is not hard to check. The existence of Z2 was a conjecture
by Reineke [57] proved by Hille-Juteau (unpublished). It would be inte resting
to try and apply the methods of section 2.6 of [31] to this problem. In [57], the
corollary is proved using only the HN-ﬁltrations associated with Z2, which are easy
to construct directly without assuming the existence of Z2 itself.
1.8. The Kronecker quiver. Let us emphasize that the main thrust of Reineke’s
work in [57] and Kontsevich–Soibelman’s work in [51] and [50] bears on t he general
case of not necessarily discrete stability functions. As an example, consider the
Kronecker quiver
1 /d47/d47
/d47/d47 2 .
For a stability function such that the phase of S1 is strictly greater than the one
of S2, the simples are the only stable objects, which leads to the product
E(y1)E(y2) (1.5)
For a stability function such that the phase of S1 is strictly smaller than the one
of S2, the stable representations are precisely the postprojective ind ecomposables,
the preinjective indecomposables and the representations in the P1-family
C C
x0
/d111/d111
x1/d111/d111 , (x0 : x1)∈ P1(C).
In this case, Reineke and Kontsevich–Soibelman obtain the product (cf. equa-
tion (2.24) of [26])
(
E(0, 1)E(1, 2)E(2, 3) . . .
)
E(1, 1)4E(2, 2)−2(
. . .E(3, 2)E(2, 1)E(1, 0)
)
, (1.6)
where we write E(a, b) instead of E(yae1+be2 ). An elementary proof of the identity
between the expressions (1.5) and (1.6) can be found in Appendix A o f [26].
