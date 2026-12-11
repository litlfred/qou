---
doc_id: arxiv-2005.12667v1
doc_title: "Circuit Quantum Electrodynamics"
section_id: sec-018-e-beyond-the-transmon-multilevel-artificial-atom
section_title: "E Beyond the transmon: multilevel artificial atom"
section_number: null
pages: 19-19
source_pdf: 2005.12667v1.pdf
source_sha256: abb05ed2a9b721fd
toc_source: outline
doc_brief: "Circuit Quantum Electrodynamics — 80 sections: Circuit Quantum Electrodynamics; Contents; I Introduction"
---
In the preceding sections, we have relied on a per-
turbative expansion of the cosine potential of the trans-
mon under the assumption EJ/EC ≫1. To go beyond
this regime one can instead resort to exact diagonaliza-
tion of the transmon Hamiltonian. Returning to the full
transmon-resonator Hamiltonian Eq. (29), we write (Koch
et al., 2007)
ˆH = 4ECˆn −EJ cos ˆϕ + ℏωrˆa†ˆa + 8ECˆnˆnr
=
X
j
ℏωj|j⟩⟨j| + ℏωrˆa†ˆa + i
X
ij
ℏgij|i⟩⟨j|(ˆa† −ˆa),
(59)
where |j⟩are now the eigenstates of the bare transmon
Hamiltonian ˆHT = 4ECˆn −EJ cos ˆϕ obtained from nu-
merical diagonalization and we have deﬁned
ℏgij = 2e Cg
CCΣ
Qzpf⟨i|ˆn|j⟩.
(60)
The eigenfrequencies ωj and the matrix elements ⟨i|ˆn|j⟩
can be computed numerically in the charge basis. Alterna-
tively, they can be determined by taking advantage of the
fact that, in the phase basis, Eq. (20) takes the form of a
Mathieu equation whose exact solution is known (Cottet,
2002; Koch et al., 2007).
The second form of Eq. (59) written in terms of energy
eigenstates |j⟩is a very general Hamiltonian that can
describe an arbitrary multilevel artiﬁcial atom capacitively
coupled to a resonator. Similarly to the discussion of
Sec. III.C, in the dispersive regime where |gij|√n + 1 ≪
|ωi −ωj −ωr| for all relevant atomic transitions i ↔j
and with n the oscillator photon number, it is possible
to use a Schrieﬀer-Wolﬀtransformation to approximately
diagonalize Eq. (59). As discussed in Appendix B.2, to
second order one ﬁnds (Zhu et al., 2013)
ˆH ≃
X
j
ℏ(ωj + Λj)|j⟩⟨j| + ℏωrˆa†ˆa
+
X
j
ℏχjˆa†ˆa|j⟩⟨j|,
(61)
where
Λj =
X
i
|gij|2
ωj −ωi −ωr
,
(62a)
χj =
X
i

|gij|2
ωj −ωi −ωr
−
|gij|2
ωi −ωj −ωr

.
(62b)
This result is, as already stated, very general, and can
be used with a variety of artiﬁcial atoms coupled to a
resonator in the dispersive limit. Higher order expressions
can be found in (Boissonneault et al., 2010; Zhu et al.,
2013).
