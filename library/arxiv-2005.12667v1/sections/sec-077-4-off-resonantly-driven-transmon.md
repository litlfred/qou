---
doc_id: arxiv-2005.12667v1
doc_title: "Circuit Quantum Electrodynamics"
section_id: sec-077-4-off-resonantly-driven-transmon
section_title: "Off-resonantly driven transmon"
section_number: 4
pages: 67-67
source_pdf: 2005.12667v1.pdf
source_sha256: abb05ed2a9b721fd
toc_source: outline
doc_brief: "Circuit Quantum Electrodynamics — 80 sections: Circuit Quantum Electrodynamics; Contents; I Introduction"
---
We derive Eq. (132) describing the ac-Stark shift re-
sulting from an oﬀ-resonant drive on a transmon qubit.
Our starting point is Eq. (129) which takes the form
ˆH(t) = ℏωqˆb†ˆb −EC
2 (ˆb†)2ˆb2 + ℏϵ(t)ˆb† + ℏϵ∗(t)ˆb, (B33)
where we have deﬁned ϵ(t) = ε(t)e−iωdt−iφd. To account
for a possible time-dependence of the drive envelope ε(t)
it is useful to apply the time-dependent displacement
transformation
ˆU(t) = eα∗(t)ˆb−α(t)ˆb†.
(B34)
Under ˆU(t), ˆb transforms to ˆU †ˆb ˆU = ˆb −α(t), while
ˆU † ˙ˆU = ˙α∗(t)ˆb −˙α(t)ˆb†.
(B35)
Using these expressions, the transformed Hamiltonian
becomes
ˆH′ = ˆU †H ˆU −i ˆU † ˙ˆU
≃ℏωq(ˆb†ˆb −α∗ˆb −αˆb†)
−EC
2 [(ˆb†)2ˆb2 + 4|α|2ˆb†ˆb)
+ ℏϵˆb† + ℏϵ∗ˆb −iℏ( ˙α∗ˆb −˙αˆb†),
(B36)
where we have dropped fast-rotating terms and a scalar.
The choice
˙α(t) = −iωqα(t) + iϵ(t),
(B37)
cancels the linear drive term leaving
ˆH′(t) ≃[ℏωq −2EC|α(t)|2]ˆb†ˆb −EC
2 (ˆb†)2ˆb2.
(B38)
Taking a constant envelope ε(t) = ε for simplicity such
that |α(t)|2 = (ε/δq)2, the above expression takes the
compact form
ˆH′′(t) ≃1
2

ℏωq −EC
Ω2
R
2δ2q

ˆσz,
(B39)
in the two-level approximation which is Eq. (132) of the
main text.
It is instructive to obtain the same result now using the
Schrieﬀer-Wolﬀapproach. Assuming a constant envelope
ε(t) = ε and with φd = 0 for simplicity, our starting point
is
ˆH = ℏδqˆb†ˆb −EC
2 (ˆb†)2ˆb2 + ℏε(ˆb† + ˆb),
(B40)
in a frame rotating at ωd and where δq = ωq −ωd. We
treat the drive as a perturbation and apply the second
order formula Eq. (B7) to obtain
ˆHU ≃ℏδqˆb†ˆb −EC
2 (ˆb†)2ˆb2
+|ε|2 X
j
 
j
δq −EC(j−1)
ℏ
−
j + 1
δq −ECj
ℏ
!
|j⟩⟨j|
≃ℏδqˆb†ˆb −EC
2 (ˆb†)2ˆb2 −2EC
|ε|2
δ2q
ˆb†ˆb −|ε|2
δq
,
(B41)
where |j⟩is used to label transmon states, as before.
In the last approximation we have kept only terms to
O(jEC/δq). This agrees with Eq. (B38) for |α|2 = |ε/δq|2.
More accurate expressions can be obtained by going to
higher order in perturbation theory (Schneider et al.,
2018).
