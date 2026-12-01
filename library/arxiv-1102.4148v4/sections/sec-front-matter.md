---
doc_id: arxiv-1102.4148v4
doc_title: "On cluster theory and quantum dilogarithm identities"
section_id: sec-front-matter
section_title: "Front matter"
section_number: null
pages: 1-3
source_pdf: arxiv-1102.4148v4.pdf
source_sha256: 9ea5263756e61a42
toc_source: outline
doc_brief: "On cluster theory and quantum dilogarithm identities — These are expanded notes from three survey lectures given at the 14th In- ternational Conference on Representations of Algebras (IC RA XIV) held"
---
arXiv:1102.4148v4  [math.RT]  13 Oct 2011
On cluster theory and quantum dilogarithm
identities
Bernhard Keller
Abstract. These are expanded notes from three survey lectures given at the 14th In-
ternational Conference on Representations of Algebras (IC RA XIV) held in Tokyo in
August 2010. We ﬁrst study identities between products of qu antum dilogarithm series
associated with Dynkin quivers following Reineke. We then e xamine similar identities for
quivers with potential and link them to Fomin-Zelevinsky’s theory of cluster algebras.
Here we mainly follow ideas due to Bridgeland, Fock-Gonchar ov, Kontsevich-Soibelman
and Nagao.
2010 Mathematics Subject Classiﬁcation. Primary 16G20; Secondary 18E30, 17B37,
14N35.
Keywords. Quantum dilogarithm, cluster algebra, Hall algebra, trian gulated category,
Calabi-Yau category, Donaldson-Thomas invariant.
Introduction
The links between the theory of cluster algebras [19, 20, 6, 22] and functional iden-
tities for the Rogers dilogarithm ﬁrst became apparent through Fo min-Zelevinsky’s
proof [21] of Zamolodchikov’s periodicity conjecture for Y -systems [65] (we refer
to [53] and the references given there for the latest development s in periodicity
in cluster theory and its applications to T -systems, Y -systems and dilogarithm
identities). This link was exploited by Fock-Goncharov [18, 17], who e mphasize
the central rˆ ole of the (quantum) dilogarithm both for commutat ive and for quan-
tum cluster algebras and varieties. The quantum dilogarithm is also a k ey ingre-
dient in Kontsevich-Soibelman’s interpretation [51] of cluster trans formations in
the framework of Donaldson-Thomas theory. Indeed, Kontsevic h-Soibelman show
that, under suitable technical hypotheses, if two quivers with pot ential are related
by a mutation [13], then their non commutative DT-invariants ( cf. section 4.7) are
linked by the composition of a monomial transformation with the adjo int action of
a quantum dilogarithm. This composition coincides with Fock-Gonchar ov’s cluster
transformation for quantum Y -variables [17]. Therefore, Kontsevich-Soibelman’s
categorical setup for DT-theory contains a ‘categoriﬁcation’ of the quantum Y -
seed mutations and thus, modulo passage to the ‘double torus’ [17] or to ‘principal
coeﬃcients’ [22], of the quantum X-seed mutations. By extending this idea to
compositions of mutations Nagao [52] has succeeded in deducing the main theo-
rems on the (additive) categoriﬁcation of cluster algebras [14] ( cf. also [54]) from
Joyce’s [34, 36] and Joyce-Song’s [37] results in DT-theory ( cf. also [8]).
2 Bernhard Keller
Our aim in the present survey is to give an introduction to this circle of ideas
using quantum dilogarithm identities as a leitmotif. We start with the cla ssi-
cal pentagon identity (section 1.1). Following Reineke [56] [57] and Ko ntsevich-
Soibelman [51] [48] we link it to the study of stability functions for a Dyn kin
quiver of type A2 and present Reineke’s generalization to arbitrary Dynkin quivers
(Theorem 1.6). We sketch Reineke’s beautiful and instructive proo f in section 2.
The result can be interpreted as stating that the reﬁned DT-invar iant of a Dynkin
(and even an acyclic) quiver is well-deﬁned. In this form, it is conject ured to
generalize to an arbitrary quiver with a potential with complex coeﬃc ients (sec-
tion 3.1). Evidence for this is given in Kontsevich-Soibelman’s deep wor k [51, 50].
In section 4, we study the behaviour of the reﬁned DT-invariant un der mutations
following section 8.4 of [51]. We begin by recalling the categorical setu p: The
category of ﬁnite-dimensional representations of the Jacobi-alg ebra of the given
quiver with potential is embedded as the heart of the canonical t-s tructure in the
3-Calabi-Yau category Df dΓ, the full subcategory formed by the homologically
ﬁnite-dimensional dg modules over the Ginzburg [29] dg algebra Γ ass ociated with
the given quiver with potential. In Df dΓ, the simple representations form a spher-
ical collection (section 4.2) in the sense of [51]. Mutation is modeled by ‘t ilting’
the heart (section 4.3), an idea going back to Bridgeland [10], cf. also [9] [11].
The comparison formula for the reﬁned DT-invariants then become s a simple
consequence of the freedom in the choice of a stability function (se ction 4.4). The
reﬁned DT-invariant is deﬁned to be rational (section 4.5) if its adjo int action is
given by a rational transformation. This is the case in large classes o f examples
coming from representation theory, Lie theory and higher Teichm¨ uller theory. In
this case, the adjoint action is the ‘non commutative DT-invariant’ [6 3], whose
behaviour under mutations is governed by Fock-Goncharov’s muta tion rule for
quantum Y -variables (section 4.7). It is remarkable that this rule is involutive
(section 4.8). In section 5, we study compositions of Fock-Goncha rov mutations
via functors
FG : Cclop→ Sf and FG : Cltop→ Sf
where Sf is the groupoid of skew ﬁelds, Ccl the groupoid of cluster collections in
the ambient 3-Calabi-Yau categoryDf dΓ and Clt the groupoid of cluster-tilting se-
quences in the cluster category CΓ . The main results of (quantum) cluster theory
may be reformulated by saying that the image of a morphism α : S→ S′ of the
groupoid of cluster collections, where S is the inital collection, only depends on the
target S′ (Theorem 5.2). We deﬁne an autoequivalence of Df dΓ respectively CΓ to
be reachable if its eﬀect on the inital cluster collection (respectively cluster tilting
sequence) is given by a composition of mutations. We obtain a homomo rphism
F ↦→ζ(F ) from the group of reachable autoequivalences of the ambient tria n-
gulated category to the group of automorphisms of the functor FG (sections 5.3
and 5.7). If the loop functor Ω = Σ −1 of the ambient category is reachable, then
the non commutative DT-invariant equals ζ(Σ −1) (under the assumptions which
ensure that it is well-deﬁned). For example, in the context of the qu ivers with
potential associated with pairs of Dynkin diagrams [39], the loop func tor is reach-
able and of ﬁnite order, which shows that the non commutative DT-in variant is of
On cluster theory and quantum dilogarithm identities 3
ﬁnite order in this case. This fact is of interest in string theory, cf. section 8 in
[12], which builds on [26, 25, 24]. Following an idea of Nagao [52] we intro duce the
groupoid of nearby cluster collections in section 5.8 and show how it ca n be used
to prove Theorem 5.2 (section 5.13) and to reconstruct the reﬁne d DT-invariant
(Theorem 5.12). We conclude by presenting a purely combinatorial r ealization of
the groupoid of nearby cluster collections: the tropical groupoid. In many cases,
it allows for a purely combinatorial construction of the reﬁned DT-in variant (sec-
tion 5.14).
Acknowledgment
I thank Sarah Scherotzke for providing me with her notes of the lec tures and Tom
Bridgeland, Changjian Fu, Christof Geiß, Pedro Nicol´ as, Pierre-Gu y Plamondon
and especially Mike Gorsky for their remarks on a preliminary version o f this arti-
cle. I am grateful to Kentaro Nagao, So Okada and Cumrun Vafa fo r stimulating
(email) conversations and to Maxim Kontsevich for many inspiring lect ures on the
subject.
