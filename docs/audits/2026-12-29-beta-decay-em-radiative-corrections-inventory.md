# EM and radiative corrections to free-neutron β decay: inventory and bounds

**Date:** 2026-12-29 · **Accuracy map target:** 4 · **Beans:** `qou-serz` (inner box and axial dressing, open), `qou-jbnv`, `qou-wk5c` · **Probe:** [`computations/probes/beta_em_radiative_bound/`](../../computations/probes/beta_em_radiative_bound/) (preregistered in its own commit before the first run)

No content block, Lean file or scored row changes in this audit. Literature numbers below are comparison values. None enters a model value, a statement or a proof.

## 1. Result

The term-completeness audit said "β decay: partly complete, EM and radiative corrections not listed". Here is the list. Each item is classified **Derived** (a model quantity with a proof), **Conditional** (a model quantity resting on a Lean class with no instance), **External** (a literature number or formula fed into the row) or **Absent**.

1. **Q_β has no radiative correction.** Q is a mass difference, so photon loops on the decay do not enter it. The only EM content of Q_β is the EM self-energy inside m_n − m_p. This agrees with the corpus: `em_insertion_excluded` and `one_sided_exponent_zero` in `QOU/Nuclear/ScoredSplitExcludesCorrections.lean` already refute an EM insertion and a vertex factor on Q under C3. Preregistered prediction 1 held.
2. **The largest unlisted term is on τ_n, not Q_β: the pion-induced part of the axial radiative correction δ_RC^λ.** The corpus carries only the elastic Born part, +0.30 %. The literature band (Cirigliano et al. 2022, as recorded in the corpus) is 1.4 to 2.6 %. Lifting λ to the band moves the scored inner-box τ_n rows by **−1.78 % to −3.68 %** (5/3 arm, row now +1.41 %) and **−1.79 % to −3.70 %** (shared-G arm, row now −0.48 %). The rows therefore carry a systematic of 2 to 4 % that is larger than their own residuals. Prediction 3 held. The corpus fixes one factor of that term, Z_π = (3/2) log 2, which raises the band to 1.85–3.22 % (§3d, prediction 4).
3. **The choice of Δ_R^V is a small effect.** The model value is 0.0231377. Replacing it with Marciano–Sirlin 2006, Seng et al. 2018 or the Ma et al. 2024 lattice value moves τ_n by −0.05 to −0.15 %. The three literature values differ from each other by 0.10 %. Prediction 2 held.
4. **The |V_ud| miss is not a radiative-correction question.** The Cayley |V_ud| is a coupling prediction, and radiative corrections enter only the extraction from experiment. The Δ_R^V choice moves the implied |V_ud| by at most 0.075 %, which is about one seventh of the +0.55 % Cayley miss.

## 2. Literature (read first)

The keys are in `folio/references/`. Values marked *recalled* were not re-read this session (arxiv.org is blocked here).

- **Sirlin 1967** (`sirlin1967`): the outer function g(E, E_m). It is model-independent at O(α) and averages to about 1.5 % on the neutron.
- **Sirlin 1978** (`sirlin1978`), **Marciano–Sirlin 2006** (`marciano-sirlin2006`): current-algebra split RC = (α/2π)[ḡ + 3 ln(M_Z/m_p) + ln(M_Z/m_A) + A_g + 2C_Born], giving Δ_R^V = 0.02361(38).
- **Seng, Gorchtein, Patel, Ramsey-Musolf 2018** (`seng-et-al2018`): dispersive γW box, Δ_R^V = 0.02467(22).
- **Ma et al. 2024** (lattice γW box, PRL 132 191901), Δ_R^V = 0.02439(19). It is cited in the header of `NeutronLifetimePathwayAClosure.lean` but has no `folio/references` key yet.
- **Czarnecki–Marciano–Sirlin 2018** (`czarnecki-marciano-sirlin2018`): the τ_n–λ relation |V_ud|²τ_n(1 + 3λ²) = const, with the radiative factor.
- **Hayen 2021** (`hayen2021`) and **Cirigliano et al. 2022** (`cirigliano-et-al2022`): percent-level O(α) renormalisation of g_A, mostly from pion loops. The band [1.4, 2.6] % is as recorded in [the inner-box audit](2026-12-05-neutron-inner-gamma-w-box.md) §1.
- **Wilkinson 1982** (`wilkinson1982`): neutron phase space f = 1.6887 including Coulomb, finite-size and recoil-order terms. *Recalled:* the corrections other than Coulomb are at the 10⁻³ level.
- **Czarnecki–Marciano–Sirlin 2004** (`czarnecki-marciano-sirlin2004`): summed leading O(α² ln) terms, part of every modern Δ_R. *Recalled:* the residual is O(10⁻⁴).
- **Hardy–Towner 2020** (`hardy-towner2020`): superallowed $\overline{\mathcal Ft}$ = 3072.24(1.85) s with nuclear-structure δ_NS and isospin-breaking δ_C.
- **EM part of m_n − m_p:** Walker-Loud–Carlson–Miller 2012 (`walker-loud-carlson-miller2012`), Walker-Loud 2019 (`walker-loud-2019`), Borsanyi et al. 2015 (`borsanyi-et-al-2015`). The corpus records the band −0.58 to −1.30 MeV.

## 3. Inventory

Probe numbers are from `beta-em-radiative-bound-probe.witness.json` (mpmath, 50 dps).

### 3a. Q_β(n)

| Correction | Size | Corpus status | Where |
|---|---|---|---|
| Photon loops on the decay (outer, inner, bremsstrahlung) | 0: Q is a mass difference | **Derived** (structural). An EM insertion on Q is refuted under C3 | `ScoredSplitExcludesCorrections.lean`: `em_insertion_excluded`, `one_sided_exponent_zero` |
| EM self-energy in m_n − m_p (Cottingham, lattice QED) | −0.58 to −1.30 MeV: 45 to 100 % of Δm_np, 74 to 166 % of Q | Scored R2 row: **Absent**. Pathway A1 companion: **External** (imports the Walker-Loud SU(6) Cottingham EM). H-cell Coulomb −0.370 MeV: **Conditional** (cell c) | `conj:cottingham-np-split`; `NucleonEMMagneticSign.lean` (magnetic term has the opposite sign) |
| Atomic convention (n → H atom against n → p + e) | 13.6057 eV = 17.4 ppm of Q, **35.8 σ** at the CODATA precision | **Conditional**: `+B_e(1)` clause of `conj:inner-gamma-w-radiative-box-beta-shift` | `InnerRadiativeBoxAndAtomicBetaShift.lean` |
| Recoil endpoint (not EM, listed so it is not mistaken for one) | 0.751 keV below Q | **Derived** | `kinematic_recoil_endpoint_cleared`, `kinematic_recoil_lowers_endpoint` |

Q_β is the one place where an EM term is first order: the self-energy is the same size as Q itself. Neither the scored row nor any derived row supplies it. That is accuracy target 6 (the n–p strong unit) seen from the EM side, not a radiative-correction problem.

### 3b. τ_n

The scored chain is τ_bare 959.71 s → f_C 929.82 s → outer 916.04 s → inner + elastic axial 890.80 s (5/3 arm, +1.41 %) or 874.20 s (shared-G arm, −0.48 %). The PDG bottle value is 878.4(5) s.

| Correction | Size on τ_n | Corpus status | Bound on what is missing |
|---|---|---|---|
| Coulomb phase space f_C (Fermi function) | −3.1 % (959.71 → 929.82 s) | **External**: f_C = 1.6887 is Wilkinson's number, used as a rate-law input. The O(πα) Coulomb polynomials are **Derived** in `NeutronLifetimePathwayAClosure.lean` | none beyond f_C itself |
| Finite size, recoil order, weak magnetism | 10⁻³ level (*recalled*) | **External** (inside Wilkinson's f); the Glück recoil x_C in the correlations bridge is **External** | ≲ 0.2 % |
| Outer δ_R' (Sirlin g, bremsstrahlung by KLN) | −1.5 % (δ_out = 0.015035) | **Conditional** on `OuterRadiativeDressingClass`, model α | the function itself is model-independent at O(α) |
| Inner Δ_R^V | −2.2 % (model 0.0231377) | **Conditional** on `InnerGammaWRadiativeBoxAndAtomicShiftClass` (model M_Z, m_A, C_Born, A_g = 0 assumed). Derivation: scope-(a) negative ([2026-12-05 audit](2026-12-05-neutron-inner-gamma-w-box.md)) | **−0.05 to −0.15 %** (choice among literature values) |
| Axial δ_RC^λ, elastic Born | −0.5 % (λ × 1.0031) | **Conditional**, same class | — |
| **Axial δ_RC^λ, pion-induced** | **not carried** | **Absent** | **−1.8 to −3.7 %** on both arms |
| O(α²) beyond summed leading logs | 10⁻⁴ (*recalled*) | **Absent** | ≲ 0.05 % |
| Atomic convention, through Q in f | 0.0069 % (amplification 6.537 from `beta_tree_super_sargent_ordered`) | **Conditional** | 0.007 % |

Two consequences for the scorecard:

- **Neither inner-box τ_n row is bounded within ±1 % today.** After the missing axial piece the 5/3 arm lands between −0.39 % and −2.32 %, and the shared-G arm between −2.26 % and −4.16 %. The shared-G row's −0.48 % agreement is therefore not evidence for that arm: the item it leaves out is about four to eight times its residual.
- **The unified row τ_n = 878.26 s (−0.28 σ)** uses an imported Δ_R^V (F25, SGPR 2018, per [the F22–F30 audit](2026-12-25-f22-f30-external-formula-and-input-provenance-audit.md)) and the Pathway A1 Q_n, which imports the Cottingham EM. It is External on both counts. Its agreement does not test the model's radiative sector.

### 3c. |V_ud|

| Correction | Size | Corpus status |
|---|---|---|
| Δ_R^V in the extraction from $\overline{\mathcal Ft}$ | 0.023 to 0.075 % on the implied \|V_ud\| | Conditional (model Δ_R^V) or External (SGPR) |
| δ_NS, δ_C (superallowed nuclear corrections) | of order 0.2 to 1 % on ft, emitter by emitter (Hardy–Towner) | **External** (F25) |
| Cayley \|V_ud\| itself | +0.55 % against PDG | Conditional (`conj:weak-axial-cabibbo-cayley`); no radiative content |

### 3d. The pion-induced axial term, piece by piece (follow-up, 2026-12-29)

Cirigliano et al. 2022 (eqs. 7, 8, 13, 27; read from arXiv:2202.10439) write

δ_RC^λ = (α/2π) [Δ^(0)_{A,em} + Δ^(1)_{A,em} − Δ^(0)_{V,em}],

Δ^(0)_{A,em} = Z_π [ (1 + 3g_A²)/2 · (log(μ²/m_π²) − 1) − g_A² ] + Ĉ_A(μ),
Δ^(1)_{A,em} = Z_π · 4π m_π [ c₄ − c₃ + 3/(8m_N) + 9 g_A²/(16 m_N) ],  Δ^(0)_{V,em} = Ĉ_V,

with Z_π defined by m_{π±}² − m_{π⁰}² = 2e²F_π²Z_π. Their band uses Z_π = 0.81 (from the measured splitting) and Ĉ_A − Ĉ_V = 0.

| Piece | Corpus status |
|---|---|
| Z_π | **Conditional.** The corpus proves the DGMLY splitting under Weinberg's sum rules and the scale lock m_ρ² = 8π²F_π² (`WeinbergSumRulesAndDGMLYPionSplittingBridge.lean`). With the definition above this gives 2 Z_π = 3 log 2, so Z_π = (3/2) log 2 ≈ 1.040 (`QOU/StandardModel/PionInducedAxialZpiFromDGMLY.lean`, `zpi_dgmly_ksrf`, sorry-free). Without the scale lock, `zpi_dgmly_general` gives 16π²F_π²Z_π = 3 m_ρ² log 2; at the PDG ρ mass that is 0.927 (comparison only). The value rests on the resonance-saturation hypotheses, which are SM/ChPT statements, not QOU derivations. |
| log and g_A structure, 3/(8m_N), 9/(16m_N) | Fixed by chiral symmetry; the model has g_A, m_π and m_N on its own arms. Not evaluated here. |
| c₃, c₄ | **External** (πN fits, strongly order-dependent: Δ^(1) = 10.0 to 15.9). |
| Ĉ_A − Ĉ_V | **External and unknown**; the band sets it to 0. |

Prediction 4 (preregistered before the run) rescales the band's own terms by Z_π / 0.81 = 1.284. The band becomes **1.85 to 3.22 %** (reconstructed literature band 1.44 to 2.51 %). The inner-box τ_n rows then sit at **−1.12 % to −3.29 %** against PDG on the sym3 arm (was −0.39 to −2.32 %) and −2.98 to −5.12 % on the shared-G arm. So the corpus value of Z_π makes the missing term larger, not smaller. The term as a whole stays **External**: two of its four inputs are fits or unknown.

## 4. A strand reading (proposal, not a result)

This reading was proposed by the accuracy-map thread (map §6 and §7). It is recorded here because it says where each correction would sit if written in strands. Nothing in §3 depends on it.

In the Standard Model axioms (`def:standard-model`), V is the weak strand and W the strong strand, so the weak current is one V crossing. Electric charge is T₃ + Y and is not a sector. The proposal was:

| Correction | Cluster (proposal) |
|---|---|
| Fermi function | (electron, final proton) Coulomb, with the V crossing |
| Outer δ_R' | a photon crossing on the electron leg |
| Inner Δ_R^V and δ_RC^λ | a photon across the V vertex (the γW box) |
| EM self-energy in Δm_np | a photon on the nucleon strands, no V crossing (so it is a mass term, as §3a says) |

The photon in this reading is the B₃ class of 1 + φ₀σ₀ + φ₁σ₁ + φ₀₁σ₀σ₁⁻¹.

### 4a. What the theorems on main say (checked after PR 21588 merged)

The corollary planned here ("no V–L pair term, so every radiative correction sits at a cluster of three or more bodies") is **not written**. The theorems already on main say something different, and the proposal's second step does not follow from them.

- `MathlibExt/PairTerms.lean`, `pair_terms`: for three independent sectors, what one body does to another is one factor per sector, with no mixed factor. `TermAddresses.terms_of_a_pair` collects this. A "no V–L pair term" lemma would restate it, so none is added.
- `TermAddresses.terms_of_many_bodies`: if the observable is a sum over sectors, and each sector part adds over bodies that are apart, then every term sits at one address (sector, connected cluster), once. A term carrying two sectors has no address under these hypotheses. So the γW box, which mixes the photon and the V crossing, is **outside** the hypotheses. The theorem does not place it at a large cluster.
- The same theorem shows that the square of a total charge has terms on one and two bodies only. If an electric energy is written as such a square, its terms stop at pairs, which is the opposite of "three or more".
- `docs/audits/2026-12-29-term-completeness-by-sector.md` already records that charge is not a sector and that the electric pair term is a separate assumption.

So the honest statement is: the radiative corrections in §3 break the "sum over sectors" hypothesis. The present theorems say nothing about the cluster size of a mixed electric-weak term. Placing them needs a new hypothesis about how the electric part attaches to the V crossing. That is an open modelling question, not a missing lemma. The corrections in §3 stay External or Conditional as classified there.

## 5. What would close each item

| Item | What closes it | Bean |
|---|---|---|
| Pion-induced δ_RC^λ (largest, −1.8 to −3.7 % on τ_n) | a model pion-loop term on the axial current, with the same π mass and g_A the model already has. Z_π is now Conditional at (3/2) log 2 (§3d); c₃, c₄ and Ĉ_A − Ĉ_V still need a model source | `qou-serz` |
| Δ_R^V | an instance of the inner-box class: Y = 1/3 (N37, N42), a model M_Z, the nucleon form factors | `qou-serz` |
| EM self-energy in Δm_np | the cell c and self-energy share; accuracy target 6 | `qou-tcl1` |
| f_C, recoil order | the Coulomb factor from the model's α and proton radius, in place of Wilkinson's number | none yet |

## 6. Reproduce

```bash
cd ~/space_cats/qou && git fetch && git switch claude/project-thread-eaxvrq && git pull && python3 -u computations/probes/beta_em_radiative_bound/beta_em_radiative_bound_probe.py
```

This needs `mpmath`, `python-flint` and `pip install -e tools/qou-substrate`.
