---
doc_id: arxiv-1106.3614v1
doc_title: "Laser cooling of a nanomechanical oscillator into its quantum ground state"
section_id: sec-004-a-simplified-result-under-rwa-216m2-1-and-weak-c
section_title: "a Simplified Result under RWA (2/16m2 1) and Weak-Coupling (G )"
section_number: null
pages: 9-10
source_pdf: 1106.3614v1.pdf
source_sha256: 89ec13e4235ae021
toc_source: outline
doc_brief: "Laser cooling of a nanomechanical oscillator into its quantum ground state — 17 sections: Front matter; Acknowledgements; A Classical Derivation of Transduc"
---
Assuming that ∆= ωm and that we care mainly about the system response around ωm (where ˆb(ω) is peaked), the relation
(A18) can be simpliﬁed,
ˆb(ω) =
−√γiˆbin(ω)
i(ωm −ω)+γ/2 + 2iG
κ
p
κe/2 ˆain +
√
κ′ ˆain,i(ω)
i(ωm −ω)+γ/2
+O
 G
2ωm

(A19)
and we drop the term ∝
1
2ωm (RWA).
We ﬁnd using the input-output boundary condition
ˆaout(ω) = ˆain(ω)+
p
κe/2 ˆa(ω)+ELOδ(ω)
(A20)
= ˆain(ω)

1−κe
κ + 4|G|2
κ
κe
2κ
1
i(ωm −ω)+γ/2

+ ˆain,i(ω)
 
−
r
2κ′κe
κ2
+ 4|G|2
κ
r
κ′κe
2κ2
1
i(ωm −ω)+γ/2
!
+ˆbin(ω)
 
iG
r
2γiκe
κ2
1
i(ωm −ω)+γ/2
!
+ELOδ(ω)
= s11(ω) ˆain(ω)+nopt(ω) ˆain,i(ω)+s12(ω)ˆbin(ω)+ELOδ(ω)
(A21)
with the scattering matrix elements above deﬁned as in Ref. [9]. For the case where the mechanical bath is at zero temperature,
the spectral density will be given simply by |s11(ω)|2 + |nopt(ω)|2 + |s12(ω)|2 = 1, as a result of all input ﬂuctuations being
uncorrelated, and therefore no feature is present at the mechanical frequency.
For the case of the nb > 0, we ﬁnd the autocorrelation of the detected normalized photocurrent ˆI(t) = ˆaout(t)+ ˆa†
out(t) to be
SII(ω) = |s11(ω)|2 +|nopt(ω)|2 +|s12(ω)|2(nb +1)+|s12(−ω)|2nb
= 1+nb(|s12(ω)|2 +|s12(−ω)|2)
= 1+ κe
2κ
4|G|2
κ

γinb/γ
(ωm −ω)2 +(γ/2)2 +
γinb/γ
(ωm +ω)2 +(γ/2)2

= 1+ κe
2κ
8|G|2
κ
¯Sbb(ω)
(A22)
where for the last step we’ve used the fact that in the highly sideband-resolved regime, ¯n = γinb/γ.
