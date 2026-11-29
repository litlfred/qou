---
doc_id: arxiv-1405.0356v1
doc_title: "Introduction to 1 -summability and resurgence"
section_id: sec-044-37-the-bridge-equation-and-the-action-of-the-sym
section_title: "The Bridge Equation and the action of the symbolic Stokes automorphism"
section_number: 37
pages: 121-127
source_pdf: 1405.0356v1.pdf
source_sha256: 7b317d0f45080113
toc_source: outline
doc_brief: "Introduction to 1 -summability and resurgence — This text is about the mathematical use of certain divergent power series. The ﬁrst part is an introduction to 1-summability."
---
The Bridge Equation and the action of the symbolic Stokes
automorphism
37.1 Let us give ourselves a simple parabolic germ at ∞with vanishing resiter, f. So far, we
have only exploited the summability statement contained in Theorem 35.2 and we have see that
a deep information on the analytic conjugacy class of f is encoded by the discrepancy between
the Borel sums v+
∗and v−
∗, i.e. by the lifted horn maps. Let us now see how the analysis of this
discrepancy lends itself to alien calculus, i.e. to the study of the singularities in the Borel plane.
We ﬁrst use the operators ∆ω of Sections 28–30 with ω ∈2πiZ∗. They are derivations of the
algebra ˜
Rsimp
2πiZ, and they induce operators ∆ω :
˜
G simp
2πiZ →˜
Rsimp
2πiZ deﬁned by ∆ω(id + ˜ϕ) ≡∆ω ˜ϕ.
Theorem 37.1. There exists a sequence of complex numbers (Cω)ω∈2πiZ∗such that
∆ω˜u∗= Cω∂˜u∗,
∆ω˜v∗= −Cω e−ω(˜v∗−id)
(227)
for each ω ∈2πiZ∗.
Proof. Let us apply ∆ω to both sides of the conjugacy equation (213): by Theorem 32.2, since
∆ωf and ∆ωf0 vanish, we get
(∂f) ◦˜u∗· ∆ω˜u∗= (∆ω˜u∗) ◦f0
(we also used the fact that e−ω(f0−id) = 1, since ω ∈2πiZ∗). By applying ∂to (213), we also
get
(∂f) ◦˜u∗· ∂˜u∗= (∂˜u∗) ◦f0.
Since ∂˜u∗= 1 + O(z−2), this implies that the formal series ˜C :=
∆ω ˜u∗
∂˜u∗
∈C[[z−1]] satisﬁes
˜C = ˜C ◦f0. Writing ˜C ◦f0 −˜C = ∂˜C + 1
2!∂2 ˜C + · · · and reasoning on the valuation of ∂˜C, we
see that ˜C must be constant.
We have (∆ω˜u∗)◦˜v∗·∂˜v∗= ˜C(∂˜u∗)◦˜v∗·∂˜v∗= ˜C ∂(˜u∗◦˜v∗) = ˜C, hence Formula (207) yields
∆ω˜v = −˜C e−ω(˜v∗−id).
The ﬁrst equation in (227) is called “the Bridge Equation for simple parabolic germs”: like
Equation (203), it yields a bridge between ordinary diﬀerential calculus (here involving ∂) and
alien calculus (when dealing with the solution ˜u of the conjugacy equation (213)).
37.2 From the operators ∆ω we can go the operators ∆+
ω by means of formula (142) of Theo-
rem 29.1, according to which, if one sets Ω:= 2πiN∗or Ω:= −2πiN∗, then
∆+
ω =
X
s≥1
1
s!
X
ω1,...,ωs∈Ω
ω1+···+ωs=ω
∆ωs ◦· · · ◦∆ω2 ◦∆ω1
for ω ∈Ω.
(228)
We also deﬁne
∆−
ω :=
X
s≥1
(−1)s
s!
X
ω1,...,ωs∈Ω
ω1+···+ωs=ω
∆ωs ◦· · · ◦∆ω2 ◦∆ω1
for ω ∈Ω.
(229)
The latter family of operators is related to Exercise 29.1: they correspond to the homogeneous
components of exp(−∆
/ iR±) the same way the operators ∆+
ω correspond to the homogeneous
components of exp(∆
/ iR±)—see formulas (165)–(232).
121
Corollary 37.2. Let Ω:= 2πiN∗or Ω:= −2πiN∗. For each ω ∈Ω, deﬁne
S+
ω := −
X
s≥1
1
s!
X
ω1,...,ωs∈Ω
ω1+···+ωs=ω
Γω1,...,ωsCω1 · · · Cωs,
S−
ω :=
X
s≥1
(−1)s−1
s!
X
ω1,...,ωs∈Ω
ω1+···+ωs=ω
Γω1,...,ωsCω1 · · · Cωs
with Γω1 := 1 and Γω1,...,ωs := ω1(ω1 + ω2) · · · (ω1 + · · · + ωs−1). Then
∆+
ω ˜v∗= S+
ω e−ω(˜v∗−id),
∆−
ω ˜v∗= S−
ω e−ω(˜v∗−id).
(230)
Proof. Let ˜ϕ := ˜v∗−id, so that the second equation in (227) reads ∆ω ˜ϕ = −Cω e−ω ˜ϕ. By
repeated use of formula (186) of Theorem 30.9, we get ∆ω2∆ω1 ˜ϕ = ω1Cω1 e−ω1 ˜ϕ∆ω2 ˜ϕ =
−ω1Cω1Cω2 e−(ω1+ω2) ˜ϕ, ∆ω3∆ω2∆ω1 ˜ϕ = . . . , etc. The general formula is
∆ωs · · · ∆ω1 ˜ϕ = −Γω1,...,ωsCω1 · · · Cωs e−(ω1+···+ωs) ˜ϕ,
whence the conclusion follows with the help of (228)–(229).
In fact, in view of Remark 28.8, the above proof shows that, for every ω ∈2πiZ and
for every path γ which starts close to 0 and ends close to ω, there exists Sγ
ω ∈C such that
Aγ
ω ˜v∗= Sγ
ω e−ω(˜v∗−id).
37.3
We now wish to compute the action of the symbolic Stokes automorphism ∆
/ +
iR± on ˜v∗
and to describe the Stokes phenomenon in the spirit of Section 29.3, so as to recover the horn
maps of Section 36. We shall make use of the spaces
˜E± := ˜E(2πiZ, iR±) =
∧
M
ω∈±2πiN
e−ωz ˜
Rsimp
2πiZ
introduced in Section 29.4; since 2πiZ is an additive subgroup of C, these spaces are diﬀerential
algebras,
˜E+ = ˜
Rsimp
2πiZ[[e−2πiz]],
˜E−= ˜
Rsimp
2πiZ[[e2πiz]],
∂= d
dz ,
on which are deﬁned the directional alien derivation ∆
/ iR± and the symbolic Stokes automorphism
∆
/ +
iR± = exp(∆
/ iR±). According to Remark 29.6, both operators commute with the diﬀerential ∂.
So does the “inverse symbolic Stokes automorphism” ∆
/ −
iR± := exp(−∆
/ iR±).
We ﬁnd it convenient to modify slightly the notation for their homogeneous components:
from now on, we set
ω ∈2πiZ, m ∈Z,
˜ϕ ∈˜
Rsimp
2πiZ
=⇒



•∆ω(e−2πimz ˜ϕ) := e−(2πim+ω)z∆ω ˜ϕ,
•∆±
ω (e−2πimz ˜ϕ) := e−(2πim+ω)z∆±
ω ˜ϕ,
(231)
so that
∆
/ iR+ =
X
ω∈2πiN∗
•∆ω
on ˜E+,
∆
/ iR−=
X
ω∈−2πiN∗
•∆ω
on ˜E−,
∆
/ ±
iR+ = exp(±∆
/ iR+) = Id +
X
ω∈2πiN∗
•∆±
ω ,
∆
/ ±
iR−= exp(±∆
/ iR−) = Id +
X
ω∈−2πiN∗
•∆±
ω .
(232)
122
We may consider ˜v∗as an element of id + ˜
Rsimp
2πiZ ⊂id + ˜E±. We thus set
•∆ω id := 0 and
•∆±
ω id := 0 so that the previous operators induce
∆
/ iR+, ∆
/ +
iR+, ∆
/ −
iR+ : id + ˜E+ →˜E+,
∆
/ iR−, ∆
/ +
iR−, ∆
/ −
iR−: id + ˜E−→˜E−.
This way (227) yields
•∆ω˜v∗= −Cω e−ω˜v∗and (230) yields
•∆±
ω ˜v∗= S±
ω e−ω˜v∗, and we can write
∆
/ ±
iR+˜v∗= ˜v∗+
X
ω∈2πiN∗
S±
ω e−ω˜v∗,
∆
/ ±
iR−˜v∗= ˜v∗+
X
ω∈−2πiN∗
S±
ω e−ω˜v∗.
Theorem 37.3. We have
z +
X
ω∈2πiN∗
S+
ω e−ωz ≡hlow
∗
(z),
∆
/ +
iR+˜v∗= hlow
∗
◦˜v∗,
(233)
z +
X
ω∈2πiN∗
S−
ω e−ωz ≡(hlow
∗
)◦(−1)(z),
∆
/ −
iR+˜v∗= (hlow
∗
)◦(−1) ◦˜v∗,
(234)
z +
X
ω∈−2πiN∗
S+
ω e−ωz ≡(hup
∗)◦(−1)(z),
∆
/ +
iR−˜v∗= (hup
∗)◦(−1) ◦˜v∗,
(235)
z +
X
ω∈−2πiN∗
S−
ω e−ωz ≡hup
∗(z),
∆
/ −
iR−˜v∗= hup
∗◦˜v∗.
(236)
In particular the ´Ecalle-Voronin invariants (Am)m∈Z∗of Lemma 36.1 are given by
A−m = S−
−2πim,
Am = S+
2πim,
m ∈N∗.
(237)
Remark 37.4. The “exponential-like” formulas which deﬁne (S±
ω )ω∈2πiN∗from (Cω)ω∈2πiN∗in
Corollary 37.2 are clearly invertible, and similarly (Cω)ω∈−2πiN∗7→(S±
ω )ω∈2πiN∗is invertible. It
follows that the coeﬃcients Cω of the Bridge Equation (227) are analytic conjugacy invariants
too. However there is an important diﬀerence between the C’s and the S’s: Theorem 37.3
implies that there exists λ > 0 such that S±
2πim = O(eλ|m|), but there are in general no estimates
of the same kind for the coeﬃcients C2πim of the Bridge Equation.
Proof. Let I := (0, π) and θ := π
2 , so that I+ = (0, π
2 ) and I−= (π
2 , π) with the notations of
Section 29.3. Let us pick R > 0 large enough so that hlow is deﬁned by v+
∗◦(v−
∗)◦(−1) in V low
R,π/4
(cf. (223)).
For any m ∈N, we deduce from the relation ∆
/ +
iR+˜v∗= ˜v∗+ P
ω∈2πiN∗S+
ω e−ω˜v∗that
[∆
/ +
iR+˜v∗]m = ˜v∗+
m
X
j=0
S+
2πij e−2πij˜v∗
with notation 29.4.
Each term e−2πij˜v∗is 2πiZ-resurgent and 1-summable in the directions
of I±, with Borel sums S I±(e−2πij˜v∗) = e−2πijv±
∗, hence Theorem 29.5 implies that
z ∈V low
R,π/4
=⇒
v+
∗(z) = v−
∗(z) +
m
X
j=0
S+
2πij e−2πijv−
∗(z) + O(e−ρ|ℑm z|)
123
for any ρ ∈(2πm, 2π(m + 1)). It follows that
z ∈V low
R,π/4
=⇒
hlow
∗
(z) = z +
m
X
j=0
S+
2πij e−2πijz + O(e−ρ|ℑm z|)
for any ρ ∈(2πm, 2π(m + 1)), whence (233) follows.
Formula (234) is obtained by the same chain of reasoning, using a variant of Theorem 29.5
relating S −˜v∗and S +[∆
/ +
iR+˜v∗]m.
Formulas (235) and (236) are obtained the same way, using I+ := (−π, −π
2 ) and I−:=
(−π
2 , 0), but this time S I+˜v∗= v−
∗and S I−˜v∗= v+
∗.
37.4 We conclude by computing the action of the symbolic Stokes automorphism ∆
/ +
iR± on ˜u∗.
Deﬁnition 37.5. The derivation of ˜E±
DiR± := CiR±(z)∂,
where CiR±(z) =
X
ω∈±2πiN∗
Cωe−ωz,
is called the “formal Stokes vector ﬁeld” of f.
Such a derivation DiR± has a well-deﬁned exponential, for the same reason by which ∆
/ d had
one according to Theorem 29.2(iii): it increases homogeneity by at least one unit.
Lemma 37.6. For any ˜φ ∈˜
Rsimp
2πiZ,
exp
 CiR±(z)∂
˜φ = ˜φ ◦PiR±
with PiR±(z) := z +
X
ω∈±2πiN∗
S−
ω e−ωz
exp
 −CiR±(z)∂
˜φ = ˜φ ◦QiR±
with QiR±(z) := z +
X
ω∈±2πiN∗
S+
ω e−ωz.
Proof. Let Ω= 2πiN∗or Ω= −2πiN∗and, accordingly, C = CiR+ or C = CiR−, D = DiR+ or
D = DiR−. We have C = P Cω1 e−ω1z, DC = P(−ω1)Cω1Cω2 e−(ω1+ω2)z, D2C = . . . , etc. The
general formula is
Ds−1C = (−1)s−1
X
ω1,...,ωs∈Ω
Γω1,...,ωsCω1 · · · Cωs e−(ω1+···+ωs)z,
s ≥1.
We thus set, for every ω ∈Ω,
Sω(t) :=
X
s≥1
(−1)s−1ts
s!
X
ω1,...,ωs∈Ω
ω1+···+ωs=ω
Γω1,...,ωsCω1 · · · Cωs ∈C[t]
(observe that Sω(t) is a polynomial of degree ≤m if ω = ±2πim), so that Sω(1) = S−
ω and
Sω(−1) = S+
ω , and
Gt(z) :=
X
s≥1
ts
s!Ds−1C =
X
ω∈Ω
Sω(t) e−ωz ∈C[t][[e∓2πiz]].
We leave it to the reader to check by induction the combinatorial identity
Ds ˜φ =
X
n≥1, s1,...,sn≥1
s1+···+sn=s
s!
s1! · · · sn!n!(Ds1−1C) · · · (Dsn−1C)∂n ˜φ,
s ≥1
for any ˜φ ∈˜
Rsimp
2πiZ, whence exp(tD)˜φ = ˜φ + P
n≥1
1
n!(Gt)n∂˜φ = ˜φ ◦(id +Gt).
124
In view of Theorem 37.3, we get
Corollary 37.7.
exp
 CiR−(z)∂
˜φ = ˜φ ◦hup
∗,
exp
 −CiR+(z)∂
˜φ = ˜φ ◦hlow
∗
for every ˜φ ∈˜
Rsimp
2πiZ.
Since the Bridge Equation can be rephrased as
∆
/ iR± ˜u∗= CiR±∂˜u∗
and the operators ∆
/ iR± and DiR± commute, we obtain
Corollary 37.8.
exp(t∆
/ iR±)˜u∗= exp(tCiR±∂)˜u∗,
t ∈C.
In particular
∆
/ +
iR−˜u∗= ˜u∗◦hup
∗,
∆
/ −
iR−˜u∗= ˜u∗◦(hup
∗)◦(−1),
∆
/ +
iR+ ˜u∗= ˜u∗◦(hlow
∗
)◦(−1),
∆
/ −
iR+ ˜u∗= ˜u∗◦hlow
∗
.
Expanding the last equation, we get
ω ∈2πiN∗
=⇒
∆+
ω ˜u∗=
X
n≥1, ω1,...,ωn≥1
ω1+···+ωn=ω
1
n!S+
ω1 · · · S+
ωn∂n˜u∗.
We leave it to the reader to compute the formula for ∆+
ω ˜u∗when ω ∈2πiN∗, and the formulas
for ∆±
ω u∗when ω ∈−2πiN∗.
125
Acknowledgements. We are grateful to Mich`ele Loday-Richaud for her help with the pictures.
The research leading to these results has received funding from the European Comunity’s Sev-
enth Framework Program (FP7/2007–2013) under Grant Agreement n. 236346 and from the
French National Research Agency under the reference ANR-12-BS01-0017.
References
[Bar79]
E. J. Barbeau. Euler Subdues a Very Obstreperous Series. Amer. Math. Monthly 86,
5 (1979), 356–372.
[CNP93] B. Candelpergher, J.-C. Nosmas and F. Pham. Approche de la r´esurgence. Actualit´es
Math., Hermann, Paris, 1993.
[DeA09] V. De Angelis, Stirling’s series revisited. Amer. Math. Monthly 116, 9 (2009), 839–843.
[DS13a]
A. Dudko, D. Sauzin. The resurgent character of the Fatou coordinates of a simple
parabolic germ. Comptes rendus Math´ematique, Acad. Sci. Paris 352, No. 3 (2014),
255–261.
[DS13b] A. Dudko, D. Sauzin.
On the resurgent approach to ´Ecalle-Voronin’s invariants.
Preprint oai:hal.archives-ouvertes.fr:hal-00849401, 2013.
[Eca81]
J. ´Ecalle. Les fonctions r´esurgentes. Publ. Math. d’Orsay, Vol. 1: 81-05, Vol. 2: 81-06,
Vol. 3: 85-05, 1981, 1985.
[Eca84]
J. ´Ecalle. Cinq applications des fonctions r´esurgentes. Publ. Math. d’Orsay 84-62,
1984.
[Eca92]
J. ´Ecalle. Introduction aux fonctions analysables et preuve constructive de la conjecture
de Dulac. Actualit´es Math., Hermann, Paris, 1992.
[Eca93]
J. ´Ecalle.
Six lectures on Transseries, Analysable Functions and the Constructive
Proof of Dulac’s conjecture. D.Schlomiuk (ed.), Bifurcations and Periodic Orbits of
Vector Field, pp. 75–184, Kluwer Ac. Publishers, 1993.
[Eca05]
J. ´Ecalle. Twisted resurgence monomials and canonical-spherical synthesis of local
objects. Analyzable functions and applications, pp. 207–315, Contemp. Math., 373,
Amer. Math. Soc., Providence, RI, 2005.
[GS01]
V. Gelfreich and D. Sauzin. Borel summation and splitting of separatrices for the
H´enon map. Ann. Inst. Fourier, Grenoble 51, 2 (2001), 513–567.
[Lod13]
M. Loday-Richaud.
Divergent solutions of diﬀerential equations:
k- and multi-
summability. Preprint 2013.
[LR11]
M. Loday-Richaud and P. Remy. Resurgence, Stokes phenomenon and alien derivatives
for level-one linear diﬀerential systems. J. Diﬀer. Equations 250, 3 (2011), 1591–1630.
[Lor05]
F. Loray.
Pseudo-groupe d’une singularit´e de feuilletage holomorphe en dimension
deux. Preprint oai:hal.archives-ouvertes.fr:hal-00016434, 2005.
126
[LY12]
O. Lanford III, M. Yampolsky. The ﬁxed point of the parabolic renormalization oper-
ator. Preprint arXiv:1108.2801, 2012.
[Mal85]
B. Malgrange. Introduction aux travaux de J. ´Ecalle. L’Enseign. Math. (2) 31, 3–4
(1985), 261–282.
[Mal95]
B. Malgrange. Sommation des s´eries divergentes. Expo. Math. 13. 2–3 (1995), 163–222.
[Mil06]
J. Milnor. Dynamics in one complex variable. Introductory lectures. 3rd ed. Prince-
ton Annals in Mathematics 160. Princeton, NJ: Princeton University Press, 2006.
viii+304 p.
[OSS03] C. Oliv´e, D. Sauzin and T. Seara. Resurgence in a Hamilton-Jacobi equation. Ann.
Inst. Fourier, Grenoble 53, 4 (2003) 1185–1235.
[Ou10]
Y. Ou. On the stability by convolution product of a resurgent algebra. Ann. Fac. Sci.
Toulouse (6) 19, 3–4 (2010), 687–705.
[Po94]
H. Poincar´e, Les m´ethodes nouvelles de la m´ecanique c´eleste. Tome II: M´ethodes de
MM. Newcomb, Gyld´en, Lindstedt et Bohlin. Gauthier-Villars, Paris, 1894.
[Ra93]
J.-P. Ramis. S´eries divergentes et th´eories asymptotiques. Bull. Soc. Math. France
(suppl.), Panoramas et Synth`eses, v. 121. Paris: Soc. Math. France. 74 pp., 1993.
[Ra12a]
J.-P. Ramis. Poincar´e et les d´eveloppements asymptotiques (Premi`ere partie). Gaz.
Math., Soc. Math. Fr. 133 (2012), 33–72.
[Ra12b]
J.-P. Ramis.
Les d´eveloppements asymptotiques apr`es Poincar´e : continuit´e et. . .
divergences. Gaz. Math., Soc. Math. Fr. 134 (2012), 17–36.
[Sau06]
D. Sauzin, Resurgent functions and splitting problems. RIMS Kokyuroku 1493 (2005),
48–117.
[Sau10]
D. Sauzin,
Mould expansions for the saddle-node and resurgence monomials.
In
Renormalization and Galois theories. Selected papers of the CIRM workshop, Luminy,
France, March 2006, p. 83–163, A. Connes, F. Fauvet, J.-P. Ramis (eds.), IRMA Lect.
in Math. and Theor. Phys. 15, Z¨urich: European Math. Soc., 2009.
[Sau13]
D. Sauzin,
On the stability under convolution of resurgent functions.
Funkcialaj
Ekvacioj 56 (2013), 397–413.
[Sau14]
D. Sauzin,
Nonlinear analysis with resurgent functions.
Preprint 2014, 35 pages.
http://hal.archives-ouvertes.fr/hal-00766749
[Zag97]
D. Zagier, Newman’s short proof of the Prime Number Theorem. The Amer. Math.
Monthly 104, 8 (Oct. 1997), 705–708.
David Sauzin
CNRS UMI 3483 - Laboratorio Fibonacci
Collegio Puteano, Scuola Normale Superiore di Pisa
Piazza dei Cavalieri 3, 56126 Pisa, Italy
email: david.sauzin@sns.it
127
