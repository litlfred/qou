---
doc_id: arxiv-hep-th-0002245v3
doc_title: "arXiv:hep-th/0002245v3 13 Nov 2000"
section_id: sec-088-125-appendix-12a-gauge-covariance-of-global-symm
section_title: "Appendix 12.A: Gauge covariance of global symmetries"
section_number: 12.5
pages: 122-124
source_pdf: 0002245v3.pdf
source_sha256: 5ee9e6cfdd557a06
toc_source: inferred
---
(12.1) and (12.2) can be achieved because the equations of mo tion are gauge covariant.
This is seen as follows. Consider an n-formI ∈ I which vanishes weakly,I ≈ 0. This
is equivalent to I = δ ˆK for some n-form ˆK. The equations of motion are gauge
covariant in the sense that one has δA∗µ
I = Lµ
I (x, [F,ψ ]D) and δψ ∗
i = Li(x, [F,ψ ]D)
where theLµ
I (x, [F,ψ ]D) are in the adjoint representation of G and theLi(x, [F,ψ ]D) in
the representation dual to the representation of the ψi (cf. section 8.1). In particular,
δ is stable in the space of G-invariant functionsfinv(x, [F,ψ,A ∗,ψ ∗,C ∗]D), i.e., it maps
this space into itself. We can thus choose
ˆK = dnx
[
A∗µ
I ˆQI
µ(x, [F,ψ ]D) +ψ∗
i ˆQi(x, [F,ψ ]D)
+(DνA∗µ
I ) ˆQIν
µ (x, [F,ψ ]D) + (Dνψ∗
i ) ˆQiν(x, [F,ψ ]D) +...
]
where ˆK is G-invariant. Note that ˆK contains in general covariant derivatives of
antiﬁelds. To deal with these terms, we write
ˆK = dnx [A∗µ
I QI
µ +ψ∗
iQi +DνRν] ,
QI
µ = ˆQI
µ −Dν ˆQIν
µ +... ,
Qi = ˆQi −Dν ˆQiν +... ,
Rν = A∗µ
I ˆQIν
µ +ψ∗
i ˆQiν +... .
Since Rν is G-invariant, we have DνRν =∂νRν and thus
ˆK = K +dR ,
K = dnx [A∗µ
I QI
µ +ψ∗
iQi] ,
R = ( −)n 1
(n−1)!dxµ1...dx µn−1ǫµ1...µnRµn.
Using this in I =δ ˆK, we get
I +dδR =sK
because the G-invariance of K implies δK =sK.
(12.1) follows by setting I = −dj where j ∈ I is a conserved current (we have
dj =Dj ∈ I ). Namely the above formula gives in this case d(j −δR) = −sK. Note
thatj −δR is equivalent toj and gauge invariant (due to δR ≈ 0 and δR ∈ I ). Hence
we can indeed choose the basis {j∆ } of the inequivalent gauge invariant currents such
that dj∆ = −sK∆ with K∆ as in (12.1).
Now consider the equation P (F ) ≈ dI n−1 with I n−1 ∈ I . Setting I = P (F ) −
dI n−1, the above formula gives P (F ) −d(I n−1 −δR) = sK. Hence, we can choose all
I n−1
A such that PA(F ) = sKA +dI n−1
A with KA as in (12.2).
