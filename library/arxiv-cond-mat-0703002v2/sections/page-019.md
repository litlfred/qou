---
doc_id: arxiv-cond-mat-0703002v2
doc_title: "Charge insensitive qubit design derived from the Cooper pair box"
section_id: page-019
section_title: "Page 19"
section_number: null
pages: 19-19
source_pdf: 0703002v2.pdf
source_sha256: d46c9a6a9e5a1c09
toc_source: undetermined
doc_brief: "Charge insensitive qubit design derived from the Cooper pair box — 21 sections: Page 1; Page 2; Page 3"
---
The 2π-periodicity of ψ(ϕ) translates into a pseudo-
periodicity of g(x) with characteristic exponent ν =
−2(ng −k), where k ∈Z.
Following the notation of
Meixner and Sch¨afke [57], Eq. (B2) is solved by the
Floquet-type solution meν(q = −EJ
2EC , x). Accordingly,
the eigenenergies E are ﬁxed by Mathieu’s characteris-
tic value, see Eq. (2.2), and the wavefunctions can be
represented as
ψm(ϕ) = exp(ingϕ)
√
2
me−2[ng−k(m,ng)]

−EJ
2EC
, ϕ
2

.
(B3)
The integer numbers k have to be chosen in such a
way to correctly sort the eigenenergies and eigenstates.
This implies that k becomes a function of the band index
m and the eﬀective oﬀset charge ng. Extending Cottet’s
treatment [16] to cover the full range ng ∈R, we ﬁnd
that this function is given by
k(m, ng) =
X
ℓ=±1
[int(2ng + ℓ/2) mod 2]
(B4)
× [int(ng) + ℓ(−1)m{(m + 1) div 2}].
Here, int(x) rounds to the integer closest to x, a mod b
denotes the usual modulo operation, and a div b gives the
integer quotient of a and b.
APPENDIX C: PERTURBATION THEORY FOR
THE LARGE EJ/EC LIMIT
For completeness, we brieﬂy review the perturbative
approach employed in Sections II C and III for large
EJ/EC. Starting from the Hamiltonian in the phase ba-
sis, Eq. (B1), one notes that the Josephson energy acts
as a strong “gravitational force” on the rotor, eﬀectively
restricting the angle ϕ to small values around zero. This
motivates (i) the neglect of the periodic boundary condi-
tion, and (ii) the expansion of the cosine for small angles.
Keeping terms up to fourth order, this yields the poten-
tial energy −EJ + EJϕ2/2 −EJϕ4/24.
The Hamiltonian can now be viewed as a harmonic
oscillator with a quartic perturbation describing the
leading-order anharmonicity. Due to (i), the “vector po-
tential” ng can be eliminated by a gauge transformation,
and the resulting Hamiltonian can be cast in the form of
a Duﬃng oscillator
H =
p
8ECEJ(ˆb†ˆb + 1/2) −EJ −EC
12 (ˆb + ˆb†)4,
(C1)
where ˆb, ˆb† denote the regular annihilation and creation
operators for the harmonic oscillator approximating the
transmon. The leading-order correction to the eigenen-
ergies arising from the quartic term is given by
E(1)
j
= −EC
12 ⟨j | (ˆb + ˆb†)4 | j ⟩= −EC
12 (6j2 + 6j + 3).
(C2)
Note that in this section, | j ⟩denotes the pure harmonic
oscillator state in the absence of any anharmonicity. The
leading-order correction to the state | j ⟩,
| j ⟩(1) = −EC
12
X
i̸=j
⟨i | (ˆb + ˆb†)4 | j ⟩
Ei −Ej
| i ⟩,
(C3)
causes a mixing of | j ⟩with the states | j ± 4 ⟩and
| j ± 2 ⟩.
Noting that for large EJ/EC the Cooper pair number
operator can be reexpressed in terms of
ˆn = −i
 EJ
8EC
1/4 1
√
2(ˆb −ˆb†),
(C4)
it is straightforward to evaluate the asymptotic expres-
sions for the matrix elements of ˆn, ˆn2 involved in the
charge ﬂuctuations (see Section II D) and the coupling
strength (see Section III A).
APPENDIX D: CANONICAL
TRANSFORMATION
The elimination of the interaction term in Eq. (3.2) to
lowest order in gi,i+1/∆i (in the dispersive limit) can
be accomplished by a canonical transformation ˆH′ =
ˆD ˆH ˆD†. Writing the unitary operator in the form ˆD =
exp[ ˆS −ˆS†], we ﬁnd that the appropriate generator for
the lowest three qubit states is given by
ˆS =
X
i
βiˆa | i + 1 ⟩⟨i | .
(D1)
Here, the parameters βi are deﬁned as
βi =
gi,i+1
ωi,i+1 −ωr
= gi,i+1
∆i
.
(D2)
Employing the Baker-Campbell-Hausdorﬀrelation and
retaining terms up to order g2
ij/∆2
i , we obtain the trans-
formed Hamiltonian
ˆH′ =
X
i
ℏωi | i ⟩⟨i | + ℏωrˆa†ˆa +
X
i
ℏχi,i+1 | i + 1 ⟩⟨i + 1 |
−ℏχ01ˆa†ˆa | 0 ⟩⟨0 | +
∞
X
i=1
ℏ(χi−1,i −χi,i+1)ˆa†ˆa | i ⟩⟨i |
+
X
i
ℏηiˆaˆa | i + 2 ⟩⟨i | + h.c.
(D3)
with
ηi = gi,i+1gi,i+2[(ωi+1 −ωi+2) −(ωi −ωi+1)]
2(ωi+1 −ωi −ωr)(ωi+2 −ωi+1 −ωr)
(D4)
and χij deﬁned in Eq. (3.10).
The terms in the last
line of Eq. (D3) describe two-photon transitions, and are
negligible as compared to the remaining terms due to the
smallness of the parameters ηi.
