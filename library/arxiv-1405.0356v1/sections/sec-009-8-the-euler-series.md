---
doc_id: arxiv-1405.0356v1
doc_title: "Introduction to 1 -summability and resurgence"
section_id: sec-009-8-the-euler-series
section_title: "The Euler series"
section_number: 8
pages: 17-18
source_pdf: 1405.0356v1.pdf
source_sha256: 7b317d0f45080113
toc_source: outline
doc_brief: "Introduction to 1 -summability and resurgence — This text is about the mathematical use of certain divergent power series. The ﬁrst part is an introduction to 1-summability."
---
The Euler series
The Euler series ˜ΦE(t) = P
n≥0(−1)nn!tn+1 is a classical example of divergent formal series.
We write it “at ∞” as
˜ϕE(z) =
X
n≥0
(−1)nn!z−n−1.
(38)
Clearly, its Borel transform is the geometric series
ˆϕE(ζ) =
X
n≥0
(−1)nζn =
1
1 + ζ ,
(39)
which is convergent in the unit disc and sums to a meromorphic function.
The divergence
of ˜ϕE(z) is reﬂected in the non-entireness of ˆϕE, which has a pole at −1 (cf. Lemma 4.2).
17
Observe that ˜ΦE(t) can be obtained as the unique formal solution to a diﬀerential equation,
the so-called Euler equation:
t2 d˜Φ
dt + ˜Φ = t.
With our change of variable z = 1/t, the Euler equation becomes −∂˜ϕ + ˜ϕ = z−1; applying the
formal Borel transform to the equation itself is an eﬃcient way of checking the formula for ˆϕE(ζ):
a formal series without constant term ˜ϕ is solution if and only if its Borel transform ˆϕ satisﬁes
(ζ+1) ˆϕ(ζ) = 1 (cf. Lemma 4.5) and, since 1+ζ is invertible in the ring C[[ζ]], the only possibility
is ˆϕE(ζ) = (1 + ζ)−1.
Formula (39) shows that ˆϕE(ζ) is holomorphic and bounded in a neighbourhood of R+ in C,
hence ˆϕE ∈N0(R+). The Euler series is thus ﬁne-summable in the direction of R+ and has a
Borel sum ϕE = L0B ˜ϕE holomorphic in the half-plane Π0 = { ℜe z > 0 }. The ﬁrst part of (35)
shows that this function ϕE is a solution of the Euler equation in the variable z.
Remark 8.1. The series ˜ΦE(t) appears in Euler’s famous 1760 article De seriebus divergentibus,
in which Euler introduces it as a tool in one of his methods to study the divergent numerical
series
1 −1! + 2! −3! + · · · ,
which he calls Wallis’ series—see [Bar79] and [Ra12a]. Following Euler, we may adopt ϕE(1) ≃
0.59634736 . . . as the numerical value to be assigned this divergent series.
The discussion of this example continues in Section 10; in particular, we shall see how Borel
sums can be deﬁned in other half-planes than the ones bisected by R+ and that ϕE admits an
analytic continuation outside Π0 (cf. Remark 7.6).
