---
doc_id: arxiv-1106.3614v1
doc_title: "Laser cooling of a nanomechanical oscillator into its quantum ground state"
section_id: sec-012-i-estimating-the-temperature-shift-from-thermo-o
section_title: "I Estimating the Temperature Shift from Thermo-optic Effects"
section_number: null
pages: 15-15
source_pdf: 1106.3614v1.pdf
source_sha256: 89ec13e4235ae021
toc_source: outline
doc_brief: "Laser cooling of a nanomechanical oscillator into its quantum ground state — 17 sections: Front matter; Acknowledgements; A Classical Derivation of Transduc"
---
Absorption in the dielectric cavity causes the temperature of the dielectric cavity to increase locally. This effect is expressed
through shifts in the refractive index of the structure, and the thermo-optic coefﬁcient of Silicon [32]. As such, we can estimate
the temperature of the cavity by looking at the shift in the cavity frequency, starting from a known temperature.
The starting point of the analysis is the cavity-perturbation formula for dielectric cavities [33],
ω−ω0
ω0
≈−1
2
R δε(r)|E(r)|2dr
R ε(r)|E(r)|2dr .
(I1)
From the relation ε/ε0 = n2, we ﬁnd δε = 2nδnε0. By assuming that the cavity as a whole is heated to a temperature T0, the
integral in Equation (I1) can be written as
ω−ω0 ≈−n(T0)ω0
R
Si |E(r)|2dr
R (n(T0))2|E(r)|2dr ×(n(T)−n(T0)).
(I2)
Using the values of n(T) found in literature [32], and a value of
R
Si |E(r)|2dr
R (n(T0))2|E(r)|2dr ≈7.5066×10−2,
calculated from the ﬁnite element simulations (FEM) of the mode proﬁles, we plot the wavelength shift from 17.6 K up to 300 K
in Figure (6a). The total shift of 12.5 nm agrees with the experimentally observed change in resonance wavelength.
0
50
100
150
200
250
300
0
2
4
6
8
10
12
14
Cavity Temperature (K)
400
800
1200
1600
2000
−10
−5
0
5
10
15
0
Intracavity Photons (Ncav)
∆λ (nm)
∆λ (pm)
a
b
upper bound
lower bound
FIG. 6: a, the measured wavelength shift compared to the theoretical shift predicted by Equation (I2) for a range of cavity temperatures, using
17.6 K as the reference point. b, the measured power-dependent wavelength shift of the cavity with ﬁtted individual contributions due to free
carrier dispersion (blue) and refractive index change (red), as well as their sum (black), for the two bounds discussed in the text.
This analysis can be applied to the wavelength shift data for various input powers at low temperature where the initial cavity
temperature is measured by thermometry methods discussed above. We note an initial blue-shift of the cavity, which is attributed
to free-carrier dispersion effects [34] and can be modeled by a power law dependence on intracavity photon number, A(nc)B. The
temperature-dependent data for the refractive index of Silicon in Ref. [32] is valid only for T > 30 K so the power-dependent
cavity heating for a starting temperature of 17.6 K, for the largest intracavity photon number, can only be bounded. For the
upper bound, we assume dn/dT = 0 for T < 30 K, resulting in a ∆Tmax of 16.8 K. For the lower bound, we assume dn/dT =
dn/dT|T=30 K for T < 30 K, resulting in a ∆Tmin of 7.8 K. These bounds and their respective ﬁts are shown in Figure (6b).
