---
doc_id: le-murakami-1996-universal-vassiliev-kontsevich
doc_title: "The universal Vassiliev-Kontsevich invariant for framed oriented links"
section_id: sec-front-matter
section_title: "Front matter"
section_number: null
pages: 1-8
source_pdf: le-murakami-1996-universal-vassiliev-kontsevich.pdf
source_sha256: 04b195a2ed9fd7be
toc_source: inferred
doc_brief: "The universal Vassiliev-Kontsevich invariant for framed oriented links — 8 sections: Front matter; Then; The Kontsevich integral"
---
COMPOSITIO MATHEMATICA
TU QUOC THANG LE
JUN MURAKAMI
The universal Vassiliev-Kontsevich invariant
for framed oriented links
Compositio Mathematica, tome 102, no 1 (1996), p. 41-64
<http://www.numdam.org/item?id=CM_1996__102_1_41_0>
© Foundation Compositio Mathematica, 1996, tous droits réservés.
L’accès aux archives de la revue « Compositio Mathematica » (http:
//http://www.compositio.nl/) implique l’accord avec les conditions gé-
nérales d’utilisation (http://www.numdam.org/conditions). Toute utilisa-
tion commerciale ou impression systématique est constitutive d’une in-
fraction pénale. Toute copie ou impression de ce ﬁchier doit conte-
nir la présente mention de copyright.
Article numérisé dans le cadre du programme
Numérisation de documents anciens mathématiques
http://www.numdam.org/
41
The universal Vassiliev-Kontsevich invariant for
framed oriented links
LE TU QUOC THANG and JUN MURAKAMI
Compositio Mathematica 102 : 41-64, 1996.
© 1996 Kluwer Academic Publishers. Printed in the Netherlands.
Max-Planck Institut für Mathematik, Gottfried-Clarenstr., 26, 53225 Bonn, Germany
email:letu@newton.math.buffalo.edu, jun@math.sci.osaka-u.ac.jp
Received 21 February 1995; accepted in final form 12 March 1995
Abstract. We give a generalization of the Reshetikhin-Turaev functor for tangles to get a combinato-
rial formula for the Kontsevich integral for framed oriented links. The rationality of the Kontsevich
integral is established. Many properties of the universal Vassiliev-Kontsevich invariant are dis-
cussed. Connections to invariants coming from quantum groups and to multiple zeta functions are
explained.
Introduction
The aim of the paper is to give a presentation of the universal Vassiliev-Kontsevich
invariant of framed oriented links and to establish some of its properties, including
the rationality. We define a mapping from the set of all framed oriented tangles
to rather complicated sets. This mapping, when restricted to the set of all framed
oriented links in the 3-sphere S3, is an isotopy invariant called the universal
Vassiliev-Kontsevich invariant of framed oriented links. It is as powerful as the
set of all invariants of finite type (or Vassiliev invariants) of framed oriented links.
Hence it dominates all the invariants coming from quantum groups in which the
R-matrix is a deformation of identity, as in [Re-Tu; Tu1]. Similar constructions of
the universal Vassiliev-Kontsevich invariants appear in [Car; Piul].
The values of the universal Vassiliev-Kontsevich invariant of framed knots lie
in an algebra, and if we project to an appropriate quotient algebra, we get the
Kontsevich integral of knots (Theorem 6).
Actually the universal Vassiliev-Kontsevich invariant is constructed using an
object called the Drinfeld associator. This is a solution of a system of equations.
Every solution of this system gives rise to a universal Vassiliev-Kontsevich invari-
ant which we prove (Theorem 8) is independent of the solution used. As a corollary
we get the rationality of the universal Vassiliev-Kontsevich invariant and Kontse-
vich integral.
The rationality of the Kontsevich integral was claimed in [Kontl ], without proof,
citing only Drinfeld’s paper [Drin2]. The result of [Drin2] cannot be applied directly
to this case because the spaces involved, though related, are in fact different. Here
we modify Drinfeld’s proof to our situation, using a suggestion of Kontsevich.
42
Fig. 1.
Many properties of the universal Vassiliev-Kontsevich invariant are established.
By a suitable substitution we can get all the link invariants coming from quan-
tum groups. We explain how to compute the Vassiliev-Kontsevich invariant using
braids. Connections to quasi-Hopf algebras and to multiple zeta values are dis-
cussed.
For a detailed exposition of the theory of the Kontsevich integral and the
universal Vassiliev-Kontsevich invariant for (unframed) knots see [Barl]. Many
arguments in [Bar1] are generalized here.
For technical convenience we use q-tangles instead of tangles. This concept is
similar to that of a c-graph introduced in [Al-Co]. Actually the category of q-tangles
and the category of tangles are the same, by Maclane’s coherence theorem.
1. Chord diagrams
Suppose X is a one-dimensional compact oriented smooth manifold whose com-
ponents are numbered. A chord diagram with support X is a set consisting of a
finite number of unordered pairs of distinct non-boundary points on X, regarded
up to orientation and component preserving homeomorphisms. We view each pair
of points as a chord on X and represent it as a dashed line connecting the two
points. The points are called the vertices of chords.
Let A(X) be the vector space over Q (rational numbers) spanned by all chord
diagrams with support X, subject to the 4-term relation:
DI - D2 + D3 - D4 = 0,
where Dj are four chord diagrams identical outside a ball in which they differ as
indicated in Figure 1.
The space 4(X) is graded by the number of chords. We denote the completion
with respect to this grading also by A4(X). Every homeomorphism f: X - Y
induces an isomorphism between A(X) and A(Y).
On the plane R2 with coordinates (x, t) consider the set X n consisting of n
vertical lines x = al, x = a2,..., x = an, ai  ...  
an, lying between two
horizontal lines t = bi and t = b2, b1 
1  b2. All the lines are oriented downwards;
they are numbered from left to right, i.e. the number of the line x = ai is i. The
space A(Xn) will be denoted by Pn. A component of Xn is called a string. The
vector space Pn is an algebra with the following multiplication. If D 
and D2 are
43
two chord diagrams in Pn, then D 
1 x D2 is the chord diagram gotten by putting
D 
above D2. The unit is the chord diagram without any chord. Let P0 = Q.
PROPOSITION 1. [Kontl]. The algebra P1 is commutative.
Suppose that X, X’ have distinguished components 1, £1, and that X consists of
loop components only. Let D E A(X) and D’ e A(X’) be two chord diagrams.
From each of Ê, £’ we remove a small arc which does not contain any vertices.
The remaining part of ~ is an arc which we glue to £’ in the place of the removed
arc such that the orientations are compatible. The new chord diagram is called the
connected sum of D, D’ along the distinguished components. It does not depend
on the locations of the removed arcs, which follows from the 4-term relation and
the fact that all components of X are loops. The proof is the same as in case
X = X’ = SI as in [Barl].
In case when X = X’ = S1, the connected sum defines a multiplication which
tums A(S1) into an algebra which we will denote simply by A. If D is a chord
diagram in A, by removing a small arc of the support S 
1 which does not contain
any vertices, we get a chord diagram in P1. This defines an isomorphism between
the algebras A and Pi (see [Kontl; Barl]).
Suppose again that X has a distinguished component Ê. Let X’ be the manifold
gotten from X by reversing the orientation of 1. We define a linear mapping
S~:A(X) ~ A(X’) as follows. If D e A(X) represents by a diagram with n
vertices of chords on Ê. Reversing the orientation of ~, then multiplying by (-1)n,
from D we get the chord diagram S~(D) E A(X’).
Now let us define Ai: Pn - Pn+1, for 1  i  
n. Suppose D is a chord
diagram in P n with m vertices on the ith string. Replace the ith string by two
strings, the left and the right, very close to the old one. Mark the points on this new
set of n + 1 strings just as in D ; if a point of D is on the ith string then it yields
two possibilities, marking on the left or on the right string. Summing up all 2"2
possible chord diagrams of this type, we get Di ( D ) E Pn+1.
Define sj by sj(D) = 0 if the diagram D has a vertex of chords on the ith
string. Otherwise let 03B5i(D) be the diagram in Pn- gotten by throwing away the
ith string. We continue 03B5i to a linear mapping from Pn to Pn-1.
Notation: we will write A for 03941: P1 ~ P2, id ~ ··· 0 A ~ ··· ~ id (the A is
at the ith position) for Aj ; s for 03B51: P1 ~ P0 = Q, id ~ ··· ~ 03B5 ~ ··· ~ id (the - is
at the ith position) for 03B5i.
REMARK. The reader should not confuse A with the co-multiplication introduced
in [Bar1] for A.
PROPOSITION 2. We have (0394 ~ id)A = (id ~ A)A.
This follows immediately from the definitions.
44
THEOREM 1. The image of 03B4n: P1 ~ P n+ 1 lies in the center ofP n+ 1.
The proof is similar as in case n = 0 which is Proposition 1 and is proved in
[Bar1].
2. Non-associative words
A non-associative word on some symbols is an element of the free non-associative
algebra generated by those symbols. Consider the set of all non-associative words
on two symbols + and -. If w is such a word, different from + and - and the
unit, then w can be presented in a unique way w = w1w2, where W 1, W2 are non-
associative non-unit words. Define inductively the length l(w) = l(w1) + l(w2) if
w = w1w2 and /(+) = l(-) = 1. A non-associative word can be represented as a
sequence of symbols and parentheses which indicate the order of multiplication.
There is a map which transfers each non-associative word into an associative
word by simply forgetting the non-associative structure, that is, forgetting the
parentheses. An associative word is just a finite sequence of symbols.
If we have a finite sequence of symbols +, -, then we can form a non-associative
word by performing the multiplication step by step from the left. It will be called
the standard non-associative word of the sequence.
Suppose w1, w2 are non-associative words. Replacing a symbol in the word W2
by w, one gets another word w. In such a case we will call wl a subword of w, and
write wi  w.
3. q-tangles
We fix an oriented 3-dimensional Euclidean space R 3with coordinates (x, y, t).
A tangle is a smooth one-dimensional compact oriented manifold L ~ R3 lying
between two horizontal planes = al, tt - b}, a  b such that all the boundary
points are lying on two lines tt = a, y = 0}, tt - b, y = 0}, and at every boundary
point L is orthogonal to these two planes. These lines are called the top and the
bottom lines of the tangle.
A normal vector field on a tangle L is a smooth vector field on L which is
nowhere tangent to L (and, in particular, is nowhere zero) and which is given by
the vector (0, - 1, 0) at every boundary point. A framed tangle is a tangle enhanced
with a normal vector field. Two framed tangles are isotopic if they can be deformed
by a 1-parameter family of diffeomorphisms into one another within the class of
framed tangles.
45
We will consider a tangle diagram as the projection onto Jae 2( x, t) of tangle in
generic position. Every double point is provided with a sign + or - indicating an
over or under crossing.
Two tangle diagrams are equivalent if one can be deformed into another by
using: (a) isotopy of R2(x, t) preserving every horizontal line f t = constl, (b)
rescaling of r2(x,t), (c) translation along the t-axis. We will consider tangle
diagrams up to this equivalent relation.
Two isotopic framed tangles may project into two non-equivalent tangle dia-
grams. But if T is a tangle diagram, then T defines a unique class of isotopic framed
tangles L(T) : let L(T) be a tangle which projects into T and is coincident with T
except for a small neighborhood of the double points, the normal vector at every
point of L(T) is (0, -1, 0).
One can assign a symbol + or - to all the boundary points of a tangle diagram
according to whether the tangent vector at this point directs downwards or upwards.
Then on the top boundary line of a tangle diagram we have a sequence of symbols
consisting of + and -. Similarly on the bottom boundary line there is also a
sequence of symbols + and -.
A q-tangle diagram T is a tangle diagram enhanced with two non-associative
words wb(T) and wt(T ) such that when forgetting about the non-associative struc-
ture from mt(T) (resp. wb(T)) we get the sequence of symbols on the top (resp.
bottom) boundary line. Similarly, a framed q-tangle L is a framed tangle enhanced
with two non-associative words wb(L) and wt(L) such that when forgetting about
the non-associative structure from wt(L) (resp. wb(L)) we get the sequence of
symbols on the top (resp. bottom) boundary line.
If Tl,T2 are q-tangle diagrams such that wb(T1) = wt (T2) we can define the
product T = Ti x T2 by putting Tl above T2. The product is a q-tangle diagram
with wt(T) = wt(T1), wb(T) = wb(T2).
Every q-tangle diagram can be decomposed (non-uniquely) as the product of
the following elementary q-tangle diagrams:
(la) X+w,v, where v  w are two non-associative words on one one symbol +,
v = ++, the underlying tangle diagram is in Figure 2a, with wt = ivb = w,
the two strings of the crossing correspond to two symbols of the word v.
(1 b) X -@v: the same as X+w,v, only the overcrossing is replaced by the undercrossing
(Figure 2b). 
(2a) Yw,v with v = (+-)  w, all the symbols in w outside v are +. The underlying
tangle is in Figure 2c. Here wt = w, wb is obtained from w by removing v.
(2b) Yjl with v = (-+)  
w, all the symbols in w outside v are +. The
underlying tangle is in Figure 2d. Here wb = w, wt is obtained from w by
removing v.
(3a) T;%lW2W3,W where w1, w2, w3, w are non-associative words on one symbol
+, and ((w1w2)w3) is a subword of w. The underlying tangle diagram is
trivial, consisting of L(w) parallel lines, all are directed downwards, and
46
Fig. 2.
wb(T+w1w2w3,w) = w while wt(T+w1w2w3,w) is obtained from w by substituting
((w1w2)w3) by (w1(w2w3)).
(3b) T-w1w2w3,w where wl, w2, w3, w are non-associative words on one symbol
+, and ((w1w2)w3) is a subword of w. The underlying tangle diagram is
trivial, consisting of l ( w ) parallel lines, all are directed downwards, and
Wt(T;;lW2W3,W) = w while wb(T;;lW2W3,W) is obtained from w by substituting
((WIW2)W3) by (W 1 (W2W3» -
(4) All the above listed q-tangle diagrams with reversed orientations on some
strings and the corresponding change of signs of the boundary points.
4. The Drinfeld associator
Let M be the algebra over C of all formal series on two non-commutative, asso-
ciative symbols A, B. Consider a function G: (0, 1) ~ M satisfying the following
Knizhnik-Zamolodchikov equation
Let GA (A, B) be the value at t = 1 - À of the solution to this equation which takes
the value 1 at t = À. The following limit exists
and can be written in the form
47
where the summation is over all the associative words on two symbols A and B.
The coefficients fW are highly transcendent and are computed in [Le-Mu2]. Each
fW is the sum of a finite number of numbers of type
with natural numbers il, ... , ik,ik  2. These numbers, called multiple zeta values,
have recently gained much attention among number theorists (see [Za]).
More precisely, let bold letters p, q, r, s stand for non-negative multi-indices.
For a multi-index p = (pl, ..., pk), k is the length of p. Let lk be the multi-index
consisting of k letters 1. Let 1 Pl = E pi .
For two multi-indices p, q of the same length k, define: q(p; q) = 0 if one of
pi, qi is 0, otherwise
