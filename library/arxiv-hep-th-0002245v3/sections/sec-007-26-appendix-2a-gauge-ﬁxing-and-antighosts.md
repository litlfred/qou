---
doc_id: arxiv-hep-th-0002245v3
doc_title: "arXiv:hep-th/0002245v3 13 Nov 2000"
section_id: sec-007-26-appendix-2a-gauge-ﬁxing-and-antighosts
section_title: "Appendix 2.A: Gauge-ﬁxing and antighosts"
section_number: 2.6
pages: 15-19
source_pdf: 0002245v3.pdf
source_sha256: 5ee9e6cfdd557a06
toc_source: inferred
---
The BRST diﬀerential as we have introduced it is manifestly g auge-independent since
nowhere in the deﬁnitions did we ever ﬁx the gauge. That this i s the relevant dif-
ferential for the classical questions described above (cla ssical deformations of the
action, conservation laws) has been established in [19, 23] . Perhaps less obvious is
the fact that this is also the relevant diﬀerential for the qu antum questions. Indeed,
the BRST diﬀerential is usually introduced in the quantum co ntext only after the
gauge has been ﬁxed and one may wonder what is the connection b etween the above
deﬁnitions and the more usual ones.
A related aspect is that we have not included the antighosts. There is in fact a
good reason for this, because these do not enter the cohomolo gy: they only occur
through “trivial” terms because, as one says, they are in the contractible part of the
algebra [194].
To explain both issues, we ﬁrst recall the usual derivation o f the BRST symmetry.
First, one ﬁxes the gauge through gauge conditions
F I = 0, (2.26)
where the F I involve the gauge potential, the matter ﬁelds and their deri vatives.
For instance, one may take F I =∂µAI
µ (Lorentz gauge). Next, one writes down the
gauge-ﬁxed action
SF =Sinv +Sgf +Sghost (2.27)
where Sinv =
∫
dnx Lis the original gauge-invariant action, Sgf is the gauge-ﬁxing
term
Sgf =
∫
dnx bI (F I + 1
2bI) (2.28)
and Sghost is the ghost action,
Sghost = −i
∫
dnx
[
DµC J δ( ¯CIF I)
δAJ
µ
−eC JT i
J jψj δ( ¯CIF I)
δψ i
]
. (2.29)
The bI’s are known as the auxiliary ﬁelds, while the ¯CI are the antighosts. We take
both the ghosts and the antighosts to be real.
The gauge-ﬁxed action is invariant under the BRST symmetry σAI
µ = DµC I,
σψ i = −eC IT i
Ijψj, σC I = (1/2)efKJ
IC JC K, σ ¯CI = ibI and σbI = 0. This follows
from the gauge-invariance of the original action as well as f rom σ2 = 0. σ coincides
with s on AI
µ, ψi and C I but we use a diﬀerent letter to avoid confusion. One can
view the auxiliary ﬁelds bI as the ghosts for the (abelian) gauge shift symmetry
¯CI → ¯CI +ǫI under which the original Lagrangian is of course invariant s ince it does
not depend on the antighosts.
To derive the Ward-Slavnov-Taylor identities associated w ith the original gauge
symmetry and this additional shift symmetry, one introduce s sources for the BRST
variations of all the variables, including the antighosts a nd the auxiliary bI -ﬁelds.
This yields
Stotal =Sinv +Sgf +Sghost +Ssources (2.30)
with
Ssources = −
∫
dnx (σAI
µK µ
I +σψ iKi +σC ILI + ibIM I ) (2.31)
where K µ
I , Ki, LI and MI are respectively the sources for the BRST variations of
AI
µ, ψi, C I and ¯CI. We shall also denote by N I the sources associated with bI .
The antighosts ¯CI, the auxiliary ﬁelds bI and their sources deﬁne the “non-minimal
sector”.
The action Stotal fulﬁlls the identity
(Stotal,S total) = 0 (2.32)
where the “antibracket” ( , ) is deﬁned by declaring the sources to be conjugate to
the corresponding ﬁelds, i.e.,
(AI
µ(x),K ν
J (y)) = δI
Jδν
µδn(x −y), (C I(x),L J (y)) = δI
Jδn(x −y) etc. (2.33)
The generating functional Γ of the one-particle irreducibl e proper vertices coincides
with Stotal to zeroth order in ℏ ,
Γ = Stotal + ℏ Γ (1) +O(ℏ 2). (2.34)
The perturbative quantum problem is to prove that the renorm alized ﬁnite Γ,
obtained through the addition of counterterms of higher ord ers in ℏ to Stotal , obeys
the same identity,
(Γ, Γ) = 0 (2.35)
These are the Ward-Slavnov-Taylor identities (written in Zinn-Justin form) associated
with the original gauge symmetry and the antighost shift sym metry. The problem
involves two aspects: anomalies and stability.
General theorems [172, 163, 164] guarantee that to lowest or der in ℏ , the breaking
∆ k of the Ward identity,
(Γ, Γ) = ℏ k∆ k +O(ℏ k+1), (2.36)
is a local functional. The identity (Γ , (Γ, Γ)) = 0, then gives the lowest order consis-
tency condition
S∆ k = 0, (2.37)
where S is the so-called (linearized) Slavnov operator, S · = (Stotal, ·) which fulﬁlls
S2 = 0 because of (2.32). Trivial anomalies of the form SΣ k can be absorbed through
the addition of ﬁnite counterterms, so that, in the absence o f non trivial anomalies,
(2.35) can be fulﬁlled to that order. Hence, non trivial anom alies are constrained by
the cohomology of S in ghost number 1.
The remaining counterterms Sk of that order must satisfy
SSk = 0, (2.38)
in order to preserve the Ward identity to that order. Solutio ns of the form
S(something) can be removed through ﬁeld redeﬁnitions or a ch ange of the gauge
conditions. The question of stability in the minimal, physi cal, sector is the question
whether any non trivial solution of this equation can be brou ght back to the form
Sinv by redeﬁnitions of the coupling constants and ﬁeld redeﬁnit ions. Thus, it is the
cohomology of S in ghost number 0 which is relevant for the analysis of stabil ity.
As it has been deﬁned, S acts also on the sources and depends on the gauge-ﬁxing.
However, the gauge conditions can be completely absorbed th rough a redeﬁnition of
the antiﬁelds
A∗µ
I = K µ
I + δΨ
δAI
µ
, (2.39)
ψ∗
i = Ki + δΨ
δψ i, (2.40)
¯C ∗I = M I + δΨ
δ ¯CI
, (2.41)
C ∗
I = LI + δΨ
δC I, (2.42)
b∗I = N I + δΨ
δbI
, (2.43)
where, in our case, Ψ is given by
Ψ = i ¯CI(F I + 1
2bI). (2.44)
This change of variables does not aﬀect the antibracket (”ca nonical transformation
generated by Ψ”). In terms of the new variables, Stotal becomes
Stotal =Sinv −
∫
dnx
[
(sAI
µ)A∗µ
I + (sψi)ψ∗
i + (sC I)C ∗
I
]
+SNonMin (2.45)
where the non-minimal part is just
SNonMin = −i
∫
dnx bI ¯C ∗I (2.46)
The Slavnov operator becomes then
S =s + i
∫
dnx
[
bI(x) δ
δ ¯CI(x) − ¯C ∗I(x) δ
δb∗I (x)
]
(2.47)
where here, s acts on the variables AI
µ, ψi, C I of the “minimal sector” and on their
antiﬁelds A∗µ
I , ψ∗
i , C ∗
I and takes exactly the form given in (2.8), while the remainin g
piece is contractible and does not contribute to the cohomol ogy (see appendix B).
Thus, H(S) and H(s) are isomorphic, as are H(S|d) and H(s|d): any cocycle of S
may be assumed not to depend on the variables ¯CI, ¯C ∗I, b∗I and bI of the “non-
minimal sector” and is then a cocycle of s. Furthermore, for chains depending on the
variables of the minimal sector only, s-coboundaries and S-coboundaries coincide.
Hence, the cohomological problems indeed reduce to computi ng H(s) and H(s|d).
Remarks:
(i) Whereas the choice made above to introduce sources also f or the antighosts ¯CI
and the auxiliary bI ﬁelds is motivated by the desire to have a symmetrical descri ption
of ﬁelds and sources with respect to the antibracket (2.33) a nd a BRST transformation
that is canonically generated on all the variables, other au thors prefer to introduce
sources for the BRST variations of the variables AI
µ,ψi andC I only. In that approach,
the ﬁnal BRST diﬀerential in the physical sector is the same a s above, but the non
minimal sector is smaller and consists only of ¯CI and bI.
(ii) In the case of standard Yang-Mills theories in four dime nsions, one may won-
der whether one has stability of the complete action (2.30) n ot only in the relevant,
physical sector but also in the gauge-ﬁxing sector, i.e., wh ether linear gauges are
stable. Stability of linear gauges can be established by imp osing legitimate auxiliary
conditions. In the formalism where the antighosts and auxil iary ﬁelds have no an-
tiﬁelds, these auxiliary conditions are the gauge conditio n and the ghost equation,
ﬁxing the dependence of Γ on bI and ¯CI respectively. The same result can be re-
covered in the approach with antiﬁelds for the antighosts an d the auxiliary ﬁelds.
The dependence of Γ on the variables of the non minimal sector is now ﬁxed by the
same ghost equation as before, while the gauge condition is m odiﬁed through the
additional term −i ¯C ∗
IbI . In addition, one imposes: δΓ/δ ¯C ∗
I = −ibI and δΓ/δb∗
I = 0.
(iii) One considers sometimes a diﬀerent cohomology, the so -called gauge-ﬁxed
BRST cohomology, in which there is no antiﬁeld and the equati ons of motion of the
gauge-ﬁxed theory are freely used. This cohomology is parti cularly relevant to the
”quantum Noether method” for gauge-theories [150, 151]. Th e connection between
the BRST cohomology discussed here and the gauge-ﬁxed cohom ology is studied in
[136, 26], where it is shown that they are isomorphic under ap propriate conditions
which are explicitly stated.
