---
doc_id: arxiv-math-0011062v2
doc_title: "arXiv:math/0011062v2 [math.DG] 10 Nov 2000"
section_id: sec-front-matter
section_title: "Front matter"
section_number: null
pages: 1-10
source_pdf: math-0011062v2.pdf
source_sha256: 72707817a2c78a2d
toc_source: inferred
doc_brief: "arXiv:math/0011062v2 [math.DG] 10 Nov 2000 — 3 sections: Front matter; The matrix of functions Σi( bF) ca; The monodromy (in the usual sense)"
---
arXiv:math/0011062v2  [math.DG]  10 Nov 2000
STOKES MATRICES AND POISSON LIE GROUPS
P. P. BOALCH
1. Introduction
The purpose of this paper is to point out and then draw some consequences of the
fact that the Poisson Lie group G∗dual to G = GLn(C) may be identiﬁed with a certain
moduli space of meromorphic connections over the unit disc having an irregular singularity
at the origin. (G∗will be fully described in Section 2.)
The key feature of this point of view is that there is a holomorphic map
ν : g∗−→G∗
from the dual of the Lie algebra to the group G∗, for each choice of diagonal matrix
A0 with distinct eigenvalues—the ‘irregular type’. This map is essentially the Riemann-
Hilbert map or de Rham morphism for such connections (we will call it the ‘monodromy
map’); it is generically a local analytic isomorphism. The main result is:
Theorem 1. The monodromy map ν is a Poisson map for each choice of irregular type,
where g∗has its standard complex Poisson structure and G∗has its canonical complex
Poisson Lie group structure, but scaled by a factor of 2πi.
This was conjectured, and proved in the simplest case, in [6] based on the observation
that the space of monodromy/Stokes data of such irregular singular connections ‘looks
like’ the group G∗, and that the symplectic leaves match up.
We will give two applications. First, although ν is neither injective or surjective, upon
restricting to the skew-Hermitian matrices k∗⊂g∗it becomes injective, at least when A0
is purely imaginary, i.e. diagonal skew-Hermitian (both k∗and g∗are identiﬁed with their
duals using the trace here). We also ﬁnd that the involution B 7→−B† ﬁxing the skew-
Hermitian matrices corresponds under ν to an involution ﬁxing the Poisson Lie group K∗
dual to the unitary group K = U(n). This leads to:
Theorem 2. For each purely imaginary irregular type A0 the monodromy map restricts
to a (real) Poisson diﬀeomorphism k∗∼= K∗from the dual of the Lie algebra of K to the
dual Poisson Lie group (with its standard Poisson structure, scaled by a factor of π).
Thus we have a new, direct proof of a theorem of Ginzburg and Weinstein [13], that
k∗and K∗are (globally) isomorphic as Poisson manifolds. Such diﬀeomorphisms enable
one to convert Kostant’s non-linear convexity theorem (involving the Iwasawa projection)
into Kostant’s linear convexity theorem (which is due to Schur and Horn in the unitary
case, and led to the well-known Atiyah, Guillemin and Sternberg convexity theorem). See
Date: November 26, 2024.
2
P. P. BOALCH
[18] and Section 6 below. Our approach also gives a new proof of a closely related theorem
of Duistermaat [12].
Secondly (and this was our original motivation) if we restrict to skew-symmetric (com-
plex) matrices then the corresponding space of Stokes data naturally appears as a moduli
space of 2-dimensional topological quantum ﬁeld theories. This is due to B. Dubrovin:
in [11] the notion of a Frobenius manifold is deﬁned as a geometrical/coordinate-free
manifestation of the WDVV equations of Witten-Dijkgraaf-Verlinde-Verlinde governing
deformations of 2D topological ﬁeld theories. One of the main results of [11] is the identi-
ﬁcation of the local moduli of semisimple Frobenius manifolds with the entries of a Stokes
matrix: an upper triangular matrix S ∈U+ with ones on the diagonal. An intriguing
aspect of [11] was the explicit formula for a Poisson bracket on this space of matrices in
the three dimensional case:
S :=


1
x
y
0
1
z
0
0
1


{x, y} = xy −2z
{y, z} = yz −2x
{z, x} = zx −2y.
(1)
This Poisson structure is invariant under a natural braid group action and has two-
dimensional symplectic leaves parameterised by the values of the Markoﬀpolynomial
x2 + y2 + z2 −xyz.
For example, the quantum cohomology of the complex projective plane P2(C) is a 3-
dimensional semisimple Frobenius manifold and corresponds to the point S =
 1 3 3
0 1 3
0 0 1

.
(The manifold is just the complex cohomology H∗(P2) and the Frobenius structure comes
from the ‘quantum product’, deforming the usual cup product.) This is an integer solution
of the Markoﬀequation x2 + y2 + z2 −xyz = 0 and quite surprisingly it follows that the
solution of the WDVV equations corresponding to the quantum cohomology of P2 is not
an algebraic function, from Markoﬀ’s proof (in the nineteenth century) that his equation
has an inﬁnite number of integer solutions ([11] Appendix F).
Recently M.Ugaglia [23] has extended Dubrovin’s formula to the n × n case (and found
that a constant factor of −πi
2 is needed in (1)). Our aim here is to relate these Poisson
structures to the standard Poisson structure on G∗:
Theorem 3. The involution of g∗ﬁxing the skew-symmetric matrices corresponds under
the monodromy map to an explicit Poisson involution iG∗: G∗→G∗having ﬁxed point set
U+. The standard (2πi scaled) Poisson structure on G∗then induces the Dubrovin-Ugaglia
Poisson structure on the ﬁxed point set U+.
We note that U+ is not embedded in G∗as a subgroup. The word ‘induces’ here means
the following: If S ∈U+ ⊂G∗then the tangent space TSG∗decomposes into the ±1
eigenspaces of the derivative of the involution iG∗. The +1 eigenspace is TSU+ and so
there is a projection pr : TG∗|U+ →TU+ along the −1 eigenspaces. The ‘induced’ Poisson
bivector on U+ is simply the projection of the Poisson bivector on G∗.
In symplectic terms Theorem 3 implies that symplectic leaves of U+ arise as symplectic
submanifolds of symplectic leaves of G∗.
STOKES MATRICES AND POISSON LIE GROUPS
3
There are other ramiﬁcations of the identiﬁcation of the Poisson Lie group G∗as a
moduli space of connections that we will postpone. In particular we plan to elucidate in
a future publication the Poisson braid group action on G∗, which arises by virtue of it
being identiﬁed with a moduli space of meromorphic connections: the family of moduli
spaces parameterised by the irregular types A0 has a natural ﬂat Ehresmann connection
on it (the isomonodromy connection—which can usefully be thought of as a non-Abelian
irregular Gauss-Manin connection [7]). The holonomy of this Ehresmann connection gives
a non-linear Poisson braid group action on G∗. This action is intimately related to the
braid group action on G∗described explicitly by DeConcini-Kac-Procesi [9] in their study
of representations of quantum groups at roots of unity.
The organisation of this paper is as follows. The next two sections give background
material. Section 2 describes the Poisson Lie groups G∗and K∗, and Section 3 describes
the monodromy map, associating Stokes matrices to an irregular singular connection.
At the end of Section 3 we make the basic observation identifying G∗with a space of
meromorphic connections.
Sections 4 and 5 then give the proofs of Theorems 1 and
2 respectively. Next Section 6 gives some more background material on the convexity
theorems and explains how Duistermaat’s theorem arises naturally.
Finally Section 7
proves Theorem 3, relating Frobenius manifolds to Poisson Lie groups.
Although we work throughout with G = GLn(C), the generalisation to arbitrary com-
plex reductive groups appears to be straightforward. We have not made this generalisation
here for fear of obscuring the main features.
Acknowledgements. The proof of Theorem 1 is based on the calculation of Poisson structures
on certain spaces of Stokes matrices due to N.Woodhouse [25], to whom I am grateful for sending
me [25] before publication. I would also like to thank B.Dubrovin for advice and encouragement.
A. Weinstein’s comment on [13] (Lisbon 1999), that they “didn’t know what the map was”, was
also encouraging.
2. Poisson Lie Groups
A Poisson Lie group is a Lie group G with a Poisson structure on it such that the
multiplication map G × G →G is a Poisson map (where G × G is given the product
Poisson structure). This notion was introduced by Drinfel’d (see [10]); Poisson Lie groups
appear as classical limits of quantum groups. In other words, one quantises a Poisson Lie
group to obtain a quantum group. A remarkable feature is that Poisson Lie groups come
in dual pairs: there is another Poisson Lie group G∗‘dual’ to any given Poisson Lie group
G. In brief this is because the derivative at the identity of the Poisson bivector on G is
a linear map g →V2 g, and the dual of this map is a Lie bracket on g∗. The Lie group
G∗is deﬁned as a group with this Lie algebra. In turn, the Poisson bivector on G∗is
determined by requiring its derivative at the identity to be the dual map of the original
Lie bracket on g; the roles of G and G∗are symmetrical, although the groups G and G∗
are often very diﬀerent.
A list of examples appears (in inﬁnitesimal form) in [10]. Here our main interest is the
group G∗dual to GLn(C) with its standard complex Poisson Lie group structure, so we
4
P. P. BOALCH
will proceed immediately to a description of this case, following [1, 9, 18]. We will see
that the Poisson structure on G∗appears as a non-linear analogue of the standard linear
Poisson structure on g∗.
Remark 1. It is relevant to recall that Drinfel’d was motivated by Sklyanin’s calculation
of the Poisson brackets between matrix entries of a monodromy matrix M ∈G and the
observation that this Poisson structure has the Poisson Lie group property ([10] Remark
5). The results here are ‘dual’ to this: a space of Stokes matrices (i.e. the ‘monodromy
data’ of an irregular connection) will be identiﬁed, as a Poisson manifold, with G∗.
The Poisson Lie Group G∗. Let B+, B−be the upper and lower triangular Borel
subgroups of G := GLn(C), let U± ⊂B± be the unipotent subgroups and T = B+ ∩B−⊂
G the subgroup of diagonal matrices. The corresponding Lie algebras will be denoted
b+, b−, u+, u−, t, all subalgebras of the n×n complex matrices g = Lie(GLn(C)). The Lie
algebra of G∗is deﬁned to be the subalgebra
Lie(G∗) := {(X−, X+) ∈b−× b+

 δ(X−) + δ(X+) = 0}
(2)
of the product b−× b+, where δ : g →t takes the diagonal part; (δ(X))ij = δijXij. This
Lie algebra is identiﬁed with the (complex) vector space dual of g via the pairing:
⟨(X−, X+), Y ⟩:= Tr((X+ −X−)Y )
(3)
for any Y ∈g. Thus (2) speciﬁes a Lie algebra structure on g∗and we deﬁne G∗to be
the corresponding connected and simply connected complex Lie group. Concretely:
G∗:= {(b−, b+, Λ) ∈B−× B+ × t

 δ(b−)δ(b+) = 1, δ(b+) = exp(πiΛ)}.
(4)
It is easily seen that this is an n2 dimensional simply connected (indeed contractible)
subgroup of B−× B+ × t (where t is a group under +) and has the desired Lie algebra.
(Conventionally [1, 9] one omits the Λ term appearing in (4) and has G∗non-simply
connected; the diﬀerence—the choice of Λ—is quite trivial, but it is the simply connected
group that arises immediately as a moduli space of meromorphic connections.)
The Poisson bivector on G∗may be deﬁned as follows. Consider the map
π : G∗→G;
(b−, b+, Λ) 7→b−1
−b+.
(5)
This is a covering of its image, the ‘big cell’ G0 ⊂G containing matrices that admit an
‘LU factorisation’.
Remark 2. If we deﬁne, for each k, a function τk : G →C taking the determinant of the
top-left k × k submatrix of g ∈G then note that τk(b−1
−b+) = τk(e2πiΛ) and one can prove
that G0 = {g ∈G

 τk(g)̸ = 0 ∀k}.
The conjugation action of G on itself restricts to an inﬁnitesimal action of g on G0
(since G0 is open in G) and this lifts canonically along π to an inﬁnitesimal action σ of
g on G∗(since π is a covering map). By deﬁnition σ : g →Vect(G∗) is the Lie algebra
homomorphism taking X ∈g to the corresponding fundamental vector ﬁeld. This is the
(right) inﬁnitesimal dressing action. (It is a ‘left-action’; the adjective ‘right’ distinguishes
σ from the left dressing action which is deﬁned by replacing b−1
−b+ by b+b−1
−in (5).)
STOKES MATRICES AND POISSON LIE GROUPS
5
Now, to specify the Poisson bivector P ∈Γ(V2 TG∗) it is suﬃcient to give the associated
bundle map P♯: T ∗G∗→TG∗such that P(α, β) = ⟨P♯(α), β⟩. This is deﬁned simply as
the composition of left multiplication and the right dressing action:
P♯
p = σp ◦ϕ;
T ∗
p G∗
ϕ
−→T ∗
e G∗∼= g
σp
−→TpG∗
where p ∈G∗and ϕ := l∗
p is the dual of the derivative of the map multiplying on the left
by p in G∗. That this does indeed deﬁne a Poisson Lie group structure on G∗is proved
in [18]. (This is really the complexiﬁcation of [18] and appears in [1, 9]—also our sign
conventions for P♯and σ are opposite to [18], however these diﬀerences cancel out in the
deﬁnition of P.) The same bivector is obtained using right multiplications and the left
dressing action.
Remark 3. It is worth noting that the standard Poisson structure on g∗may be deﬁned
analogously in terms of the coadjoint action and the additive group structure of g∗.
Immediately we can deduce the following well-known fact:
Lemma 4. The symplectic leaves of G∗are the connected components of the preimages
under π of conjugacy classes in G.
Proof. The tangent space to the symplectic leaf through p ∈G∗is the image of P♯
p :
T ∗
p G∗→TpG∗, which by deﬁnition is the inverse image under dπ of the tangent space to
the conjugacy class through π(p).
Another fact that was very motivational is as follows. Although the inﬁnitesimal dress-
ing actions above do not integrate to group actions, the restriction to the diagonal subal-
gebra of both the left and right dressing actions integrates to the following torus action:
t · (b−, b+, Λ) = (tb−t−1, tb+t−1, Λ)
(6)
for any t ∈T and (b−, b+, Λ) ∈G∗. Moreover this torus action is Hamiltonian:
Lemma 5 (See also [18]). The map
µT : G∗−→t∗;
(b−, b+, Λ) 7−→(2πi)Λ
is an equivariant moment map for the torus action (6).
Proof. Choose X ∈t and let f : G∗→C; (b−, b+, Λ) 7→(2πi)Tr(XΛ) be the X component
of µT. Observe that the one-form df on G∗is left-invariant and takes the value X ∈
T ∗
e G∗∼= g at e ∈G∗. Thus by deﬁnition P♯(df) = σ(X). This says precisely that f is a
Hamiltonian for the vector ﬁeld σ(X) generated by X.
Remark 6. 1) This lemma will also be an immediate consequence of Theorem 1 (since Λ
will be essentially the diagonal part of a matrix B ∈g ∼= g∗and this is a moment map
for the coadjoint action of T on g∗).
2) It is intriguing to observe that the sum of the ﬁrst k entries of µT is a logarithm of
the map τk ◦π : G∗→C, where π is from (5) and τk from Remark 2.
6
P. P. BOALCH
Having given the intrinsic formulation of the Poisson bivector on G∗, we now derive
some useful formulae. Fix p = (b−, b+, Λ) ∈G∗.
Lemma 7. The right inﬁnitesimal dressing action is given, for any X ∈g, by
X
σp
7−→(b−Z−, b+Z+, ˙Λ) ∈TpG∗
where (Z−, Z+) ∈Lie(G∗) is determined from X by the equation
b+Z+b−1
+ −b−Z−b−1
−= b+Xb−1
+ −b−Xb−1
−
and ˙Λ = δ(Z+)/(πi).
Proof. Immediate upon diﬀerentiating the map π : G∗→G.
Remark 8. Equivalently, one may readily verify that Z± is given by
Z± = X −b−1
± Ad∗
p(X)b±
where Ad∗
p(X) ∈g is the coadjoint action of G∗on the dual g of its Lie algebra.
Corollary 9. The Poisson bivector on G∗is given by
Pp(ϕ−1(X), ϕ−1(Y )) = Tr((Z+ −Z−)Y )
where ϕ = l∗
p : T ∗
p G∗
∼
=
−→g is the isomorphism coming from left multiplication, X, Y ∈g
are arbitrary and (Z−, Z+) ∈Lie(G∗) is determined by X as in Lemma 7. In turn, if
L ⊂G∗is a symplectic leaf and p ∈L then the symplectic structure on L is given (in the
above notation) by
ωL(σp(X), σp(Y )) = Tr((Z+ −Z−)Y ).
(7)
Proof. Immediate from the deﬁnitions.
Formula (7) is the G∗analogue of the well-known Kirillov-Kostant formula for the
symplectic structure on coadjoint orbits in g∗.
The unitary case. Let K = U(n) ⊂G be the group of n × n unitary matrices. This
is the ﬁxed point set of the involution g 7→g−† = (g†)−1 of G. Let k = Lie(K) ⊂g denote
the set of skew-Hermitian matrices.
On the Poisson Lie group G∗we are led (see Lemma 29) to consider the involution
(b−, b+, Λ)
7→
(b−†
+ , b−†
−, −Λ).
(8)
Let K∗be the ﬁxed point set of this involution. Clearly K∗is a subgroup of G∗. Taking
the B+ component projects K∗isomorphically onto the subgroup
{b = b+ ∈B+

 the diagonal entries of b are real and positive }
(9)
of B+. (This is the usual deﬁnition of K∗.) Thus on the level of Lie algebras
Lie(K∗) ∼= {Z = Z+ ∈b+

 the diagonal entries of Z are real }
and we identify Lie(K∗) with the (real) vector space dual of k by the formula
⟨Z, X⟩= ImTr(ZX)
STOKES MATRICES AND POISSON LIE GROUPS
7
for any X ∈k. (This is half the imaginary part of the restriction of the bilinear form (3).)
The right inﬁnitesimal dressing action of g on G∗restricts to an action of k on K∗, and
moreover this inﬁnitesimal action integrates to a group action; the right dressing action
of K on K∗. Two descriptions of this action are as follows.
1) Observe that the map π : G∗→G restricts to a diﬀeomorphism π|K∗: K∗→P; b 7→
b†b onto the set P ⊂G of positive deﬁnite Hermitian matrices. Then the right dressing
action is deﬁned as
k · b = π|−1
K∗(kb†bk−1)
for any k ∈K and b ∈K∗.
2) Alternatively recall the Iwasawa decomposition of G. This says (rephrasing slightly)
that the product map K × K∗→G; (k, b) 7→kb is a diﬀeomorphism. In particular there
is a map ρ : G →K∗; g = kb 7→b taking the K∗component of g. It easy to see then that
the right dressing action is also given by
k · b = ρ(bk−1).
The standard (real) Poisson Lie group structure on K∗can be deﬁned as for G∗in terms
of left multiplication and the right dressing action ([18] Remark 4.12). In particular the
symplectic leaves are the orbits of the dressing action which, by 1), are isomorphic to
spaces of Hermitian matrices with ﬁxed positive eigenvalues. One should note that the
symplectic structures on the leaves are not K invariant; rather the dressing actions are
Poisson—i.e. such that the action map K × K∗→K∗is a Poisson map, where K has its
standard non-trivial Poisson Lie group structure ([18] Remark 4.14). The basic formulae
are as follows.
Lemma 10. Let b be a point of K∗, L ⊂K∗the symplectic leaf containing b and choose
X, Y ∈k. Then, at b the symplectic form on L and Poisson bivector on K∗are given by
ωL(σb(X), σb(Y )) = ImTr(ZY ) = PK∗(ϕ−1(X), ϕ−1(Y ))
where σb : k →TbL is the right dressing action, ϕ : T ∗
b K∗
∼
=
−→T ∗
e K∗= k is induced from
left multiplication by b and Z := X −b−1Ad∗
b(X)b ∈Lie(K∗).
3. The Monodromy Map
Now we will jump and describe some spaces of meromorphic connections. Choose a
diagonal n × n matrix A0 with distinct eigenvalues.
Given a matrix B ∈g we will
consider the meromorphic connection
∇= d −A;
A =
A0
z2 + B
z

dz
(10)
on the trivial rank n holomorphic vector bundle over the Riemann sphere. Thus ∇has
an order two pole at 0 (irregular singularity) and (if B̸ = 0) a ﬁrst order pole at ∞
(logarithmic singularity). We will call A0 the ‘irregular type’ of ∇and once ﬁxed, the
only variable is B, which we identify with the element Tr(B · ) of g∗.
In this section we will deﬁne a moduli space of meromorphic connections M(A0) over
the closed unit disc ∆⊂P1 having principal parts at 0 of the form (10). Restricting
8
P. P. BOALCH
the connections in (10) to the unit disc will give a map g∗→M(A0). Then M(A0) will
be identiﬁed transcendentally, via the irregular Riemann-Hilbert correspondence, with a
space of monodromy data M(A0), containing a pair of Stokes matrices and the so-called
‘exponents of formal monodromy’. As a manifold there will be a simple identiﬁcation
M(A0) ∼= G∗between M(A0) and the Poisson Lie group G∗deﬁned above. Thus for each
A0 (plus a certain discrete choice—of initial sector and branch of log(z)) the composition
g∗→M(A0)
RH
−→M(A0) ∼= G∗
deﬁnes a holomorphic map ν : g∗→G∗; the monodromy map. Our aim in this section is
to ﬁll in the details of this description.
Suppose ∇is any meromorphic connection on a rank n vector bundle V over the unit
disc ∆with an order two pole at 0 and no others. Upon choosing a trivialisation of V we
ﬁnd
∇= d −A;
A =
A′
0
z2 + B
z

dz + Θ
(11)
for some matrices A′
0, B ∈g and a matrix Θ of holomorphic one-forms on ∆.
A framing of V at 0 is an isomorphism g0 : V0 ∼= Cn between the ﬁbre of V at 0 and Cn.
We will say a connection with framing (∇, V, g0) has irregular type A0 if we have A′
0 = A0
in any trivialisation V ∼= ∆× Cn extending the framing g0.
Deﬁnition 11. The moduli space M(A0) is the set of isomorphism classes of triples
(∇, V, g0) consisting of a meromorphic connection ∇on a rank n vector bundle V →∆
with just one pole, of second order at 0, together with a framing g0 at 0 in which ∇has
irregular type A0.
Concretely, if Syst∆(A0) denotes the inﬁnite dimensional space of connections (11) on
the trivial bundle over ∆having A′
0 = A0, then (by choosing arbitrary trivialisations of
the bundles V extending their framings g0) we obtain an isomorphism
M(A0) ∼= Syst∆(A0)/G∆
where the gauge group G∆is the group of holomorphic maps g : ∆→GLn(C) with
g(0) = 1. We will denote the gauge action by square brackets:
g[∇] = d −g[A];
g[A] = gAg−1 + (dg)g−1.
The remarkable fact is that we can give an explicit description of M(A0) as a complex
manifold in terms of the natural monodromy data for irregular connections: the Stokes
matrices and exponents of formal monodromy.
Remark 12. Generically a connection (11) (with A′
0 = A0) is gauge equivalent to a con-
nection of the form (10); indeed (10) is often called the ‘Birkhoﬀnormal form’. However
not every connection can be reduced to this form and even if possible, the form is not
unique: the monodromy map is neither injective or surjective (see [15] for a detailed
analysis in the n = 2 case).
STOKES MATRICES AND POISSON LIE GROUPS
9
Stokes Matrices. Here we mainly follow Balser, Jurkat and Lutz [5] and Martinet
and Ramis [21]. The presentation and notation is close to [7].
Let Q := −A0/z, so that dQ = A0dz/z2 and write Q(z) = diag(q1, . . . , qn).
Deﬁnition 13. 1) The anti-Stokes directions at 0 associated to A0 are the directions
along which eqi−qj decays most rapidly as z →0 for some i̸ = j. (Equivalently they
are the directions between pairs of eigenvalues of A0, when plotted in the z-plane.) The
number of distinct anti-Stokes directions (clearly even) will be denoted 2l.
2) The monodromy manifold M(A0) is
M(A0) := U+ × U−× t,
where, for (S+, S−, Λ) ∈M(A0), the matrices (S+, S−) will be called Stokes matrices and
Λ is the permuted exponent of formal monodromy.
The aim now is to deﬁne a surjective map
eν : Syst∆(A0)−→M(A0)
having precisely the G∆orbits as ﬁbres, thereby inducing an isomorphism M(A0) ∼=
M(A0); the (irregular) Riemann-Hilbert isomorphism. The map eν will be holomorphic
with respect to any ﬁnite number of coeﬃcients of ∇([5] Remark 1.8).
The auxiliary choices needed in order to deﬁne eν are: 1) A choice of initial sector Sect0
at 0 bounded by two adjacent anti-Stokes directions and 2) A choice of branch of log(z)
on Sect0.
Given such a choice of initial sector we will label the anti-Stokes directions d1, d2, . . . , d2l
going in a positive sense and starting on the positive edge of Sect0. We will write Secti =
Sect(di, di+1) for the open sector swept out by rays moving from di to di+1 in a positive
sense. (Indices are taken modulo 2l—so Sect0 = Sect(d2l, d1).)
Suppose ∇= d −A ∈Syst∆(A0). The ﬁrst step in deﬁning eν(∇) is to ﬁnd a formal
transformation simplifying ∇. Some straightforward algebra yields:
Lemma 14 (See [5]). There is a unique formal gauge transformation diagonalising ∇and
removing the holomorphic terms. In other words there is a unique bF ∈G[[z]] = GLn(C[[z]])
with bF(0) = 1 such that
bF
A0
z2 dz + δ(B)
z
dz

= A0
z2 dz + B
z dz + Θ
as formal series, where δ(B) is the diagonal part of B.
Thus ∇is formally isomorphic to the simple diagonal connection ∇0 := d−

A0
z2 + δ(B)
z

dz
(the ‘formal normal form of ∇’). Clearly the matrix zδ(B)eQ is a local fundamental solu-
tion for ∇0 (i.e. its columns are a basis of solutions). Thus in turn bFzδ(B)eQ is a formal
fundamental solution for ∇.
The radius of convergence of the series bF will in general be zero however so we do not
immediately obtain analytic solutions of ∇. The way to proceed is via the following result,
which is the outcome of work of many people (see in the references below).
10
P. P. BOALCH
Theorem 4. 1) On each sector Secti there is a canonical way to choose an invertible
n × n matrix of holomorphic functions Σi( bF) such that Σi( bF)[∇0] = ∇.
