---
doc_id: jensen-nenciu2006a
doc_title: "The Fermi Golden Rule and its Form at Thresholds in Odd Dimensions"
section_id: sec-006-52-schrodinger-operators-in-one-dimension
section_title: "Schr¨odinger operators in one dimension"
section_number: 5.2
pages: 22-25
source_pdf: jensen-nenciu2006a.pdf
source_sha256: e99a95b9c1173bf1
toc_source: inferred
doc_brief: "The Fermi Golden Rule and its Form at Thresholds in Odd Dimensions — Let H be a Schr¨odinger operator on a Hilbert space H, such that zero is a non- degenerate threshold eigenvalue of H with"
---
Schr¨odinger operators in one dimension
Since in the case dimension m = 1 and local short range potentials there is no bound state
at the threshold, we can only consider the two channel case. For m = 1 the expansion of
ργ(−∆+ V + κ2)−1ργ is much more complicated, due to the 1/κ singularity in the free
resolvent. The result needed is obtained from [19]. Since it was not written down explicitly
in [19], we reproduce some results needed to complete the computation.
22
The kernel of the free resolvent has the expansion
(−∆+ κ2)−1(x, y) = 1
2κe−κ|x−y|
= 1
2κ −|x −y|
2
+ κ|x −y|2
4
+ O(κ2)
= 1
κG0
−1(x, y) + G0
0(x, y) + κG0
1(x, y) + O(κ),
(5.26)
where we also introduced the notation used here. Note that the G0
j here are diﬀerent from
those deﬁned in (A.3). We also use the notation v(x) = |V (x)|1/2, U(x) = 1, if V (x) ≥0,
U(x) = −1, if V (x) < 0, such that the factorization used is V = vUv. We write w = vU.
The expansion results are obtained by studying the operator
M(κ) = U + v(−∆+ κ2)−1v,
and its inverse, see [19, (4.3)]. We have
M(κ) = 1
2αPκ−1 + M0 + M1κ + κ2r(κ),
(5.27)
where
P = α−1|v⟩⟨v|,
α = ∥v∥2,
(5.28)
and M0 −U and M1 are the integral operators given by the kernels
(M0 −U)(x, y) = −1
2v(x)|x −y|v(y),
(5.29)
M1(x, y) = 1
4v(x)|x −y|2v(y),
(5.30)
and, for β > 7, the remainder r(κ) is uniformly bounded in norm. Let Q = 1 −P, and
let S : QL2(R) →QL2(R) be the orthogonal projection onto Ker QM0Q. Then (see [19,
Theorem 5.2 and (5.18)]) Rank S ≤1, and the formula for M(κ)−1 is as follows.
M(κ)−1 = 2κ
α (1 + κf
M(κ))−1
+ 2
α(1 + κf
M(κ))−1Q(m0 + S + κm1(κ))−1Q(1 + κf
M(κ))−1
+ κ−1 2
α(1 + κf
M(κ))−1Q(m0 + S + κm1(κ))−1Sq(κ)−1S
× (m0 + S + κm1(κ))−1Q(1 + κf
M(κ))−1,
(5.31)
where we use the notation
f
M(κ) = 2
α(M0 + κM1) + O(κ2),
m(κ) = 2
αQM0Q −2
ακQ( 2
αM 2
0 −M1)Q + O(κ2)
23
≡m0 + κ(m1 + κm2(κ))
≡m0 + κm1(κ),
(5.32)
and
q(κ) = q0 + O(κ)
(5.33)
as an operator in SL2(R), with
q(0) ≡q0 = Sm1S.
(5.34)
In the formula (5.31), if QM0Q is invertible as an operator in QL2(R), i.e. S = 0, the last
term vanishes. If S̸ = 0, we have the following result (see [19, Theorem 5.2]).
Proposition 5.5. Assume S̸ = 0. Let Φ ∈SL2(R), ∥Φ∥= 1. If Ψ is deﬁned by
Ψ(x) = 1
α⟨v, M0Φ⟩+ 1
2
Z
R
|x −y|v(y)Φ(y)dy,
(5.35)
then
wΨ = Φ,
(5.36)
Ψ /∈L2(R), Ψ ∈L∞(R), and in the distribution sense
HΨ = 0.
(5.37)
Conversely, if there exists Ψ ∈L∞(R) satisfying (5.37) in the distribution sense, then
Φ = wΨ ∈SL2(R).
(5.38)
In addition,
q(0) = −2
α˜c2S,
(5.39)
with
˜c2 = 2
α2|⟨v, M0Φ⟩|2 + 1
2|⟨v, XΦ⟩|2 > 0,
(5.40)
where X is the operator of multiplication with x. The function (unique up to a factor of
modulus one)
Ψc = 1
˜cΨ
(5.41)
is called the canonical resonance function.
We are prepared to state the main result of this subsection.
Theorem 5.6 (Two channel case). Assume V satisﬁes (5.3) with β > 7, and W satisﬁes
(5.8) with γ > 5. Then we have the following results.
24
(i) If in the open channel there is no threshold resonance (i.e. S = 0), then ν ≥1.
(ii) If there is a threshold resonance in the open channel (i.e. S̸ = 0), and ⟨W12, Ψc⟩̸ = 0,
where Ψc is the canonical resonance function, then ν = −1, and
g−1 = |⟨W12, Ψc⟩|2.
(5.42)
Proof. We have to insert the expansion (5.31) into
ργ(−∆+ V + κ2)−1ργ = ργ(−∆+ κ2)−1ργ
−ργ(−∆+ κ2)−1vM(κ)−1v(−∆+ κ2)−1ργ,
(5.43)
and compute the 1
κ term. The main observation is that most of the singular terms vanish
or cancel each other. Observe that
Q(1 + κf
M(κ))−1v(−∆+ κ2)−1ργ
= 1
κQ|v⟩⟨ργ| −2
αQM0vG0
−1ργ −QvG0
0ργ + O(κ)
= −2
αQM0vG0
−1ργ −QvG0
0ργ + O(κ),
(5.44)
since by deﬁnition Pv = v and QP = 0. Insertion of the expansion (5.31) into (5.43) gives
four terms to be considered. From (5.44) follows that the third one is O(1). Computing
the 1
κ contribution from the ﬁrst two terms, one obtains (see (5.28))
1
2|ργ⟩⟨ργ| −1
2α⟨v2, 1⟩|ργ⟩⟨ργ| = 0.
(5.45)
Since in the regular case (i.e. S = 0) the fourth term does not exist, the ﬁrst part of the
theorem follows from (5.44) and (5.45). Moreover, in the case S̸ = 0, one has to consider
only the fourth term. The computation of the 1
κ coeﬃcient leads to (observe that SQ = S,
and see also (5.26), (5.33), (5.39), (5.34), (5.35), and (5.40)),
ργ(−∆+ V + κ2)−1ργ =
1
˜c2κ|ργΨ⟩⟨ργΨ| + O(1),
(5.46)
which gives (5.42), and the proof is ﬁnished.
