---
doc_id: arxiv-0704.1503v2
doc_title: "A Diagrammatic Category for the Representation Theory of Uq(sln)"
section_id: sec-011-the-quantum-groups-uqsln
section_title: "The quantum groups Uq(sln)"
section_number: null
pages: 23-23
source_pdf: arxiv-0704.1503v2.pdf
source_sha256: 47347b0245fb35c7
toc_source: outline
---
The quantum groups Uq(sln)
We now recall the q-deformation of the Hopf algebra U(sln).
Unfortunately we can’t
straightforwardly recover U(sln) by setting q = 1, but we will see in §3.3 that this is the
case at the level of representation theory.
Let A = Q(q) be the ﬁeld of rational functions in an indeterminate q, with co-
efﬁcients in Q. The quantum group Uq(sln) is a Hopf algebra over A, generated as an
associative algebra by symbols X+
i , X−
i , Ki and K−1
i
, for i = 1, . . . , n −1, subject to the
relations
KiK−1
i
= 1 = K−1
i
Ki
KiKj = KjKi
KiX±
j = q±(i,j)X±
j Ki
where (i, j) =





2
if i = j,
−1
if |i −j| = 1, or
0
if |i −j| ≥2
X+
i X−
j −X−
j X+
i = δij
Ki −K−1
i
q −q−1
X±
i X±
j = X±
j X±
i
when |i −j| ≥2
and the quantum Serre relations
X±
i
2X±
j −[2]q X±
i X±
j X±
i + X±
j X±
i
2 = 0
when |i −j| = 1.
The Hopf algebra structure is given by the following formulas for the comultiplication ∆,
counit ε and antipode S.
∆(Ki) = Ki ⊗Ki,
∆(X+
i ) = X+
i ⊗Ki + 1 ⊗X+
i ,
∆(X−
i ) = X−
i ⊗1 + K−1
i
⊗X−
i ,
ε(Ki) = 1
ε(X±
i ) = 0,
S(Ki) = K−1
i
S(X+
i ) = −X+
i K−1
i
S(Xi
i) = −KiX−
i .
(See, for example, [4, §9.1] for veriﬁcation that these do indeed ﬁt together to form a Hopf
algebra.) There are Hopf subalgebras Uq(sln)±, leaving out the generators X∓
i .
