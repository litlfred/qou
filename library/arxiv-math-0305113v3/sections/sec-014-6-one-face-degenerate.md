---
doc_id: arxiv-math-0305113v3
doc_title: "6j SYMBOLS FOR Uq(sl2) AND NON-EUCLIDEAN TETRAHEDRA"
section_id: sec-014-6-one-face-degenerate
section_title: "One face degenerate"
section_number: 6
pages: 28-29
source_pdf: arxiv-math-0305113v3.pdf
source_sha256: 7b42bc025aa8212e
toc_source: outline
doc_brief: "6j SYMBOLS FOR Uq(sl2) AND NON-EUCLIDEAN TETRAHEDRA — W e relate the semiclassical asymptotics of the 6 j symbols for the quantized enveloping algebra Uq(sl2) at q a root of unity (resp."
---
If one face, say 123, is degenerate then there are two possibilities : either one
lengths, say j13, is the sum of the other two, j12 + j23, or j12 + j23 + j23 = r − 2.
In the ﬁrst case the Racah sum (6) has a single term
(39)
{ j12 j23 j12 + j23
j34 j14 j24
}
=
{ [2j12]![2j23]![j12 + j23 + j34 + j14 + 1]!
[2j12 + 2j23 + 1]![−j12 − j23 + j34 + j14]!
} 1
2
(−1)j12+j23+j34+j14
{ [j12 + j23 + j34 − j14]![j12 + j23 − j34 + j14]!
[j23 + j34 − j24]![j23 − j34 + j24]![j23 + j34 + j24 + 1]!
} 1
2
{ [j34 + j24 − j23]![j14 + j24 − j12]!
[j12 + j24 + j14 + 1]![j12 − j14 + j24]![j12 + j14 − j24]!
} 1
2
.
The asymptotics of the 6 j symbol are therefore determined by the asymptotics of
quantum factorials which have been investigated by Moak [28], see a lso [40]. The
following can be derived from [28, (2.12-16)].
Proposition 6.0.5. (q-Stirling) Set q = exp(πi/kr). Then as k → ∞,
(40) [ kn]! ∼
√
2π[kn]kn+ 1
2 I(nπ/r)−kn
where
I(x) := sin( x) exp
(
−x−1
∫ x
0
ln(sin(y))dy
)
, lim
x→0
I(x) = e.
We conjecture that the factors involving I(nπ/r) cancel; in the case q = 1
these factors are replaced by factors of e which do cancel. Assuming this, one
obtains
(41) s(k) ∼ 2−1/4r(k)− 5
4 π
{
sin(l12)
1
2 sin(l23)
1
2 I(l13, l34, l41)
sin(l12 + l23)
3
2 I(l12, l24, l41)I(l23, l34, l41)
} 1/2
times ( −1)k(j13+j34+j14) where
I(lab, lbc, lac) = H(lab, lbc, lac)1/2 sin( 1
2 (lab + lbc + lac))
sin( 1
2 (lbc + lac − lab))
and
H(lab, lbc, lac) = sin( lab+lbc+lac
2 ) sin( lab+lbc−lac
2 ) sin( lab−lbc+lac
2 ) sin( −lab+lbc+lac
2 ) .
If j12 = j23, (41) simpliﬁes to
s(k) ∼ r(k)−5/4π
sin(l12)3/4 sin(l24)1/2 .
The analogous formula for q = 1 was checked numerically.
We do not know whether there exist conﬁgurations of the type des cribed in
Figure 2(c) in the spherical case with edge lengths commensurable t o and less than
π. Neither to do we have a uniform formula, similar to (36), which descr ibes the
6j SYMBOLS FOR Uq(sl2) AND NON-EUCLIDEAN TETRAHEDRA 29
asymptotics of the 6 j symbols in the neighborhood of such a degeneration. The
case j12 + j23 + j13 = r − 2 seems even more mysterious.
