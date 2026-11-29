---
doc_id: arxiv-0804.4214v1
doc_title: "On the idempotents of Hecke algebras"
section_id: sec-003-the-ocneanumarkov-trace-of-the-idempotents
section_title: "The Ocneanu–Markov trace of the idempotents"
section_number: null
pages: 8-11
source_pdf: 0804.4214v1.pdf
source_sha256: 7cb1fc06c21ca290
toc_source: outline
doc_brief: "On the idempotents of Hecke algebras — We give a new construction of primitive idempotents of the Hecke algebras asso- ciated with the symmetric groups."
---
The Ocneanu–Markov trace of the idempotents
The purpose of this section is to calculate the Ocneanu–Markov trace of the idempotents
ET which turns out to be related to the normalization factor f(λ) deﬁned in (19).
Deﬁnition 4.1. For any given standard tableau T with n cells, its quantum dimension
is deﬁned as
qdim T = Trn(ET ) ,
(26)
where Trn : Hn →C is the Ocneanu–Markov trace; see e.g. [7].
The Ocneanu–Markov trace Trn can be deﬁned as the composition of the maps
Trn = Tr1Tr2 . . . Trn.
The linear maps Trm+1 : Hm+1 →Hm from the Hecke algebra Hm+1 to its natural subal-
gebra Hm are determined by the following properties, where Q ∈C is a ﬁxed parameter,
while X, Y ∈Hm and Z ∈Hm+1:
Trm+1(XZY ) = XTrm+1(Z)Y,
Trm+1(X) = QX,
Trm+1(T ±1
m XT ∓1
m ) = Trm(X),
Trm+1(Tm) = 1,
(27)
TrmTrm+1(TmZ) = TrmTrm+1(ZTm).
Our calculation of (26) is based on the approach of [6]. The following statement can
be found in that paper.
Proposition 4.2. Consider the rational function in u with values in the Hecke algebra
Hm which is deﬁned by
Zm+1(u) = Trm+1 (u −ym+1)−1 ,
ym+1 ∈Hm+1,
where Hm is regarded as a subalgebra of Hm+1. Then,
Zm+1(u) = l Q + u −1
t u(u −1)
 m
Y
k=1
(u −yk)2
(u −q2yk)(u −q−2yk) −(1 −l Q)(u −1)
l Q + u −1
!
,
(28)
where l = q −q−1.
Proof. ¿From the deﬁnition of the Jucys-Murphy elements (2) we deduce the identity
1
u −ym+1
= Tm
1
u −ym
T −1
m +
1
u −ym

T −1
m +
lu
(u −ym+1)

lym
(u −ym).
(29)
Applying the map Trm+1 to both sides of (29) and using (27) we get
(u −q2ym)(u −q−2ym)
(u −ym)2
Zm+1(u) = Zm(u) + l(1 −Ql)ym
(u −ym)2 .
For all k = 1, . . . , m + 1 introduce the function ¯Zk(u) by
Zk(u) = ¯Zk(u) + (Q −l−1)u−1.
This gives the relation
¯Zm+1(u) =
(u −ym)2
(u −q2ym)(u −q−2ym)
¯Zm(u).
Solving this recurrence relation with the initial condition
¯Z1(u) = Tr1(u −y1)−1 −(Q −l−1)u−1 = t Q + u −1
t u(u −1) ,
we come to (28).
The normalization factor f(λ) deﬁned in (19) and the quantum dimension (26) turn
out to be related as shown in the following proposition. As before, we let λ be a partition
of n, and T a standard λ-tableau.
Proposition 4.3. We have the relation
f(λ) = qdim T
n
Y
k=1
σk

Q + σk −1
q −q−1
−1
.
Proof. Using (14) and (15) we get
Trn(ET ) = TrnET (u)

u=σn = EU (u −σn)Trn(u −yn)−1

u=σn.
Using equations (28) and taking into account (12) we obtain
Trn(ET ) = 1
σn

Q + σn −1
l

EU
× u −σn
u −1
 n−1
Y
k=1
(u −σk)2
(u −q2σk)(u −q−2σk) −(u −1)
1 −lQ
lQ + u −1
! 

u=σn
=
= 1
σn

Q + σn −1
l

EUFn(σn).
Applying the maps Trk consequently, we ﬁnally obtain
qdim T = Trn(ET ) = Tr1Tr2 . . . Trn(ET ) =
n
Y
m=1
1
σm

Q + σm −1
l

Fm(σm).
The statement now follows from Lemma 3.2.
The following corollary is immediate from Proposition 4.3.
Corollary 4.4. The Ocneanu–Markov trace Trn(ET ) of the idempotent ET depends only
on the shape λ of T and does not depend on T .
Acknowledgements
The work of the ﬁrst author was partially supported by the RFBR grant No. 08-
01-00392-a. The second author gratefully acknowledges the support of the Australian
Research Council.
References
[1] I.V. Cherednik, On special bases of irreducible ﬁnite-dimensional representations of
the degenerate aﬃne Hecke algebra, Funct. Analysis Appl. 20 (1986), 87–89.
[2] I.V. Cherednik, A new interpretation of Gelfand–Tzetlin bases, Duke Math. J. 54
(1987), 563–577.
[3] R. Dipper and G. James, Blocks and idempotents of Hecke algebras of general linear
groups, Proc. London Math. Soc. 54 (1987), 57–82.
[4] J. Grime, The hook fusion procedure for Hecke algebras, J. Alg. 309 (2007), 744–759.
[5] A.P. Isaev, Quantum groups and Yang-Baxter equations, preprint MPIM (Bonn),
MPI 2004-132 (2004), http://www.mpim-bonn.mpg.de/html/preprints/preprints.html.
[6] A.P. Isaev and O.V. Ogievetsky, On representations of Hecke algebras, Czechoslovak
J. Phys. 55 (2005), 1433–1441.
[7] V.F.R. Jones, Hecke algebra representations of braid groups and link polynomials,
Ann. of Math. 126 (1987), 335–388.
[8] A. Jucys, On the Young operators of the symmetric group, Lietuvos Fizikos Rinkinys
6 (1966), 163–180.
[9] A. Jucys, Factorization of Young projection operators for the symmetric group, Li-
etuvos Fizikos Rinkinys 11 (1971), 5–10.
[10] A.I. Molev, On the fusion procedure for the symmetric group, Reports on Math. Phys.
61 (2008), to appear; arXiv:math/0612207.
[11] A. Molev, Yangians and classical Lie algebras, Mathematical Surveys and Mono-
graphs, 143. American Mathematical Society, Providence, RI, 2007.
[12] G.E. Murphy, The idempotents of the symmetric group and Nakayama’s conjecture,
J. Algebra 81 (1983), 258–265.
[13] M. Nazarov, Yangians and Capelli identities, in: “Kirillov’s Seminar on Represen-
tation Theory” (G. I. Olshanski, Ed.), Amer. Math. Soc. Transl. 181, Amer. Math.
Soc., Providence, RI, 1998, pp. 139–163.
[14] M. Nazarov, A mixed hook-length formula for aﬃne Hecke algebras, European J.
Combin. 25 (2004), 1345–1376.
