---
doc_id: arxiv-alg-geom-9512001v2
doc_title: "arXiv:alg-geom/9512001v2 18 Jul 1996"
section_id: sec-003-4-mixed-hodge-structures-on-torelli-groups
section_title: "Mixed Hodge Structures on Torelli Groups"
section_number: 4
pages: 12-17
source_pdf: 9512001v2.pdf
source_sha256: 557bc957152df9ea
toc_source: inferred
doc_brief: "arXiv:alg-geom/9512001v2 18 Jul 1996 — 17 sections: Front matter; Introduction; Braid Groups in Positive Genus"
---
Denote by Mn
g,r[l] the moduli space of ordered (n + r + 1)-tuples
(C; x1, . . . , xn; v1, . . . , vr)
where C is a smooth complex projective curve with a level l structure, the xj are
distinct points of C, and the vj are non-zero holomorphic tangent vectors of C
which are anchored at r distinct points of C which are also distinct from the xj.
We shall omit the l when it is 1, and r and n when they are zero. So, for example,
Mg denotes the moduli space of smooth projective curves of genus g.
For each point x of Mn
g,r[l], there is a natural isomorphism of Γn
g,r[l] with the
(orbifold) fundamental group π1(Mn
g,r[l], x) of Mn
g,r[l]. We will denote the latter by
Γn
g,r[l](x). We shall denote the subgroup of Γn
g,r(x) corresponding to T n
g,r by T n
g,r(x).
Denote the relative Malcev completion of Γn
g,r(x) by Gn
g,r(x), its prounipotent radical
by Un
g,r(x), etc.
The Lie algebras corresponding to T n
g,r(x) and U n
g,r(x) will be
denoted by tn
g,r(x) and un
g,r(x), respectively.
In this section we prove that for each choice of a point x in Mn
g,r, there is a
canonical Q mixed Hodge structure (MHS) on tn
g,r(x). The ﬁrst ingredient in the
construction of this MHS is the following theorem, which is proved in [19, (13.1)].
Theorem 4.1. Suppose that X is a smooth quasi-projective algebraic variety and
(V, ⟨, ⟩) is a polarized variation of Hodge structure over X of geometric origin
whose monodromy representation
ρ : π1(X, xo) →AutR(Vo, ⟨, ⟩)
has Zariski dense image. Then the coordinate ring of the completion of π1(X, xo)
relative to ρ and its unipotent radical both have natural real MHSs such that the
product, coproduct, and antipode of each are morphisms of MHSs.
We will say that a homomorphism G →H between proalgebraic groups, each of
whose coordinate rings is a Hopf algebra in the category of mixed Hodge structures,
is a morphism of MHSs if the corresponding map on coordinate rings is. Since
Γn
g,r(x) is the orbifold fundamental group of (Mn
g,r, x), the following result is not
unexpected.
Theorem 4.2. For all g, r, n ≥0, and for each choice of a point
x = [C; x1, . . . , xn; v1, . . . , vr]
of Mn
g,r, there is a canonical real MHS on the coordinate ring of Gn
g,r(x) for which
the product, coproduct and antipode are morphisms of MHS. Moreover, the homo-
morphisms Gn
g,r(x) →Gn−1
g,r (x′) and Gn
g,r(x) →Gn+1
g,r−1(x′′), induced by forgetting a
point or by replacing a tangent vector by its anchor point, are morphisms of mixed
Hodge structure.
Proof. Since the mapping class group is not, in general, the fundamental group of
Mn
g,r, we need to pass to a level. Choose an integer l such that Γn
g,r[l] is torsion
free. In this case, the moduli space Mn
g,r[l] is smooth and has fundamental group
isomorphic to Γn
g,r[l]. Since Γn
g,r[l] is torsion free, there is a universal curve
π : C →Mn
g,r[l].
Take V to be the dual of the local system R1π∗Z. This is a polarized variation of
Hodge structure of weight −1 and is clearly of geometric origin. Its monodromy
INFINITESIMAL PRESENTATIONS OF THE TORELLI GROUPS
13
representation is
ρ : Γn
g,r[l] →Spg(Z).
So by (3.3) and (4.1), there is a canonical real MHS on the coordinate ring of the
relative completion Gn
g,r(x) of Γn
g,r(x) for each choice of a point of Mn
g,r[l] that lies
over x.
Denote the projection Mn
g,r[l] →Mn
g,r by p. The set of lifts of a point x of Mn
g,r
to Mn
g,r[l] is permuted transitively by the Galois group Spg(Z/lZ). It follows from
the naturality of the MHS on the relative completion that the MHSs on Gn
g,r(x)
with respect any two points of p−1(x) are canonically isomorphic. The MHS on
Γn
g,r(x) is therefore indepenent of the choice of a point of p−1(x), and is therefore
canonical.
To show that the MHS on Γn
g,r(x) constructed above is independent of the choice
of the level l, suppose that l1 and l2 are two levels for which the mapping class group
is torsion free. One can then compare the corresponding MHSs by passing to the
level corresponding to the least common multiple of l1 and l2.
The naturality
statement follows directly from [19, (13.12)].
Corollary 4.3. For all g ≥0, and for each choice of a point
x = [C; x1, . . . , xn; v1, . . . , vr]
of Mn
g,r, the pronilpotent Lie algebra un
g,r(x) of the prounipotent radical of Gn
g,r(x)
has a canonical real MHS for which the bracket is a morphism of MHS. Moreover,
the morphisms un
g,r(x) →un−1
g,r (x′) and un
g,r(x) →un+1
g,r−1(x”), obtained by forgetting
a point or replacing a tangent vector by its anchor point, are morphisms of mixed
Hodge structure.
Given a point x of Mn
g,r, there are two a priori diﬀerent MHSs on pn
g,r(x). The
ﬁrst is the one obtained from the construction given in [14]. The second arises
as pn
g,r(x) is the kernel of the natural surjection un
g,r(x) →ug(x). The following
assertion follows directly from the naturality properties [19, (13.12)] of the mixed
Hodge structure relative completions.
Proposition 4.4. These two MHSs are identical.
Fix a point x of Mn
g,r. Then both of Gn
g,r(x) and pn
g,r(x) have canonical MHSs.
It is natural to expect that the natural action
Gn
g,r(x) →Aut pn
g,r(x)
(9)
constructed in (3.8) is compatible with these.
Lemma 4.5. The action (9) is a morphism of MHS. Consequently, the morphism
un
g,r(x) →Der pn
g,r(x)
is also morphism of MHS with respect to the canonical MHSs determined by x ∈
Mn
g,r.
Proof. It follows immediately from (3.7) that Pn
g,r(x) is a normal subgroup of
Gn
g,r(x). Since the coordinate ring of Gn
g,r(x) has a natural mixed Hodge structure
compatible with its operations, the action of Gn
g,r(x) on Pn
g,r(x) via conjugation is
a morphism of MHS. But this action is easily seen to coincide with the canonical
action of Gn
g,r(x) on Pn
g,r(x).
14
RICHARD HAIN
For a curve C of genus g ≥3, denote by PH3(Jac C, Q) the primitive three
dimensional homology of its jacobian Jac C — that is, the subspace of H3(Jac C, Q)
corresponding to PH2g−3(Jac C, Q) under Poincar´e duality. It has a natural Hodge
structure of weight −3.
Proposition 4.6. If g ≥3, then for each x = [C; x1, . . . , xn; v1, . . . , vr] ∈Mn
g,r
the canonical real mixed Hodge structure on H1(un
g,r(x)) is of weight −1 and is
canonically isomorphic to
PH3(Jac C, R(−1)) ⊕H1(C, R)⊕(r+n).
Proof. As in the proof of (3.5), we reduce to proof to showing that it is true for u1
g.
Then, by (4.5), the composite
H1(u1
g(x)) →W−1H1(Der p1
g(x)) →GrW
−1 Der p1
g(x)
(10)
is a morphism of MHS. Observe that
GrW
−1 Der p1
g(x) ⊂Hom(GrW
−1 p1
g(x), GrW
−2 p1
g(x)).
From the work of Johnson [20] (see also [18, §4]), it follows that (10) is injective,
from which the result follows for u1
g.
The fact that H1(un
g,r) is pure of weight −1 allows us to conclude that the weight
ﬁltration of un
g,r is essentially its lower central series. This follows from the following
general fact.
Lemma 4.7. Suppose that g is a pronilpotent Lie algebra in the category of mixed
Hodge structures with ﬁnite dimensional H1. If the induced MHS on H1(g) is pure
of weight −1, then W−lg is the lth term of the lower central series of g.
Proof. Denote the lth term of the lower central series of g by g(l). Since H1(g) is
pure of weight −1, since g is pronilpotent, and since the bracket is a morphism of
MHS, it follows that g = W−1g. An elementary argument using the Jacobi identity
shows that the bracket
g ⊗g(l) →g(l+1)
(11)
is surjective. Since the bracket is a morphism of MHS, it follows that g(l) ⊆W−lg.
The fact that H1(g) is pure of weight −1, forces g(2) = W−2 g. The result now
follows by an induction argument (induct on l) using the fact that (11), being a
morphism of MHS, is strict with respect to the weight ﬁltration.
Corollary 4.8. The lth term of the lower central series of un
g,r is W−lun
g,r.
This result implies that the weight ﬁltration on Gn
g,r is deﬁned over Q which
implies that this MHS is really deﬁned over Q.
Corollary 4.9. The weight ﬁltration of the canonical MHSs on Gn
g,r(x) and un
g,r(x)
associated to a point of Mn
g,r are topologically determined and therefore deﬁned over
Q. Consequently, the MHSs on Gn
g,r(x) and un
g,r(x) each have a canonical lift to
Q-MHSs.
We are now ready to lift the MHS from un
g,r(x) to tn
g,r(x):
INFINITESIMAL PRESENTATIONS OF THE TORELLI GROUPS
15
Theorem 4.10. Suppose that g̸ = 2 and that r, n ≥0. For each choice of a base
point
x = [C; x1, . . . , xn; v1, . . . , vr]
of Mn
g,r there is a canonical Q-MHS on tn
g,r(x) for which the bracket and the quotient
map tn
g,r(x) →un
g,r(x) are morphisms of MHS. Moreover, W−ltn
g,r(x) is the lth term
of the lower central series of tn
g,r(x) and the central Ga is isomorphic to Q(1).
Proof. For all g ≥0, we have the exact sequence
1 →πn
g,r →T n
g,r →Tg →1.
When g = 0, 1, Tg is the trivial group, so that T n
g,r is isomorphic to πn
g,r. It follows
that in these cases tn
g,r is isomorphic to the Malcev Lie algebra pn
g,r associated to
πn
g,r. The choice of the base point of Mn
g,r gives the conﬁguration space (F n
g,r, fo)
the structure of a pointed smooth complex algebraic variety.
Since πn
g,r is the
fundamental group of (F n
g,r, fo), the existence of the MHS on tn
g,r(x) when g = 0, 1
follows from [14, (6.3.1)].
Now suppose that g ≥3. To construct a MHS on tn
g,r(x), it suﬃces to show that
tg(x) has a MHS such that tg(x) →ug(x) is a morphism as it follows from (3.4),
(3.6) and (3.7) that the diagram
tn
g,r(x) −−−−→tg(x)
y
y
un
g,r(x) −−−−→ug(x)
is a pullback square in the category of pronilpotent Lie algebras.
It is useful to begin by explaining the philosophy behind the proof. The essential
point is that Γg(x) acts on tg(x) and on ug(x) — the action is induced by the action
of Γg(x) on Tg(x) by conjugation. The central extension
0 →Ga →tg(x) →ug(x) →0.
(12)
given by (3.4) can be viewed as an extension of local systems over Mg (in the
orbifold sense, of course) where Ga is a trivial local system. Although we have not
proved it yet, ug(x) should be a variation of MHS over Mg. So we should try to
construct the MHS on tg(x) so that (12) is both an extension of local systems and
an extension of mixed Hodge structures. This, and the fact that the bracket has to
be a morphism of MHS, gives us no choice. We now carry this out this program.
The ﬁrst point is that we know that, since H1(tg) does not contain any copies of
the trivial representation, the central Ga is contained in [tg, tg]. The second is that
by the computations in §8 of [17] we know that the central Ga lies in the image of
the map
Λ2H1(tg) →Grlcs
−2 tg
induced by the bracket. So in order that the bracket be a morphism of MHS, the
central Ga must be of weight −2. Since it is one dimensional, it has to be isomorphic
to Q(1).
Now ﬁx a base point x of Mg. There is a corresponding Q-MHS on ug(x). To
lift this MHS to tg(x), we have to give an element of
Ext1
H(ug(x), Q(1)),
16
RICHARD HAIN
where ExtH denote the Ext group in the category H of Q mixed Hodge structures.
Applying the functor Ext•
H to the sequence
0 →W−2ug(x) →ug(x) →H1(ug(x)) →0,
we see that the natural map
Ext1
H(H1(ug(x)), Q(1)) →Ext1
H(ug(x), Q(1))
is an isomorphism.
Now let the base point vary. By (4.6), H1(ug) is a variation of Q-MHS over
Mg (in the orbifold sense) of weight −1 — cf. [18, (9.1)]. Denote the category of
admissible variations of Q-MHS over a smooth variety X by H(X) and the category
of Q local systems over X by L(X). Then, by [18, (8.4)], the the forgetful map
Ext1
H(Mg)(H1(ug), Q(1)) →Ext1
L(Mg)(H1(ug), Q(1)) ∼= H1(Γg, H1(ug))
(13)
is an isomorphism.3 We will lift the MHS on ug(x) to tg(x) using an element of the
right hand group.4 We do this by producing an element of the right hand group
which corresponds to the central extension (12).
Denote the kth term of the lower central series of tg(x) by tg(x)(k). We can form
the extension
0 →tg(x)(2)/tg(x)(3) →tg(x)/tg(x)(3) →H1(tg(x)) →0
(14)
As has been pointed out above, the image of tg(x)(2)/tg(x)(3) in the central Ga in
T n
g,r(x) is non-trivial. The kernel of the extension (14) is a rational representation
of Spg. Since H1(tg(x)) is irreducible, its second exterior power contains exactly
one copy of the trivial representation. There is therefore a unique non-zero Spg-
invariant projection
tg(x)(2)/tg(x)(3) →Ga.
If we push the extension (14) out along this map, we obtain a canonical element of
Ext1
L(Mg)(H1(ug), Q(1)).
By the isomorphism (13), we obtain an element of
Ext1
H(Mg)(H1(ug), Q(1))
which allows us, for each point x of Mg, to lift the MHS on ug(x) associated to x
to a MHS on tg(x).
Our last task is to show that the bracket is a morphism of MHS. We only need
show that the bracket preserves the Hodge and weight ﬁltrations. First observe
that since Ga is central and contained in W−2, the bracket preserves the weight
ﬁltration, and its restriction to W−2tg(x) is a morphism of MHS. It remains to
show that the the bracket preserves the Hodge ﬁltration. In view of these facts, it
suﬃces to prove that
[F ptg(x), F qtg(x)] = 0
when p + q > −1. This is easily deduced from the the fact that the map
[ , ] : Λ2H1(tg) →GrW
−2 tg(x)
proj
→Ga ∼= Q(1)
3This group is one dimensional and generated by the Johnson homomorphism, although we do
not really need to know this here — see [18, (5.2)].
4The class we seek, not surprisingly, is the one corresponding to the Johnson homomorphism,
and is half the class associated to the algebraic cycle C −C−in Jac C — see [18, §8].
INFINITESIMAL PRESENTATIONS OF THE TORELLI GROUPS
17
induced by the bracket is a polarization of H1(tg(x)) as it is Spg equivariant and
non-zero by results in [17, §7].
Remark 4.11. It follows immediately from (4.5) and (4.10) that for each choice of
base point in Mn
g,r, the canonical morphism tn
g,r(x) →Der pn
g,r(x) is a morphism
of MHS.
