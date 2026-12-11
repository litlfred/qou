---
doc_id: arxiv-2005.12667v1
doc_title: "Circuit Quantum Electrodynamics"
section_id: sec-070-2-coupling-to-an-lc-oscillator
section_title: "Coupling to an LC oscillator"
section_number: 2
pages: 63-63
source_pdf: 2005.12667v1.pdf
source_sha256: abb05ed2a9b721fd
toc_source: outline
doc_brief: "Circuit Quantum Electrodynamics — 80 sections: Circuit Quantum Electrodynamics; Contents; I Introduction"
---
As a model for the simplest realization of circuit QED,
we now replace the voltage source by an LC oscillator, see
Fig. 34(b). The derivation follows the same steps as before,
now with Vg + ˙ΦB −˙ΦA = 0 and IA + IB = 0 because of
the diﬀerent choice of orientation for branch A. Moreover,
at the node labelled BC we have IB = IC. Eliminating
ΦB as before and using the constitutive relations for the
capacitance C and inductance L of the LC oscillator
to express the current through the oscillator branch as
IC = C ¨ΦC + ΦC/L, we ﬁnd
C ¨ΦC + ΦC
L = Cg(¨ΦA −¨ΦC).
(A6)
In contrast to the above example, ΦC is now a dynamical
variable in it’s own right rather than being simply set
by a voltage source. Together with Equation (A3) which
still holds, Eq. (A6) can equivalently be derived using the
Euler-Lagrange equations with the Lagrangian
L = LT + LLC,
(A7)
where LT is given in Eq. (A4) and LLC = C
2 ˙Φ2
C −
1
2LΦC.
It is convenient to write Eq. (A7) as L = T −V with
T = 1
2ΦT CΦ and V = ΦC/2L−EJ cos ϕA where we have
deﬁned the vector Φ = (ΦA, ΦC)T and the capacitance
matrix
C =
 
CΣ + Cg
−Cg
−Cg
C + Cg
!
.
(A8)
Deﬁning the vector of conjugate momenta
Q
=
(QA, QC)T , the Hamiltonian is then (Goldstein et al.,
2001)
H = 1
2QT C−1Q + V
= (C + Cg)
2 ¯C2
Q2
A + Cg
¯C2 QAQC −EJ cos ϕA
+ (CΣ + Cg)
2 ¯C2
Q2
C + ΦC
2L ,
(A9)
where we have deﬁned ¯C2 = CgCΣ + CgC + CΣC. The
limit Cg ≪CΣ, C results in the simpliﬁed expression
H ≃

QA + Cg
C QC
2
2CΣ
−EJ cos ϕA + HLC,
(A10)
with HLC = Q2
C
2C + ΦC
2L the Hamiltonian of the LC circuit.
By promoting the ﬂux and charge variables to operators,
and deﬁning ˆn = ˆQA/2e, ˆnr = (Cg/C) ˆQC/2e and diago-
nalizing ˆHLC as in Sec. II.A, we arrive at Eq. (29) for a
single mode m = r.
Equation (A10) can easily be generalized to capacitive
coupling between other types of circuits, such as resonator-
resonator, transmon-transmon or transmon-transmission
line coupling by simply replacing the potential energy
terms −EJ cos ϕA and Φ2
C/2L to describe the type of
circuits in question. This leads, for example, to Eq. (133)
for two capacitively coupled transmons after introducing
ladder operators as in Eqs. (23) and (24).
