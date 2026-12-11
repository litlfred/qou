---
doc_id: arxiv-math-0407113v3
doc_title: "arXiv:math/0407113v3 [math.AG] 9 Jan 2013"
section_id: sec-006-7-logarithmic-jets
section_title: "§7. Logarithmic jets"
section_number: null
pages: 22-25
source_pdf: 0407113v3.pdf
source_sha256: 2562f97dd14671cd
toc_source: inferred
doc_brief: "arXiv:math/0407113v3 [math.AG] 9 Jan 2013 — This paper is intended to provide a general reference for jet spaces and jet diﬀerentials, valid in maximal generality (at the level of EGA)."
---
As a general rule, whenever something is true in Nevanlinna theory for holomorphic
maps to complex manifolds X , its (appropriately stated) counterpart for holomorphic
maps to complex manifolds X relative to a normal crossings divisor D also holds. For
this reason, it would be useful to deﬁne jets in the above context. For normal crossings
divisors on complex manifolds, the appropriate notion is jets with logarithmic poles
along the divisor (e.g., d log f , d2 log f , etc., where f is a local deﬁning equation for
D ). This concept was introduced by Noguchi [N].
I believe that this concept of log jets can also be deﬁned in the present context, of
algebraic geometry, with arbitrary singularities allowed, but this has not been checked,
for the following reasons.
The key problem is that, when working with schemes, one uses the Zariski topology,
which is much coarser than the (classical) topology on a complex manifold.
As an
example, consider an irreducible nodal curve on a smooth surface over a ﬁeld.
In the complex topology, it is easy to ﬁnd an open neighborhood of the node in which the
two branches of the curve are deﬁned by diﬀerent equations. In the Zariski topology,
however, this is not the case: any open neighborhood of the intersection point will
contain all but ﬁnitely many points of the curve, and therefore the curve will always
remain irreducible. This problem is traditionally solved by working locally in the ´etale
topology; the key result that enables one to do this seems to be the following:1
1This seems to be so well known that nobody has a reference for it. Does anyone know of a
convenient reference?
JETS VIA HASSE-SCHMIDT DERIVATIONS
23
Theorem 7.1. Let f : X →Y
be a closed immersion of locally noetherian excellent
schemes, let y ∈Y be a point, let Oy denote the local ring at y , and let Z be an
irreducible component of X ×Y Spec b
Oy . Then there is an ´etale map Y ′ →Y , a
point y′ ∈Y ′ lying over y with the same residue ﬁeld k(y′) = k(y) (and therefore
b
Oy′ ∼= b
Oy ), and an irreducible component Z′ of X′ := X ×Y Y ′ , such that
(7.1.1)
Z′ ×Y ′ Spec b
Oy′ = Z .
Proof. We start with some commutative algebra.
Let A be an excellent local ring
with maximal ideal m , and let Ah denote its henselization. By ([EGA], IV 18.6.6
and 18.7.6), Ah is an excellent local ring, and the structural map A →Ah is a local
homomorphism. In addition, by ([EGA], IV 18.5.14 and 18.6.6), the structural map
A →bA factors through Ah , and also c
Ah = bA .
If I is an ideal of A , then by
([EGA], IV 18.6.8), (A/I)h = Ah/IAh . Combining this with standard properties of
completions, it follows that the diagram
A/I −−−−→(A/I)h −−−−→d
A/I
x
x
x
A
−−−−→
Ah
−−−−→
bA
is Cartesian. Finally, by ([EGA], proof of IV 18.6.12),
√
IAh =
√
IAh .
Now let A be the local ring Oy , let I ⊆A be the ideal corresponding to X , and
let
√
IAh = q1 ∩· · · ∩qr be a minimal primary decomposition of
√
IAh =
√
IAh in
Ah . It is easy to check that the qi must in fact be prime. By ([EGA], IV 18.9.2), qi bA
is also prime for all i . By ([E], Thm. 7.2b) and ([M], Thm. 7.4(ii)),
√
I bA = q1 bA ∩· · · ∩qr bA ;
therefore some subset of the qi bA gives a primary decomposition of
√
I bA . In particular,
Z comes from one of these prime ideals, which we may assume to be q1 .
By ([EGA], IV 18.6.5), Ah is the inductive limit of all strictly essentially ´etale
A-algebras B ; by deﬁnition these are local homomorphisms A →B of local rings such
that the induced map of residue ﬁelds is an isomorphism and such that there is an ´etale
A-algebra C and an ideal n of C lying over m such that Cn ∼= B as A-algebras.
Let B be a strictly essentially ´etale A-algebra containing (ﬁnite) generating sets
for each of the qi ; then there are ideals q′
i in B such that q′
iAh = qi for all i . By
([EGA], IV 18.6.5), Bh = Ah ; hence by ([EGA], IV 18.6.6), Ah is faithfully ﬂat over
B . Thus
√
IB = q′
1 ∩· · · ∩q′
r . This remains true if we replace q′
i with the prime ideal
q′
iAh ∩B for all i .
Now let C be an ´etale A-algebra and let n be a prime ideal of C such that
Cn ∼= B ; then there is a prime ideal p of C corresponding to q1 . The generators and
24
PAUL VOJTA
relations for C give a scheme Y ′ of ﬁnite type over some open aﬃne in Y ; let y′ be
the point of Y ′ corresponding to n and let Z′ be the closed subset corresponding to
p . Then, after replacing Y ′ with a suitable open subset ([EGA], IV 17.6.1), it satisﬁes
the conditions of the theorem.
□
In the slightly less general setting where Y is a scheme of ﬁnite type over a ﬁeld or
over an excellent Dedekind domain, this can also be handled by applying ([A], Cor. 2.1),
using the radical of a product of ideals.
Deﬁnition 7.2. Let X be a regular locally noetherian excellent scheme. Then a normal
crossings divisor on X is an eﬀective divisor D on X such that, locally in the ´etale
topology, irreducible components of the support are regular and cross transversally.
If this is the case, then we also say that D has normal crossings.
Theorem 7.1 suggests that HSm
X/Y (log D) should be deﬁned not as a sheaf over
X in the usual sense, but as an ´etale sheaf; this is necessary so that HSm
X/Y (log D)
will have the expected properties when Y is a ﬁeld, X is a smooth scheme over Y ,
and D is a normal crossings divisor on X . Under suitably nice circumstances, this
will then descend to a quasi-coherent sheaf on the Zariski topology (with a non-obvious
deﬁnition).
In order to obtain more generality, though, it would be better to work in the theory
of logarithmic schemes. For more details on log schemes, see [K].
This goes far beyond the scope of the present note, so the case of log jets will be
left for future work.
References
[A]
Artin, M., Algebraic approximation of structures over complete local rings, Publ. Math. IHES
36 (1969), 23–58.
[B-L-R] Bosch, S., L¨utkebohmert, W., and Raynaud, M., N´eron models, Ergebnisse der Mathematik
un ihrer Grenzgebiete 3. Folge · Band 21, Springer, 1990.
[Bu]
Buium, A., Diﬀerential algebra and diophantine geometry, Hermann, Paris, 1994.
[De]
Demailly, J.-P., Algebraic criteria for Kobayashi hyperbolic projective varieties and jet diﬀer-
entials, Algebraic Geometry, Santa Cruz 1995 (J. Koll´ar, R. Lazarsfeld, D. R. Morrison, eds.),
Proc. Symp. Pure Math. 62.2, Amer. Math. Soc., Providence, RI, 1997, pp. 285–360.
[Do]
I. Dolgachev, Weighted projective varieties, Group actions and vector ﬁelds (Vancouver, B.C.,
1981), (J. B. Carrell, ed.), Lect. Notes Math., 956, Springer, 1982, pp. 34–71.
[E]
D. Eisenbud, Commutative algebra with a view toward algebraic geometry, Graduate Texts in
Mathematics, 150, Springer, 1995.
[EGA]
A. Grothendieck and J. Dieudonn´e, ´El´ements de g´eom´etrie alg´ebrique, Publ. Math. IHES 4,
8, 11, 17, 20, 24, 28, 32 (1960–67).
[G]
Marvin J. Greenberg, Schemata over local rings, Ann. Math., II. Ser. 73 (1961), 624–648.
[G-G]
M. Green and P. Griﬃths, Two applications of algebraic geometry to entire holomorphic
mappings, Chern Symposium, 1979 (W.-Y. Hsiang, S. Kobayashi, et al., eds.), Springer, 1980,
pp. 41–74.
[H-S]
H. Hasse and F. K. Schmidt, Noch eine Begr¨undung der Theorie der h¨oheren Diﬀerential-
quotienten in einem algebraischen Funktionenk¨orper einer Unbestimmten, J. Reine Angew.
Math. 177 (1937), 215–237.
JETS VIA HASSE-SCHMIDT DERIVATIONS
25
[I]
S. Ishii, The arc space of a toric variety, J. Algebra 278 (2004), 666–683 (arXiv: math.AG/
0312324).
[K]
K. Kato, Logarithmic structures of Fontaine-Illusie, Algebraic analysis, geometry, and number
theory: Proceedings of the JAMI (Japan-U.S. Mathematics Institute) Inaugural Conference
held at Johns Hopkins University, Baltimore, MD, May 16–19, 1988 (Jun-Ichi Igusa, ed.),
Johns Hopkins Univ. Press, Baltimore, MD, 1989, pp. 191–224.
[K-I]
J. Koll´ar and S. Ishii, The Nash problem on arc families of singularities, Duke Math. J. 120
(2003), 601–620 (arXiv: math.AG/0207171).
[L]
E. Looijenga, Motivic measures, S´eminaire Bourbaki, Vol. 1999/2000, Ast´erisque 276, 2002,
pp. 267–297.
[M]
H. Matsumura, Commutative ring theory, Translated by M. Reid; Cambridge Studies in Ad-
vanced Mathematics, 8, Cambridge University Press, 1986.
[N]
J. Noguchi, Logarithmic jet spaces and extensions of de Franchis’ theorem, Contributions to
several complex variables : in honour of Wilhelm Stoll (A. Howard and P.-M. Wong, eds.),
Aspects Math. 9, Vieweg, Braunschweig, 1986, pp. 227–249.
[S]
J. G. Semple, Some investigations in the geometry of curves and surface elements, Proc.
London Math. Soc. (3) 4 (1954), 24–49.
[W]
A. Weil, Th´eorie des points proches sur les vari´et´es diﬀ´erentiables, Colloque de G´eom´etrie
Diﬀ´erentielle, Strasbourg 1953, C.N.R.S., 1953, pp. 111–117 (Available in his Collected Works,
Vol. II, pp. 103–109).
[Y]
A. Yekutieli, Deformation quantization in algebraic geometry, Adv. Math. 198 (2005), 383–
432 (arXiv: math.AG/0310399).
Department of Mathematics, University of California, 970 Evans Hall
#3840,
Berkeley, CA 94720-3840
