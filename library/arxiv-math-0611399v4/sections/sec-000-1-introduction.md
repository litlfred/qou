---
doc_id: arxiv-math-0611399v4
doc_title: "6j-SYMBOLS, HYPERBOLIC STRUCTURES AND THE VOLUME CONJECTURE"
section_id: sec-000-1-introduction
section_title: "Introduction"
section_number: 1
pages: 1-3
source_pdf: arxiv-math-0611399v4.pdf
source_sha256: 591ec433e81b4746
toc_source: outline
doc_brief: "6j-SYMBOLS, HYPERBOLIC STRUCTURES AND THE VOLUME CONJECTURE — W e compute the asymptotical growth rate of a large family of Uq(sl2) 6j-symbols and we interpret our results in geometric terms by"
---
2. Truncated tetrahedra and fundamental shadow links 3
2.1. Truncated tetrahedra and D-blocks 3
2.2. Murakamy-Yano’s formula 5
2.3. Fundamental shadow links 6
3. The asymptotics of 6 j-symbols 7
3.1. Quantum objects 7
3.2. The asymptotic behavior in the hyperbolic case 8
4. An application to the Volume Conjecture 13
4.1. Recalls on Jones invariants of fundamental shadow links 13
4.2. The Generalized Volume Conjecture 14
References 16
1. Introduction
The study of 6 j-symbols of Uq(sl2) plays a central role in mathematical physics (for the study
of scattering of particles), in algebra (for the study of represen tation theory of Uq(sl2)), in 3-
dimensional geometry (for the computation of volumes of tetrahe dra in curved spaces), and in
quantum topology (for the computation of quantum invariants). F or our purposes, we will deﬁne a
6j-symbol as an explicit rational function of the variable q which is parametrized by 6 half-integer
numbers. The present paper is devoted to give a partial answer to the following question (see
Deﬁnition 3.1 for the deﬁnition of “admissible” 6-tuple):
Question 1.1 (Asymptotical behavior of 6 j-symbols). Given ⃗θ ∈ R6
+ and a sequence ⃗bn =
(bn
0 , bn
1 , bn
2 , bn
3 , bn
4 , bn
5 ) ∈ N6, n ∈ N (or, more in general of admissible 6-tuples of half integers)
such that limn→∞
bn
i
n = θi. What is the asymptotical behavior of the lowest order term o f the
1
2 F. COSTANTINO
Laurent series expansion around q = Exp( 2π√−1
n ) of
( bn
0 bn
1 bn
2
bn
3 bn
4 bn
5
)
when n → ∞?
An answer to Question 1.1 has been provided by Y.Taylor and C.Woodwa rd ([26]) in the case
when ⃗θ satisﬁes a set compatibility conditions we called “Reshetikhin-Turaev ” conditions. Their
result shows that, in this case, the asymptotical behavior is gover ned by the geometry of a spherical
tetrahedron whose edge lengths are proportional to the entries of ⃗θ and so, in particular, not by
an hyperbolic object.
In the present paper we study a completely disjoint set of cases: w e deﬁne diﬀerent compatibility
conditions (see Deﬁnition 3.2) identifying a set of ⃗θ′s which we called hyperbolic and study Question
1.1 for this set. The θ′s we consider are such that there exists a unique hyperbolic hyperide al
tetrahedron whose internal dihedral angles are αi = |2π(θi − 1
2 )|. Recall that Murakamy and
Yano ([20]) provided a symmetric, real analytic formula for the volum e of a proper (i.e. entirely
contained in H3) hyperbolic tetrahedron; later A. Ushijima ([27]) proved that if one applies the
same formula to the set of angles of an hyperideal hyperbolic tetra hedron, one gets the volume of
the truncation of tetrahedron by means of geodesic planes ortho gonal to its faces. The following
(Theorem 3.9 below) gives an answer to a question asked by Taylor an d Woodward (Question c,
[26]):
Theorem 1.2. Let ⃗θ ∈ R6
+ be a hyperbolic 6-tuple, and let ⃗bn = (bn
0 , bn
1 , bn
2 , bn
3 , bn
4 , bn
5 ) ∈ N
2
6
, n ∈ N
be a sequence of admissible 6-tuples of half integers such that limn→∞
bn
i
n = θi. It holds:
lim
n→∞
2π
n Log(|evn(
( bn
0 bn
1 bn
2
bn
3 bn
4 bn
5
)
|) = 2 V ol(T (⃗ α))
where V ol is the hyperbolic volume and T (α) is the hyperbolic truncated tetrahedron whose dihedral
angles are αi = |2π(θi − 1
2 )| and by evn we denote the evaluation as explained later in the notation.
The main application of the above result is related to a question strict ly related with the Volume
Conjecture.
Conjecture 1.3 (Kashaev [11], Murakamy-Murakamy [16]) . Let L be a link in S3, and J ′
n(q) its
nth-Jones polynomial normalized so that J ′
n(unknot) = 1 , ∀n ≥ 2. The following holds:
lim
n→∞
2π
n Log(|J ′
n(e
2πi
n )|) = V ol(S3 \ L)
Before stating our question, let us recall some facts about the co njecture. The VC in the above
form has been formally checked for the Figure Eight knot ([16]), the Borromean link, for torus
knots ([13], [18]), their Whitehead doubles ([29]) and for the family of “ Whitehead chains” ([28]).
Moreover, there is experimental evidence of its validity for the kno ts 6 3, 8 9 and 8 20 ([19]).
More recently, Baseilhac and Benedetti ([1], [2], [3]) formulated diﬀer ent instances of general
Volume Conjectures in the framework of their “quantum hyperbolic ﬁeld theory” (QHFT); however,
Kashaev’s VC is not a specialization of such QHFT Volume Conjectures.
In [5], we proposed an “extension” of the VC to include the case of link s in S3 or in connected
sums of copies of S2 × S1: we deﬁned colored Jones invariants taking values in the ring of ratio nal
functions for links in these more general ambient manifolds and prov ed the conjecture for the inﬁnite
family of “fundamental shadow links” (called universal hyperbolic link s in the paper). These links
were already studied in [6] because of their remarkable geometric pr operties. We stress that, in
6j-SYMBOLS, HYPERBOLIC STRUCTURES AND THE VOLUME CONJECTURE 3
the case of links in S3, our colored Jones invariants reduce to colored Jones polynomials a nd our
extension of the Volume Conjecture reduces to Kashaev-Muraka my-Murakamy’s conjecture.
In [10], S. Gukov proposed a generalization of the VC for the case of knots in S3 to include
evaluations of J ′
n in points near e
2πi
n (see Section 4 for a precise statement). Gukov’s Conjecture
was proved only for the Figure Eight knot and for all torus knots (s ee [21]). In the present paper,
we address the following question which is related to a possible extens ion of Gukov’s conjecture
for hyperbolic links in N = #k <S 2 × S1>.
Question 1.4. Is it true that there exists a neighborhood U of ⃗0 ∈ Rr such that for each ⃗ a∈ U ∩Rr
and for each sequence ⃗bn ∈ Nr, such that limn→∞
⃗bn
n = ⃗1+⃗ a
2 , the following holds?
lim
n→∞
2π
n Log(|evn(J⃗bn )|) = V ol((N \ L)a)
In the above expression, J⃗bn is the colored Jones invariants of L associated to the coloring ⃗bn of L,
⃗1 ∈ Rr is the vector whose entries are all 1, (N \ L)a is the hyperbolic structure whose holonomy
around the meridian of Li is a matrix conjugated to an upper triangular matrix whose ei genvalues
are e±πiai .
I am indebted with by Stavros Garoufalidis who pointed out to me that the answer to the above
question is “no” if L is a knot in S3 (see Section 4 for more details on this). On contrast, when
the ambient manifold N is not S3, we shall exhibit inﬁnitely many examples where the answer is
positive. To do this, in Section 2 we will recall the deﬁnition of the fund amental shadow links and
prove a decomposition result for the hyperbolic structures on the ir complements (Proposition 2.8).
Then we will prove the following (Theorem 4.8):
Theorem 1.5. The answer to Question 1.4 is “yes” for the inﬁnite family of f undamental shadow
links.
Acknowledgments. I wish to warmly thank Stephane Baseilhac, Riccardo Benedetti, Dy-
lan Thurston and Vladimir Turaev for the helpful critics and suggest ions they provided to me.
During the development of the present research, I was supporte d by a Marie-Curie Intraeuropean
Fellowship at IRMA (Strasbourg). I also beneﬁted of a research pe riod at Institut Fourier de
Grenoble funded by ANR. I am indebted with Stavros Garoufalidis who , through his comments
and suggestions, helped me to correct and improve the previous ve rsion of this paper.
Notation. All the dihedral angles will be internal unless explicitly stated the con trary. If
f : C → C ∪ {∞} is a meromorphic function, the evaluation of f at x ∈ C, denoted evx(f ), is the
leading coeﬃcient of the Laurent series expansion of f at x. We will denote evn(f ) the evaluation
of f at qn = e
2πi
n . Note that if f and g are meromorphic functions then evz(f g) = evz(f )evz(g)
regardless the presence of poles or zeros at z.
