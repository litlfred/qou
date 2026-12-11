---
doc_id: arxiv-1404.1354v2
doc_title: "Principal minors and rhombus tilings"
section_id: sec-011-6-the-q-hermitian-case
section_title: "The q-Hermitian case"
section_number: 6
pages: 18-21
source_pdf: arxiv-1404.1354v2.pdf
source_sha256: 09a117f125bf8364
toc_source: outline
doc_brief: "Principal minors and rhombus tilings — The algebraic relations between the principal minors of a generic n× n matrix are somewhat mysterious, see e.g. [LS09]."
---
A q-Hermitian matrix is a matrix of quaternions which satisﬁes Mij = (Mji)∗, where ∗
denotes the quaternionic conjugate. The q-determinant of a q-Hermitian matrix is a real
number deﬁned by
qdetM =
∑
cycle decomps
(−1)c+ntrMC1trMC2... trMCk (14)
18
where the sum is over cycle decompositions of [ n] (disregarding order), c is the number of
cycles, and tr MC is the trace of the product of entries in cycle C (one-half the trace for
cycles of length 1 or 2).
For example when a,b,c are real,
qdet


a d e
d∗ b f
e∗ f∗ c

 =abc−aff∗−bee∗−cdd∗ + Tr(dfe∗).
Dyson [Dys70] showed that qdet M = Pf(Z ˜M), where Z is the block-diagonal matrix
with 2× 2 blocks
( 0 1
−1 0
)
and ˜M is the 2n× 2n matrix obtained from M by replacing each
entryMij =a +bi +cj +dk with the 2× 2 block
( a +ib c +id
−c +id a−ib
)
.
Aq-Hermitian matrix is positive deﬁnite if its leading minors are all positive; equivalently
if its eigenvalues are positive [Kas13].
Aq-Hermitian network is a network with face values in H; vertex values are real. In each
face with vertex values a,b,c,d the face value z satisﬁes zz∗ =ac +bd.
In the case of a H-valued Hermitian matrix, almost principal minors qdetMS∪{i}
S∪{j} can also
be deﬁned, as follows [Dys70]. Instead of summing over cycle decompositions as in (14),
one sums over decompositions of the indices into conﬁgurations forming a path from i to j
with the remaining indices formed into cycles. The contribution for a conﬁguration is the
product of traces over the cycles and the product of the quaternions along the path. With
this deﬁnition we can deﬁne as above a q-Hermitian network associated to a q-Hermitian
matrix (whereas for a general matrix over H no such deﬁnition can be made.)
Theorem 6.1. The Kashaev relation (7-10) holds when a1,a 2,a 3 are quaternions (and
a0,a 4,...,a 9 are real), for the given order of multiplication. Theorem 5.2, Propositions
5.4, 5.5 and Theorem 5.7 hold for q-Hermitian matrices.
Proof. The ﬁrst statement is a short check. This implies Lemma 5.3 via the same proof.
Theorem 5.2, Propositions 5.4 and 5.5 then follow. Sylvester’s criterion also holds for q-
Hermitian matrices, see [Ale03], and thus Theorem 5.7 holds as well.
Acknowledgements
We are grateful to an anonymous referee for prompting us to formulate Theorem 4.3 in
precise terminology from algebraic geometry. We are indebted to Bernd Sturmfels for con-
19
siderable help in carrying this out, and to Sergey Fomin and Frank Sottile for further useful
conversations.
References
[Ale03] S. Alesker. Non-commutative linear algebra and plurisubharmonic functions of
quaternionic variables. Bull. des Sciences Math. , 127:1–35, 2003.
[BB08] A. Berliner and R. Brualdi. A combinatorial proof of the Dodgson-M-uir identity.
Int.J. Inform. and System Sciences , 4:1–7, 2008.
[BR05] A. Borodin and E. Rains. Eynard-Mehta theorem, Schur process, and their Pfaﬃan
analogs. J. Stat. Phys. , 121:291–317, 2005.
[BS83] R. Brualdi and H. Schneider. Determinantal identities: Gauss, Schur, Cauchy,
Sylvester, Kronecker, Jacobi, Binet, Laplace, Muir and Cayley. Linear Alg. Appl.,
52–53:769–791, 1983.
[Ciu98] M. Ciucu. A complementation theorem for perfect matchings of graphs having a
cellular completion. J. Comb. Theory, ser. A , 81:34–68, 1998.
[CLO98] D. Cox, J. Little, and D. O’Shea. Using Algebraic Geometry, volume 185 of Grad-
uate Texts in Mathematics . Springer-Verlag, Berlin, 1998.
[Dod66] C. Dodgson. Condensation of determinants, being a new and brief method for
computing their arithmetical values. Proc. Royal Soc. London, 15:150–155, 1866.
[Dys70] F. Dyson. Correlations between the eigenvalues of a random matrix. Math. Phys.,
3:1191–1198, 1970.
[FZ02a] S. Fomin and A. Zelevinsky. Cluster algebras, I. J. Amer. Math. Soc. , 15:497–529,
2002.
[FZ02b] S. Fomin and A. Zelevinsky. The Laurent phenomenon. Adv. Appl. Math., 28:119–
144, 2002.
[HJ85] R. Horn and C. Johnson. Matrix Analysis. Cambridge University Press, Cambridge,
1985.
[HS07] O. Holtz and B. Sturmfels. Hyperdeterminental relations among symmetric prin-
cipal minors. J. Algebra, 316:634–638, 2007.
[Kas13] A. Kassel. Laplacians on graphs on surfaces and applications to statistical physics .
PhD thesis, Orsay, 2013.
20
[Ken93] R. Kenyon. Tiling a polygon with parallelograms. Algorithmica, 9:382–397, 1993.
[Ken09] R. Kenyon. Lectures on dimers. In Statistical Mechanics, IAS/Park City Math.
Ser., volume 16, pages 191–230. Amer. Math.Soc., Providence, RI, 2009.
[KP13] R. Kenyon and R. Pemantle. Double-dimers, the ising model and the hexahedron
recurrence. arXiv, 2013.
[LS09] S. Lin and B. Sturmfels. Polynomial relations among principal minors of a 4 × 4
matrix. J. Algebra, 322:4121–4131, 2009.
[Mui83] Muir. The law of extensible minors in determinants. Trans. Royal Soc. Edinburgh,
3:1–4, 1883.
[Oed11] L. Oeding. Set-theoretic deﬁning equaitons of the variety of principal minors of
symmetric matrices. Algebra and Number Theory, 5:75–109, 2011.
[Spe07] D. Speyer. Perfect matchings and the octahedron recurrence. J. Alg. Comb. ,
25:309–348, 2007.
[Stu08] B. Sturmfels. Open problems in algebraic statistics. 149:351–363, 2008.
21
