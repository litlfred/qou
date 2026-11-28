---
doc_id: arxiv-2005.12667v1
doc_title: "Circuit Quantum Electrodynamics"
section_id: sec-017-d-josephson-junctions-embedded-in-multimode-elec
section_title: "D Josephson junctions embedded in multimode electromagnetic environments"
section_number: null
pages: 17-19
source_pdf: 2005.12667v1.pdf
source_sha256: abb05ed2a9b721fd
toc_source: outline
doc_brief: "Circuit Quantum Electrodynamics — 80 sections: Circuit Quantum Electrodynamics; Contents; I Introduction"
---
electromagnetic environments
So far, we have focussed on the capacitive coupling
of a transmon to a single mode of an oscillator.
For
many situations of experimental relevance it is, however,
necessary to consider the transmon, or even multiple
transmons, embedded in an electromagnetic environment
with a possibly complex geometry, such as a 3D cavity.
Consider the situation depicted in Fig. 10(a) where
a capacitively shunted Josephson junction is embedded
in some electromagnetic environment represented by the
impedance Z(ω). To keep the discussion simple, we con-
sider here a single junction but the procedure can eas-
ily be extended to multiple junctions. As discussed in
Sec. II.D, the Hamiltonian of the shunted junction Eq. (21)
can be decomposed into a linear term of capacitance
CΣ = CS +CJ and linear inductance LJ = E−1
J (Φ0/2π)2,
and a purely nonlinear element.
This decomposition
is illustrated in Fig. 10(b), where the spider symbol
represents the nonlinear element (Bourassa et al., 2012;
Manucharyan et al., 2007).
We assume that the electromagnetic environment is
linear, nonmagnetic and has no free charges and currents.
Since CΣ and LJ are themselves linear elements, we might
as well consider them part of the electromagnetic envi-
ronment too, something that is illustrated by the box in
Fig. 10(b). Combining all linear contributions, we write a
Hamiltonian for the entire system, junction plus the sur-
rounding electromagnetic environment, as ˆH = ˆHL+ ˆHNL
with
ˆHNL = −EJ

cos ˆϕ + 1
2 ˆϕ2

(52)
the nonlinear part of the transmon Hamiltonian already
introduced in Eq. (21). A good strategy is to ﬁrst di-
agonalize the linear part, ˆHL, which can in principle be
done exactly much like was done in Sec. III.C. Subse-
quently, the phase diﬀerence ˆϕ across the junction can be
expressed as a linear combination of the eigenmodes of
ˆHL, a decomposition which is then used in ˆHNL.
A convenient choice of canonical ﬁelds for the elec-
tromagnetic environment are the electric displacement
ﬁeld ˆD(x) and the magnetic ﬁeld ˆB(x), which can be
expressed in terms of bosonic creation and annihilation
operators (Bhat and Sipe, 2006)
ˆD(x) =
X
m
[Dm(x)ˆam + H.c.] ,
(53a)
ˆB(x) =
X
m
[Bm(x)ˆam + H.c.] ,
(53b)
where [ˆam, ˆa†
n] = δmn. The more commonly used elec-
tric ﬁeld is related to the displacement ﬁeld through
ˆD(x) = ε0 ˆE(x) + ˆP(x), where ˆP(x) is the polarization
of the medium. Moreover, the mode functions Dm(x)
and Bm(x) can be chosen to satisfy orthogonality and
normalization conditions such that
ˆHL =
X
m
ℏωmˆa†
mˆam.
(54)
In Eqs. (53) and (54), we have implicitly assumed that
the eigenmodes form a discrete set. If some part of the
spectrum is continuous, which is the case for inﬁnite sys-
tems such as open waveguides, the sums must be replaced
by integrals over the relevant frequency ranges. The re-
sult is very general, holds for arbitrary geometries, and
can include inhomogeneities such as partially reﬂecting
mirrors, and materials with dispersion (Bhat and Sipe,
2006). We will, however, restrict ourselves to discrete
spectra in the following.
Diagonalizing ˆHL amounts to determining the mode
functions { ˆDm(x), ˆBm(x)}, which is essentially a clas-
sical electromagnetism problem that can, e.g., be ap-
proached using numerical software such as ﬁnite element
solvers (Minev, 2019). Assuming that the mode func-
tions have been found, we now turn to ˆHNL for which
we relate ˆϕ to the bosonic operators ˆam. This can be
done by noting again that ˆϕ(t) = 2π
R
dt′ ˆV (t′)/Φ0, where
the voltage is simply the line integral of the electric ﬁeld
ˆV (t) =
R
dl· ˆE(x) =
R
dl· ˆD(x)/ε across the junction (Vool
et al., 2016). Consequently, the phase variable can be
expressed as
ˆϕ =
X
m
[ϕmˆam + H.c.] ,
(55)
where ϕm = i(2π/Φ0)
R xJ
x′
J dl · Dm(x)/(ωmε) is the dimen-
sionless magnitude of the zero-point ﬂuctuations of the
mth mode as seen by the junction and the boundary
conditions deﬁned as in Fig. 10(a).
Using Eq. (55) in ˆHNL we expand the cosine to fourth
order in analogy with Eq. (22).
This means that we
are assuming that the capacitively shunted junction is
well in the transmon regime, with a small anharmonicity
relative to Josephson energy. Focusing on the dispersive
regime where all eigenfrequencies ωm are suﬃciently well
separated, and neglecting fast-rotating terms in analogy
with Sec. III.C, leads to
ˆHNL ≃
X
m
ℏ∆mˆa†
mˆam + 1
2
X
m
ℏKm(ˆa†
m)2ˆa2
m,
+
X
m>n
ℏχm,nˆa†
mˆamˆa†
nˆan,
(56)
where ∆m = 1
2
P
n χm,n, Km = χm,m
2
and
ℏχm,n = −EJϕ2
mϕ2
n.
(57)
It is also useful to introduce the energy participation
ratio pm, deﬁned to be the fraction of the total inductive
energy of mode m that is stored in the junction pm =
(2EJ/ℏωm)ϕ2
m (Minev, 2019) such that we can write
χm,n = −ℏωmωn
4EJ
pmpn.
(58)
As is clear from the above discussion, ﬁnding the nonlin-
ear Hamiltonian can be reduced to ﬁnding the eigenmodes
of the system and the zero-point ﬂuctuations of each mode
across the junction. Of course, ﬁnding the mode frequen-
cies ωm and zero-point ﬂuctuations ϕm, or alternatively
the energy participation ratios pm, can be complicated for
a complex geometry. As already mentioned this is, how-
ever, an entirely classical electromagnetism problem (Bhat
and Sipe, 2006; Minev, 2019).
An alternative approach is to represent the linear elec-
tromagnetic environment seen by the purely nonlinear
element as an impedance Z(ω), as illustrated in Fig. 10(c).
Neglecting loss, any such impedance can be represented
by an equivalent circuit of possibly inﬁnitely many LC
oscillators connected in series.
The eigenfrequencies
ℏωm = 1/√LmCm, can be determined by the real parts
of the zeros of the admittance Y (ω) = Z−1(ω), and the
eﬀective impedance of the m’th mode as seen by the junc-
tion can be found from Zeﬀ
m = 2/[ωmIm Y ′(ωm)] (Nigg
et al., 2012; Solgun et al., 2014). The eﬀective impedance
is related to the zero-point ﬂuctuations used above as
Zeﬀ
m = 2(Φ0/2π)2ϕ2
m/ℏ= RKϕ2
m/(4π). From this point
of view, the quantization procedure thus reduces to the
task of determining the impedance Z(ω) as a function of
frequency.
