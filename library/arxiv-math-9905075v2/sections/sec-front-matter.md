---
doc_id: arxiv-math-9905075v2
doc_title: "arXiv:math/9905075v2 [math.GT] 10 Jun 1999"
section_id: sec-front-matter
section_title: "Front matter"
section_number: null
pages: 1-2
source_pdf: arxiv-math-9905075v2.pdf
source_sha256: cd14ae98bd4fc51a
toc_source: inferred
doc_brief: "arXiv:math/9905075v2 [math.GT] 10 Jun 1999 — We show that the set of colored Jones polynomials and the set of generalized Alexander polynomials deﬁned by Akutsu, Deguchi and Oh- tsuki intersect"
---
arXiv:math/9905075v2  [math.GT]  10 Jun 1999
THE COLORED JONES POLYNOMIALS
AND
THE SIMPLICIAL VOLUME OF A KNOT
HITOSHI MURAKAMI AND JUN MURAKAMI
Abstract. We show that the set of colored Jones polynomials and the set
of generalized Alexander polynomials deﬁned by Akutsu, Deguchi and Oh-
tsuki intersect non-trivially. Moreover it is shown that the intersection is (at
least includes) the set of Kashaev’s quantum dilogarithm invariants for links.
Therefore Kashaev’s conjecture can be restated as follows: The colored Jones
polynomials determine the hyperbolic volume for a hyperbolic knot. Modi-
fying this, we propose a stronger conjecture: The colored Jones polynomials
determine the simplicial volume for any knot. If our conjecture is true, then
we can prove that a knot is trivial if and only if all of its Vassiliev invariants
are trivial.
In [13], R.M. Kashaev deﬁned a family of complex valued link invariants indexed
by integers N ≥2 using the quantum dilogarithm. Later he calculated the asymp-
totic behavior of his invariant and observed that for the three simplest hyperbolic
knots it grows as exp(Vol(K)N/2π) when N goes to the inﬁnity, where Vol(K) is
the hyperbolic volume of the complement of a knot K [14]. This amazing result and
his conjecture that the same also holds for any hyperbolic knot have been almost
ignored by mathematicians since his deﬁnition of the invariant is too complicated
(though it uses only elementary tools).
The aim of this paper is to reveal his mysterious deﬁnition and to show that his
invariant is nothing but a specialization of the colored Jones polynomial. The col-
ored Jones polynomial is deﬁned for colored links (each component is decorated with
an irreducible representation of the Lie algebra sl(2, C)). The original Jones poly-
nomial corresponds to the case that all the colors are identical to the 2-dimensional
fundamental representation. We show that Kashaev’s invariant with parameter N
coincides with the colored Jones polynomial in a certain normalization with every
color the N-dimensional representation, evaluated at the primitive N-th root of
unity. (We have to normalize the colored Jones polynomial so that the value for
the trivial knot is one, for otherwise it always vanishes).
On the other hand there are other colored polynomial invariants, the general-
ized multivariable Alexander polynomial deﬁned by Y. Akutsu, T. Deguchi and
T. Ohtsuki [1]. They used the same Lie algebra sl(2, C) but a diﬀerent hierarchy of
representations. Their invariants are parameterized by c+1 parameters; an integer
Date: November 26, 2024.
1991 Mathematics Subject Classiﬁcation. 57M25, 57M50, 17B37, 81R50.
Key words
and
phrases. colored Jones
polynomial,
generalized Alexander
polynomial,
Kashaev’s invariant, quantum dilogarithm, hyperbolic volume, simplicial volume, Vassiliev
invariant.
This research is supported in part by Sumitomo Foundation and Grand-in-Aid for Scientiﬁc
Research, The Ministry of Education, Science, Sports and Culture.
1
2
HITOSHI MURAKAMI AND JUN MURAKAMI
N and complex numbers pi (i = 1, 2, . . ., c) decorating the components, where c is
the number of components of the link. In the case where N = 2, their invariant
coincides with the multivariable Alexander polynomial and their deﬁnition is the
same as the second authors’ [21]. Using the Akutsu–Deguchi–Ohtsuki invariants
we have another coincidence. We will show that if all the colors are (N −1)/2 then
the generalized Alexander polynomial is the same as Kashaev’s invariant since it
coincides with the specialization of the colored Jones polynomial as stated above.
Therefore the set of colored Jones polynomials and the set of generalized Alexander
polynomials of Akutsu–Deguchi–Ohtsuki intersect at Kashaev’s invariants.
The paper is organized as follows. In the ﬁrst section we recall the deﬁnition
of the link invariant deﬁned by Yang–Baxter operators. In §2 we show that the
Akutsu–Deguchi–Ohtsuki invariant coincides with the colored Jones polynomial
when the colors are all (N −1)/2 by showing that their representation becomes the
usual representation corresponding to the irreducible N-dimensional representation
of sl(2, C). In §3 we show that if we transform the ˇR-matrix used in the colored
Jones polynomial by a Vandermonde matrix then it has a form very similar to
Kashaev’s ˇR-matrix. In fact it is proved in §4 that these two ˇR-matrix diﬀer only
by a constant. We also conﬁrm the well-deﬁnedness of Kashaev’s invariant by using
this fact.
In the ﬁnal section we propose our ”dr¨om i Djursholm”. We use M. Gromov’s
simplicial volume for a knot to generalize Kashaev’s conjecture. Observing that
the simplicial volume is additive and unchanged by mutation, we conjecture that
Kashaev’s invariants (= specializations of the colored Jones polynomial = special-
izations of the Akutsu–Deguchi–Ohtsuki invariant) determine the simplicial volume.
If our dream comes true, then we can show that a knot is trivial if and only if all
of its Vassiliev invariants are trivial.
Acknowledgments. Most of this work was done during the authors were visiting
the Mittag-Leﬄer Institute, Djursholm. We thank the Institute and the staﬀfor
their hospitality.
We are also grateful to D. Bar-Natan, E. Date, T. Deguchi,
N. Fukushima, T. K¨arki, R. Kashaev, T. Le, R. Lickorish, M. Okamoto, M. Sakuma
and A. Vaintrob for their helpful comments. Thanks are also due to the subscribers
to the mailing list ‘knot’ (http://w3.to/oto/) run by M. Ozawa. Finally we thank
Maple V (a product of Waterloo Maple Inc.), without the help of this software the
work could have never been carried out. In fact we used it to check Proposition 4.2
up to N = 12 and to ﬁnd p in Theorem 2.1. We also used it for the step-by-step
conﬁrmation of the proof of Proposition 4.2.
