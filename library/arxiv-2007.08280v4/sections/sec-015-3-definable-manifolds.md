---
doc_id: arxiv-2007.08280v4
doc_title: "EXPONENTIAL PERIODS AND O-MINIMALITY"
section_id: sec-015-3-definable-manifolds
section_title: "Definable manifolds"
section_number: 3
pages: 16-26
source_pdf: 2007.08280v4.pdf
source_sha256: c482d3abac6921cb
toc_source: outline
---
Fix an arbitrary o-minimal structure S expanding ( R,<, 0, 1, +,·). and
a subﬁeld k⊂ R. In the remainder of this section, all deﬁnable sets are
understood to be deﬁnable in S with parameters from k unless otherwise
speciﬁed.
Deﬁnition 3.1. Let 0≤p≤∞ .
(1) A deﬁnable Cp-manifold with corners M is a Cp-manifold with cor-
ners together with the choice of a ﬁnite atlas ( φi : Ui → Vi ⊂
Rni× Rmi
≥0)i∈I such that the Vi are open in Rni× Rmi
≥0 and deﬁn-
able and the transition maps φij = φj◦φ−1
i are deﬁnable and of
class Cp on their domains. Its boundary ∂M is the union of the
preimages of the boundaries of Rni× Rmi
≥0⊂ Rni+mi under the φi.
(2) A subset G ⊂ M is called deﬁnable if φi(G∩Ui) is deﬁnable in
Rni+mi for all i.
(3) A subset N of a deﬁnable Cp-manifold with corners M is called a
submanifold if there is a Cp-manifoldN ′ and a Cp-immersionN ′→
M that is a homeomorphism onto N (whereN carries the subspace
topology). That is, our submanifolds are embedded and have n o
corners or boundary.
(4) Let (M,φi) and (N,ψj) be deﬁnable Cp-manifolds with corners. A
map f : M→ N of deﬁnable Cp-manifolds with corners is called a
deﬁnable Cp map if all ψj◦f◦φ−1
i are deﬁnable and Cp on their
domains.
(5) A deﬁnable subset G of aCp-manifold with cornersM is called aﬃne
if there is a deﬁnable open neighbourhood ofG inM that is deﬁnable
Cp-isomorphic to an open subset of Rn× Rm
≥0.
Remark 3.2. The deﬁnition of a deﬁnable manifold includes the choice of
a ﬁnite atlas. The ﬁniteness condition is important, as, for example, we
do not want manifolds with inﬁnitely many connected compone nts. So we
cannot work with a maximal atlas. However, we could work with an equiv-
alence class of ﬁnite atlases. Alternatively, one may rephr ase the deﬁnition
in the language of locally ringed sites, using the Grothendi eck topology
of deﬁnable open subsets and ﬁnite covers. The deﬁnition of a deﬁnable
manifold is inspired by and related to the semi-algebraic sp aces of Delfs
and Knebusch [DK81] and the complex analytic deﬁnable space s of Bakker–
Brunebarbe–Tsimerman [BBT23]. See [vdD98, Chapter 10, §1] for an intro-
duction to general deﬁnable spaces.
Remark 3.3. Robson (see [Rob83]) showed that all semi-algebraic spaces
(the C 0-case of the above deﬁnition) are actually aﬃne, i.e., can be em-
bedded into Rn. This was extended to Cp-manifolds without boundary by
Kawakami, see [Kaw05]. It is not clear to us if the result exte nds to mani-
folds with corners. The above notion is general enough for ou r needs.
EXPONENTIAL PERIODS AND O-MINIMALITY 17
Example 3.4. Let ¯∆⊂ Rn be the closed linear simplex spanned byv0,...,v m∈
kn. Then ¯∆ is a deﬁnable Cp-manifold with corners for all p≥ 0. As this
example shows, the boundary of a manifold with corners does not necessarily
have a natural structure ofCp-submanifold forp⁄= 0. Indeed, the boundary
of the 2-simplex (i.e., a triangle) is homeomorphic to a 1-sp here, but it is
not aC 1-submanifold of R2. We are particularly interested in the case p = 1
because every aﬃne deﬁnable set G has a triangulation such that the maps
¯∆→G are maps of deﬁnable C 1-manifolds in the above sense. See [OS17]
and [CP18], and also Proposition 7.6, where we quote this res ult.
Another well-known example of deﬁnable manifolds without boundary are
cells. We refer to Chapter 3 of [vdD98] for the deﬁnition and basic properties
ofC 0-cells. Moreover, [vdD98, Chapter 7, §3] introducesCp-cells and proves
the decomposition theorem for p = 1; the general case is similar.
Example 3.5. Let C ⊂ Rn be a deﬁnable Cp-cell of dimension d. By
[vdD98, (2.7) in Chapter 3] there is a choice of d coordinates{xi1,...,x id}
on Rn inducing a deﬁnable homeomorphism φ = (xi1,...,x id) : C→ φ(C)
withφ(C) an open cell in Rd. We give C the structure of an aﬃne deﬁnable
Cp-manifold using the chart φ. Then the inclusion C → Rn is a deﬁn-
able Cp-map of deﬁnable Cp-manifolds. In other words, cells are deﬁnable
Cp-submanifolds of Rn.
Deﬁnition 3.6. Fix an integer p≥ 1, let d≥ 0 be an integer, and let M
be a deﬁnable Cp-manifold with corners and G⊂M a deﬁnable subset. We
deﬁne Regd(G) to be the set of x∈ G that admit an open neighbourhood
U in M such that G∩U is a Cp-submanifold of M of dimension d.
Remark 3.7. The set Reg d(G) is open in G, it is empty if dim G < d.
If dim(G) = d, it is the maximal subset of G that is a submanifold of
M having connected components of dimension d. If G and H are disjoint
deﬁnable subsets of M, then in general there is no inclusion between the
two sets Regd(G∪H) and Regd(G)∪ Regd(H).
For example, let M be the plane, let G be the coordinate axis {(x,y )|
y = 0}, and letH be the other coordinate axis minus the origin{(x,y )|x =
0 and y⁄= 0}. Then Regd(G)∪Regd(H) contains the origin, but Regd(G∪H)
does not.
In the other direction, let M be the line, let G = {x | x ≤ 0}, and
let H = {x | x > 0}. Then Reg d(G)∪ Regd(H) = M /integerdivide{0}, whereas
Regd(G∪H) =M contains the origin.
The following lemma adapts to our situation the fact that the p-regular
points of given dimension of a deﬁnable set constitute a deﬁn able set.
Lemma 3.8. LetM,G, and Regd(G) be as in Deﬁnition 3.6. Then Regd(G)
is a deﬁnable subset of M and dimG /integerdivideRegd(G)<d if dimG =d.
Proof. Assuming the ﬁrst claim we begin by proving the last claim by contra-
diction. Suppose H =G /integerdivideRegd(G) has dimension dim G =d. Let U⊂M
be the domain of a chart φ : U → V ⊂ Rn× Rm
≥0 which has non-empty
intersection withH. We can even arrange that dimH∩U =d. So φ(H∩U)
is a deﬁnable set of dimension d. We replace G and H by φ(U∩G) and
18 JOHAN COMMELIN, PHILIPP HABEGGER, AND ANNETTE HUBER
φ(H∩U), respectively. So we may assume H⊂ G⊂ Rn× Rm
≥0. We ﬁx
a Cp-cell decomposition of G partitioning H and G /integerdivideH. One cell in H
must have top dimension dim H = dimG and this cell has a point not con-
tained in the closure of any other cell. This point lies in Reg d(G), which is
a contradiction.
To show that Reg d(G) is deﬁnable it suﬃces to work in a single chart.
So without loss of generality G is a deﬁnable subset of Rn× Rm
≥0 of dimen-
sion d. We use the classical theory of diﬀerential manifolds to char acterize
submanifolds locally as graphs of functions: Reg d(G) is the set of points
of G that have an open neighbourhood in Rn+m in which G is the graph of
a Cp map deﬁned on an open subset of a projection of Rn+m to d diﬀerent
coordinates. The argument laid out in [vdDM96, B.9] applies directly to our
slightly more general situation, and implies the deﬁnabili ty of Regd(G). □
Lemma 3.9. LetG⊂ Rn be a deﬁnable subset of dimension d. Let π : Rn→
Rd denote the projection to the ﬁrst d coordinates. There are pairwise dis-
joint deﬁnable open subsets G0,G 1,...,G N of Regd(G) with dimG /integerdivide(G0∪
···∪ GN)<d such that all ﬁbres of π|G0 have positive dimension and such
that π|Gi : Gi→π(Gi) is a chart for all i∈{ 1,...,N }.
Proof. Without loss of generality G = Regd(G). Let G′ be the set of points
of G that are isolated in their ﬁbre of π|G. It is deﬁnable, see [vdD98,
Chapter 4, (1.6) Corollary]. Each ﬁbre of π|G′ is discrete and thus ﬁnite
with uniformly bounded cardinality, see [vdD98, Chapter 3, (3.7) Corollary].
Let N be the largest cardinality of a ﬁbre.
By deﬁnable choice [vdD98, Chapter 6, (1.2) Proposition part (i)], applied
to the graph of π|G′ there is a deﬁnable section ψ1 : π(G′)→G′ of π|G′, i.e.
π◦ψ1 is the identity. The image ψ1(π(G′)) is a deﬁnable subset of G′. The
complementG′
1 =G′ /integerdivideψ1(π(G′)) is also deﬁnable. Now π|G′
1
certainly still
has ﬁnite ﬁbres, but the maximal ﬁbre count dropped to N− 1. We repeat
this step and ﬁnd a section ψ2 : π(G′
1)→G′
1 and again the ﬁbre count of π
on G′
2 =G′
1 /integerdivideψ2(π(G′
1)) drops by one.
AfterN steps, all ﬁbres are exhausted. We obtain deﬁnable mapsψ1,...,ψ N
deﬁned on subsets of π(G′) whose images cover G′ and are pairwise disjoint.
But theψi may fail to be continuous. By the Cell Decomposition Theorem,
[vdD98, Chapter 3, (2.11) Theorem] applied to the domain of e ach ψi, we
get, after adjusting N and renaming, ﬁnitely many continuous deﬁnable
mapsψi :Ci→G′ on cells Ci⊂ Rd with ⋃
iψi(Ci) =G′ and with π◦ψi the
identity for all 1≤i≤N. Observe that the ψi(Ci) remain pairwise distinct.
Suppose dimCi =d; thenCi is open in Rd. As G is a manifold, invariance
of domain implies that ψi(Ci) is open in G and ψi : Ci → ψi(Ci) is a
homeomorphism. Thus π|ψi(Ci) : ψi(Ci)→ Ci is a chart. We can safely
ignore cellsCi with dimCi <d ; the unionH = ⋃
i:dimCi<dψi(Ci) is deﬁnable
of dimension at mostd−1. Fix a cell decomposition of G /integerdivideG′ and letG0 be
the union of all d-dimensional cells; then G0 is open, and possibly empty, in
the submanifold G. We add the remaining cells to H. We retain dimH <d
and the lemma follows from G =G0∪ ⋃
i:dimCi=dψ(Ci)∪H. □
Lemma 3.10. Let p ≥ 1 and let (M,φi) and (N,ψj) be deﬁnable Cp-
manifolds with corners. Then the bundles TM and T ∗M and their exterior
EXPONENTIAL PERIODS AND O-MINIMALITY 19
powers have a natural structure of a deﬁnable Cp−1-manifold with corners.
Moreover, a deﬁnable Cp-map f : M → N induces deﬁnable Cp−1-maps
df: TM →TN and d∗f : T ∗N→T ∗M .
Proof. We explain the case of TM . Let φi : Ui→Vi⊂ Rn× Rm
≥0 for i∈I
be a deﬁnable atlas of M. We glue TM from
˜Ui =φ−1
i (T Rn+m).
It is a Rn+m-bundle over M. The induced maps
˜φi : ˜Ui→ ˜Vi =Vi×Rn+mT Rn+m⊂ Rn× Rm
≥0× Rn+m
deﬁne charts forTM . By deﬁnition the transition maps for the charts of M
are Cp, meaning they extend to open neighbourhoods in Rn+m and are Cp
as such. The transition maps for the charts of TM are Cp−1 as derivatives
of Cp-maps.
It remains to verify deﬁnability of the transition maps for t he charts of
TM . This holds because the derivative of a deﬁnable diﬀerentiab le func-
tion is deﬁnable. Indeed, in the 1-dimensional case the grap h Γ(f ′) of the
derivative is given by the formula
{
(x,y )
⏐⏐⏐⏐∀ε> 0,∃δ >0,∀x′,|x′−x|<δ →
⏐⏐⏐⏐
f(x′)−f(x)
x′−x −y
⏐⏐⏐⏐<ε
}
.
See [vdDM96, §2.1] for a treatment on partial derivatives of more general
deﬁnable maps. □
Many properties of aﬃne deﬁnable sets extend immediately to the non-
aﬃne case. This is in particular the case for the notion of dim ension and
the stratiﬁcation by submanifolds. We want to use these fact s in order to
integrate diﬀerential forms.
Deﬁnition 3.11. Let p≥ 1. Let ( M,φi) be a deﬁnable Cp-manifold with
corners and G⊂M a deﬁnable subset. A diﬀerential form ω of degreed on
G is a continuous section
ω : G→ ΛdT ∗M.
It is called deﬁnable if it is deﬁnable as a map in the sense of Deﬁnition 3.1 (4).
In the aﬃne case, we can give an explicit description: Let x1,...,x n be
the standard coordinates on Rn. For I ={i1,...,i d}⊂{ 1,...,n } a subset
with i1 <i 2 <··· <i d we write as usual
dxI = dxi1∧···∧ dxid.
A diﬀerential form on G can be written uniquely as
ω =
∑
I
aI dxI
withaI :G→ R continuous. It is deﬁnable if and only if theaI are deﬁnable.
Remark 3.12. Note that we do not put diﬀerentiability conditions or re-
quire that ω extends to a neighbourhood of G.
20 JOHAN COMMELIN, PHILIPP HABEGGER, AND ANNETTE HUBER
Lemma 3.13. Let p≥ 1, and f : M→ N be a deﬁnable Cp-map of deﬁn-
able manifolds with corners. Let G⊂ M and H⊂ N be deﬁnable subsets
with f(G)⊂ H. Then the pull-back of a diﬀerential form on H deﬁnes a
diﬀerential form on G. If ω is deﬁnable, then so is f ∗ω|G.
Proof. By deﬁnition, f ∗ω|G : G→ ΛdT ∗M is the composition
G→H→ ΛdT ∗N→ ΛdT ∗M
of continuous maps. Hence it is deﬁnable if ω is deﬁnable. □
As usual, we can only expect a well-deﬁned integration theor y for diﬀer-
ential forms on oriented domains.
Deﬁnition 3.14. Fix an integer p≥ 1, let d≥ 0 be an integer, and let M
be a deﬁnable Cp-manifold with corners with G⊂M a deﬁnable subset of
dimension d.
(1) A pseudo-orientation on G is the choice of an equivalence class of a
deﬁnable open subset U⊂ Regd(G) such that dim(G /integerdivideU)<d and
an orientation on U. Two such pairs are equivalent if they agree on
the intersection. We thereby obtain an equivalence relatio n.
(2) A pseudo-oriented deﬁnable set is a deﬁnable set together with the
choice of a pseudo-orientation.
(3) Given a pseudo-orientation on G with U as in (1) and a diﬀerential
form ω of degree d on G, we deﬁne∫
G
ω :=
∫
U
ω
if the integral on the right converges absolutely.
Remark 3.15. The same deﬁnition also allows us to integrate a d-form ω
over a G of dimension smaller than d: in this case Reg d(G) = ∅ and the
integral is set to 0. Such integrals occur in our formulas and are to be read
in this way.
Lemma 3.16. Let p≥ 1. Let G be a deﬁnable subset of a deﬁnable Cp-
manifold with corners M .
(1) The integral is well-deﬁned, i.e., independent of the cho ice of repre-
sentative for the pseudo-orientation.
(2) By restriction a pseudo-orientation on G also induces a pseudo-
orientation on every deﬁnable subset G′⊂G with dimG′ = dimG.
(3) A pseudo-orientation on G induces a pseudo-orientation on every
deﬁnable superset G⊂G′′ such that dim(G′′ /integerdivideG)<d , in particular
on ¯G.
(4) Let π : G′ → G be a deﬁnable modiﬁcation, i.e., there is an open
deﬁnable subset U ⊂ Regd(G) with dim(G /integerdivideU) < d such that
π|U ′ : U ′ =π−1(U)→U is an isomorphism of deﬁnable Cp-manifolds
and dim(G′ /integerdivideU ′) < d. Then a pseudo-orientation on G induces a
pseudo-orientation on G′.
Proof. We start with (1). Suppose we are given two representatives o f the
same pseudo-orientation on deﬁnable open subsets U1,U 2⊂ Regd(G) such
that dim(G /integerdivideUi)<d . Then the same is true on U1∩U2. Hence it suﬃces
EXPONENTIAL PERIODS AND O-MINIMALITY 21
to consider the case U1⊂U2. By assumption the orientation on U2 restricts
to U1. We have ∫
U2
ω =
∫
U1
ω
because U2 /integerdivideU1 has measure 0. The left hand side converges absolutely if
and only if the right hand side does.
For (2)-(4), we ﬁx a pseudo-orientation onG, i.e., an orientation on some
U⊂ Regd(G) such that dim(G /integerdivideU)<d .
LetG′⊂G and U ′ =U∩ Regd(G′). The orientation on U restricts to an
orientation on U ′. We have dim( G′ /integerdivideU ′) < d, hence this data deﬁnes the
pseudo-orientation on G′.
Let G⊂ G′′ and U ′′ =U∩ Regd(G′′). The orientation on U restricts to
an orientation onU ′′. As dim(G′′ /integerdivideG)<d , we also have dim(G′′ /integerdivideU ′′)<d ,
hence again this data deﬁnes a pseudo-orientation on G′′.
The case of a modiﬁcation combines the two operations: the ps eudo-
orientation on G deﬁnes one on the subset U, and hence the isomorphic
U ′. It extends to the superset G′. □
Corollary 3.17. LetG,H ⊂M be deﬁnable subsets of dimension at most d
of a deﬁnable Cp-manifold with corners, equipped with a pseudo-orientatio n
onG∪H. Let ω be a deﬁnable diﬀerential form of degree d onG∪H. Then
with the restricted pseudo-orientations
∫
G∪H
ω =
∫
G
ω +
∫
H
ω−
∫
G∩H
ω
where the left hand side is absolutely convergent if and only if all terms on
the right are.
Proof. We may assume dimG = dimH =d. We can decompose G∪H into
the disjoint subsets G∩H,G /integerdivideH,H /integerdivideG. Hence it suﬃces to check the
formula in the case where the two sets are disjoint.
We start with an orientation on a deﬁnable open subset U⊂ Regd(G∪
H) with dim(G∪H) /integerdivideU < d. The pseudo-orientations on G and H are
represented by the restricted orientations on V = U∩ Regd(G) and W =
U∩Regd(H), respectively. ThenV∪W represents our pseudo-orientation on
G∪H. By deﬁnition and by the standard computation rules for inte gration
on manifolds, we ﬁnd
∫
G∪H
ω =
∫
V ∪W
ω =
∫
V
ω +
∫
W
ω =
∫
G
ω +
∫
H
ω. □
Remark 3.18. (1) As in the case of ordinary orientations, the value of
the integral depends on the choice of pseudo-orientation. N ote that
even a simple deﬁnable set like an interval G admits inﬁnitely many
diﬀerent pseudo-orientations. If U⊂G is the complement of ﬁnitely
many points such that it has n connected components, there are 2n
possible orientations giving rise to 2 n diﬀerent pseudo-orientations
of G. Even for the simple diﬀerential form d x, this gives up to 2 n
diﬀerent values of
∫
G dx. By varying U this leads to inﬁnitely many
pseudo-orientations and values of the integral.
22 JOHAN COMMELIN, PHILIPP HABEGGER, AND ANNETTE HUBER
(2) For each G the choice U = Regd(G) is canonical if it is possible
to choose an orientation on this set. However, the behaviour of
Regd(G) under standard topological operations is complicated. It is
not true that the choice of an orientation on Reg d(G) also induces
an orientation on Reg d( ¯G) (take G = R /integerdivide{0}). Neither is it true
that Regd(G′)⊂ Regd(G) if G′⊂G (take the x-axis in the union of
the coordinate axes in R2). Our more ﬂexible notion sidesteps these
problems.
(3) Note also that every non-empty deﬁnable set G admits a pseudo-
orientation because open cells are orientable and G admits a cell
decomposition.
(4) The restriction operation described in the proof of Lemm a 3.16(2) is
well-deﬁned in the following sense. Two representatives of a pseudo-
orientation onG restrict to representatives of the same pseudo-orientation
on G′. Moreover, the same holds true for the extension operation
described in the proof of part (3). Finally, extending a pseu do-
orientation from G to G′′ and then restricting it back to G recovers
the original pseudo-orientation. So the extension in part ( 3) of the
lemma is unique.
Let vol(·) denote the Lebesgue measure on Rn.
Remark 3.19. Let us recall some basic measure-theoretic properties of a
deﬁnable subset X ⊂ Rn. By the Cell Decomposition Theorem, X is a
ﬁnite union of cells. As cells are locally closed, X is a Borel set and in
particular Lebesgue measurable. The topological boundary bd(X) is de-
ﬁnable of dimension ≤ n− 1. The Hausdorﬀ dimension of bd( X) equals
dim bd(X)<n , see the last paragraph on page 177 of [vdD05]. In particular,
the n-dimensional Hausdorﬀ measure of bd( X) vanishes. It is well-known
that then-dimensional Hausdorﬀ measure coincides with the Lebesgue mea-
sure, so vol(bd(X)) = 0. It follows from [LS17, Theorem 8.50] that if X is
bounded, then bd(X) is Jordan measurable with Jordan measure zero. (See
[LS17, Chapter 3] for the deﬁnition and properties of the Jor dan measure.)
In particular, any bounded deﬁnable subset of Rn is Jordan measurable,
with Jordan measure equal to vol(X), and has the same Jordan measure as
its closure in Rn [LS17, Theorems 3.7, 3.9, and Section 8.4].
Remark 3.20. If G⊂ Rn is a deﬁnable open subset with the standard
orientation and ω = dx1∧···∧ dxn, then
∫
Gω = vol(G). This number is
always ﬁnite if G is bounded.
We will see that the example of the volume form is really the general case,
but before that we need to establish a technical lemma.
Lemma 3.21. Let (M,φi) be a deﬁnable manifold with corners and x∈M .
Then there is a deﬁnable open neighourhood Ux⊂ M with compact closure
and such that ¯Ux⊂Ui for some i.
Proof. We ﬁx i such that x∈ Ui. Recall that Vi = φi(Ui) is open in H :=
Rn× Rm
≥0. Hence there is a deﬁnable 0 < r <∞ such that the open ball
H∩Br(φi(x)) is contained in Vi. Let a∈ H be deﬁnable with distance at
EXPONENTIAL PERIODS AND O-MINIMALITY 23
most r/4 from φi(x). Put Vx =Br/2(a)∩ H. Then ¯Vx⊂Br(φi(x))∩ H is a
compact set contained in Vi. We put Ux =φ−1
i (Vx). □
Lemma 3.22. A ﬁnite Z-linear combination of volumes of deﬁnable bounded
open subsets of Rd is up to sign the volume of a deﬁnable bounded open subset
of Rd.
Proof. All contributions with a positive coeﬃcient can be combined into a
single one by taking the disjoint union of translates of the d eﬁnable sets. In
the same way all contributions with a negative coeﬃcient can be combined
into a single one. So it suﬃces to prove that the diﬀerence of th e volumina
of two deﬁnable bounded open subsets of Rd is up to sign the volume of a
deﬁnable bounded open subset of Rd.
The argument of Viu-Sos, see [VS21, Section 3] in the semi-al gebraic
setting works identically in the deﬁnable case and provides what we want.
We recap his argument: Let B+ andB− be open bounded deﬁnable subsets
of Rd such that (without loss of generality) vol( B+) > vol(B−). We cover
B+ andB− by a mesh of sidelengthǫ. Let N+ be the number of closed cubes
fully contained in B+ and N− the number of cubes meeting the closure of
B−. Then
vol(B+)≥N+ǫd, N −ǫd≥ vol(B−).
By making ǫ smaller and smaller, we approximate the volumes from below
and above, respectively; indeed, see [LS17, Theorem 3.4] an d use that B+
and B− are Jordan measurable, see Remark 3.19. If the approximatio n is
good enough, this implies N+ > N−. For every cube meeting the closure
of B− we choose a cube contained in B+. We can then remove a copy
of one from the other. The result is a deﬁnable subset with tot al volume
vol(B+)− vol(B−). □
Recall that we work with k-deﬁnable sets in a ﬁxed o-minimal structure
S expanding (R,<, 0, 1, +,·).
Theorem 3.23. Let p≥ 1, and (M,φi) be a deﬁnable Cp-manifold with
corners,G⊂M a pseudo-oriented compact deﬁnable subset of dimension d.
Letω be a diﬀerential form of degree d on G as in Deﬁnition 3.11. Then∫
G
ω
converges absolutely. If ω is deﬁnable, then the value is up to a sign the
volume of a deﬁnable bounded open subset of Rd+1.
Proof. We are going to rewrite our integral as a ﬁnite Z-linear combination
of other integrals. Eventually these summands will be absolutely convergent,
proving absolute convergence of the original integral. In t he deﬁnable case,
every summand will be written as a diﬀerence of volumes of boun ded deﬁn-
able open subsets of Rd+1. By Lemma 3.22 this will imply that the original
volume is up to a sign the volume of a single deﬁnable bounded o pen subset
of Rd+1 and hence ﬁnish the proof of the theorem.
We begin by showing how to reduce to the caseM = Rn. By Lemma 3.21
each point x∈ G has a deﬁnable open neighbourhood Ux in M such that
¯Ux is compact and contained in one of the ﬁnitely many charts of M. By
24 JOHAN COMMELIN, PHILIPP HABEGGER, AND ANNETTE HUBER
hypothesis G is compact, so it is covered by ﬁnitely many such neighbour-
hoods; let us call them U1,...,U a. The ¯Ui and their multiple intersections
inherit a pseudo-orientation from G. By the inclusion-exclusion principle
from Corollary 3.17, we have
∫
G
ω =
a∑
i=1
∫
¯Ui
ω−
∑
i<j
∫
¯Ui∩ ¯Uj
ω±....
We now replace G by one of the ¯Ui (or multiple intersections), making it
aﬃne. From now on we assume M = Rn.
We have ω = ∑
IaI dxI. Again, it suﬃces to treat the summands sep-
arately. After a coordinate permutation we may assume witho ut loss of
generality that ω = a dx1∧···∧ dxd where a is continuous on G. Recall
that π : Rn→ Rd denotes the projection onto the ﬁrst d coordinates. Let
y1,...,y d be the coordinates on Rd. Hence
π∗( dy1∧···∧ dyd) = dx1∧···∧ dxd.
We letG0,G 1,...,G N be pairwise disjoint as in Lemma 3.9 applied to G.
In particular,G0∪G1∪···∪ GN equalsG up to a subset of dimension at most
d−1. All Gi inherit a pseudo-orientation fromG and allπ|Gi withi≥ 1 are
charts. We may replace each suchGi by a ﬁnite union of open subsets, again
up to a subset of dimension d− 1, and assume that all G1,...,G N carry an
orientation in the classical sense and that π|Gi : Gi→ π(Gi) is orientation
preserving. Thus
∫
G
ω =
N∑
i=0
∫
Gi
ω
by Corollary 3.17 if all integrals on the right converge abso lutely. Thus it
suﬃces again to treat a single
∫
Gi
ω.
We begin with the easy case i = 0. By assumption, all ﬁbres of π|G0 have
positive dimension, hence the dimension of π(G0) is strictly smaller than d.
Thus the restriction of any d-form to π(G0) vanishes, and so π|∗
G0 = 0 on
diﬀerential forms of degree d. In particular the restriction of ω = a dx1∧
···∧ dxd to G0 vanishes. Hence
∫
G0
ω converges absolutely with value 0,
the volume of∅.
Now we treat Gi with i≥ 1. Then π|Gi : Gi→ π(Gi)⊂ Rd is a chart
and thus has an inverse ψi :π(Gi)→Gi. Note that ψi is of Cp-class. The
integral ∫
π(Gi)
a◦ψi dy1∧···∧ dyd
converges absolutely as a is continuous on the compact G and thus in par-
ticular bounded on Gi. Finally,
ψ∗
i ( dx1∧···∧ dxd) = dy1∧···∧ dyd
as π◦ψi is the identity. Thus
∫
Gi
a dx1∧···∧ dxd =
∫
π(Gi)
ψ∗
i (a dx1∧···∧ dxd) =
∫
π(Gi)
a◦ψi dy1∧···∧ dyd
converges absolutely.
EXPONENTIAL PERIODS AND O-MINIMALITY 25
Suppose that ω is deﬁnable; then a is deﬁnable. It remains to show that∫
π(Gi)a◦ψ dy1∧···∧ dyd is the volume of a deﬁnable bounded open subset
of Rd+1. This integral equals
∫
C+
a◦ψi dy1∧···∧ dyd−
∫
C−
|a◦ψi| dy1∧···∧ dyd
with C± ={y∈ψi(Gi)|±a(ψi(y))> 0} both deﬁnable bounded and open
in Rd. Hence it equals vol( U+)− vol(U−) with U± ={(y,z )∈ C±× R :
0<z <|a(ψi(y))|}. Note that U± are both deﬁnable bounded and open in
Rd+1. This diﬀerence is the volume of a deﬁnable bounded open subse t of
Rd+1 by Lemma 3.22. □
Remark 3.24. Let us explain why we cannot replace Rd+1 by Rd in the
theorem above. Consider the half-circle G ={(x,y )∈ R2|y≥ 0,x 2 +y2 =
1}. It is compact, semi-algebraic and deﬁnable without parame ters. Then
Reg1(G) is the interior of G, independent of p. We orient it anti-clockwise
as usual. Now
∫
Gy dx =−
∫ 1
−1
√
1−x2 dx =−π/2. As π is transcendental,∫
Gy dy cannot be the volume of Q-semi-algebraic subset of R.
Remark 3.25. The natural way of computing the integral is to pull the
diﬀerential form back to a chart (via the inverse of the chart m ap) and
evaluate there. However, this pull-back involves a Jacobia n matrix. Its
entries are not bounded in general, hence convergence is not automatic.
Here is an explicit example: Let M = R2, G ={(y2,y )|y∈ [0, 1]}, ω =
a dx1 +b dx2 for continuous a,b on G. We have Reg 1(G) = {(y2,y )|y∈
(0, 1)}. It is a submanifold. We can use the projections π1 and π2 to the
ﬁrst or second coordinate as a chart. In both cases the image i n R is the
open interval I = (0, 1). The inverse ψ1 : I→ G of π1 is t↦→(t,
√
t). Its
Jacobian matrix is (
1, 1
2
√
t
)
.
The second entry is unbounded on I. We have
ψ∗
1ω = (a◦φ1) dt + (b◦φ1) 1
2
√
t dt.
The coeﬃcient function is unbounded. (Note that a◦φ1 and b◦φ1 are
bounded because a and b are. Note also that diﬀerentiability of a and b
does not come into play. It suﬃces that they are continuous.) The solution
is to treat the summands a dx1 and b dx2 separately and use the projection
π1 for the ﬁrst summand andπ2 for the second summand. We then interpret
a dx1 =π∗
1((a◦φ1) dt), b dx2 =π∗
2((b◦φ2) dt)
and the convergence issue disappears.
Remark 3.26. A similar convergence argument for integrals can also be
found in [HKT15]. They treat explicitly the case of C ∞-forms, but actually
this assumption is not needed.
Alternatively, convergence also follows from the existence of triangulations
that are strictly of class C 1, shown in [CP18].
26 JOHAN COMMELIN, PHILIPP HABEGGER, AND ANNETTE HUBER
