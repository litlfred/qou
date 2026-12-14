---
doc_id: arxiv-hep-th-0002245v3
doc_title: "arXiv:hep-th/0002245v3 13 Nov 2000"
section_id: sec-057-94-length-of-chains-and-structure-of-hsd
section_title: "Length of chains and structure of H(s|d)"
section_number: 9.4
pages: 74-76
source_pdf: 0002245v3.pdf
source_sha256: 5ee9e6cfdd557a06
toc_source: inferred
---
By following the above procedure, one can construct a basis o f H(s) which displays
explicitly the lift structure and the obstructions.
Theorem 9.1 If H p(d, Ω) = δp
0R for p = 0,...,n − 1 and the equations of motions
are consistent, there exists a basis
{[1], [h0
ir], [ˆhir ], [e0
αs]} (9.9)
of H(s) such that the representatives fulﬁll
shr+1
ir +dhr
ir = ˆhir,
shr
ir +dhr−1
ir = 0,
... (9.10)
sh1
ir +dh0
ir = 0,
sh0
ir = 0
and
form degree es
αs =n,
ses
αs +des−1
αs = 0,
... (9.11)
se1
αs +de0
αs = 0,
se0
αs = 0,
for some forms hq
ir , q = 1,...,r + 1 and ep
αs, p = 1,...,s . Here, [a] denotes the class
of the s-cocyclea in H(s).
We recall that a set {fA} of s-cocycles is such that the set {[fA]} forms a basis
of H(s) if and only if the following two properties hold: (i) any s-cocycle is a linear
combination of the fA’s, up to an s-exact term; and (ii) if λAfA = sg, then the
coeﬃcients λA all vanish.
The elements of the basis (9.9) have the following propertie s: The h0
ir can be
liftedr times, until one hits an obstruction given by ˆhir . By contrast, the e0
αs can be
lifted up to maximum degree without meeting any obstruction . We stress that the
superscripts of hq
ir andep
αs in the above theorem do not indicate the form-degree but
the increase of the form-degree relative to h0
ir and e0
αs respectively. The form-degree
of h0
ir is not determined by the above formulae except that it is smal ler than n −r.
e0
αs has form-degree n −s.
We shall directly construct bases with such properties in th e Yang-Mills setting,
for various (sub)algebras fulﬁlling (9.1), thereby provin g explicitly their existence in
the concrete cases relevant for our purposes. The proof of th e theorem in the general
case is given in appendix 9.A following [142]. We refer the in terested reader to the
pioneering work of [96, 97, 98] for a proof involving more pow erful homological tools
(“exact couples”).
For a basis of H(s) with the above properties, the eqs (9.10) provide optimum
lifts of the h0
ir . The ˆhir represent true obstructions; by using the ambiguities in th e
successive lifts of h0
ir , one cannot lift h0
ir more than r times. This is seen by using
a recursive argument. It is clear that the h0
i0 cannot be lifted at all since the ˆhi0
are independent in H(s). Consider next h0
i1 and the corresponding chain, sh0
i1 = 0,
dh0
i1 +sh1
i1 = 0, dh1
i1 +sh2
i1 = ˆhi1. Suppose that the linear combination αi1h0
i1 could
be lifted more than once, which would occur if and only if αi1ˆhi1 was the obstruction
to the single lift of an s-cocycle, i.e., αi1ˆhi1 =da +sb, sa = 0. Since (9.9) provides a
basis ofH(s), one could expand a in terms of {1,h 0
ir, ˆhir,e 0
αs} (up to an s-exact term),
a = αi0h0
i0 + · · ·. Computing da using (9.10) and (9.11), and inserting the resulting
expression into ˆhi1 =da +sb, one gets ˆhi1 =αi0ˆhi0 +s(·), leading to a contradiction
since the ˆhi1 and ˆhi0 are independent in cohomology. The argument can be repeated
in the same way for bottoms leading to longer lifts and is left to the reader.
It follows from this analysis that the h0
ir are s-cocycles that are non-trivial in
H(s|d) - while, of course, the ˆhir are trivial. In fact, the advantage of a basis of the
type of (9.9) for H(s) is that it gives immediately the cohomology of H(s|d).
Theorem 9.2 If {[1], [h0
ir], [ˆhir ], [e0
αs]} is a basis of H(s) with the properties of theo-
rem 9.1, then an associated basis of H(s|d) is given by
{[1], [hq
ir ], [ep
αs] : q = 0,...,r, p = 0,...,s } (9.12)
where in this last list, [ ] denotes the class in H(s|d).
Proof: The proof is given in the appendix 9.B.
The theorem shows in particular that the e0
αs, just like the h0
ir , are non trivial
s-cocycles that remain non trivial in H(s|d). This property holds even though they
can be lifted all the way to maximum form-degree n (while the lifts of the h0
ir are
obstructed before). The basis of H(s|d) is given by the non trivial bottoms h0
ir , e0
αs
and all the terms in the descent above them (up to the obstruct ions in the case of
h0
ir ).
