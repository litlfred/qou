---
doc_id: le-murakami-1996-universal-vassiliev-kontsevich
doc_title: "The universal Vassiliev-Kontsevich invariant for framed oriented links"
section_id: sec-004-bar1
section_title: "Bar1]):"
section_number: null
pages: 20-23
source_pdf: le-murakami-1996-universal-vassiliev-kontsevich.pdf
source_sha256: 04b195a2ed9fd7be
toc_source: inferred
doc_brief: "The universal Vassiliev-Kontsevich invariant for framed oriented links — 8 sections: Front matter; Then; The Kontsevich integral"
---
Where in (b) we view r as a linear mapping from C’v 0 eN to eN 0 CN, and
r(ij) is the linear mapping from eN 0 eN 0 CN to eN 0 eN 0 eN which is as r
on the ith and jth components while leaves the rest unchanged. The equation (b)
is the linearized classical Yang-Baxter equation ([Drin3]).
Suppose r satisfies (a), (b). Multiplying r by a formal parameter h and applying
the above procedure we get for every diagram D ~ A an element Wr(D) in C[h].
If li is a framed link then Wr(f(K)) e C[[h]] is an isotopy invariant.
Now suppose g is a classical simple Lie algebra, p: g ~ End(V) is a representa-
tion. Let t be the symmetric invariant element in g 0 g corresponding to the Killing
form. Then it can be checked easily that 03C1(t) e End(V) 0 End(V) satisfies both
60
equations (a), (b). Hence we can get an invariant of framed links ng,P = Wp(t) (zf
by the above procedure.
On the other hand, for every representation p: g ~ End(V), using the uni-
versal R-matrix, one can construct another invariant Tg,03C1 of framed links by the
Reshetikhin-Turaev method (cf. [Re-Tu; Tu1]). Actually this method gives a rep-
resentation of tangl es rather than q-tangles and can be summarized as follows.
There is a structure of ribbon Hopf algebra ([Re-Tu]) on the h-adic completion ûo
of Ug 0 C[[h]], where Ug is the universal enveloping algebra of g. The R-matrix
of this ribbon Hopf algebra was constructed by Drinfeld and Jimbo [Drin3; Jim]
and has expansion R21 R = 1 + ht + O(h2). There is a standard procedure (see
[Re-Tu]) which associates to every representation p: g ~ End(Y) an invariant 7,,,p
of framed oriented links.
THEOREM 10. The two invariants r,,,,p and 7g,p of framed oriented links are the
same, assuming both are normalized in such a way that both take the value 1 on
the empty knot.
Proof. To see that the two invariants r,, T are the same (problem 4.9 in [Barl])
we can proceed as follows. Let gl, ... , gn be an orthonormal base with respect
to the Killing form. We will first define a linear mapping y: Pm - g~m[[h]].
Suppose that the vertices of a chord diagram D E Pm are ai1,.., a§j on the ith
string (the order follows the orientation of the string). A state is a mapéing u from
the set of all vertices {aji} to {1, 2,..., n} which takes the same value on the two
vertices of every chord (n is the dimension of g). Let
This is a well-defined linear mapping (see also [Bar1]).
Drinfeld proved that ([Drinl ; Drin2]) there is another structure on Ug which
makes Ug a quasi-triangular quasi-Hopf algebra (not Hopf algebra), with the
usual co-multiplication of the universal enveloping algebra, R = exp(ht/2), 03A6 =
03A6KZ(t12, t23). Moreover this quasi-triangular quasi-Hopf algebra is a ribbon quasi-
Hopf algebra (see the definition of ribbon quasi-Hopf algebra in [Al-Co]), the
ribbon element is v = exp( - 03A3ni=1 gigi/2).
The series of algebras Pn is not a ribbon quasi-Hopf algebra, but we have
defined operators A, E, elements 03A6, R for them. It is easy to see that the mapping y
commutes with A, -, 4l , R, and the invariant lig,p is exactly the invariant of oriented
framed links obtained by the standard procedure (see [Al-Co]) using the ribbon
quasi-Hopf algebra and the representation p: 9 ~ End(V).
Drinfeld [Drinl] proved that the above two structures on Ûg: (1) ribbon Hopf
algebra structure and (2) ribbon quasi-Hopf algebra structure are gauge equivalent,
i.e. one can be obtained from the other by a (non-symmetric) twist (see also [Koh;
Kas]). Their categories of representations are equivalent, hence the two invariants
61
Fig. 8.
r, and T are the same (up to constant). 
D
Suppose that {03B11,..., 03B1r} is a system of roots of g and that Hl , ... , H r are the
corresponding coroots. Let 03B4 = 03A3ri=1 ci03B1i, ci ~ Q be the half-sum of positive roots.
Put H = 03A3ri=1 cç Hç . The value of 03C4g,03C1 on the trivial knot is trace(exp(h03C1(H)) (see
[Re-Tu]). Applying Theorem 10 we get:
Using formula (1) we can express 0-1, and hence the RHS of (12), in terms
of the multiple zeta values (( il, ... , ik) (see also [Le-Mu2]). The coefficient of
hn, n G S of the LHS of (12) are rational, hence from (12) we can get many
relations between multiple zeta values.
The cases g = slN or soN and p is the fundamental representation were treated
in detail in [Le-Mu 1 ; Le-Mu2]. In these papers we need not use Drinfeld’s results to
prove Theorem 10, instead we used the explicit formula of the Kontsevich integral.
Even in these cases the identities between multiple zeta values we obtain seem far
from trivial. The famous Euler formula expressing ((2n) in terms of the Bernoulli
numbers is among them.
The first two terms of ~-1 are (see, for example, [Le-Mu2]):
(terms of higher grading),
where D is depicted in Figure 8. Hence, comparing the coefficient of h2 in both
sides of ( 12), we get:
where dim(p) is the dimension of the representation and CP is its Casimir number.
Putting p = Ad, the adjoint representation, we get
This is the strange formula of Freudental-de Vries (see [F-dV], Section 47.11). It
is interesting to notice that we have deduced this formula by using knot theory.
62
Fig. 9.
11. Computing the universal Vassiliev-Kontsevich invariant using braids
It is well known that every framed oriented link is the closure of a braid (Figure 9a).
For a comprehensive treatment of braids, see [Bir2]. Let ~03B2~ be the framed oriented
link obtained from a braid (3 by closing. The braid group Bn on n strands, with the
standard generators o, 1 , . - - , 03C3n-1, is the semi-direct product of the pure braid group
and the symmetric group Sn. Denote by sym the projection sym: Bn - On.
Regarding every pure braid as a q-tangle, where the top and bottom words are
defined by the standard order, we get a representation of the pure braid group
into Pn which can be extended to a representation of Bn into Pn x C[On]. Here
