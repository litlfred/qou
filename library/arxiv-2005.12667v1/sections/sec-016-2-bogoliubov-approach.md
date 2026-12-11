---
doc_id: arxiv-2005.12667v1
doc_title: "Circuit Quantum Electrodynamics"
section_id: sec-016-2-bogoliubov-approach
section_title: "Bogoliubov approach"
section_number: 2
pages: 16-17
source_pdf: 2005.12667v1.pdf
source_sha256: abb05ed2a9b721fd
toc_source: outline
doc_brief: "Circuit Quantum Electrodynamics — 80 sections: Circuit Quantum Electrodynamics; Contents; I Introduction"
---
We now present an approach to arrive at Eq. (42)
that can be simpler than performing a Schrieﬀer-Wolﬀ
transformation and which is often used in the circuit QED
literature.
To proceed, it is convenient to write Eq. (32) as the
sum of a linear and a nonlinear part, ˆH = ˆHL + ˆHNL,
where
ˆHL = ℏωrˆa†ˆa + ℏωqˆb†ˆb + ℏg(ˆb†ˆa + ˆbˆa†),
(45)
ˆHNL = −EC
2
ˆb†ˆb†ˆbˆb.
(46)
The linear part ˆHL can be diagonalized exactly using the
Bogoliubov transformation
ˆUdisp = exp
h
Λ(ˆa†ˆb −ˆaˆb†)
i
.
(47)
Under this unitary, the annihilation operators transform
as ˆU †
dispˆa ˆUdisp = cos(Λ)ˆa + sin(Λ)ˆb and ˆU †
dispˆb ˆUdisp =
cos(Λ)ˆb −sin(Λ)ˆa. With the choice Λ =
1
2 arctan(2λ),
this results in the diagonal form
ˆU †
disp ˆHL ˆUdisp = ℏ˜ωrˆa†ˆa + ℏ˜ωqˆb†ˆb,
(48)
with the dressed frequencies
˜ωr = 1
2

ωr + ωq −
p
∆2 + 4g2

,
(49a)
˜ωq = 1
2

ωr + ωq +
p
∆2 + 4g2

.
(49b)
Applying the same transformation to ˆHNL and, in the
dispersive regime, expanding the result in orders of λ
leads to the dispersive Hamiltonian (see Appendix B.3)
ˆHdisp = ˆU †
disp ˆH ˆUdisp
≃ℏ˜ωrˆa†ˆa + ℏ˜ωqˆb†ˆb
+ℏKa
2
ˆa†ˆa†ˆaˆa + ℏKb
2
ˆb†ˆb†ˆbˆb + ℏχabˆa†ˆaˆb†ˆb,
(50)
where we have introduced
Ka ≃−EC
2ℏ
 g
∆
4
, Kb ≃−EC/ℏ,
χab ≃−2
g2EC/ℏ
∆(∆−EC/ℏ).
(51)
The ﬁrst two of these quantities are self-Kerr nonlineari-
ties, while the third is a cross-Kerr interaction. All are
negative in the dispersive regime. As discussed in Ap-
pendix B.3, the above expression for χab is obtained after
performing a Schrieﬀer-Wolﬀtransformation to eliminate
a term of the form ˆb†ˆb ˆa†ˆb+H.c. that results from applying
Udisp on HNL. Higher-order terms in λ and other terms
rotating at frequency ∆or faster have been dropped to
arrive at Eq. (50). These terms are given in Eq. (B32).
Truncating Eq. (50) to the ﬁrst two levels of the trans-
mon correctly leads to Eqs. (42) and (43). Importantly,
these expressions are not valid if the excitation num-
ber of the resonator or the transmon is too large or if
|∆| ∼EC/ℏ. The regime 0 < ∆< EC, known as the
straddling regime, is qualitatively diﬀerent from the usual
dispersive regime.
It is characterized by positive self-
Kerr and cross-Kerr nonlinearities, Ka, χab > 0, and
is better addressed by exact numerical diagonalization
of Eq. (29) (Koch et al., 2007).
A remarkable feature of circuit QED is the large nonlin-
earities that are achievable in the dispersive regime. Dis-
persive shifts larger than the resonator or qubit linewidth,
χ > κ, γ, are readily realized in experiments, a regime
referred to as strong dispersive coupling (Gambetta et al.,
2006; Schuster et al., 2007). Some of the consequences of
this regime are discussed in Sec. VI.B. It is also possible
to achieve large self-Kerr nonlinearities for the resonator,
Ka > κ.5 These nonlinearities can be enhanced by em-
bedding Josephson junctions in the center conductor of
5 Of course, the transmon is itself an oscillator with a very large
self-Kerr given by ℏKb = −EC.
Z(ω)
Z(ω)
(b)
(c)
(a)
FIG. 10
(a) Transmon qubit coupled to an arbitrary
impedance, such as that realized by a 3D microwave cavity.
(b) The Josephson junction can be represented as a capacitive
element CJ and a linear inductive element LJ in parallel with
a purely nonlinear element indicated here by the spiderlike
symbol. Here, CΣ = CS + CJ is the parallel combinaison of
the Josephson capacitance and the shunting capacitance of
the transmon. (c) Normal mode decomposition of the parallel
combination of the impedance Z(ω) together with LJ and CΣ
represented by eﬀective LC circuits.
the resonator (Bourassa et al., 2012; Ong et al., 2013), an
approach which is used for example in quantum-limited
parametric ampliﬁers (Castellanos-Beltran et al., 2008) or
for the preparation of quantum states of the microwave
electromagnetic ﬁeld (Holland et al., 2015; Kirchmair
et al., 2013; Puri et al., 2017).
