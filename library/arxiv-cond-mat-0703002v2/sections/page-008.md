---
doc_id: arxiv-cond-mat-0703002v2
doc_title: "Charge insensitive qubit design derived from the Cooper pair box"
section_id: page-008
section_title: "Page 8"
section_number: null
pages: 8-8
source_pdf: 0703002v2.pdf
source_sha256: d46c9a6a9e5a1c09
toc_source: undetermined
doc_brief: "Charge insensitive qubit design derived from the Cooper pair box — 21 sections: Page 1; Page 2; Page 3"
---
the relevant resonator mode is the ℓ= 2 mode (volt-
age antinode at the center of the resonator), and it can
be described by a simple LC oscillator [19]. In the real-
istic limit of large resonator capacitance Cr ≫CΣ, the
quantization of the circuit results in the eﬀective Hamil-
tonian
ˆH =4EC(ˆn −ng)2 −EJ cos ˆϕ + ℏωrˆa†ˆa
+ 2βeV 0
rmsˆn(ˆa + ˆa†),
(3.1)
see Appendix A for the detailed derivation. Here, ωr =
1/√LrCr denotes the resonator frequency, and ˆa (ˆa†)
annihilates (creates) one photon in the transmission line.
The root mean square voltage of the local oscillator is
denoted by V 0
rms =
p
ℏωr/2Cr. The parameter β is de-
ﬁned as the ratio of the gate capacitance and the total
capacitance, β = Cg/CΣ.
Rewriting the Hamiltonian in the basis of the uncou-
pled transmon states | i ⟩, one obtains the generalized
Jaynes-Cummings Hamiltonian
ˆH = ℏ
X
j
ωj | j ⟩⟨j | + ℏωrˆa†ˆa + ℏ
X
i,j
gij | i ⟩⟨j | (ˆa + ˆa†),
(3.2)
with coupling energies
ℏgij = 2βeV 0
rms⟨i | ˆn | j ⟩= ℏg∗
ji.
(3.3)
The general expression (3.2) can be signiﬁcantly sim-
pliﬁed by examining the matrix elements ⟨i | ˆn | j ⟩, and
invoking the rotating wave approximation. First, note
that the asymptotic behavior of the matrix elements
can be evaluated within the perturbative approach in-
troduced in Section II C and detailed in Appendix C.
Asymptotically, the number operator assumes the form
ˆn = −i(EJ/8EC)1/4(ˆb −ˆb†)/
√
2, so that
|⟨j + 1 | ˆn | j ⟩| ≈
r
j + 1
2
 EJ
8EC
1/4
,
(3.4)
|⟨j + k | ˆn | j ⟩|
EJ/EC→∞
−−−−−−−→0
(3.5)
with |k| > 1, and ˆb, ˆb† denoting the annihilation and
creation operator for the harmonic oscillator approxi-
mating the transmon. It is interesting to note that oﬀ-
diagonal matrix elements with an even diﬀerence k be-
tween states fall oﬀexponentially, which can be under-
stood from the point of view of the parity of the states,
as well as from the fact that the leading anharmonic per-
turbation (ˆb+ˆb†)4 does not mix even and odd states. By
contrast, matrix elements with odd k > 1 show a slower
power-law type decay as EJ/EC →∞. This is illustrated
in Fig. 7(a). From Eqs. (3.4) and (3.5) we conclude that
nearest-neighbor coupling gi,i±1 constitutes the only rel-
evant coupling in the large EJ/EC limit.
Finally, employing the rotating wave approximation to
eliminate terms describing the simultaneous excitation
(de-excitation) of both the transmon and the resonator,
we arrive at the eﬀective generalized Jaynes-Cummings
Hamiltonian
ˆH =ℏ
X
j
ωj | j ⟩⟨j | + ℏωrˆa†ˆa
(3.6)
+

ℏ
X
i
gi,i+1 | i ⟩⟨i + 1 | ˆa† + h.c.

.
We remark that in contrast to the regular Jaynes-
Cummings Hamiltonian, this generalized version does
not allow for an exact analytical solution. The Hamilto-
nian remains block diagonal. However, due to the pres-
ence of many transmon levels and nearest neighbor cou-
pling, the tridiagonal blocks grow in size, and the solution
of the general case requires numerical methods. The dis-
persive limit allows for analytical solutions as we show in
Section III B.
A.
The coupling strength of the transmon
Despite the exponentially decreasing charge dispersion
for large EJ/EC, the coupling between cavity and trans-
mon, expressed by the coupling energies ℏgij, does not
become small but in fact even increases. This is a central
message of this paper, and it is crucial for utilizing the
transmon system as an actual qubit.
Mathematically, the couplings gij are determined by
a prefactor containing the capacitance ratio β, the rms
voltage of the local oscillator V 0
rms, and by a matrix el-
ement of the number operator for Cooper pairs, which
depends on the energy ratio EJ/EC.
It is interesting
to note that there is a fundamental upper bound to the
magnitude of the prefactor. To see this, we rewrite
2βeV 0
rms
ℏωr
= 4β
r α
ǫr
,
(3.7)
where we have used the relation Cr = ǫrπ/2ωrZ0 valid
for a half-wave transmission line resonator, and α =
e2/4πǫ0ℏc denotes the ﬁne structure constant. For re-
alistic values of the eﬀective dielectric constant, this lim-
its the relative coupling to about 10% of the resonator
frequency ωr.
While the magnitude of the prefactor is limited, the
relevant matrix elements between neighboring transmon
states exhibit an approximate power-law increase as a
function of EJ/EC, as depicted in Fig. 7. As a result
of Eq. (3.4), the couplings gi,i+1 asymptotically increase
as (EJ/EC)1/4 [40]. Comparing this with Eq. (2.14), we
ﬁnd that the increase of gi,i+1 can be directly related to
the increase of the charge number ﬂuctuations. We em-
phasize that the parameters β and EJ/EC can be tuned
separately; β is essentially determined by the geometry
of the device, while EJ/EC can be tuned in situ by the
external magnetic ﬂux up to a maximum value ﬁxed by
the device design.
