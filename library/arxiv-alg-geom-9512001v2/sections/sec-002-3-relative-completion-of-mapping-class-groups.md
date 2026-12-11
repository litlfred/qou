---
doc_id: arxiv-alg-geom-9512001v2
doc_title: "arXiv:alg-geom/9512001v2 18 Jul 1996"
section_id: sec-002-3-relative-completion-of-mapping-class-groups
section_title: "Relative Completion of Mapping Class Groups"
section_number: 3
pages: 7-12
source_pdf: 9512001v2.pdf
source_sha256: 557bc957152df9ea
toc_source: inferred
doc_brief: "arXiv:alg-geom/9512001v2 18 Jul 1996 — 17 sections: Front matter; Introduction; Braid Groups in Positive Genus"
---
In this section we recall the main theorem of [17] which makes precise the re-
lationship between the Malcev completion of T n
g,r and the unipotent radical of the
relative Malcev completion of Γn
g,r. We ﬁrst recall the deﬁnition of relative Malcev
completion, which is due to Deligne. A reference for this material is [17, §§2–4].
Suppose that Γ is a discrete group, S a reductive linear algebraic group over
a ﬁeld F of characteristic zero, and that ρ : Γ →S(F) is a representation whose
image is Zariski dense.
The Malcev completion of Γ over F relative to ρ is a
homomorphism ˜ρ : Γ →G of Γ into a proalgebraic group G, deﬁned over F, which
is an extension
1 →U →G
p→S →1
of S by a prounipotent group U such that the diagram
Γ
ρ
−−−−→S
˜ρ
y

G −−−−→
p
S
commutes. It is characterized by a universal mapping property: If G is a linear
(pro)algebraic group over F which is an extension
1 →U →G →S →1
8
RICHARD HAIN
of S by a (pro)unipotent group, and if τ : Γ →G is a homomorphism whose
composition with G →S is ρ, then there is a unique homomorphism G →G such
that the diagram
Γ
˜ρ
−−−−→G
τ
y
p
y
G −−−−→S
commutes.
When S is the trivial group, the relative completion of Γ coincides with the
classical Malcev (or unipotent) completion of Γ.
Suppose that K/F is an extension of ﬁelds of characteristic zero. When S is
deﬁned over F and ρ : Γ →S(F), one can ask if the K-form of the completion of Γ
relative to ρ is obtained from the F-form by extension of scalars. If this is the case
for all such ﬁeld extensions, we will say that the relative completion of Γ relative
to ρ can be deﬁned over F.
The action of the mapping class group on S preserves the intersection pairing
q : H1(S, Z)⊗2 →Z. We therefore have a homomorphism
ρ : Γn
g,r →Aut(H1(S, Z), q) ∼= Spg(Z).
(5)
For a positive integer l, we deﬁne the level l subgroup Γn
g,r[l] to be the kernel of the
induced map
Γn
g,r →Aut(H1(S, Z/lZ), q) ∼= Spg(Z/lZ).
Here we interpret Spg(Z/lZ) as the trivial group when l = 1.
Theorem 3.1. For all g ≥3 and all l ≥1, the completion of the mapping class
group Γn
g,r[l] relative to the homomorphism ρ : Γn
g,r[l] →Spg(Q) induced by (5) is
deﬁned over Q.
This result was proved in [17, (4.14)] under the assumption that g ≥8 and that
l = 1. That the stronger result is true follows from the strengthening [9] of Borel’s
stability theorem [7, 8] for the symplectic group, stated below, which ensures that
the hypothesis [17, (4.10)] is satisﬁed when l ≥1 and g ≥3.
Theorem 3.2. Suppose that V is an irreducible rational representation of the al-
gebraic group Spg and that Γ is a ﬁnite index subgroup of Spg(Z). If k < g, then
Hk(Γ, V ) vanishes when V is non-trivial, and agrees with the stable cohomology of
Spg(Z) when V is the trivial representation.
Denote the completion of Γn
g,r relative to ρ by ˜ρ : Γn
g,r →Gn
g,r.
Denote the
prounipotent radical of Gn
g,r by Un
g,r, and its Lie algebra by un
g,r.
Proposition 3.3. If g ≥3, then for all l ≥1, the composite
Γn
g,r[l]֒ →Γn
g,r →Gn
g,r
is the completion of Γn
g,r[l] relative to the restriction of ρ to Γn
g,r[l].
Proof. This follows directly from results in [17, §4] as we shall explain. Denote
the relative completion of Γn
g,r[l] by Gn
g,r[l] and its prounipotent radical by Un
g,r[l].
There is a natural map Un
g,r[l] →Un
g,r, the surjectivity of which follows from (3.2)
and [17, (4.6)]. Injectivity follows directly from (3.2) and [17, (4.13)].
INFINITESIMAL PRESENTATIONS OF THE TORELLI GROUPS
9
We have an extension
1 →Un
g,r →Gn
g,r →Spg →1
of proalgebraic groups over Q. The homomorphism ˜ρ induces a map T n
g,r →Un
g,r.
Denote the classical Malcev completion of T n
g,r by T n
g,r, and its Lie algebra by tn
g,r.
Since Un
g,r is prounipotent, ˜ρ induces a homomorphism
θ : T n
g,r →Un
g,r
of prounipotent groups.
The following theorem is the main result of [17].2 There it is proved for all g ≥8,
but in view of (3.2), it holds for all g ≥3. (Cf. the third footnote on page 76 of
[17].)
Theorem 3.4. For all g ≥3, the homomorphism θ is surjective and has a one
dimensional kernel isomorphic to Ga which is central in T n
g,r and is trivial as an
Spg(Z) module. Moreover, the extensions are all pulled back from that of Tg; that
is, the diagram
0 −−−−→Ga −−−−→T n
g,r −−−−→Un
g,r −−−−→1

y
y
0 −−−−→Ga −−−−→
Tg
−−−−→
Ug
−−−−→1
commutes.
It is a standard fact that the sequence
1 →πn
g,r →Γn
g,r →Γg →1
is exact. Restricting to Tg, we obtain an extension
1 →πn
g,r →T n
g,r →Tg →1.
(6)
Proposition 3.5. If g ≥3, then the extension (6) induces an exact sequence
0 →H1(πn
g,r, Q) →H1(T n
g,r, Q) →H1(Tg, Q) →0.
Proof. It follows from (2.1) that the natural map πn
g,r →πn+r
g
induces an isomor-
phism on H1 with rational coeﬃcients. The corresponding surjection T n
g,r →T n+r
g
induces a map
H1(πn
g,r, Q) −−−−→H1(T n
g,r, Q) −−−−→H1(Tg, Q) −−−−→0
y
y

H1(πn+r
g
, Q) −−−−→H1(T n+r
g
, Q) −−−−→H1(Tg, Q) −−−−→0
of exact sequences.
Since the middle vertical map is a surjection, and the two
outside maps are isomorphisms, it follows that the middle map is an isomorphism.
It therefore suﬃces to prove the result when r = 0.
To prove this, we need to prove that the map
H1(πn
g , Q) →H1(T n
g , Q)
(7)
2There is a minor error in proof of the case “An
g,r implies An
h,r” of the proof of [17, (7.4)]. It
is easily ﬁxed.
10
RICHARD HAIN
is injective. We ﬁrst remark that this is easily proved when n = 1 using the Johnson
homomorphism
τ 1
g : H1(T 1
g ) →H3(Jac C).
(Cf. [20] and [18, §3].) The composition of τ 1
g with the map
H1(π1
g, Q) →H3(Jac C, Q)
is easily seen to be the map H1(C) →H3(Jac C) which takes a class in H1 to its
Pontrjagin product with the class of C in H2(Jac C). Since this map is injective, it
follows that (7) is injective when n = 1.
The general case follows from this by considering the maps pj : H1(T n
g ) →
H1(T 1
g ) induced by the n forgetful maps T n
g →T 1
g .
Deﬁne Pn
g,r to be the Malcev completion of πn
g,r and pn
g,r to be the corresponding
Malcev Lie algebra. Applying Malcev completion to (6) we obtain a sequence
pn
g,r →tn
g,r →tg
of Malcev Lie algebras.
Proposition 3.6. If g̸ = 2, then the sequence
0 →pn
g,r →tn
g,r →tg →0
associated to (6) is exact.
Proof. By [15, (5.6)] it suﬃces to verify two conditions. First, that Tg acts unipo-
tently on H1(πn
g,r, Q); this follows from (2.1). The second condition there is satisﬁed
if, for example, the extension
0 →H1(πn
g,r, Q) →G →Tg →1
obtained by pushing (6) out along πn
g,r →H1(πn
g,r, Q) is split. In our case this
follows from (3.5) as the extension above can be pulled back from the extension
0 →H1(πn
g,r, Q) →H1(T n
g,r, Q) →H1(Tg, Q) →0
which is split for trivial reasons.
The standard homomorphism Γn
g,r →Γg induces a homomorphism Gn
g,r →Gg of
relative completions. The inclusion Pn
g,r →T n
g,r induces a homomorphism Pn
g,r →
Un
g,r. We therefore have a sequence
Pn
g,r →Gn
g,r →Gg →1
of proalgebraic groups.
Lemma 3.7. If g ≥3, then the sequence
1 →Pn
g,r →Gn
g,r →Gg →1
is exact. In particular, the sequence
0 →pn
g,r →un
g,r →ug →0
is exact.
Proof. To prove the result, it suﬃces to prove that the sequence
1 →Pn
g,r →Un
g,r →Ug →1
is exact. But this follows immediately from (3.4) and (3.6).
INFINITESIMAL PRESENTATIONS OF THE TORELLI GROUPS
11
Suppose that g is a ﬁnitely generated pronilpotent Lie algebra.
Denote the
group of automorphisms of g by Aut g. Denote the subgroup of Aut g consisting
of the elements that act trivially on H1(g) by L1 Aut g. Since the action of an
automorphism on the graded quotients of the lower central series is determined by
the action on the ﬁrst graded quotient, Aut g is a proalgebraic group which is an
extension
1 →L1 Aut g →Aut g →S →1
of a closed subgroup S of Aut H1(g) by the prounipotent group consisting of those
automorphisms of g that act trivially on the graded quotients of the lower central
series.
Its Lie algebra is the Lie algebra Der g of derivations of g.
This is an
extension
0 →L1 Der g →Der g →s →0
of the Lie algebra s of S by the pronilpotent Lie algebra of derivations of g that act
trivially on the graded quotients of the lower central series of g.
If G is the prounipotent group corresponding to g, then Aut G and Aut g are
isomorphic, as can be seen using the Baker-Campbell-Hausdorﬀformula.
Lemma 3.8. For all g ≥0 the natural action of Γn
g,r on πn
g,r induces a represen-
tation
Gn
g,r →Aut pn
g,r.
Proof. Suppose that g ≥0. The mapping class group Γn
g,r acts on pn
g,r. We therefore
have a homomorphism
Γn
g,r →Aut pn
g,r.
(8)
By (2.1) we know that
Aut H1(pn
g,r) = Aut H1(S)⊕(n+r).
There is a diagonal copy of Spg contained in this group, and it is easy to see that
this is the Zariski closure of the image of Γn
g,r in Aut H1(pn
g,r).
It follows that
the Zariski closure of the image of (8) is an extension of this diagonal Spg by a
prounipotent group. Since the homomorphism from Γn
g,r to this copy of Spg is the
standard representation, the universal mapping property of the relative completion
implies that (8) induces a homomorphism Gn
g,r →Aut pn
g,r.
Remark 3.9. When g = 1, the results (3.3) and (3.4) are false. That (3.3) and (3.4)
fail can be deduced from [19, (10.3)], a special case of which states that there is a
natural isomorphism
H1(M1[l], SnV) ∼=
 H1(U1[l]) ⊗SnV
SL2 .
Here M1[l] denotes the moduli space of elliptic curves with a level l structure, V
denotes the variation of Hodge structure over M1[l] of weight 1 corresponding to
H1 of the universal elliptic curve, and SnV denotes its nth symmetric power. Since
the level l congruence subgroup of SL2(Z) is free when g ≥4, it follows by an Euler
characteristic argument that H1(M1[l], SkV) is non-zero whenever g ≥4. Since T1
is trivial, it cannot surject onto U1[l]. Since the rank rl of the level l subgroup of
SL2(Z) depends on l, and since
dim H1(M1[l], SnV) = (rl −1) dim SkV,
it follows that the rank of the SnV isotypical part of H1(U1[l]) depends on l. So
(3.3) does not hold.
12
RICHARD HAIN
