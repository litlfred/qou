---
doc_id: arxiv-2007.08280v4
doc_title: "EXPONENTIAL PERIODS AND O-MINIMALITY"
section_id: sec-026-7-triangulations
section_title: "Triangulations"
section_number: 7
pages: 43-44
source_pdf: 2007.08280v4.pdf
source_sha256: c482d3abac6921cb
toc_source: outline
---
We ﬁx a real closed ﬁeld ˜k⊂ R and work with semi-algebraic sets of RN
deﬁned over ˜k. We expect that everything holds in general for o-minimal
structures, but we do not need this for our application. We use the set-up of
[vdD98, Chapter 8] for complexes. It is not completely stand ard, but very
convenient for us.
Let n∈ N0. Let a0,...,a n∈ ˜kN be aﬃnely independent, i.e, the vectors
a1−a0,...,a n−a0 are linearly independent. The open n-simplex deﬁned
by these vectors is the set
σ = (a0,...,a n)
=
{ n∑
i=0
λiai∈ RN : for all i we haveλi> 0 and λ0 +··· +λn = 1
}
.
We ﬁx the orientation given by dλ1∧···∧ dλn. The closure of σ is denoted
by [a0,...,a n] and obtained by relaxing to λi≥ 0 in the deﬁnition above.
We call [a0,...,a n] a closed n-simplex. The points a0,...,a n are uniquely
determined by [a0,...,a n] and thus by σ. As usual, a face of σ is a sim-
plex spanned by a non-empty subset of {a0,...,a n}. Then [a0,...,a n] is a
disjoint union of faces of σ. We write τ <σ if τ is a face of σ and τ⁄=σ.
A ﬁnite set K of simplices in RN is called a complex if for all σ1,σ 2∈K
the intersection σ1∩σ2 is either empty or the closure of a common face τ
of σ1 and σ2. Van den Dries’s deﬁnition does not ask for τ to lie in K. So
the polyhedron spanned by K
|K| =
⋃
σ∈K
σ
may not be a closed subset of RN. We call K a closed complex if |K| is
closed or equivalently, if for all σ∈K and all faces τ of σ, we have τ∈K.
Note that ⋃
σ∈Kσ is a disjoint union; this is an advantage of working with
“open” simplices. We write K for the complex obtained by taking all faces
of all simplices in K. Note that K is ˜k-semi-algebraic.
Deﬁnition 7.1. Let M be a ˜k-semi-algebraic C 1-manifold with corners,
A⊂ M be a ˜k-semi-algebraic subset. A semi-algebraic triangulation of A
is a pair (h,K ) where K is a complex and where h :|K|→ A is a ˜k-semi-
algebraic homeomorphism. We say that it is globally of class C 1 ifh extends
to a C 1-map on an open neighbourhood of |K|.
LetB⊂A be a ˜k-semi-algebraic subset. We say that (h,K ) is compatible
with B if h(B) is a union of elements of K.
44 JOHAN COMMELIN, PHILIPP HABEGGER, AND ANNETTE HUBER
Remark 7.2. Note that there are other deﬁnitions ofCp-triangulations (for
p≥ 1) in the literature, where regularity is required only on th e interior of
all faces, see for example [BCR98, Remark 9.2.3 (a)] or [Shi9 7, Chapter II].
These are not enough to deduce Stokes’s formula in the semi-a lgebraic set-
ting, as needed in order to get a well-deﬁned period pairing.
Our solution is the followingC 1-triangulation theorem by Czapla–Paw/suppress lucki.
Later on we will extend it from semi-algebraic subsets ofRd to semi-algebraic
manifolds with corners.
Proposition 7.3 (Czapla–Paw/suppress lucki, [CP18, Main Theorem]). Let X be a
compact ˜k-semi-algebraic subset of Rd and letA1,...,A M be ˜k-semi-algebraic
subsets of X. Then there exists a ˜k-semi-algebraic triangulation of X that
is globally of class C 1 and compatible with each Aj.
Remark 7.4. Ohmoto and Shiota formulate the above in the locally semi-
algebraic setting, see [OS17]. (Note that in their convention, “semi-algebraic”
is used as a short-hand for “locally semi-algebraic”.) As po inted out by
Brackenhofer in [Bra21], their proof has a gap. In their Lemm a 3.4 they
claim that a certain map is (locally) semi-algebraic. In par ticular, it has
to be semi-algebraic on closed simplices. No argument is giv en, and indeed,
the construction of the map using a locally semi-algebraic p artition of unity
would not produce a semi-algebraic map in general.
Meanwhile, Paw/suppress lucki [Paw24] proved aCp-triangulation theorem in the
o-minimal setting for all p≥ 0.
