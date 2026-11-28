---
doc_id: arxiv-cond-mat-0703002v2
doc_title: "Charge insensitive qubit design derived from the Cooper pair box"
section_id: page-013
section_title: "Page 13"
section_number: null
pages: 13-13
source_pdf: 0703002v2.pdf
source_sha256: d46c9a6a9e5a1c09
toc_source: undetermined
doc_brief: "Charge insensitive qubit design derived from the Cooper pair box — 21 sections: Page 1; Page 2; Page 3"
---
FIG. 10: Number of quasiparticles and contributions to the
relaxation time T1 due to inelastic quasiparticle tunneling as a
function of temperature at EJ/EC = 60. From this estimate,
tunneling of quasiparticles is not expected to limit the perfor-
mance of the transmon at cryogenic temperatures. In typical
dilution refrigerator experiments, (phonon) temperatures are
of the order of 20 mK, marked in the plot by a vertical bar.
quasiparticle tunneling is depicted in Fig. 10. The con-
clusion we draw from Fig. 10 is that below 100 mK quasi-
particles should not lead to signiﬁcant contributions to
relaxation in the transmon. This result should be rather
robust to the actual number of quasiparticles present in
the limit of T →0, since a relevant decrease in T1 is
expected only when the number of quasiparticles reaches
several thousands.
E.
Relaxation due to ﬂux coupling
The coupling of the transmon to an external magnetic
ﬂux bias allows for an in situ tuning of the Josephson
coupling energy, but also opens up additional channels
for energy relaxation: (i) there is an intentional coupling
between the SQUID loop and the ﬂux bias (allowing for
the EJ tuning) through a mutual inductance M; (ii) in
addition, the entire transmon circuit couples to the ﬂux
bias via a mutual inductance M ′; see Fig. 11. Here, we
provide simple order of magnitude estimates of the cor-
responding relaxation times. For the estimate of relax-
ation rates due to the mechanism (i), we assume that the
overall ﬂux applied to the SQUID ring can be decom-
posed into the external ﬂux and a small noise term, i.e.
Φ = Φe + Φn with Φn ≪Φe. Then, a Taylor expansion
of the Josephson Hamiltonian (2.17) yields
ˆHJ →ˆHJ + Φn ˆA
(4.11)
where
ˆA = ∂ˆHJ
∂Φ

Φe
(4.12)
= EJΣ
π
Φ0

sin
πΦe
Φ0

cos ˆϕ −d cos
πΦe
Φ0

sin ˆϕ

.
As in Section II E, EJΣ = EJ1 + EJ2 denotes the total
Josephson energy and d = (EJ1 −EJ2)/EJΣ parameter-
FIG. 11: (Color online) Model for the estimate of relaxation
times due to ﬂux coupling, describing (i) ﬂux coupling be-
tween the transmon’s SQUID loop and the external ﬂux bias
with mutual inductance M, and (ii) ﬂux coupling between
the transmon circuit and an external ﬂux bias circuit via the
mutual inductance M ′.
izes the junction asymmetry. Treating the noise pertur-
batively, one can relate the relaxation rate to the noise
power spectrum, see e.g. [29],
Γ1 = 1
T1
= 1
ℏ2 |⟨1 | ˆA | 0 ⟩|2M 2SIn(ω01).
(4.13)
Here, we have made use of the connection between ﬂux
noise and current noise determined by the mutual in-
ductance, SΦn(ω) = M 2SIn(ω).
At low temperatures
kBT ≪ℏω01 the current quantum noise is given by
SIn(ω) = 2Θ(ω)ℏω/R. For a typical junction asymmetry
of 10% and realistic device parameters (EJ = 20 GHz,
EC = 0.35 GHz, M = 140Φ0/A, R = 50 Ω) we obtain
relaxation times ranging between 20 ms and 1 s, where
the maximum (minimum) T1 is reached for an integer
(half-integer) number of ﬂux quanta threaded through
the SQUID loop.
For the decay channel (ii), we may model the entire
transmon circuit by a simple LC oscillator with L ≈
ℏ2/4e2EJ and C ≈e2/2EC. Classically, the charge then
oscillates according to Q(t) = Q0 cos ωt with oscillator
frequency ω = 1/
√
LC. Assuming that the energy stored
in the oscillator is of the order of one energy quantum
ℏω, we obtain Q0 =
√
2Cℏω and I(t) = −I0 sin ωt with
I0 = ω
√
2Cℏω.
Through the mutual inductance, this
oscillating current induces a voltage Vind(t) = V0 sin ωt
in the ﬂux bias circuit, where V0 = M ′ω2√
2Cℏω. The
environmental R ∼50Ωimpedance will dissipate the av-
erage power P = V 2
0 /2R, which allows for the following
estimate of the relaxation time:
T1 ≃ℏω
P =
R
M ′2ω4C = RC
η2
(4.14)
where η = M ′/L measures the eﬀective coupling strength
in units of the Josephson inductance. It is crucial to note
that for the particular case of a SQUID loop and a ﬂux
bias line exactly centered in the middle of the transmis-
sion line resonator [cf. Fig. 1(b)], the mutual inductance
M ′ identically vanishes for symmetry reasons and relax-
ation via this channel would not occur. However, when
