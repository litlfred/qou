---
doc_id: arxiv-2005.12667v1
doc_title: "Circuit Quantum Electrodynamics"
section_id: sec-021-a-wiring-up-quantum-systems-with-transmission-li
section_title: "A Wiring up quantum systems with transmission lines"
section_number: null
pages: 20-21
source_pdf: 2005.12667v1.pdf
source_sha256: abb05ed2a9b721fd
toc_source: outline
doc_brief: "Circuit Quantum Electrodynamics — 80 sections: Circuit Quantum Electrodynamics; Contents; I Introduction"
---
We start the discussion by considering transmission
lines coupled to individual quantum systems, which are
a model for losses and can be used to apply and receive
quantum signals for control and measurement. To be
speciﬁc, we consider a semi-inﬁnite coplanar waveguide
transmission line capacitively coupled at one end to an
oscillator, see Fig. 11. The semi-inﬁnite transmission line
can be considered as a limit of the coplanar waveguide
resonator of ﬁnite length already discussed in Sec. II.B.1
where one of the boundaries is now pushed to inﬁnity,
d →∞. Increasing the length of the transmission line
leads to a densely packed frequency spectrum, which in its
inﬁnite limit must be treated as a continuum. In analogy
with Eq. (16), the Hamiltonian of the transmission line is
consequently
ˆHtml =
Z ∞
0
dω ℏωˆb†
ωˆbω,
(64)
where the mode operators now satisfy [ˆbω,ˆb†
ω′] = δ(ω −
ω′). Similarly, the position-dependent ﬂux and charge
operators of the transmission line are, in analogy with
Eqs. (9), (10), (14) and (15), given in the continuum limit
by (Yurke, 2004)
ˆΦtml(x) =
Z ∞
0
dω
r
ℏ
πωcv cos
ωx
v

(ˆb†
ω + ˆbω),
(65a)
ˆQtml(x) = i
Z ∞
0
dω
r
ℏωc
πv cos
ωx
v

(ˆb†
ω −ˆbω).
(65b)
These are the canonical ﬁelds of the transmission line
and in the Heisenberg picture under Eq. (64) are related
through ˆQtml(x, t) = c ˙ˆΦtml(x, t). In these expressions,
v = 1/
√
lc is the speed of light in the transmission line,
with c and l the capacitance and inductance per unit
length, respectively.
Considering capacitive coupling of the line to the oscil-
lator at x = 0, the total Hamiltonian takes the form
ˆH = ˆHS + ˆHtml −ℏ
Z ∞
0
dω λ(ω)(ˆb†
ω −ˆbω)(ˆa† −ˆa), (66)
where ˆHS = ℏωrˆa†ˆa is the oscillator Hamiltonian. More-
over, λ(ω) = (Cκ/√cCr)
p
ωrω/2πv is the frequency-
dependent coupling strength, with Cκ the coupling capac-
itance and Cr the resonator capacitance. These expres-
sions neglect small renormalizations of the capacitances
due to Cκ, as discussed in Appendix A.
Cκ
ˆHS
ˆHtml
ˆbin(t)
ˆbout(t)
ωr
FIG. 11
LC circuit capacitively coupled to a semi-inﬁnite
transmission line used to model both damping and driving of
the system. Here, ˆbin(t) and ˆbout(t) are the oscillators input
and output ﬁelds, respectively.
In the following, λ(ω) is assumed suﬃciently small com-
pared to ωr, such that the interaction can be treated
as a perturbation. In this situation, the system’s Q fac-
tor is large and the oscillator only responds in a small
bandwidth around ωr. It is therefore reasonable to take
λ(ω) ≃λ(ωr) in Eq. (66). Dropping rapidly oscillating
terms ﬁnally leads to (Gardiner and Zoller, 1999)
ˆH ≃ˆHS + ˆHtml + ℏ
Z ∞
0
dω λ(ωr)(ˆaˆb†
ω −ˆa†ˆbω).
(67)
Under the well-established Born-Markov approximations,
Eq. (67) leads to a Lindblad-form Markovian master equa-
tion for the system’s density matrix ρ (Breuer and Petruc-
cione, 2002; Carmichael, 2002; Gardiner and Zoller, 1999)
˙ρ = −i[ ˆHS, ρ] + κ(¯nκ + 1)D[ˆa]ρ + κ¯nκD[ˆa†]ρ,
(68)
where κ = 2πλ(ωr)2 = Ztmlω2
rC2
κ/Cr is the photon de-
cay rate, or linewidth, of the oscillator introduced earlier.
Moreover, ¯nκ = ¯nκ(ωr) is the number of thermal photons
of the transmission line as given by the Bose-Einstein
distribution, ⟨ˆb†
ωˆbω′⟩= ¯nκ(ω)δ(ω −ω′), at the system fre-
quency ωr and environment temperature T. The symbol
D[ ˆO]• represents the dissipator
D[ ˆO]• = ˆO • ˆO† −1
2
n
ˆO† ˆO, •
o
,
(69)
with {·, ·} the anticommutator. Focussing on the second
term of Eq. (68), the role of this superoperator can be
understood intuitively by noting that the term ˆOρ ˆO†
with ˆO = ˆa in Eq. (69) acts on the Fock state |n⟩as
ˆa|n⟩⟨n|ˆa† = n|n −1⟩⟨n −1|. The second term of Eq. (68)
therefore corresponds to photon loss at rate κ. Finite
temperature stimulates photon emission, boosting the loss
rate to κ(¯nκ + 1). On the other hand, the last term of
Eq. (68) corresponds to absorption of thermal photons by
the system. Because ℏωr ≫kBT at dilution refrigerator
temperatures, it is often assumed that ¯nκ →0. Devia-
tions from this expected behavior are, however, common
in practice due to residual thermal radiation propagating
along control lines connecting to room temperature equip-
ment and to uncontrolled sources of heating. Approaches
to mitigate this problem using absorptive components
are being developed (C´orcoles et al., 2011; Wang et al.,
2019b).
