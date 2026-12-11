---
doc_id: arxiv-2509.02365v3
doc_title: "A quantization of the SL 2 ( C ) Chern-Simons invariant of tangle exteriors"
section_id: sec-036-the-pinched-limit
section_title: "The pinched limit"
section_number: null
pages: 55-55
source_pdf: 2509.02365v3.pdf
source_sha256: a6ec49b1d8cc3b2e
toc_source: outline
doc_brief: "A quantization of the SL 2 ( C ) Chern-Simons invariant of tangle exteriors — We deﬁne a sequence of invariants Zψ N of tangles with ﬂat sl2 connections (i.e."
---
54
Using the deﬁnition (A.10) of eφ and
φ(ζ)
φ(ζ + N −1) = 1 −ωNζ
1 −ωζ
we can re-write the summand as a product of terms of the form φ(θ) eφ(−θ). Applying the inversion
relation (A.11) shows that (6.10) is equal to
(6.11)
ω−6µ1 ˜µ2
N 2
N−1
X
n2,n2,n4=0
QN(ζ + n4) QN(ζS + n3 −n2)
QN(ζE + n4 −n3) QN(−ζW −n2)
× 1 −ω−Nζ
1 −ω−ζ−n4
1 −ω−N(ζ−2µ1)
1 −ω−ζ+2µ1−n2
× ω2µ1n3+˜µ2(2n2−2n4+1−N)+(N−1)(ζ+ζS+n4+n3−n2)
where QN(ζ) = ω−ζ(ζ+N−1)/2. Expanding the QN terms shows that the summand in (6.11) is
equal to ωn3(n4−n2−1) times terms not depending on n3, so summing over n3 ﬁrst gives N times
a Kronecker delta enforcing n4 = n2 + 1. Imposing this condition and simplifying the QN terms
gives
(6.12)
ω−2µ1 ˜µ2
N
N−1
X
n2=0
1 −ω−Nζ
1 −ω−ζ−n2−1
1 −ω−N(ζ−2µ1)
1 −ω−ζ+2µ1−n2 ω(N−1)(˜µ2+ζ+n2+1)
= ω(N−1−2µ1)˜µ2
N
N−1
X
n2=0
1 −ωNζ
1 −ωζ+n2+1
1 −ω−N(ζ−2µ1)
1 −ω−ζ+2µ1−n2
Expanding in geometric series then taking the sum over n2 shows that this is equal to
ω(N−1−2µ1)˜µ2
N
N−1
X
n2,s,t=0
ωs(ζ+n2+1)−t(ζZ−2µ1+n2)
= ω(N−1−2µ1)˜µ2
N−1
X
s=0
ωs(2µ1+1)
which gives the claim after further elementary algebra.
7. The pinched limit
As discussed in Deﬁnition 2.8 certain admissible colorings of a crossing are pinched, which means
the ideal octahedron assigned to them is geometrically degenerate. In Section 5 we deﬁned the
braiding away from these crossings and claimed that it is well-deﬁned at the singular limit. Here
we prove this claim and compute its matrix coeﬃcients, translating some results of [MR25] to our
conventions. We use these results to show Zψ
N recovers the link invariants of Kashaev [Kas95] and
Akutsu, Deguchi, and Ohtsuki [ADO92].
