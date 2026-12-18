---
doc_id: arxiv-1706.08520v1
doc_title: "Typeset in JHEP format IPMU17-0083"
section_id: sec-051-e-hilbert-series-for-cs12s13s14s23s24s34s4
section_title: "E Hilbert series for C[s12,s13,s14,s23,s24,s34]S4"
section_number: null
pages: 100-101
source_pdf: 1706.08520v1.pdf
source_sha256: e54cd4b54826eea8
toc_source: outline
---
The consequences ofS4 invariance (acting on the indices of the Mandelstam invariants) on
the ring in eq. (5.21a),
Rdisting.
EOM = C[s12,s 13,s 14,s 23,s 24,s 34]S4, (E.1)
have been explored in Ref. [94], where a Hironaka decomposition (the form given below in
eq. (E.4)) of the ring is presented, from which the Hilbert series eq. (5.21b),
H(t) = 1 +t6 +t8 +t10 +t12 +t18
(1−t2) (1−t4)2 (1−t6)2 (1−t8)
, (E.2)
follows trivially.
Before reproducing this result, however, we mention two ways in which just the Hilbert
seriescanbeobtainedstraightforwardlywithoutﬁndingsuchadecomposition(toourknowl-
edge, such decompositions are unknown forn≥ 5). The ﬁrst way is to simply use our for-
malism for the Hilbert series, for the parity even case (ind≥n dimensions, to avoid Gram
conditions), but exclude the ‘1/P’ factor in the integrand that accounts for IBP/momentum
conservation. A second way would be to compute matricesMx
ab, a,b = 1,...,n (n− 1)/2,
which describe the action of each elementx∈Sn on thesij, and then use Molien’s formula,
H(t) = 1
n!
n!∑
x=1
1
det(1−t2Mx). (E.3)
We now turn to the Hironaka decomposition of eq. (E.1). Deﬁning
g2 = s12s34 +s13s24 +s14s23,
g3 = s12s23s31 +s12s24s41 +s13s34s41 +s23s34s42,
g4 = s12s23s34s41 +s12s24s43s31 +s13s32s24s41,
h3 = s12s13s14 +s12s23s24 +s23s13s34 +s24s34s14,
and setting
t2 =e2−g2, t 3 =e3−g3−h3, t 4 =e4−g4,
whereei denotes theith elementary symmetric polynomial in the variablessij, a Hironaka
decomposition of eq. (E.1) is,
C[s12,s 13,s 14,s 23,s 24,s 34]S4 =
6⨁
i=1
fiC[y1,...,y 6], (E.4)
with yi being e1, g2, t2, g3, h3, g4, andfi being 1, t3, t4, e5, t2
3, t3
3.
– 98 –
