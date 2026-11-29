---
doc_id: arxiv-2509.02365v3
doc_title: "A quantization of the SL 2 ( C ) Chern-Simons invariant of tangle exteriors"
section_id: sec-046-the-r₁ᶠʳ-move
section_title: "The R₁ᶠʳ move"
section_number: null
pages: 68-75
source_pdf: 2509.02365v3.pdf
source_sha256: a6ec49b1d8cc3b2e
toc_source: outline
doc_brief: "A quantization of the SL 2 ( C ) Chern-Simons invariant of tangle exteriors — We deﬁne a sequence of invariants Zψ N of tangles with ﬂat sl2 connections (i.e."
---
1 move
To show that Zψ
N

Rfr
1

is the identity we compute the left and right hand positive twists and
conﬁrm that they have the same value.
Lemma 9.4. For any log-meridian µ,
(9.4)
Zψ
N


(g, [v], µ)
u


= ωµ(µ+1−N) idZψ
N(g,[v],µ)
⌟
Proof. The crossing is always pinched and represents an endomorphism of an absolutely simple
object, so the relevant variable assignment for the state-sum is
β
β
β + µ + n
β + µ + n + 1 −N
where we sum n from 0 to N −1 . The matrix coeﬃcients of the braiding are computed in
Theorem 7.1 for general pinched crossings. Here we can directly take the limit of equation (5.14)
to get
1
N
N−1
X
n=0
φ(0) φ(N −1)
eφ(n) φ(N −1 −n)ωµ(1−N+2n+2µ)−µ2
= ωµ(1−N+µ)
N
N−1
X
n=0
φ(0) φ(N −1)
φ(N −1 + n) φ(N −1 −n)ωn(2µ+1)
Since φ(N)−1 = 0 the summand vanishes unless n = 0 and the state-sum is
ωµ(1−N+µ)
N
φ(0) φ(N −1)
φ(N −1) φ(N −1) = ωµ(1−N+µ)
N
(1 −ω) · · · (1 −ωN−1) = ωµ(1−N+µ).
The computation for the left-hand twist is essentially identical: now the variable assignment is
β
β
β + µ + n
β + µ + n + N −1
and one can similarly show that only the n = 0 term contributes ωµ(1−N+µ).
A. Dilogarithms
Here we set conventions on classical and quantum dilogarithms and state some known properties
used in the main text. Recall that N ≥2 is an integer and
ω := exp(2πi/N) and ωx := exp(2πix/N) for x ∈C.
A. Dilogarithms
68
[FKV01] L. D. Faddeev, R. M. Kashaev, and A. Y.
Volkov, “Strongly coupled quantum discrete Li-
ouville theory. I: Algebraic approach and dual-
ity”. arXiv doi
To deﬁne the complex logarithm we take a branch cut along the negative real axis and choose
Im log ∈(−π, π].
The dilogarithm is the analytic function C \ [1, ∞) →C deﬁned by
Li2(z) = −
Z z
0
log(1 −t)
t
dt
Zagier [Zag07] gives an overview of its properties. To deal with the branch cut, deﬁne
(A.1)
λ(ζ) := Li2(e2πiζ)
2πi
+ ζ log(1 −e2πiζ)
It satisﬁes the recurrence
exp λ(ζ + k) = (1 −e2πiζ)k exp λ(ζ)
(A.2)
Lemma A.1. exp λ is a meromorphic function on C with zeros at positive integers and poles at
negative integers.
⌟
Proof. Li2(z) and log(1 −z) both have branch cuts along [1, ∞), which give potential discontinu-
ities of eλ(ζ) along the sets k −i[0, ∞), k ∈Z. Near one of these cuts
eλ(ζ) = exp
Li2(z) + [log(z) + 2πik] log(1 −z)
2πi

where z = e2πiζ. Viewing things in the z-plane, when z crosses the branch cut from above to
below Li2(z)/2πi picks up a factor of −log z and [log z + 2πiz] log(1 −z) picks up a factor
of log z + 2πik. In total λ(ζ) jumps by 2πik so eλ(ζ) is continuous across the branch cuts. In
particular it is continuous in a neighborhood of 0, with ﬁnite value
eλ(0) = eLi2(1)/2πi = eπi/12.
so it is holomorphic near 0. The claim about poles and zeros follows from (A.2).
This lift of Li2 is slightly diﬀerent than the one used by Neumann [Neu04, Proposition 2.5].
We discuss the relationship further in Section 4.3
Just as Iψ is deﬁned using λ the quantum invariant Zψ
N is built with a closely related function
called a quantum dilogarithm. For z ∈C with | Re z −N−1
2N | < 1 + 1
N , deﬁne
ϕN(z) :=
Z
R+iϵ
exp w[2z −1 + 1/N]
4 sinh(w) sinh(w/N)
dw
w
and set
φ(ζ) = φN(ζ) := eϕN(ζ/N)
It is a version of Faddeev’s noncompact quantum dilogarithm [FKV01, Section 6]
(A.3)
Φb(z) := exp
Z
R+iϵ
exp(−2izw)
4 sinh(wb) sinh(w/b)
dw
w
with
(A.4)
φN(ζ) = Φ√
N
 
i ζ
√
N
+
i
2
√
N
−i
√
N
2
!
A. Dilogarithms
69
[GK15] S. Garoufalidis and R. Kashaev, “Evalua-
tion of state integrals at rational points”. arXiv
doi
In particular φ satisﬁes the recurrence relation
(A.5)
φ(ζ + k) = φ(ζ) (1 −ωζ+1)−1(1 −ωζ+2)−1 · · · (1 −ωζ+k)−1 = φ(ζ) w(ζ|k)
where
w(ζ|k) :=
ωζ+1; ω
−1
k
= (1 −ωζ+1)−1(1 −ωζ+2)−1 · · · (1 −ωζ+k)−1
is a version of the q-Pochammer symbol
(A.6)
(a; q)k :=





(1 −a)(1 −aq) · · · (1 −aqk−1)
k > 0
1
k = 0

(1 −aq−1) · · · (1 −aqk)
−1
k < 0
Equation (A.5) shows that φ can be analytically continued to a meromorphic function on C with
an essential singularity at inﬁnity. φ has zeros at negative integers and poles at positive integers
n ≥N. A special case of (A.5) gives the essential quasi-periodicity relation
(A.7)
φ(ζ + N) = φ(ζ) (1 −ωNζ)−1.
The function
(A.8)
D(ζ) =
N−1
Y
k=1
(1 −ωζ+k)k/N := exp
 
1
N
N−1
X
k=1
k log(1 −ωζ+k)
!
is also called a cyclic quantum dilogarithm, and is used by Baseilhac and Benedetti [BB04] in their
construction of geometric quantum invariants. It is closely related to φ but instead satisﬁes the
relation
D(ζ + k) = D(ζ) (1 −ωζ) · · · (1 −ωζ+k−1)(1 −ωNζ)−k/N
where the Nth root is computed using log. This introduces an overall Nth root indeterminacy to
the quantum invariants deﬁned in [BB04]. By a result [GK15, Theorem 1.9] of Garoufalidis and
Kashaev, D is related to φ by
(A.9) φ(ζ) = 1 −ωNζ
1 −ωζ e−λ(ζ)/N D(ζ)−1 = exp 1
N
"
−λ(ζ) +
N−1
X
k=1
(N −k) log(1 −ωζ+k)
#
where λ is the lifted classical dilogarithm (A.1). One interpretation of equation (A.9) is that Zψ
N is
the ratio of an invariant deﬁned in terms of D and the Nth root of Iψ. Both of these factors have a
power of ω indeterminacy which in some sense cancels in Zψ
N.
It is convenient to abbreviate
(A.10)
eφ(ζ) := φ(ζ + N −1) ω(N−1)ζ.
For example, the inversion relation [FKV01, equation (16)] can be written as
(A.11)
φ(ζ) eφ(−ζ) = ω−ζ(ζ+N−1)/2 exp πi
6 (3 −N −1/N)
and we can write a key summation identity in a simple form:
References
70
[KMS93] R. M. Kashaev, V. V. Mangazeev, and
Y. G. Stroganov, “Star-square and tetrahedron
equations in the Baxter-Bazhanov model”. doi
[GK23] S. Garoufalidis and R. Kashaev, “The
descendant colored Jones polynomials”. arXiv
doi
Lemma A.2. For n ∈Z,
(A.12)
N−1
X
k=0
φ(ζ + k)
eφ(ζ + n + k) = δN(n)N(1 −ωNζ)−n/N
where δN(k) = 1 if k ∈NZ and 0 otherwise.
⌟
Proof. Writing
φ(ζ + k)
eφ(ζ + n + k) =
1 −ωNζ
ω(N−1)(ζ+n)
φ(ζ + k)
φ(ζ + n + k −1)ωk
=
1 −ωNζ
ω(N−1)(ζ+n)
φ(ζ)
φ(ζ + n −1)
w(ζ|k)
w(ζ + n −1|k)
= ω−(N−1)(ζ+n) 1 −ωNζ
1 −ωζ+n
φ(ζ)
φ(ζ + n)
w(ζ|k)
w(ζ + n −1|k)
we see that
N−1
X
k=0
φ(ζ + k)
eφ(ζ + n + k) = ω−(N−1)(ζ+n) 1 −ωNζ
1 −ωζ+n
φ(ζ)
φ(ζ + n)f

ζ
ζ + n −1

1

in terms of the function f of [MR25, Appendix A.2] studied by Kashaev, Mangazeev, and Stroganov
[KMS93]. By [MR25, eq. A.23] (see also [GK23, eq. 40])
f

ζ
ζ + n −1

1

= N 1 −ωζ+n
1 −ωNζ
ω(N−1)(ζ+n)
w(ζ + n|{−n}N)
(ω){−n}N+N−1
(ω){n}N (ω)N−1
where {n}N is the element of {0, . . . , N −1} with n ≡{n}N
mod N and
(ω)k := (ω; ω)k = (1 −ω) · · · (1 −ωk).
Because (ω)k = 0 for k ≥N this vanishes unless n ∈NZ. The identity now follows from
φ(ζ + ℓN) = (1 −ωNζ)−ℓ.
References
[ADO92]
Yasuhiro Akutsu, Tetsuo Deguchi, and Tomotada Ohtsuki. “Invariants of colored links”.
In: Journal of Knot Theory and its Ramiﬁcations 1.2 (1992), pp. 161–184. issn: 0218-2165.
doi: 10.1142/S0218216592000094.
[BB04]
Stéphane Baseilhac and Riccardo Benedetti. “Quantum hyperbolic invariants of 3-
manifolds with PSL(2,C)-characters”. In: Topology 43.6 (Nov. 2004), pp. 1373–1423.
doi: 10.1016/j.top.2004.02.001. arXiv: math/0306280 [math.GT].
[BB07]
Stephane Baseilhac and Riccardo Benedetti. “Quantum hyperbolic geometry”. In: Alge-
braic & Geometric Topology 7 (2007), pp. 845–917. issn: 1472-2747. doi: 10.2140/agt.
2007.7.845. arXiv: math/0611504 [math.GT].
[BB11]
Stéphane Baseilhac and Riccardo Benedetti. “The Kashaev and quantum hyperbolic link
invariants”. In: J. Gökova Geom. Topol. GGT 5 (2011), pp. 31–85. issn: 1935-2565. arXiv:
1101.1851 [math.GT]. url: www.gokovagt.org/journal/2011/basebene.html.
References
71
[Bla+16]
Christian Blanchet, Francesco Costantino, Nathan Geer, and Bertrand Patureau-Mirand.
“Non-semi-simple TQFTs, Reidemeister torsion and Kashaev’s invariants”. In: Adv.
Math. 301 (2016), pp. 1–78. issn: 0001-8708. doi: 10.1016/j.aim.2016.06.003.
arXiv: 1404.7289 [math.GT].
[Bla+20]
Christian Blanchet, Nathan Geer, Bertrand Patureau-Mirand, and Nicolai Reshetikhin.
“Holonomy braidings, biquandles and quantum invariants of links with SL2(C) ﬂat
connections”. In: Selecta Mathematica 26.2 (Mar. 2020). doi: 10.1007/s00029-020-
0545-0. arXiv: 1806.02787v1 [math.GT].
[BW19]
Francis Bonahon and Helen Wong. “Representations of the Kauﬀman bracket skein
algebra III: closed surfaces and naturality”. In: Quantum Topology 10.2 (2019), pp. 325–
398. issn: 1663-487X. doi: 10.4171/QT/125. arXiv: 1505.01522 [math.GT].
[BWY21]
Francis Bonahon, Helen Wong, and Tian Yang. Asymptotics of quantum invariants of
surface diﬀeomorphisms I: conjecture and algebraic computations. Dec. 23, 2021. arXiv:
2112.12852 [math.GT].
[BWY22]
Francis Bonahon, Helen Wong, and Tian Yang. Asymptotics of quantum invariants
of surface diﬀeomorphisms II: The ﬁgure-eight knot complement. Mar. 11, 2022. arXiv:
2203.05730 [math.GT].
[Car+03]
J Scott Carter, Daneil Jelsovsky, Seiichi Kamada, Laurel Langford, and Masahico Saito.
“Quandle cohomology and state-sum invariants of knotted curves and surfaces”. In:
Transactions of the American Mathematical Society 355.10 (2003), pp. 3947–3989. arXiv:
math/9903135 [math.GT].
[CGP14]
Francesco Costantino, Nathan Geer, and Bertrand Patureau-Mirand. “Quantum invari-
ants of 3-manifolds via link surgery presentations and non-semi-simple categories”.
In: J. Topol. 7.4 (2014), pp. 1005–1053. issn: 1753-8416. doi: 10.1112/jtopol/jtu006.
arXiv: 1202.3553 [math.GT].
[Che+21]
Kai-Chieh Chen, Calvin McPhail-Snyder, Scott Morrison, and Noah Snyder. Kashaev–
Reshetikhin Invariants of Links. Aug. 14, 2021. arXiv: 2108.06561 [math.GT].
[DKP91]
Corrado De Concini, Victor G Kac, and C Procesi. “Representations of quantum groups
at roots of 1”. In: Modern quantum ﬁeld theory (Bombay, 1990) (1991), pp. 333–335.
[EM26]
Jørgen Ellegaard Andersen and Simone Marzioni. “The genus one complex quantum
Chern–Simons representation of the mapping class group”. In: Journal of Knot Theory
and Its Ramiﬁcations 35.02 (2026), p. 2340009. doi: 10.1142/S0218216523400096.
arXiv: 1608.06872 [math.QA].
[Eti+15]
Pavel Etingof, Shlomo Gelaki, Dmitri Nikshych, and Victor Ostrik. Tensor categories.
Vol. 205. Math. Surv. Monogr. Providence, RI: American Mathematical Society (AMS),
2015. isbn: 978-1-4704-2024-6. doi: 10.1090/surv/205.
[FKV01]
L. D. Faddeev, R. M. Kashaev, and A. Yu. Volkov. “Strongly coupled quantum discrete
Liouville theory. I: Algebraic approach and duality”. In: Commun. Math. Phys. 219.1
(2001), pp. 199–219. issn: 0010-3616. doi: 10.1007/s002200100412. arXiv: hep-
th/0006156.
[FR92]
Roger Fenn and Colin Rourke. “Racks and links in codimension two”. In: J. Knot Theory
Ramiﬁcations 1.4 (1992), pp. 343–406. issn: 0218-2165. doi: 10.1142/S0218216592000203.
References
72
[FT18]
Sergey Fomin and Dylan Thurston. Cluster algebras and triangulated surfaces. II: Lambda
lengths. Vol. 1223. Mem. Am. Math. Soc. Providence, RI: American Mathematical Society
(AMS), 2018. isbn: 978-1-4704-2967-6; 978-1-4704-4823-3. doi: 10.1090/memo/1223.
arXiv: 1210.5569 [math.GT].
[GK15]
Stavros Garoufalidis and Rinat Kashaev. “Evaluation of state integrals at rational
points”. In: Communications in Number Theory and Physics 9.3 (2015), pp. 549–582.
issn: 1931-4523. doi: 10.4310/CNTP.2015.v9.n3.a3. arXiv: 1411.6062 [math.GT].
[GK23]
Stavros Garoufalidis and Rinat Kashaev. “The descendant colored Jones polynomials”.
In: Pure Appl. Math. Q. 19.5 (2023), pp. 2307–2334. issn: 1558-8599. doi: 10.4310/
PAMQ.2023.v19.n5.a2. arXiv: 2108.07553 [math.GT].
[GM26]
Nathan Geer and Bertrand Patureau Mirand. “Quantum topology via modiﬁed traces”.
Forthcoming book, available from the authors on request. 2026.
[GP17]
Nathan Geer and Bertrand Patureau-Mirand. “The trace on projective representations
of quantum groups”. In: Letters in Mathematical Physics 108.1 (Oct. 2017), pp. 117–140.
doi: 10.1007/s11005-017-0993-4. arXiv: 1610.09129 [math.QA].
[GPT09]
Nathan Geer, Bertrand Patureau-Mirand, and Vladimir Turaev. “Modiﬁed quantum
dimensions and re-normalized link invariants”. In: Compositio Mathematica 145.1
(2009), pp. 196–212. issn: 0010-437X. doi: 10 . 1112 / S0010437X08003795. arXiv:
0711.4229 [math.QA].
[GS24]
Alexander Goncharov and Linhui Shen. Quantum geometry of moduli spaces of local
systems and representation theory. 2024. arXiv: 1904.10491 [math.RT].
[GTZ15]
Stavros Garoufalidis, Dylan P. Thurston, and Christian K. Zickert. “The complex volume
of SL(n, C)-representations of 3-manifolds”. In: Duke Mathematical Journal 164.11
(2015), pp. 2099–2160. issn: 0012-7094. doi: 10.1215/00127094- 3121185. arXiv:
1111.2828 [math.GT].
[GZ07]
Sebastian Goette and Christian K. Zickert. “The extended Bloch group and the Cheeger-
Chern-Simons class”. In: Geom. Topol. 11 (2007), pp. 1623–1635. issn: 1465-3060. doi:
10.2140/gt.2007.11.1623. arXiv: 0705.0500 [math.GT].
[IK14]
Ayumu Inoue and Yuichi Kabaya. “Quandle homology and complex volume”. In: Ge-
ometriae Dedicata 171 (2014), pp. 265–292. issn: 0046-5755. doi: 10.1007/s10711-
013-9898-2. arXiv: 1012.2923 [math.GT].
[Joh]
Theo Johnson-Freyd. Can distinct open knots correspond to the same closed knot? Math-
Overﬂow. Version 2013-05-17. url: https://mathoverflow.net/a/130902/113402
(visited on 05/01/2025).
[Kas95]
R. M. Kashaev. “A link invariant from quantum dilogarithm”. In: Modern Physics Letters
A 10.19 (1995), pp. 1409–1418. issn: 0217-7323. doi: 10.1142/S0217732395001526.
arXiv: q-alg/9504020.
[Kas97]
R. M. Kashaev. “The hyperbolic volume of knots from the quantum dilogarithm”.
In: Letters in Mathematical Physics 39.3 (1997), pp. 269–275. issn: 0377-9017. doi:
10.1023/A:1007364912784. arXiv: q-alg/9601025 [math.QA].
[KK93]
Paul Kirk and Eric Klassen. “Chern-Simons invariants of 3-manifolds decomposed
along tori and the circle bundle over the representation space of T 2”. In: Commu-
nications in Mathematical Physics 153.3 (1993), pp. 521–557. issn: 0010-3616. doi:
10.1007/BF02096952.
References
73
[KKY18]
Hyuk Kim, Seonhwa Kim, and Seokbeom Yoon. “Octahedral developing of knot com-
plement I: Pseudo-hyperbolic structure”. In: Geometriae Dedicata 197.1 (Jan. 2018),
pp. 123–172. doi: 10.1007/s10711-018-0323-8. arXiv: 1612.02928 [math.GT].
[KMS93]
R. M. Kashaev, V. V. Mangazeev, and Yu. G. Stroganov. “Star-square and tetrahedron
equations in the Baxter-Bazhanov model”. In: International Journal of Modern Physics A
08.08 (Mar. 1993), pp. 1399–1409. doi: 10.1142/s0217751x93000588.
[KR04]
R. Kashaev and N. Reshetikhin. “Braiding for the quantum gl2 at roots of unity”. In:
Noncommutative Geometry and Representation Theory in Mathematical Physics. Oct. 6,
2004. doi: http : / / dx . doi . org / 10 . 1090 / conm / 391. arXiv: math / 0410182v1
[math.QA].
[KR05]
R. Kashaev and N. Reshetikhin. “Invariants of tangles with ﬂat connections in their
complements”. In: Graphs and Patterns in Mathematics and Theoretical Physics. American
Mathematical Society, 2005, pp. 151–172. doi: 10.1090/pspum/073/2131015. arXiv:
1008.1384 [math.QA].
[LV17]
Victoria Lebed and Leandro Vendramin. “Homology of left non-degenerate set-theoretic
solutions to the Yang-Baxter equation”. In: Adv. Math. 304 (2017), pp. 1219–1261. issn:
0001-8708. doi: 10.1016/j.aim.2016.09.024. arXiv: 1509.07067 [math.QA].
[Mar12]
Julien Marché. “Geometric interpretation of simplicial formulas for the Chern-Simons
invariant”. In: Algebraic & Geometric Topology 12.2 (2012), pp. 805–827. issn: 1472-2747.
doi: 10.2140/agt.2012.12.805. arXiv: 1011.3139 [math.GT].
[McP21]
Calvin McPhail-Snyder. “SL2(C)-holonomy invariants of links”. PhD thesis. University
of California, Berkeley, 2021. arXiv: 2105.05030 [math.QA].
[McP22a]
Calvin McPhail-Snyder. “Holonomy invariants of links and nonabelian Reidemeister
torsion”. In: Quantum Topology 13.1 (Mar. 2022), pp. 55–135. doi: 10.4171/qt/160.
arXiv: 2005.01133v3 [math.QA].
[McP22b]
Calvin McPhail-Snyder. Hyperbolic structures on link complements, octahedral decompo-
sitions, and quantum sl2. 2022. arXiv: 2203.06042v3 [math.GT].
[McP25]
Calvin McPhail-Snyder. “Octahedral coordinates from the Wirtinger presentation”.
In: Geom. Dedicata 219.4 (May 2025). doi: 10.1007/s10711-025-01012-7. arXiv:
2404.19155 [math.GT].
[McP26]
Calvin McPhail-Snyder. State integrals for the quantized SL2(C) Chern-Simons invariant.
2026. arXiv: 2601.05136 [math.GT].
[MM01]
Hitoshi Murakami and Jun Murakami. “The colored Jones polynomials and the simpli-
cial volume of a knot”. In: Acta Mathematica 186.1 (2001), pp. 85–104. doi: 10.1007/
bf02392716. arXiv: math/9905075 [math.GT].
[MR25]
Calvin McPhail-Snyder and Nicolai Reshetikhin. The holonomy braiding for Uξ(sl2) in
terms of geometric quantum dilogarithms. Sept. 2025. arXiv: 2509.02354v2 [math.QA].
[Mur+02]
Hitoshi Murakami, Jun Murakami, Miyuki Okamoto, Toshie Takata, and Yoshiyuki
Yokota. “Kashaev’s conjecture and the Chern-Simons invariants of knots and links”. In:
Exp. Math. 11.3 (2002), pp. 427–435. issn: 1058-6458. doi: 10.1080/10586458.2002.
10504485. arXiv: math/0203119 [math.GT].
[Neu04]
Walter D. Neumann. “Extended Bloch group and the Cheeger-Chern-Simons class”. In:
Geometry & Topology 8 (2004), pp. 413–474. issn: 1465-3060. doi: 10.2140/gt.2004.
8.413. arXiv: math/0307092 [math.GT].
References
74
[NZ85]
Walter D. Neumann and Don Zagier. “Volumes of hyperbolic three-manifolds”. In:
Topology 24 (1985), pp. 307–332. issn: 0040-9383. doi: 10.1016/0040- 9383(85)
90004-7.
[Oht02]
Tomotada Ohtsuki. Quantum invariants. A study of knots, 3-manifolds, and their sets.
Vol. 29. Ser. Knots Everything. Singapore: World Scientiﬁc, 2002. isbn: 981-02-4675-7.
[RT90]
N. Yu. Reshetikhin and V. G. Turaev. “Ribbon graphs and their invariants derived from
quantum groups”. In: Communications in Mathematical Physics 127.1 (1990), pp. 1–26.
issn: 0010-3616. doi: 10.1007/BF02096491.
[RT91]
N. Reshetikhin and V. G. Turaev. “Invariants of 3-manifolds via link polynomials
and quantum groups”. In: Inventiones Mathematicae 103.3 (1991), pp. 547–597. issn:
0020-9910. doi: 10.1007/BF01239527.
[Sut94]
Ruedi Suter. “Modules over Uq(sl2)”. In: Commun. Math. Phys 163 (1994), pp. 359–393.
doi: https://doi.org/10.1007/BF02102012.
[SV23]
Kürşat Sözer and Alexis Virelizier. “Monoidal categories graded by crossed modules
and 3-dimensional HQFTs”. In: Adv. Math. 428 (2023). Id/No 109155, p. 94. issn:
0001-8708. doi: 10.1016/j.aim.2023.109155. arXiv: 2207.06534 [math.GT].
[Tur10]
Vladimir Turaev. Homotopy quantum ﬁeld theory. With appendices by Michael Müger and
Alexis Virelizier. Vol. 10. EMS Tracts Math. Zürich: European Mathematical Society
(EMS), 2010. isbn: 978-3-03719-086-9. doi: 10.4171/086.
[Yos85]
Tomoyoshi Yoshida. “The η-invariant of hyperbolic 3-manifolds”. In: 81 (1985), pp. 473–
514. issn: 0020-9910. doi: 10.1007/BF01388583.
[Zag07]
Don Zagier. “The dilogarithm function”. In: Frontiers in number theory, physics, and
geometry II. On conformal ﬁeld theories, discrete groups and renormalization. Papers from
the meeting, Les Houches, France, March 9–21, 2003. Berlin: Springer, 2007, pp. 3–65.
isbn: 978-3-540-30307-7. doi: 10 . 1007 / 978 - 3 - 540 - 30308 - 4 _ 1. url: https :
//people.mpim-bonn.mpg.de/zagier/files/doi/10.1007/978-3-540-30308-
4_1/fulltext.pdf.
[Zic16]
Christian K. Zickert. “Ptolemy coordinates, Dehn invariant and the A-polynomial”. In:
Mathematische Zeitschrift 283.1-2 (2016), pp. 515–537. issn: 0025-5874. doi: 10.1007/
s00209-015-1608-3. arXiv: 1405.0025 [math.GT].
