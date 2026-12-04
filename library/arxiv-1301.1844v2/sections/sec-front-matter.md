---
doc_id: arxiv-1301.1844v2
doc_title: "q-analogues of Ehrhart polynomials F. Chapoton ∗"
section_id: sec-front-matter
section_title: "Front matter"
section_number: null
pages: 1-2
source_pdf: arxiv-1301.1844v2.pdf
source_sha256: fca751b6407b98ad
toc_source: outline
doc_brief: "q-analogues of Ehrhart polynomials F. Chapoton ∗ — One considers weighted sums over points of lattice polytopes, where the weight of a point v is the monomial qλ(v) for some linear form λ."
---
q-analogues of Ehrhart polynomials
F. Chapoton ∗
April 18, 2018
Abstract
One considers weighted sums over points of lattice polytopes, where
the weight of a point v is the monomial qλ(v) for some linear form λ. One
proposes aq-analogue of the classical theory of Ehrhart series and Ehrhart
polynomials, including Ehrhart reciprocity and involving evaluation at the
q-integers.
Introduction
The theory of Ehrhart polynomials, which was introduced by Eug` ene Ehrhart
in the 1960s [6], has now become a classical subject. Let us recall it very brieﬂy.
If Q is a lattice polytope, meaning a polytope with vertices in a lattice, one
can count the number of lattice points inside Q. It turns out that the number
of lattice points in the dilated lattice polytope nQ for some integer n is a
polynomial function of n. This is called the Ehrhart polynomial of the lattice
polytopeQ. Moreover, the value of the Ehrhart polynomial at a negative integer
−n is (up to sign) the number of interior lattice points innQ. This phenomenon
is called Ehrhart reciprocity. This classical theory is for example detailed in the
book [1].
In this article, one introduces a q-analogue of this theory, in which the
number of lattice points is replaced by a weighted sum, which is a polynomial in
the indeterminateq. One proves that these weighted sums for dilated polytopes
are values at q-integers of a polynomial in x with coeﬃcients in Q(q). Let us
present this in more detail.
LetQ be a lattice polytope and let λ be a linear form on the ambient lattice
ofQ, assumed to take positive values on Q. One considers the weighted sum
Wλ(Q,q ) =
∑
x∈Q
qλ(x), (1)
running over lattice points in Q, where q is an indeterminate. This is a poly-
nomial q-analogue of the number of lattice points in Q, which is the value at
q =1.
Under two hypotheses of positivity and genericity on the pair (Q,λ ), one
proves that the polynomials Wλ(nQ,q ) for integers n≥ 0 are the values at
q-integers [n]q of a polynomial in x with coeﬃcients in Q(q), which is called
theq-Ehrhart polynomial.
∗This work has been supported by the ANR program CARMA (ANR-12-BS01-0017-02).
1
arXiv:1301.1844v2  [math.QA]  23 Feb 2013
One also obtains a reciprocity theorem, which relates the value of the q-
Ehrhart polynomial at the negative q-integer [−n]q to the weighted sum over
interior points in nQ.
In the special case where the lattice polytope is the order polytope of a
partially ordered set P, the theory presented here is closely related to the well-
known theory of P-partitions, introduced by Richard P. Stanley in [10]. One
can ﬁnd there q-analogues of Ehrhart series, which coincide with the one used
here. It seems though that the existence of q-Ehrhart polynomials is new even
in this setting.
Theq-Ehrhart polynomials seem to have interesting properties in the spe-
cial case of empty polytopes. In particular, they vanish at x = −1/q by reci-
procity, and the derivative at this point may have a geometric meaning. One
also presents an umbral property, which involves someq-analogues of Bernoulli
numbers that were introduced by Carlitz in [4].
Our original motivation for this theory came from the study of some tree-
indexed series, involving order polytopes of rooted trees, in the article [5]. In this
study appeared some polynomials in x with coeﬃcients in Q(q), who become
Ehrhart polynomials when q =1. Understanding this has led us to the results
presented here.
Some other generalisations of the classical Ehrhart theory have been consid-
ered in [13, 12], but they do not seem to involve evaluation at q-integers.
The article is organised as follows. In section 1, one introduces the general
