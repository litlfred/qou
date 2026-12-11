---
doc_id: arxiv-q-alg-9606021v4
doc_title: "arXiv:q-alg/9606021v4 3 Jun 1999"
section_id: sec-009-41-the-statement-consequences-and-ﬁrst-reduction
section_title: "The statement, consequences, and ﬁrst reduction"
section_number: 4.1
pages: 15-15
source_pdf: 9606021v4.pdf
source_sha256: e87d99469d6e8214
toc_source: inferred
doc_brief: "arXiv:q-alg/9606021v4 3 Jun 1999 — We present a formalism within which the relationship (discovered by Drinfel’d in [Dr1, Dr2]) between associators (for quasi-triangular quasi-Hopf algebras) and (a"
---
Theorem 4. (Proof on page 18) The natural map ASS(m)(C) →ASS(m−1)(C) is surjective.
This theorem means that an associator can be constructed degree by degree. Furthermore,
if Φm−1 ∈ASS(m−1) is an associator up to degree m −1 and Φm = Φm−1 + ϕm, with
deg ϕm = m, then the equations6 that ϕm has to satisfy for Φm to be an associator up to
degree m are non-homogeneous linear, with a constant term determined algebraically from
Φm−1. Therefore, if a Φm−1 is found over the rationals, then a Φm can be found over the
rationals (i.e., the statement of Theorem 4 also holds over Q). Proceeding using induction,
we ﬁnd that a rational associator exists (and so Theorems 2 and 3 also hold over Q).
Corollary 4.1. Rational associators exist and can be constructed iteratively.
✷
Let P be the automorphism of Apb that sends every generator tij to its negative −tij.
It is clear that P preserves ASS(m) (it simply switches the positive and negative hexagon
identities while not touching the pentagon identity).
If Φm−1 ∈ASS(m−1) is even (i.e.,
satisﬁes Φm−1 = PΦm−1), it can be lifted to an even Φm ∈ASS(m): Simply take any lifting
Φ′
m and set Φm = (Φ′
m + PΦ′
m)/2. This is an associator because the set of liftings of Φm−1
is aﬃne, as it is determined by the solutions of a non-homogeneous linear equation.
Corollary 4.2. Rational even associators exist and can be constructed iteratively.
✷
Remark 4.3. Even associators were given a topological interpretation in [LM2], and were
used further in [LMO].
Lemma 4.4. To prove Theorem 4 it is enough to prove that the natural homomorphism
GRT(m)(C) →GRT(m−1)(C) is surjective.
Proof. By Theorem 2, ASS(m)(C) is non-empty, and so there exists at least one Φm−1 ∈
ASS(m−1)(C) that extends to a Φm ∈ASS(m)(C). Take now any other element Φ′
m−1 of
ASS(m−1)(C). By Theorem 3, it can be pushed to Φm−1 by some Gm−1 ∈GRT(m−1)(C).
Take a Gm ∈GRT(m)(C) that extends Gm−1, and use it to pull Φm back to become an
extension G−1
m Φm of Φ′
m−1, as required.
✷
