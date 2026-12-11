---
doc_id: jensen-nenciu2006a
doc_title: "The Fermi Golden Rule and its Form at Thresholds in Odd Dimensions"
section_id: sec-012-0-then-we-have
section_title: "Then we have"
section_number: 0
pages: 34-35
source_pdf: jensen-nenciu2006a.pdf
source_sha256: e99a95b9c1173bf1
toc_source: inferred
doc_brief: "The Fermi Golden Rule and its Form at Thresholds in Odd Dimensions — Let H be a Schr¨odinger operator on a Hilbert space H, such that zero is a non- degenerate threshold eigenvalue of H with"
---
⟨f, G0
2g⟩= −⟨G0
0f, G0
0g⟩.
(A.37)
Proof. Since f, g ∈L2,s(R3), it follows from (A.5) that ⟨f, G0
2g⟩is well deﬁned. Note also
that the argument in the ﬁrst part of the proof of Lemma A.2 shows that G0
0f ∈L2(R3).
Furthermore, G0
1f = 0. Thus it follows from the resolvent expansion (A.2) that
⟨f, G0
2g⟩= lim
κ→0
1
κ2 ⟨f, (R0(−κ2) −G0
0)g⟩
(A.38)
= lim
κ→0
1
κ2
Z
ˆf(ξ)[(ξ2 + κ2)−1 −(ξ2)−1]ˆg(ξ)dξ
(A.39)
= −lim
κ→0
Z
(ξ2 + κ2)−1(ξ2)−1 ˆf(ξ)ˆg(ξ)dξ
(A.40)
= −
Z
(ξ2)−2 ˆf(ξ)ˆg(ξ)dξ = −⟨G0
0f, G0
0g⟩.
(A.41)
Above we have assumed κ > 0.
We start the simpliﬁcation process by rephrasing the results in Lemma A.2. Let
T = −G0
0vS1
and
eT = UvP0.
(A.42)
The operator T is a priori only bounded from H to H−s for s > 1/2, but Lemma A.2 shows
that it is actually bounded on H, with Ran T = P0H. We also have that eT is bounded on
H with Ran eT = S1H. Now Lemma A.2 implies that
T eT = P0
and
eTT = S1
(A.43)
as operators on H. The adjoint T ∗is the closure of the operator −S1vG0
0. Combining these
observations with Lemma A.5 one has the result that q0 is invertible in S1H with
S1q−1
0 S1 = −eT eT ∗.
(A.44)
34
Now insert into (A.35) to get
G−2 = T eT eT ∗T ∗= P0.
Similarly, using also (A.30), (A.34) and (A.8):
G0
0vS1q−1
0 S1m2S1q−1
0 S1vG0
0 = eT ∗S1m2S1 eT = P0V G0
3V P0.
(A.45)
As for the last term in (A.36), from (A.10) and (A.32) it follows that
(m0 + S1)−1 = S1 −
4π
∥Sv1∥4|Sv1⟩⟨Sv1|,
(A.46)
(S −S1q−1
0 S1m1)S1 = 0.
(A.47)
Using these results, (A.43), and (A.45), one obtains that (A.36) has the form (A.23) with
Ψc =
√
4π
∥Sv1∥2(G0
0v|Sv1⟩−P0V G0
2v|Sv1⟩).
(A.48)
This concludes the proof of the theorm.
Remark A.6. It is clear that if V decays suﬃciently rapidly, then we can expand to any
ﬁnite order, and in principle compute the coeﬃcients explicitly in terms of the operators
related to the zero resonance, zero eigenprojection, V , G0
j, and operators constructed from
these components. The computations rapidly get very complicated, and the many identities
between the various expressions complicate matters further.
