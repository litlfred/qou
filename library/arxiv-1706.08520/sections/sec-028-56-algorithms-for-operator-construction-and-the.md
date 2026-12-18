---
doc_id: arxiv-1706.08520v1
doc_title: "Typeset in JHEP format IPMU17-0083"
section_id: sec-028-56-algorithms-for-operator-construction-and-the
section_title: "Algorithms for operator construction and the n=5 basis"
section_number: 5.6
pages: 52-54
source_pdf: 1706.08520v1.pdf
source_sha256: e54cd4b54826eea8
toc_source: outline
---
In this section we explain a simple algorithm for explicitly constructing elements of the
operator basis with the goal of determining a set of primary and secondary invariants. We
then apply this algorithm to the case ofn = 5 identical scalars ind≥ 4 dimensions, i.e. for
M (S)O(d≥4)×S5
5,K , determining the relevant symmetrized Mandelstam variables appropriate
for 5-point amplitudes.
We are unaware of an explicit construction of these variables in the physics literature,
and note that such a set could be of technical use, for example, to investigate the general-
ization of [10] beyond 4-point correlation functions. In the math literature, the invariant
ring C[V(3,2)]S5
(
= M (S)O(d≥4)×S5
5,K
)
was solved in [71]. Beyondn > 5 we are unaware of
an existing solution. In these cases, algorithmic approaches [65, 68] appear to be the most
straightforward line of attack. Freely available computer programs, likeSingular [72, 73]
and Macaulay2 [74] have dedicated packages for these problems; see the end of this subsec-
tion for an example usingSingular. The algorithm we outline is lower-level, although it
beneﬁts from its conceptual simplicity and ﬂexibility to handle the varying cases of interest
to us.
For concreteness, we takeI =K and G = O(d)×Sn and work withMO(d)×Sn
n,K . As
representations ofSn the sij decompose intoV(n)⊕V(n−1,1)⊕V(n−2,2) with the basis for
V(n)⊕V(n−1,1) given byXi =∑
j⁄=isij and a basisx1,...,x m,m =n(n− 3)/2, forV(n−2,2)
given by the orthogonal linear combinations ofsij. We can take this basis to coincide with
the usual one built from tabloids of the standard tableaux (e.g. [75]),
i j ···
k l → sij−sil−sjk +skl. (5.42)
Fixing an order⃗ s= (s12,s 13,...,s 1n,s 23,...,s n−1n) and letting S denote the change of
basis matrix we have, for example, atn = 4
(
X
x
)
=S⃗ s→


X1
X2
X3
X4
x1
x2


=


1 1 1 0 0 0
1 0 0 1 1 0
0 1 0 1 0 1
0 0 1 0 1 1
1 0−1−1 0 1
0 1−1−1 1 0




s12
s13
s14
s23
s24
s34


. (5.43)
For an elementσ∈Sn, we obtain the representation matricesρ(σ) as
Sρsij(σ)S−1 =
(
ρ(n)⊕(n−1,1)(σ) 0
0 ρ(n−2,2)(σ)
)
. (5.44)
In terms of the coordinatesx1,...,x m we have
MO(d)×Sn
n,K =
[
C[x1,...,x m]
/
⟨∆(xa)⟩
]Sn
, (5.45)
where theXi have been removed by momentum conservation and the Gram conditions are
expressed in terms of thexa.
– 50 –
We ﬁrst outline how to determine a basis for elements of ﬁxed degree inMO(d)×Sn
n,K . At a
ﬁxed degreek, this is done by ﬁrst symmetrizing over the degreek elements ofC[x1,...,x m].
Thisproducesanovercompletebasisfordegree k elementsof MO(d)×Sn
n,K . Ifn≤d+1, onecan
ﬁnd the linearly independent elements by numerically evaluating the elements on enough
randomly chosen points(x1,...,x m)∈ Rm. If n > d+ 1 we account for Gram conditions
by instead picking random values forpµ
1,...,p µ
n and then evaluate thexa as functions of
the pµ
i per eq. (5.42).
Now let’s explain in more detail. For simplicity, we set deg(sij) = deg(xa) = 1. First,
one computes the Hilbert series and brings it to the form as in eq. (5.33) to reﬂect the
degrees of a set of primary and secondary invariants,
HO(d)×Sn
n,K (t) =
∑s
jtej
∏m
i=1(1−tdi) =
∑
k=0
cktk. (5.46)
The Taylor expansion tells us that there areck independent degreek elements in the ring.
Let∗ denote the Reynolds operator which symmetrizes a polynomial:
f(x)↦→f∗(x) = 1
n!
∑
σ∈Sn
f
(
ρ(n−2,2)(σ)x
)
. (5.47)
At a ﬁxed degreek, C[x1,...,x m] is spanned by the monomials xα ≡ xα1
1 ...x αm
m with
|α| =α1 +··· +αm =k. LetA(k) denote the set of polynomials obtained by symmetrizing
the monomials. Since we are symmetrizing, we can restrictα to be in the set of partitions
of k into at mostm parts,
A(k) =
{
(xα)∗| α1≥···≥ αm≥ 0,|α| =k
}
. (5.48)
The setA(k) is an overcomplete span of the degreek elements in C[x1,...,x m]Sn. To
ﬁnd a set of linear independent elements inA(k) is just a linear algebra problem. A simple
method is to evaluate the elements numerically on (at least)ck random points. If there
are no Gram constraints (n≤ d + 1⇔ the ideal⟨{∆}⟩ is trivial) then these can beck
random points (x1,...,x m)∈Rm. When{∆} is non-trivial (n>d + 1), one instead picks
ck random values for the momentapµ
1,...,p µ
n subject to p2
i and∑
ipµ
i = 0. This in turn
providesck points (x1,...,x m) via eq (5.42) andsij =pi·pj. By working directly with the
momenta, ﬁnite rank conditions are automatically accounted for. Following this procedure,
we letB(k) denote a set of degreek, linearly independent elements which span the degree
k elements inMO(d)×Sn
n,K . Note
⏐⏐B(k)⏐⏐ =ck with theck given in eq. (5.46).
To determine primary and secondary invariants, we go degree-by-degree. Letkmin be
the lowest degree for whichB(k) is non-empty. The Hilbert series will indicate how many
elements inB(kmin) should be considered primary invariants and how many secondary, and
one then splits up the elements of B(kmin) accordingly. We then increment the degree
and repeat. At degreek, the Hilbert series may indicate thatB(k) contains new primary
and/or secondary invariants: one identiﬁes these by ﬁnding the elements ofB(k) which
are linearly independent from degreek polynomials built from already identiﬁed primary
and secondary invariants (see below for an example). The Hilbert series provides much
– 51 –
information on where to look for primary and secondary invariants. Finally, one needs to
make sure that a candidate set of primary invariants is algebraically independent. This is
easily done by computing the Jacobian determinant, which is non-vanishing if and only if
the polynomials are algebraically independent. This algorithm terminates when the Hilbert
series indicates no further primary or secondary invariants remain.
