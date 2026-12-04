---
doc_id: arxiv-math-0305113v3
doc_title: "6j SYMBOLS FOR Uq(sl2) AND NON-EUCLIDEAN TETRAHEDRA"
section_id: sec-010-43-euclidean-limit-of-the-6j-symbol
section_title: "Euclidean limit of the 6j symbol"
section_number: 4.3
pages: 21-22
source_pdf: arxiv-math-0305113v3.pdf
source_sha256: 7b42bc025aa8212e
toc_source: outline
doc_brief: "6j SYMBOLS FOR Uq(sl2) AND NON-EUCLIDEAN TETRAHEDRA — W e relate the semiclassical asymptotics of the 6 j symbols for the quantized enveloping algebra Uq(sl2) at q a root of unity (resp."
---
sides of (3) as the level is taken to inﬁnity much faster than the labe ls.
Proposition 4.3.1. Let jab ∈ [0, (r − 2)/2] and δab be half-integers, for 1 ≤ a <
b ≤ 4, and p ≥ 3 an integer. Let jab(k) = kjab + δab. Then
{
j12(k) j23(k) j13(k)
j34(k) j14(k) j24(k)
}
q=exp(πi/r(kp))
∼
{
j12(k) j23(k) j13(k)
j34(k) j14(k) j24(k)
}
q=1
.
The proof relies on the
Lemma 4.3.2. There exist C, c > 0 such that if r/n < c then | ln ([n]!/n!) | <
Cn 3r−2.
Proof. Applying the logarithm to (4) gives
ln[n]! =
n∑
j=1
ln
(
sin
(πj
r
))
− ln
(
sin
(π
r
))
.
Note that | sin(x) − x| < x3
6 and ln(sin( x)) = ln( x) + (sin( x) − x)/y for some
y ∈ [x, sin(x)]. For x suﬃciently small,
sin(x) ∈ [x − x3
6 , x], y > x/ 2
which implies
| ln(sin(x)) − ln(x)| < x3
6
2
x = x2
3 .
Hence
| ln[n]! − ln n!| <
n∑
j=1
1
3 (( πj
r )2 + ( π
r )2) < n
3 (( πn
r )2 + ( π
r )2) < 2π2n3
3r2 .
□
Proof of 4.3.1: By Lemma 4.3.2 and Racah’s formula (6), since the number of
terms in the sum grows linearly with k. □
22 YUKA U. TAYLOR AND CHRISTOPHER T. WOODW ARD
