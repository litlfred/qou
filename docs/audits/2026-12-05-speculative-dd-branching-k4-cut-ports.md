# SPECULATIVE — feasibility of a K4 cut-port / Cayley S-matrix calculation of the sub-keV D(d,p)T versus D(d,n)3He branching ratio

**Status: speculative feasibility note. Documented negative (scope-a) at the first parameter-audit row. Not a derivation, not a scorecard row, no Lean, no production code, no compute beyond one arithmetic sanity check (section 4).**
Written 2026-12-05 at the owner's request. Same rules as the PdD note ([`2026-12-05-speculative-pdd-electron-screening-feasibility.md`](2026-12-05-speculative-pdd-electron-screening-feasibility.md), PR 11850): the owner's standing condition is "worthwhile only if no fitting". Nothing here may be cited from a proof, the scorecard or a content block outside `folio/speculative-open-problems/`. No measured value enters a formal proof.

## 1. The proposal (pasted, third-party, unverified)

Model 4He* as a 6-edge q-tetrahedral K4 with vertices (p1, p2, n1, n2); admittances from the gamma-gamma V^3 bond and hinge folds 4/3 and 3/2; isospin breaking only through the single p1-p2 Coulomb edge c = q0^2. Three graph-cut ports: entrance dd (2+2), exit pT (1+3, p1 cut), exit nHe (1+3, n1 cut). Division-free Bareiss/Kron elimination gives a 3x3 port admittance Y(E); Cayley map S = (I-Y)(I+Y)^-1; R = |S_dd->pT|^2 / |S_dd->nHe|^2. Lattice effect: an extra port impedance Delta Z_lat on the Coulomb edge. Claimed "zero-fit" outputs: (1) vacuum R_vac about 0.92-1.00 "from c = q0^2 alone", (2) the 0+ pole at 20.21 MeV from det(I+Y)=0, (3) dR/dZ_lat.

## 2. Literature check (2026-12-05)

| Claim in the paste | Status |
|---|---|
| Q(d,p)t = 4.03 MeV, Q(d,n)3He = 3.27 MeV | **Verified.** [TUNL A=4 compilation](https://nucldata.tunl.duke.edu/nucldata/HTML/A=4/04He_1992.shtml): 4.033 and 3.269 MeV. |
| d+d threshold 23.85 MeV in 4He | **Verified** (Eb = 23.847 MeV, TUNL). 23.85 - 20.21 = 3.64 is arithmetically right. |
| A 0+ state at 20.21 MeV | **Verified as listed** (TUNL discusses it, with a possible shadow pole; the excerpt I could read gives no width). It is *below* the d+d threshold by 3.64 MeV, so it is not a "sub-keV threshold resonance"; the paste conflates it with the hypothesised near-threshold resonance of the preprint below. |
| d+d splits "nearly 50:50" above 50 keV | **Plausible, not verified here.** TUNL (same page) says n+3He and p+3H differ slightly, attributed to small internal Coulomb isospin mixing; no numeric branching ratio in the part I read. |
| Sub-keV branching tilt in deuterated metals | **Not established.** Raw sources: [nucl-ex/0701065](https://arxiv.org/pdf/nucl-ex/0701065) detects *charged particles only* and reports no branching ratio, only angular anisotropy (a2/a0) in Ta; [arXiv:2408.07567](https://arxiv.org/abs/2408.07567) (preprint, no journal status found) claims branching ratios among p, n and e+e- pairs "increase as projectile energy decreases" down to 5 keV, via a threshold resonance interfering with the broad 4He resonance, and a pair-creation partial width at least 10x the proton one. This is a single preprint claim, and it is about an e+e- channel the paste never mentions. |
| Oppenheimer-Phillips stripping as a sub-keV effect | Not verified. Physically it is a deuteron-breakup distortion at energies near the Coulomb barrier; I found no source tying it to a sub-keV p/n tilt. |
| NCSMC / Faddeev-Yakubovsky needs 10^5-10^6 CPU-hours at sub-keV | **Not verified, rhetorical.** Ab initio four-body d+d scattering exists ([nucl-th/0703066](https://arxiv.org/pdf/nucl-th/0703066)); NCSMC has been applied to 3H(d,n)4He and 3He(d,p)4He ([1110.0460](https://arxiv.org/pdf/1110.0460)). I found no sub-keV d+d NCSMC cost figure; the numbers and the "N_max = 18-24, 10^7-10^9 dimension" claim are the paster's. |
| "5 ms on a laptop" | Plausible for a 3x3 rational solve; says nothing about physical content. |

Numbers in the paste that look wrong or ambiguous: R is defined as sigma_pT / sigma_nHe, but the baseline text speaks of the "neutron-to-proton asymmetry", i.e. the inverse. The predicted window 0.92-1.00 is stated *before* any calculation, which is a target, not a prediction. "Mirror asymmetry" is attributed to the Coulomb edge alone, ignoring the mass and Q differences (section 4). The "zero fitted isospin-breaking parameters" claim is not checkable: the paste gives no edge admittances.

## 3. Parameter audit (P0), stopping at the first unsourced choice

Corpus searched: `docs/audits`, `folio/quantum-observable-universe` (md, lean), including [`2026-12-01-k4-colour-tower-and-yekutieli-hinge-fold.md`](2026-12-01-k4-colour-tower-and-yekutieli-hinge-fold.md), `KronSchur.lean`, `weak-axial-cabibbo-cayley`, `alpha-decay-gamow-tunneling`, `FccContinuumPressureRadius`.

| # | Ingredient | Does the corpus fix it? | Verdict |
|---|---|---|---|
| 1 | Edge admittances of K4 as a function of an *energy* E | The K4 work (`qou-rmkn`) gives *static* conductances and resistances: 12-strand K4 binding ratios, hinge fold 4/3 (facets over cycles F/beta1 = 4/3, wing conductance 2c to 8c/3). **No block defines an admittance with an energy argument, or any map from the scattering energy E to an edge value.** Y(E) as written has no definition in the corpus. | **UNSOURCED. STOP.** |
| 2 | Hinge folds 4/3 and 3/2 | 4/3 sourced (above). 3/2 appears as the FCC bond length 3/2 r_pi and as an np-EM density factor; its role as a K4 hinge fold is not fixed. | partly sourced; not reached |
| 3 | c = q0^2 Coulomb edge | Exists, **Conditional** (owner ruling 2026-12-03, unsigned holonomy; no instance of `CellFibreSteps`). Nuclear-cell object. | sourced as Conditional |
| 4 | Which 4 vertices and which edges carry the gamma-gamma V^3 bond | K4 uses 12 strands in the corpus (3 per nucleon x 4); the proposal's 6 vertex-to-vertex edges (one per nucleon pair) is a coarse-graining the corpus does not make. | not reached |
| 5 | Cayley map as a physical S-matrix | The Cayley transform appears in `weak-axial-cabibbo-cayley` as a *collision-channel assignment* (a conjecture), not a scattering matrix with unitarity-in-energy. A lossless real-rational S has no Coulomb phase, no threshold behaviour. | not reached |
| 6 | Coulomb penetration, Gamow factor, exit-channel phase space | Corpus has a WKB/Gamow route only for alpha decay (outside-vacuum tunnelling, `q_local -> 1`); nothing for entrance or exit of a 4-body reaction. The Gamow factor exp(-2 pi eta) is transcendental, not in Q(q0), so a rational S cannot produce it. | not reached; structural gap |
| 7 | Lattice port Delta Z_lat | No corpus map from a lattice quantity to a K4 edge (same obstruction as the PdD thread, row 1: no atomic-to-nuclear length map). | not reached |
| 8 | Energy scale for the 20.21 MeV pole | E0 = m_e/(q(q-1)) awaits the named choice U-1. Predicting the pole position in MeV needs it. | not reached |

**Conclusion.** The calculation cannot currently be written, because Y(E) has no corpus definition (row 1). Any energy dependence would be introduced by hand, and the pole location (item 2 of the claims) could then be tuned to 20.21 MeV, which is a fit under the NO-FITTING rule. Documented negative: **scope-(a)** (this construction as specified, with the corpus as it stands); not a structural exclusion.

## 4. Does "R_vac from c = q0^2 alone" survive? A sanity check that is not a QOU computation

Entrance-channel Coulomb penetration, the Gamow factor and the Oppenheimer-Phillips distortion are common to both exit channels and cancel in R. What does not cancel is the exit side. Equal reduced matrix elements, s-wave exit, nonrelativistic, with masses and Q from TUNL/PDG (arithmetic only, `python3`, this session):

- exit wavenumbers: k(p+T, Q = 4.033 MeV) = 0.3817 fm^-1, k(n+3He, Q = 3.269 MeV) = 0.3438 fm^-1, ratio 1.110;
- p+T Coulomb s-wave factor C0^2 = 0.801 (eta = 0.0681 at 4.03 MeV), n+3He has none;
- so k C0^2 ratio = **0.889** (pT over nHe), i.e. n/p about 1.12.

So the kinematic exit-side factors alone place R near 0.89, essentially the bottom of the paste's "predicted" window 0.92-1.00, before any isospin or Coulomb-edge physics. The claim "predicted from c = q0^2 alone" therefore cannot be tested unless the model also supplies these factors; if it supplies a rational R in the window without them, the agreement is either accidental or the factors were absorbed into free admittances. Caveats: s-wave exit is a simplification (the sub-100 keV reaction involves higher waves in the exit channels and the literature stresses 5S2 and negative-parity resonances); this is a ratio sanity check, not a prediction, and it is unreviewed.

## 5. Preregistered checks if anyone reopens this (written before any compute)

- **P0.** Written table fixing Y(E)'s energy dependence, every edge value and Delta Z_lat from the corpus without reference to any measured R or Q. If any is chosen by inspecting data, the run is labelled FIT.
- **P1.** At Delta Z_lat = 0 the model returns R inside the band set by kinematics+isospin *with the exit factors of section 4 supplied independently*; it does not absorb them.
- **P2.** Pole: det(I+Y)=0 reproduces 20.21 MeV within its listed width *with the energy scale fixed beforehand* (needs U-1).
- **P3.** Stability: R changes by less than the experimental ratio uncertainty under +-1 change of any free index.
- **Rejection.** P0 failing ends the line, as here.

## 6. What would reopen it

A corpus derivation of an energy-dependent edge admittance (or of the dd -> p+T, n+3He reaction channel as a K4 scattering problem with Coulomb barrier) that does not use any measured branching ratio. Also the U-1 reading for the energy scale.

## 7. Not verified / not done

Width of the 20.21 MeV state; the actual measured n/p ratio versus energy (Bosch-Hale / R-matrix tables not opened); peer-review status of 2408.07567; Oppenheimer-Phillips relevance; NCSMC cost figures. No QOU number computed.
