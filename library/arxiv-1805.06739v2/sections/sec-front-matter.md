---
doc_id: arxiv-1805.06739v2
doc_title: "Octonions, exceptional Jordan algebra, and the role of the group F4 in particle physics 1"
section_id: sec-front-matter
section_title: "Front matter"
section_number: null
pages: 1-3
source_pdf: arxiv-1805.06739v2.pdf
source_sha256: 7201a60bfd1117dc
toc_source: outline
---
Octonions, exceptional Jordan algebra, and the
role of the group F4 in particle physics1
Ivan Todorov and Svetla Drenska
Institute for Nuclear Research and Nuclear Energy
Bulgarian Academy of Sciences
Tsarigradsko Chaussee 72, BG-1784 Soﬁa, Bulgaria
e-mail: ivbortodorov@gmail.com,
sdren@abv.bg
Abstract
Normed division rings are reviewed in the more general framework
of composition algebras that include the split (indeﬁnite metric) case.
The Jordan - von Neumann - Wigner classiﬁcation of ﬁnite euclidean
Jordan algebras is outlined with special attention to the 27 dimensional
exceptional Jordan algebra J . The automorphism group F4 of J and
its maximal Borel - de Siebenthal subgroups SU(3)×SU(3)
Z3
and Spin(9)
are studied in detail and applied to the classiﬁcation of fundamental
fermions and gauge bosons. Their intersection in F4 is demonstrated
to coincide with the gauge group of the Standard Model of particle
physics. The ﬁrst generation’s fundamental fermions form a basis of
primitive idempotents in the euclidean extension of the Jordan subal-
gebra J8
2 of J .
Keywords: Automorphism groups, Cliﬀord algebras, Exceptional Jordan
algebra, Octonions, Standard Model.
1Extended version of lectures presented by I.T. at the Institute for Nuclear Research
and Nuclear Energy during the spring of 2017 (see [TD17]) and in May 2018 (published
in: Adv. Appl. Cliﬀord Alg. 28 (2018) 82).
arXiv:1805.06739v2  [hep-th]  27 Sep 2018
Contents
1
Composition and Cliﬀord algebras
2
1.1
Normed alternative algebras ([R08] Sect.1) . . . . . . . . . . .
2
1.2
Relation to Cliﬀord algebras. Classiﬁcation.
. . . . . . . . . .
6
1.3
Historical note . . . . . . . . . . . . . . . . . . . . . . . . . . .
8
2
Octonions. Isometries and automorphisms
10
2.1
Eight dimensional alternative algebras
. . . . . . . . . . . . .
10
2.2
Isometry group of the (split) octonions. Triality . . . . . . . .
12
2.3
Automorphism group G2 of the octonions. . . . . . . . . . . .
16
2.4
Roots and weights of g2 ⊂B3 ⊂D4 . . . . . . . . . . . . . . .
18
3
Jordan algrbras and related groups
21
3.1
Classiﬁcation of ﬁnite dimensional Jordan algebras
. . . . . .
21
3.2
The Tits-Kantor-Koecher (TKK) construction . . . . . . . . .
24
3.3
Automorphism groups of the exceptional Jordan
algebras H3(O(s)) and their maximal subgroups
. . . . . . . .
26
4
F4 as a grand uniﬁed symmetry
of the standard model
30
4.1
The Jordan subalgebra JSpin9 of H3(O) . . . . . . . . . . . .
30
4.2
The representation 26 of F4 . . . . . . . . . . . . . . . . . . .
34
4.3
The symmetry group of the standard model
. . . . . . . . . .
37
5
Extended euclidean Jordan algebra; the 32 primitive idem-
potents of the fermion states
38
5.1
Euclidean extension of J8
2. Fermion Fock space . . . . . . . . .
39
5.2
Fermion state space in terms of primitive
idempotents . . . . . . . . . . . . . . . . . . . . . . . . . . . .
40
5.3
Nonabelian superselection sectors . . . . . . . . . . . . . . . .
41
6
Concluding remarks
43
References
48
1
Introduction
Division and Cliﬀord algebras were introduced in 19th century with an eye
for applications in geometry and physics (for a historical survey see the last
chapter of [L]). Pascual Jordan introduced and studied his algebras in the
1930’s in order to describe observables in quantum mechanics (for "a taste of
Jordan algebras" see [McC] along with the original paper [JvNW]). Yet, the
ﬁrst serious applications of these somewhat exotic structures appeared (in
mid-twentieth century) in pure mathematics: in the theory of exceptional
Lie groups and symmetric spaces (cf. [F] as well as the later surveys [A,
K, BS, R08]), in topology [ABS].
For an entertaining review on division
algebras and quantum theory - see [B12]. Possible applications to particle
physics were ﬁrst advocated by Feza G¨ursey and his students in the 1970’s -
see his lecture and his posthumous book (with C.-H.Tze) [G] and references
therein).
They continue in various guises to attract attention until these
days, never becoming a mainstream activity. The present lectures are meant
as a background for the ongoing work [DV, TD, D-V.T] centered on the
exceptional 27 dimensional Jordan algebra J = H3(O). In Chapter 4 we
elaborate on a possible application of the automorphism group F4 of J = J8
3
as a novel "grand uniﬁed symmetry" of the Standard Model. In Chapter 5
we apply the notion of extended special euclidean Jordan algebra of [D-V.T]
to the spin factor J8
2 and put forward a fermion Fock space construction,
inspired by [F18], of the ﬁrst generation of leptons and quarks. Although
such a proposal of an "exceptional ﬁnite quantum geometry" is still tentative,
we feel that it is worth pursuing.2 In any case, the mathematical background
which is the main subject of these notes is sound and beautiful - and deserves
to be known by particle theorists.
