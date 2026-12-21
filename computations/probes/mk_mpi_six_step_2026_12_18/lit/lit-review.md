# Literature and prior-art review: the kaon/pion ratio m_K²/m_π² = [3]_q[4]_q and its EM addend

Date: 2026-12-18. Scope: web search (standard and extended modes) plus pages opened with WebFetch, and a grep of `/tmp/qou/library` folder names, `/tmp/qou/references.bib` and the folio text. No `*.bib` exists under `folio/`, so `references.bib` is the only bibliography checked. This is a search and triage document. Nothing in it is a derivation.

## 0. Problem as the repo states it (read from the folio, not from memory)

`folio/quantum-observable-universe/eightfold-way/strange-fusion-pair-selection-and-dashen-shift-comparison.md` states:

- the claim is about the **charged** ratio m_{K±}²/m_{π±}²;
- it is evaluated at the **real** modulus q0 ≈ 1.1099785828, so this is not a root of unity;
- the bare core is [3]_{q0}[4]_{q0} ≈ 12.50867, which is −101.55 ppm from the PDG value;
- (3,4) is singled out from 15 two-row ladder pairs by a channel rule, not by fit;
- the EM arm used is "short-distance logarithmic factor": +(α/π)(1+ln(1+ħ_q)) ≈ +2.542×10⁻³.

Two facts below were checked with sympy (`/tmp/litcheck/c.py`, not saved in the repo). They matter for several attacks:

- [3][4] = [6]+[4]+[2]: the sl₂ Clebsch–Gordan series for V₂⊗V₃ (spin 1 ⊗ spin 3/2).
- [3][4] = [2]·(4 choose 2)_q = [2]·qdim_{U_q(sl₃)}(Sym² C³).
- [3][4](q=e^ε) = 12 + 46ε² + (395/6)ε⁴ + …, which is **12·(1 + 23·ε²/6 + …)**. The ε² coefficient is (3²−1)+(4²−1) = 23. This equals 2·3·4−1 = the LO m_s/m̂ only because |a−b| = 1. For any adjacent pair (a, a+1), 2ab−1 = (a²−1)+(b²−1).
- The coloured-Hopf-link reading [12]_q is **not** [3][4]_q: [12] = 12 + 286ε² + …, and [12]_{q0} = 15.36, not 12.51. The two readings agree only at q=1.
- ln(1+ħ_q) = ln(2−1/q) ≈ 0.0945 at q0. This is not ln q0 (0.1043).

## (a) Item table

Repo status: **ingested** = folder in `library/`. **cited** = entry in `references.bib` with no library folder. **missing** = in neither. Two grep hits were false positives and are marked missing: `0011057` matched nucl-th/0011057, and `0209339` matched a TAMS DOI.

| # | Item | Link opened | What it says (one line) | Relevance | Attack option suggested | Repo status | Prio |
|---|------|-------------|-------------------------|-----------|-------------------------|-------------|------|
| 1 | Gavrilik, *Quantum algebras in phenomenological description of particle properties* (hep-ph/0103325) | library/arxiv-hep-ph-0103325v4 §6 (read locally) | U_q(su_n) mass relations. PS-meson q-GMO: m_π² + [3]/(2[2]−[3]) m_η² = 2[2]/(2[2]−[3]) m_K². The q_PS ↔ f_K/f_π map is [2]± = 1−ξ ± √((1−ξ)²+1). Ties to θ_C via Oakes. | The only existing q-integer mass formula for the *pseudoscalar octet*. Its q-coefficients are ratios of q-integers, not a product. | A1, A6 | ingested (bib `gavrilik2001`) | high |
| 2 | Gavrilik, *Can the Cabibbo mixing originate from noncommutative extra dimensions?* (hep-ph/0011057) | https://arxiv.org/pdf/hep-ph/0011057v1 | The same PS q-GMO (eq. 25). [n]−[n−1] = Alexander polynomial of the torus knot T(2,2n−1). q = e^{iπ/5} for vector mesons, e^{iπ/7} for baryons, θ_C = π/14. | Direct prior art for "q-integers ↔ torus-knot Alexander polynomials ↔ meson masses". The folio file `torus-knot-flavour-labels-prior-art.md` already credits the idea in words, but with no \cite key. | A1 | **missing** | high |
| 3 | Gavrilik, *Quantum groups and Cabibbo mixing* (hep-ph/0401086) | https://pdf.arxiv.org/pdf/hep-ph/0401086 | Repeats the PS q-GMO. q_PS is fixed through f_K/f_π ↔ θ_C. q_m = e^{iπ/m}. | Same | A1 | **missing** | med |
| 4 | Gavrilik, *q-Serre relations in U_q(u_n) and q-deformed meson mass sum rules*, J. Phys. A 27 (1994) L91, doi 10.1088/0305-4470/27/3/006 | https://www.researchgate.net/publication/230926434_Q-Serre_relations_in_Uqun_and_q-deformed_meson_mass_sum_rules | The q-Serre relations fix q uniquely. Mass-formula coefficients are Alexander polynomials of knots. | Earliest claim that an algebraic constraint, not a fit, fixes q in a meson mass rule. This is the same "Selected vs derived" issue QOU faces. | A1 | **missing** | high |
| 5 | Gavrilik–Iorgov, *Quantum groups as flavor symmetries…* (hep-ph/9807559) | https://arxiv.org/abs/hep-ph/9807559 | Nonpolynomial SU(3) breaking in baryons. GMO comes back at q=1 and at the singular point q=−1. The q-relation's validity needs q to be fit. | Shows the earlier programme also had to fit q, which is the problem QOU wants to avoid. | — | **missing** | med |
| 6 | Gavrilik–Kachurik–Tertychnyj, U_q(u_{4,1}) baryon mass q-polynomial (hep-ph/9504233) | https://arxiv.org/html/hep-ph/9504233 | Baryon q-GMO with A_q/B_q at q = e^{iπ/6}. Vector mesons ss̄, cc̄, bb̄, tt̄ map to the knots 5₁, 7₁, 9₁, 11₁. | Prior art for knot labels of flavoured mesons | A1 | **missing** | med |
| 7 | Gavrilik, *Quantum groups in hadron phenomenology* (hep-ph/9712411) | https://arxiv.org/abs/hep-ph/9712411 | Review covering baryons, vector mesons, possible knot connection for singlet vector mesons. q fixed "rigidly". | Review entry point | — | **missing** | low |
| 8 | Oakes (1969), tan²θ_C = (m_π²/m_K²)[f_K/f_π − m_π²/m_K²]⁻¹ | cited as `\cite{oakes}` inside library/arxiv-hep-ph-0103325v4 §6. The primary paper was not opened. | Ties m_K²/m_π² and f_K/f_π to θ_C | QOU has its own Cabibbo/θ_C reading (`observations/cabibbo-flavor-breaking-and-exchange-moment-conjecture.md`), so this gives a cross-sector consistency test. | A6 | **missing** from bib. Cited only inside ingested Gavrilik. Primary reference must be verified before it is added. | med |
| 9 | Leutwyler, *The ratios of the light quark masses* (hep-ph/9602366) | https://arxiv.org/pdf/hep-ph/9602366 | m_s/m̂ = 24.4±1.5, m_s/m_d = 18.9±0.8, the Q ellipse, the Kaplan–Manohar discussion (§8). | Defines the target quantity and states that the m_K²↔m_s/m̂ map holds only at LO and is convention-laden. | Scope guard for every attack | **missing** | high |
| 10 | Leutwyler, *Light quark masses* (0911.1416) | https://arxiv.org/pdf/0911.1416 | LO 25.9, large-N_c 26.6±1.6, MILC 27.4(2), NLO 28.1. "χPT does not predict" the number. The NLO formula m_s/m̂ = (2M_K²/M_π²){1 − 8(M_K²−M_π²)(2L₈−L₅)/F² + μ_π − μ_η} − 1. | Shows that the 23 ↔ 12 equivalence is LO-only. NLO terms of size 5–10% enter through L₅, L₈ and chiral logs. | A3 (NLO-aware statement) | **missing** | high |
| 11 | Ecker, *Chiral perturbation theory* (hep-ph/9501357) | https://arxiv.org/pdf/hep-ph/9501357 | r = m_s/m̂ = 2M_K²/M_π² − 1 ≈ 26 (eq. 2.54). Weinberg LO 0.55 / 20.1. Dashen (eq. 2.44). | Textbook source for the LO map QOU uses | — | **missing** | med |
| 12 | Weinberg, *The Problem of Mass*, Trans. NY Acad. Sci. 38 (1977) 185, doi 10.1111/j.2164-0947.1977.tb02958.x | https://www.scilit.com/publications/666dc5c3074f8abc752b17c5c8d04765 | Origin of the LO ratios m_u/m_d ≈ 0.56, m_s/m_d ≈ 20 using Dashen. Also the texture zero that gives GST. | The QOU claim is a Weinberg-type LO ratio statement and must credit it. | — | cited (`weinberg1977-quark-masses`) | high |
| 13 | Gasser–Leutwyler, *Quark masses*, Phys. Rep. 87 (1982) 77 | search result only; metadata confirmed in repo bib | Standard review | Background | — | cited (`gasser-leutwyler1982`). GL 1985 is ingested as `np-b250-1985-465`. | med |
| 14 | Kaplan–Manohar, PRL 56 (1986) 2004 | https://www.doi.org/10.1103/PHYSREVLETT.56.2004 (search hit). Content read via #9 §8. | m_u → m_u + α m_d m_s can be absorbed into L₆, L₇, L₈. Mass ratios are not fixed by low-energy data alone. | **A no-go for reading m_s/m̂ = 23 as a pure low-energy fact.** Only m_K²/m_π² is observable. Any QOU claim must be phrased in meson masses, or must name its scheme. | Scope guard | cited (`kaplan-manohar1986`) | high |
| 15 | Dashen, Phys. Rev. 183 (1969) 1245 | (bib) | At O(e²p⁰), Δ_EM(K⁺) = Δ_EM(π⁺) | The folio already tests and rejects the Dashen equal-shift arm. | — | cited (`dashen1969`) | med |
| 16 | Das–Guralnik–Mathur–Low–Young, PRL 18 (1967) 759 | https://www.osti.gov/biblio/4442127 (metadata). Formula via #17. | Δm_π² = (3α/4π) M_ρ² (F_ρ²/f_π²) ln(M_A²/M_ρ²). Using the Weinberg sum rules this is (3α/4π)·[M_ρ²M_A²/(M_A²−M_ρ²)]·ln(M_A²/M_ρ²), which becomes ln 2 when M_A² = 2M_ρ². | **The only classical EM meson-mass formula found whose structure is (α/π)·ln(1+x)**, with x = (M_A²−M_ρ²)/M_ρ². This is the closest match to (α/π)ln(1+ħ_q). | A4 | **missing** | high |
| 17 | Manuel–Rius, *EM mass difference of pions at low T* (hep-ph/9806385) | https://arxiv.org/pdf/hep-ph/9806385 | Restates DGMLY in eq. (3.17) | Citable carrier of the DGMLY formula | A4 | **missing** | low |
| 18 | Langacker–Pagels, *Pion and kaon EM masses in ChPT*, PRD 8 (1973) 4620 | https://collaborate.princeton.edu/en/publications/pion-and-kaon-electromagnetic-masses-in-chiral-perturbation-theor/ | The leading correction to the Dashen limit is ε ln ε. For SU(3) it exceeds the symmetric term. Conjectures α ln α terms. | Origin of the "1 + log" non-analytic correction structure for kaon EM masses | A4, A5 | **missing** | med |
| 19 | Bijnens, *Violations of Dashen's theorem* (hep-ph/9302217) | https://arxiv.org/pdf/hep-ph/9302217 | 1/N_c estimate: (ΔK⁺−ΔK⁰−Δπ⁺+Δπ⁰)_EM = 1.3(4)×10⁻³ GeV². The long-distance kaon integral is log divergent. | Sets the size of Dashen violation | A5 (scale check) | **missing** | med |
| 20 | Urech, *Virtual photons in ChPT* (hep-ph/9405341) | https://arxiv.org/abs/hep-ph/9405341 | e²p² counterterms (K₁…K₁₄) and the O(e² m_q) corrections to Dashen | The framework in which any (α/π)·f term in m_K² must sit, as a combination of the K_i and chiral logs | A4, A5 | **missing** | high |
| 21 | Moussallam, *A sum rule approach to the violation of Dashen's theorem* (hep-ph/9701400) | https://arxiv.org/abs/hep-ph/9701400 | Extends DGMLY to Urech's constants. Scale dependence on μ, the QCD scale and the gauge parameter. Resonance saturation fails in places. | Gives a convolution (sum-rule) representation in which a log of a resonance-mass ratio appears naturally | A4 | **missing** | med |
| 22 | Donoghue–Pérez, *EM mass differences of pions and kaons* (hep-ph/9611331) | https://arxiv.org/pdf/hep-ph/9611331 | Cottingham method. Chiral-limit pion: −(3α/4πF²)∫ds s ln s (ρ_V−ρ_A). Strong Dashen violation for kaons. | s ln s spectral structure | A4 | **missing** | med |
| 23 | Cottingham, Ann. Phys. 25 (1963) 424 | (bib) | The Cottingham formula | Background for #22 | — | cited (`cottingham1963`) | low |
| 24 | Finkemeier, *Radiative corrections to π_l2 and K_l2* (hep-ph/9505434) | https://ar5iv.arxiv.org/html/hep-ph/9505434 | Short-distance (α/π) ln(m_Z/μ) leading logs | Another α/π·log template. It is a decay-rate correction, not a mass, so it is probably irrelevant. | — | **missing** | low |
| 25 | FLAG Review 2024 (2411.04268) | https://arxiv.org/abs/2411.04268v2 | Lattice light-quark masses and ratios | Reference values (to be used only for post-hoc comparison) | — | cited (`flag2024`) | med |
| 26 | Buniy–Kephart, *A model of glueballs* (hep-ph/0209339) | https://arxiv.org/abs/hep-ph/0209339 | Glueball masses ∝ ropelength of tight knots/links, one parameter | Prior art for "mass = topological invariant of a knot/link" | — (masses linear in length, no q-integers) | **missing** (bib hit was a false positive) | high (prior art) |
| 27 | Buniy–Kephart, *Universal energy spectrum of tight knots and links* (hep-ph/0408025) | https://arxiv.org/abs/hep-ph/0408025 | Energy depends only on topology for tight flux tubes | Same | — | **missing** | med |
| 28 | Buniy–Cantarella–Kephart–Rawdon, *The tight knot spectrum in QCD* (1212.1500) | https://arxiv.org/pdf/1212.1500 | J^{++} meson spectrum from tight knot lengths. Λ_tube ≈ 65 MeV. ε(Hopf) = 4π. | Closest prior art to "hadron mass ratio = ratio of link invariants" | A7 (contrast) | **missing** | high (prior art) |
| 29 | Faddeev–Niemi, *Knots and particles* (hep-th/9610193) | https://arxiv.org/abs/hep-th/9610193 | Stable knotted solitons (Hopfions) | Knotted-particle prior art | — | ingested | low |
| 30 | Jehle, PRD 3 (1971) 306, doi 10.1103/physrevd.3.306 | https://scilit.com/publications/3ebeb0f2dd4757e4a4442ee703b72b63 | Particles as quantized knotted/linked flux loops. Relates flux quantization to e and α. | Historical prior art for linked-flux particle models and for an α-from-topology claim | — | **missing** | med (prior art) |
| 31 | Bilson-Thompson, *A topological model of composite preons* (hep-ph/0503213) | https://arxiv.org/abs/hep-ph/0503213 | SM fermions as B₃ ribbon braids | Braid prior art | — | ingested | low |
| 32 | Chester–Arsiwalla–Kauffman (2501.03260) | https://web3.arxiv.org/abs/2501.03260 | Helon braids ↔ Lie representations. No mass formulas. | Braid prior art | — | ingested | low |
| 33 | Morton–Lukac, *Homfly of the decorated Hopf link* (math/0108011) | https://ar5iv.arxiv.org/html/math/0108011 | Coloured Hopf link as Schur functions. The sl(N) specialisation is a Vandermonde minor in q. | Fixes the Hopf-link reading. For sl₂ this gives [mn], **not** [m][n]. | A2 (kills the [12] reading) | ingested | med |
| 34 | Calegari–Morrison–Snyder, *Cyclotomic integers, fusion categories, and subfactors* (1004.0665) | https://arxiv.org/pdf/1004.0665 | FP dimensions are cyclotomic integers. If \|β\| ≤ 2 then β = 2cos(π/n). Only 5 values lie in (2, 76/33). | Cyclotomic content of quantum dimensions | A2 (applies only if q is a root of unity, which q0 is not) | cited, light ingest | low |
| 35 | Etingof–Nikshych–Ostrik, *On fusion categories* (math/0203060) | search hit https://arxiv.org/abs/math/0203060 | FP dims are cyclotomic integers | Same | — | ingested | low |
| 36 | Hou, *Perspectives on quark mass and mixing relations* (hep-ph/9707528) | https://arxiv.org/pdf/hep-ph/9707528 | GST sin θ_C ≈ √(m_d/m_s). Weinberg texture zero gives m_d/m_s = λ²/(1−λ²). Fritzsch textures. | Number-theoretic-looking quark-ratio relations. m_s/m_d is tied to θ_C, not to m_s/m̂. | A6 | **missing**. Gatto–Sartori–Tonin is also missing (only Ademollo–Gatto is in the bib). Fritzsch is cited. | med |
| 37 | Rivero, *A new Koide tuple: s–c–b* (1111.7232) | https://arxiv.org/pdf/1111.7232 | Koide tuple with −√m_s. The u, d, s step does not work. | Koide-for-quarks gives no handle on m_s/m̂ | — | **missing** (Koide himself is cited) | low |
| 38 | Timóteo–Lima, *q-deformed NJL* (nucl-th/0509089) | https://arxiv.org/html/nucl-th/0509089 | q-deformed fermion algebra in NJL. GMOR used numerically, not derived. | Only q-deformed chiral-symmetry paper found. No closed-form q-GMOR. | — | **missing** | low |
| 39 | Eto–Hamada–Nitta, *Tying knots in particle physics* (2407.11731) | https://arxiv.org/pdf/2407.11731 | Metastable knot solitons in SM+axion+ν_R | Recent knot-particle prior art. Not about masses. | — | **missing** | low |

Searched for but not found:
- any paper that obtains m_K²/m_π² ≈ 12, or m_s/m̂ ≈ 23–27, from a structural (group-theoretic, topological or number-theoretic) principle;
- any q-deformed GMOR derivation;
- any use of a *real* q > 1 (as opposed to a root of unity) in a hadron mass formula.

Gavrilik's programme always used q = e^{iπ/n}. Harari–Haut–Weyers turned up in search (OSTI result) but the page was not opened, so it is not in the table.

## (b) Prior art QOU must cite (where its results resemble earlier work)

1. **Gavrilik and collaborators: q-integers in pseudoscalar, vector and baryon mass sum rules, with knot/Alexander-polynomial coefficients.** Cite hep-ph/0011057, J. Phys. A 27 (1994) L91, hep-ph/9504233, hep-ph/9807559, hep-ph/0401086, alongside the ingested hep-ph/0103325. This is the closest prior art: [n]_q-valued coefficients in a PS-meson mass relation, and a link of q to θ_C. QOU differs in two ways: q is real (q0 ≈ 1.11), and its formula is a product [3][4] rather than a ratio of q-polynomials. Both differences should be stated. `torus-knot-flavour-labels-prior-art.md` credits Gavrilik in prose with no `\cite`; it needs keys.
2. **Weinberg 1977 / Gasser–Leutwyler 1982 / Leutwyler 1996 (hep-ph/9602366) / Ecker (hep-ph/9501357).** The LO map m_s/m̂ = 2m_K²/m_π² − 1 is theirs. Add 9602366 and 0911.1416.
3. **Kaplan–Manohar 1986.** Already in the bib, but it must be cited *next to* the m_s/m̂ = 23 statement as the reason that statement is scheme- and order-dependent.
4. **Das–Guralnik–Mathur–Low–Young 1967, Langacker–Pagels 1973, Urech 1995, Moussallam 1997, Bijnens 1993, Donoghue–Pérez 1997.** Any statement that an "(α/π)·(1+ln …)" term is an EM self-energy of the kaon has to be placed against these. DGMLY is the classical α·ln(mass² ratio) meson-mass formula.
5. **Buniy–Kephart (hep-ph/0209339, hep-ph/0408025) and Buniy–Cantarella–Kephart–Rawdon (1212.1500); Jehle 1971.** These are prior art for "hadron masses read from knot/link invariants". They are not in the repo, although a Berera–Buniy–Kephart paper is.
6. **Oakes 1969** (θ_C–f_K/f_π–m_K/m_π relation). The primary reference must be verified before it is added. It is relevant if QOU ever connects its kaon ratio to its Cabibbo reading.

## (c) Ranked new attack options, each with a value-blind preregistrable test

Rule for all of these: q0 and the operator or channel rule are fixed **before** any number is compared with data. Measured masses are used only in the final, preregistered comparison. They are never used to choose among alternatives.

**A1. Gavrilik-style algebraic fixing of the PS-octet relation (high).** QOU already fixes q0 from the proton. Gavrilik's PS q-GMO (#1, #2) is then a *parameter-free prediction* relating m_η², m_K² and m_π² at q0. Separately, the [3][4] rule gives m_K²/m_π².
*Test:* using only q0 and these two formulas (and no η-mixing fit), compute m_η²/m_π². Preregister the formula and the tolerance band before computing. This is not a derivation of [3][4]. It is a falsifiable consistency test of whether [3][4] lives inside a q-deformed U_q(su₃) octet structure.
*Kill criterion:* the two relations are algebraically inconsistent for every real q, or the predicted η misses the preregistered band. There is a second check: does q-Serre (Gavrilik J. Phys. A 27) single out a q at all when q is required to be real? This can be done symbolically before any data are used.

**A2. Representation-theoretic origin of [3][4] (high). Pick one reading in advance.** The candidate structures, all checked symbolically:
- (i) the U_q(sl₂) character of V₁⊗V_{3/2} at q^{H}, i.e. the "thermal trace" Tr q^{2J_z}. Here the pion is the trivial representation, so it is automatically 1, which matches the normalisation requirement;
- (ii) [2]·qdim_{U_q(sl₃)}(Sym²C³), the sextet times a doublet;
- (iii) the CG sum [6]+[4]+[2].

The Hopf-link reading is excluded because it gives [12] (#33), and [12]_{q0} = 15.36.
*Test:* the same rule, applied without adjustment to the next flavour, must give a fixed q-expression for m_D²/m_π² or m_{Ds}²/m_K². Write it down and preregister it **before** looking up the D mass. The folio already notes that the h=5 ladder rules split (20 vs 15). Preregister which rule A2 selects.
*Kill criterion:* the rule does not extend uniquely, or it fails the preregistered heavy-flavour band.

**A3. Second-order Casimir identity (medium; numerology risk flagged).** [3][4](e^ε) = 12(1 + 23ε²/6 + …), where 23 = C-sum (a²−1)+(b²−1) = LO m_s/m̂. One possibility: the q-deformation of the kaon ratio is generated by the same quadratic Casimir sum that yields m_s/m̂. Then the identity would be structural.
*Test:* derive, rather than observe, an operator statement of the form "the deformation of an R-ratio is ∝ Σ C₂". Check symbolically that it holds for the general (a,b) ladder only when |a−b| = 1, and that it predicts the ε⁴ coefficient (395/6). If it holds only at the single point (3,4), drop it. Note also that NLO ChPT (#10) shifts m_s/m̂ by about 10%, so no physical claim can rest on "23" alone.

**A4. DGMLY analogue for the EM addend (high).** DGMLY gives (3α/4π)·K·ln(M_A²/M_ρ²). QOU's addend is (α/π)(1+ln(1+ħ)). The question is whether QOU contains two levels X_A, X_V with X_A/X_V = 1+ħ_q = 2−1/q, for example a vector/axial-vector pair of Hecke eigenvalues or skein weights. If so, the log is a Weinberg-sum-rule log, and the prefactor 1 (versus 3/4·K) is a prediction.
*Test:* identify the pair from the algebra first, then compute the full DGMLY-type prefactor with no freedom. The prediction stands or falls with no further choice. There is a parallel value-blind check: the folio's three "jet" arms (log, sqrt, Padé) differ by about 19 ppb. Preregister that only the DGMLY-derived form counts, and drop the others.

**A5. Scale sanity check on the EM addend (medium, quick).** In units of m_π±², the addend is ≈ 2.5×10⁻³. Known hadronic EM pieces are much larger: the π± EM shift is ≈ 0.065·m_π±², and the Dashen violation (#19) is ≈ 0.067·m_π±². So the addend is about 25× smaller than any known kaon/pion EM self-energy.
*Test:* write the charged ratio as (m_K,0² + Δ_K)/(m_π,0² + Δ_π) in Urech's framework (#20), and state *in advance* which combination of K_i plus chiral logs the addend is supposed to equal. If no such combination is O(α/π·m_π²), the "EM" label is wrong and the addend should be reclassified, for example as a scheme or convention offset like those FLAG discusses for QCD/QED separation (#25).

**A6. Cabibbo cross-link (medium).** Oakes/GST relations tie m_K/m_π, f_K/f_π and m_d/m_s to θ_C (#8, #36). QOU has an independent θ_C reading.
*Test:* with q0 fixed, compute the θ_C implied by [3][4] together with QOU's own f_K/f_π (if QOU has one) through Oakes's formula. Preregister agreement with QOU's θ_C, not with data, as the pass criterion. This is an internal-consistency test that uses no measured inputs.

**A7. Knot-length contrast (low).** Buniy–Kephart masses are linear in ropelength, and ε(Hopf) = 4π. The only use here is to state the difference from QOU explicitly in the prior-art section. No attack on [3][4] follows from it.

Not recommended:
- Koide-type tuples for u, d, s: Rivero reports that the u, d, s step fails.
- q-NJL (#38): no closed-form q-GMOR exists.
- Calegari–Morrison–Snyder cyclotomic bounds: they apply only at roots of unity, and q0 is real.

## Limits of this review

- Several primary 1960s–80s papers (DGMLY, Oakes, Langacker–Pagels, Harari–Haut–Weyers, Weinberg 1977) were checked through metadata pages or secondary restatements. Their full texts were not opened.
- The DGMLY formula is quoted from Manuel–Rius eq. (3.17).
- The Kaplan–Manohar content is quoted from Leutwyler 1996 §8.
- arxiv.org rate-limited some fetches; ar5iv mirrors were used instead.
- No attack was executed here.
