---
doc_id: arxiv-2005.12667v1
doc_title: "Circuit Quantum Electrodynamics"
section_id: sec-009-e-flux-tunable-transmons
section_title: "E Flux-tunable transmons"
section_number: null
pages: 12-12
source_pdf: 2005.12667v1.pdf
source_sha256: abb05ed2a9b721fd
toc_source: outline
doc_brief: "Circuit Quantum Electrodynamics — 80 sections: Circuit Quantum Electrodynamics; Contents; I Introduction"
---
A useful variant of the transmon artiﬁcial atom is the
ﬂux-tunable transmon, where the single Josephson junc-
tion is replaced with two parallel junctions forming a
superconducting quantum interference device (SQUID),
see Fig. 5(c) (Koch et al., 2007). The transmon Hamilto-
nian then reads
ˆHT = 4ECˆn2 −EJ1 cos ˆϕ1 −EJ2 cos ˆϕ2,
(26)
where EJi is the Josephson energy of junction i, and
ˆϕi the phase diﬀerence across that junction.
In the
presence of an external ﬂux Φx threading the SQUID
loop and in the limit of negligible geometric inductance
of the loop, ﬂux quantization requires that ˆϕ1 −ˆϕ2 =
2πΦx/Φ0 (mod 2π) (Tinkham, 1996). Deﬁning the aver-
age phase diﬀerence ˆϕ = ( ˆϕ1 + ˆϕ2)/2, the Hamiltonian
can then be rewritten as (Koch et al., 2007; Tinkham,
1996)
ˆHT = 4ECˆn2 −EJ(Φx) cos( ˆϕ −ϕ0),
(27)
where
EJ(Φx) = EJΣ cos
πΦx
Φ0
 s
1 + d2 tan2
πΦx
Φ0

, (28)
with EJΣ = EJ2 + EJ1 and d = (EJ2 −EJ1)/EJΣ the
junction asymmetry. The phase ϕ0 = d tan(πΦx/Φ0) can
be ignored for a time-independent ﬂux (Koch et al., 2007).
According to Eq. (27), replacing the single junction with
a SQUID loop yields an eﬀective ﬂux-tunable Josephson
energy EJ(Φx). In turn, this results in a ﬂux tunable
transmon frequency ωq(Φx) =
p
8EC|EJ(Φx)| −EC/ℏ. 2
In practice, the transmon frequency can be tuned by as
much as one GHz in as little as 10–20 ns (Rol et al.,
2019; Rol et al., 2020). Dynamic range can also be traded
for faster ﬂux excursions by increasing the bandwidth
of the ﬂux bias lines.
This possibility is exploited in
several applications, including for quantum logical gates
as discussed in more detail in Sec. VII.
As will become clear later, this additional control knob
can lead to dephasing due to noise in the ﬂux threading
the SQUID loop. With this in mind, it is worth notic-
ing that a larger asymmetry d leads to a smaller range
of tunability and thus also to less susceptibility to ﬂux
noise (Hutchings et al., 2017). Finally, ﬁrst steps towards
realizing voltage tunable transmons where a semiconduct-
ing nanowire takes the place of the SQUID loop have been
demonstrated (Casparis et al., 2018; Luthi et al., 2018).
