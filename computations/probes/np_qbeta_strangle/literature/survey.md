# Literature survey: the neutron–proton mass splitting, decomposed, and mapped onto the braid model

**Date:** 2026-12-04. **Thread:** np/Q_β strangle, literature sibling. **Status:** survey only. Nothing here is
wired, no content block or Lean file is changed, and no measured value enters any derivation. Every number
below is a comparison-boundary value.

**Builds on, does not redo:**
[`docs/audits/2026-12-04-coulomb-same-lattice-radius-and-np-unit-literature.md`](../../../../docs/audits/2026-12-04-coulomb-same-lattice-radius-and-np-unit-literature.md)
§0 and §2 (BMW 2015, GLR Cottingham 0.58(16), the one-body `(m_d − m_u)·g_S^{u−d}` remark, the model flavour
cell `2E₀ ln q₀ ≈ 0.882` MeV and the target multiple 2.12–2.86 cells) and
[`docs/audits/2026-11-21-qbeta-np-error-budget.md`](../../../../docs/audits/2026-11-21-qbeta-np-error-budget.md).
Also relevant and already in the corpus: [`docs/audits/2026-11-21-strange-strand-octet-lattice-review.md`](../../../../docs/audits/2026-11-21-strange-strand-octet-lattice-review.md)
(Horsley et al. 2016 octet table and the model's Σ : N : Ξ Cartan ratio) and
[`docs/audits/2026-11-21-isospin-murphy-octet.md`](../../../../docs/audits/2026-11-21-isospin-murphy-octet.md).

## How each citation was verified

"Verified (library)" means the value was read in the ingested text under `library/<doc-id>/sections/`.
"Verified (web)" means the value was read on the arXiv abstract page or the paper PDF fetched during this
session. "UNVERIFIED" means I did not read the value or the journal reference from a primary page in this session.

## 1. The decomposition in the literature

Write `Δm_np = m_n − m_p = Δm_QCD + Δm_QED` with experiment `Δm_np = 1.29333 MeV` (CODATA 2022).

### 1.1 Electromagnetic part (Cottingham / dispersive)

The Cottingham formula writes the EM self-energy difference as an integral over the forward virtual
Compton amplitude. In the decomposition used by Gasser, Leutwyler and Rusetsky it has four pieces: the elastic
(Born) part `m_el`, two inelastic structure-function parts `m_F̄` and `m_F2`, and the subtraction-function part
`m_S̄`. Sign convention: the papers quote `m_QED^{p−n} > 0` (the proton is EM-heavier), so the n − p EM part is
the negative of the numbers in the table.

| quantity (p − n, MeV) | value | source | verification |
|---|---|---|---|
| total EM, early estimate | 0.76(30) | Gasser & Leutwyler, Phys. Rep. 87 (1982) 77 | value read as quoted in GHLR 2015 (library `arxiv-1506.06747v3`); the bibliographic entry `Phys. Rep. 87 (1982) 77` verified (web) in Leutwyler hep-ph/9609467. The original report itself is not held and not read. |
| total EM, with subtraction function from the isovector magnetic polarisability | 1.30(03)(47) | Walker-Loud, Carlson, Miller, arXiv:1210.7777, Phys. Rev. Lett. 108, 232301 (2012) | value verified (library and web abstract). Journal ref verified (web) via the citation in the Erben et al. abstract. |
| total EM | 1.04(11) | Thomas, Wang, Young, arXiv:1406.4579, DOI 10.1103/PhysRevC.91.015209 (Phys. Rev. C 91, 015209) | verified (web abstract); volume inferred from DOI. |
| octet EM charge-symmetry violation, dispersive | not quoted here | Erben, Shanahan, Thomas, Young, arXiv:1408.6628, Phys. Rev. C 90, 065205 (2014) | journal ref verified (web). Its numerical results were not read; do not cite a value from this row. |
| elastic (Born) part `m_el` | 0.75(2) | Gasser, Leutwyler, Rusetsky, arXiv:2003.13612, DOI 10.1016/j.physletb.2021.136087 | verified (library, eq. 18). |
| inelastic structure-function parts `m_F̄ + m_F2` | −0.004(1) | same | verified (library). |
| subtraction-function part `m_S̄` | −0.17(16) | same; also arXiv:2008.05806 | verified (library, both papers). |
| **total EM, GLR** | **0.58(16)** | same | verified (library and web abstract). |
| total EM, Gasser–Hoferichter–Leutwyler–Rusetsky (fixed-pole free) | confirms ~0.7 | arXiv:1506.06747 ("Cottingham formula and nucleon polarizabilities") | the text says the 0.76(30) estimate "is confirmed" and quotes 0.67 MeV for one variant (library). The journal reference is UNVERIFIED. |

GLR's own reading: "only the elastic contribution `m_el` and the term `m_S̄` from the subtraction function play a
significant role", and the inelastic parts are tiny. The whole disagreement between 0.58 and 1.30 is the
subtraction function, which is not fixed by data.

### 1.2 Strong (QCD) part

| quantity (n − p, MeV) | value | scheme | source | verification |
|---|---|---|---|---|
| QCD part, BMW | 2.52(17)(24) | Σ scheme (below) | Borsanyi et al., arXiv:1406.4088, Science 347 (2015) | verified (library). |
| QED part, BMW | −1.00(07)(14) | Σ scheme | same | verified (library, already in corpus audit). |
| QCD part, CalLat | 2.32(17) | QCD only, `m_d − m_u` input | Brantley et al., arXiv:1612.07733 | verified (web abstract). No journal ref on the abstract page. |
| QCD part, PNDME | 2.63(27) | `g_S^{u−d}·(m_d − m_u)` | Gupta et al. (PNDME), arXiv:1806.09006 | verified (web abstract). |
| QCD part, QCDSF 2012 | 3.13(15)(16)(76\|ε_γ\|) | SU(3)-breaking expansion | Horsley et al., arXiv:1206.3156 | verified (library). |
| total with Cottingham EM, QCDSF 2012 | 1.83(52)(76\|ε_γ\|) | | same | verified (library). |
| QCD / QED parts, QCDSF 2016 | +3.51(31) / −2.20(28)(10) | Dashen scheme | Horsley et al., arXiv:1508.06401 | verified (library, corpus review). |
| QED part, QCDSF 2016, other scheme | −1.71(28)(10) | Σ-constraint scheme | same | verified (library). |
| total / QCD / QED, ETMC (proceedings) | 1.73(69) / 3.10(59) / −1.16(25) | "purely hadronic" scheme | Romiti, arXiv:2202.01613, DOI 10.22323/1.396.0543 | verified (library and web). |

I found no published full lattice QCD+QED n − p determination after 2022 that supersedes BMW 2015. The search was
one web query plus the library; this is absence of evidence, not evidence of absence.

### 1.3 Quark masses and the scalar charge

| quantity | value | scheme | source | verification |
|---|---|---|---|---|
| `m_u` | 2.14(8) MeV (2+1+1); 2.27(9) MeV (2+1) | MS-bar, 2 GeV | FLAG 2024, arXiv:2411.04268, DOI 10.1103/nfzp-p5dn | verified (web PDF, Table 1). The N_f label of the second column was inferred by the fetch, not printed. |
| `m_d` | 4.70(5) MeV (2+1+1); 4.67(9) MeV (2+1) | MS-bar, 2 GeV | same | same |
| `m_u/m_d` | 0.465(24) (2+1+1); 0.485(19) (2+1) | RG invariant ratio, but QED-scheme dependent | same | same |
| `m_d − m_u` | ≈ 2.56 (2+1+1), ≈ 2.40 (2+1) | MS-bar, 2 GeV | central values differenced by me; errors not combined because the correlation is not given | derived from the FLAG table |
| `(m_d − m_u)^QCD` | 2.572(66) MeV | MS-bar, 2 GeV | PNDME input, arXiv:1806.09006 | verified (web) |
| `g_S^{u−d}` | 1.022(80)(60) | MS-bar, 2 GeV | PNDME, arXiv:1806.09006 | verified (web) |
| Weinberg ratios | `m_u/m_d ≈ 0.55`, `m_s/m_d ≈ 20.1` | leading-order chiral, Dashen | Weinberg, Trans. N.Y. Acad. Sci. Ser. II 38 (1977) 185 | as reproduced in Leutwyler hep-ph/9609467 eq. 11 (verified web). The 1977 paper itself is not held and not read. |

## 2. What is invariant and what is convention

1. **The total `m_n − m_p` is physical and scheme independent.** Only it is an observable.
2. **The QCD/QED split is a convention.** Gasser, Rusetsky and Scimemi (arXiv:hep-ph/0305260, DOI
   10.1140/epjc/s2003-01383-1, Eur. Phys. J. C; verified web abstract) state that "the splitting of the
   Hamiltonian into a strong and an electromagnetic part cannot be performed in a unique manner" and fix it by
   matching the theories with and without QED at a scale `μ₁`. FLAG 2024 says the same: "the separation into QED
   and QCD contributions to a given physical quantity is ambiguous" (verified web). BMW 2015 states the ambiguity
   is `O(α δm)`, next-to-leading order in isospin breaking, and comes from the scheme dependence of `δm`
   (verified library).
3. **How large the convention effect is in practice.** GLR find their `m_QED` moves by about 1 keV when `μ` is
   doubled (verified library), so inside the GRS convention the EM number is stable. Between lattice schemes the
   QED part ranges from −1.00 (BMW, Σ scheme) to −2.20 (QCDSF 2016, Dashen scheme) MeV for the same total. So
   "the strong part" is not one number: 1.87 (GLR convention), 2.32–2.63 (lattice QCD with MS-bar `m_d − m_u`),
   3.1–3.5 (QCDSF, Dashen-type schemes).
4. **BMW's Σ scheme.** BMW define the split by setting the QED part of `M_Σ− − M_Σ+` to zero (same charge
   squared, same spin; point-like assumption), so in that scheme `Δ_QCD M_Σ` equals the measured 8.08 MeV.
   They cite Gasser–Leutwyler's Cottingham value `ΔM_Σ^QED = 0.17(30)` and their own 0.18(12)(6) as support
   (verified library).
5. **Scheme-dependent inputs.** `m_d − m_u` and `m_u, m_d` at 2 GeV MS-bar are scheme and scale dependent.
   The ratio `m_u/m_d` is RG invariant in QCD but still depends on the QED convention. `g_S^{u−d}` is also MS-bar
   at 2 GeV; the product `(m_d − m_u)·g_S^{u−d}` is RG invariant at leading order (scalar density times quark mass).

**Consequence for the model.** A model quantity may legitimately be compared with:
- the total `m_n − m_p` (clean);
- `Q_β = m_n − m_p − m_e` (clean);
- the RG-invariant product `(m_d − m_u)·g_S^{u−d}` as "the strong part", **but only with a stated convention**
  for the QED split, and with the spread 1.87–3.5 MeV carried as a systematic, not as a 1σ error;
- ratios of strong splittings within one paper and one scheme (Σ : N : Ξ), where the convention largely cancels.

It should **not** be compared with `m_d − m_u` in MeV at 2 GeV as though that were a model unit, because the model
has no renormalisation scale. The corpus audit's 2.12 vs 2.86 cells (GLR vs BMW) is a convention spread, not a
data conflict.

## 3. Octet and kaon relations that give Δm_np^QCD from other splittings

### 3.1 The classical relations (literature)

- **Dashen's theorem** (chiral limit): the EM self-energies of `K⁺` and `π⁺` are equal and those of `K⁰`, `π⁰`
  vanish. Then `K⁰ − K⁺` is mainly strong (`m_d > m_u`), and the meson masses fix `m_u/m_d ≈ 0.55`
  (Leutwyler hep-ph/9609467, verified web). The EM part of `K⁺ − K⁰` is 1.3 MeV from Dashen and 1.9 MeV from
  lattice (same source). QCDSF 2016 give `(M_K0 − M_K+)` QED part −1.66(6) and total 4.09(10) MeV (verified library);
  PDG total ≈ 3.93 MeV. Dashen is violated at about the level `ε ≈ 0.50(6)` (QCDSF 2016, MS-bar; library).
- **Baryon octet (Gasser–Leutwyler 1982 via Leutwyler 1996).** At first order in quark masses, the strong parts of
  `N`, `Σ`, `Ξ` splittings are each proportional to `m_d − m_u`, and the ratio
  `R = (m_s − m̂)/(m_d − m_u)` comes out as 51 ± 10 (from N − P), 43 ± 4 (Σ⁻ − Σ⁺), 42 ± 6 (Ξ⁻ − Ξ⁰)
  (verified web, hep-ph/9609467). So, given `R` and the SU(3) splittings, `Δm_np^QCD` follows from the
  Σ or Ξ splitting without using `m_n − m_p`.
- **QCDSF expansion** (corpus review of arXiv:1508.06401, eq. 14): in `M²`, the strong splittings are
  `N : Σ : Ξ = (α₁ + 2α₂) : (2α₁ + α₂) : (α₁ − α₂)` times `(δμ_u − δμ_d)`, and the three sum to zero
  (Coleman–Glashow). The strange quark drops out of `n − p` at this order.
- **Coleman–Glashow**: `(p − n) − (Σ⁺ − Σ⁻) + (Ξ⁰ − Ξ⁻) = 0`; BMW find `Δ_CG = 0.00(11)(06)` MeV
  (verified library). The corpus proves it is an identity that carries no information on the breaking mechanism
  (`QOU/EightfoldWay/ColemanGlashowIdentity.lean`, retraction audit 2026-08-29).

Literature strong splittings, MeV (comparison only):

| | N (n − p) | Σ (Σ⁻ − Σ⁺) | Ξ (Ξ⁻ − Ξ⁰) | Σ/N | scheme | source |
|---|---:|---:|---:|---:|---|---|
| QCD part | 3.13 | 8.10 | 4.98 | 2.59 | SU(3) expansion | QCDSF 2012 (library) |
| QCD part | 3.51 | 9.07 | 5.58 | 2.58 | Dashen | QCDSF 2016 (library) |
| QCD part | 2.52 | 8.08 (QED ≡ 0) | — | 3.21 | Σ scheme | BMW 2015 (library) |
| total, experiment | 1.293 | 8.079(76) | 6.85(21) | — | | as quoted in QCDSF 2012 (library) |

Note the `M` versus `M²` issue: at first order with `α₂ = 0` the `M²` ratio is exactly 2 : 1 : 1, but the
`M` ratio is `2M_N/M_Σ ≈ 1.57` for Σ/N. The lattice `M` ratio 2.6 corresponds to `α₂/α₁ ≈ −0.14`
(QCDSF; corpus Murphy audit).

### 3.2 What the corpus holds that could drive such a relation

Searched surfaces (grep, case-insensitive): `folio/`, `computations/`, `docs/`, `library/INDEX.md`,
`library/*/sections`, `library/*/ocr` for `Dashen`, `Cottingham`, `K^0`/`K⁰`/`K+`, `Σ⁻`/`Sigma^-`, `Ξ⁻`/`Xi^-`,
`m_d − m_u` and variants, `isospin splitting/breaking`, `311.10`, `312.39`. I did not run `corpus_search`
(MCP/CLI); a block that names these objects only in other words would be missed.

1. **Model octet ratio, derived, exact in q** — the strongest candidate.
   [`QOU/BraidsAndKnots/StrangeStrandOctet.lean`](../../../../folio/quantum-observable-universe/lean/QOU/BraidsAndKnots/StrangeStrandOctet.lean)
   proves that the sl₃ Jimbo braiding restricted to the `(u,s)` or `(d,s)` flavours is literally the `(u,d)` one,
   so `Σ⁺, Σ⁻` carry proton-type and `Ξ⁰, Ξ⁻` neutron-type braid matrices. Consequences (exact sympy probe
   `computations/flavour_strange_strand/octet_isospin_probe.py`, three-strand part not yet in Lean):
   - the **plain trace of every braid word is equal** on the two members of each isospin pair, so a plain-trace
     functional gives zero strong splitting for N, Σ and Ξ alike;
   - the **isospin Cartan term** `q^{H₁}` gives `Σ/N = [2]_q ≈ 2.011` and `Ξ/N = 1` at q₀ (2.011 : 1 : 1);
   - the **charge/isospin-weighted Jucys–Murphy sum**
     ([`IsospinMurphyOctetThreeStrand.lean`](../../../../folio/quantum-observable-universe/lean/QOU/BraidsAndKnots/IsospinMurphyOctetThreeStrand.lean))
     gives `α₂/α₁ ≈ +0.056` at q₀ (Coleman–Glashow exact), where the lattice wants −0.141.
   These are ratios that never use `m_n − m_p`. Read as an octet relation: with the BMW Σ-scheme value
   `Δ_QCD M_Σ = 8.08` MeV, the Cartan ratio 2.011 would give `Δm_np^QCD ≈ 4.02` MeV; with QCDSF 2016 Dashen
   9.07 MeV, ≈ 4.51 MeV. Both overshoot every literature strong part (1.87–3.51). This is a **comparison relation,
   not a derivation**: it consumes a measured Σ splitting, and it moves the scheme question to Σ.
   A cleaner use is the reverse test, which needs no measured input on the model side: **if the flavour cell
   `2E₀ ln q₀` per flipped strand is the strong unit, then the model predicts `Σ⁻ − Σ⁺`(strong) = [2]_q × the
   nucleon value**. With the ×2 Reading (1.764 MeV for N) that is ≈ 3.55 MeV against 8.08 MeV (Σ scheme) —
   a factor 2.3 short. The Σ splitting is the cleanest test available because its QED part is small in every
   scheme (−0.63 to +0.18 MeV). This is my proposed test, not a corpus result; whether the flavour cell is
   defined on Σ at all (it needs the `s` strand as a spectator) has not been checked.
2. **Kaon K⁰ − K⁺: no model value.** The dictionary assigns `K⁺`, `K⁰` braid labels
   (`eightfold-way/dictionary-flavor-layer.md`), and `computations/mesons/meson_kaon_pion_derivation_probe.py`
   proves a Dashen equal-EM-shift algebraic identity, but no number for `K⁰ − K⁺` exists. The block
   [`eightfold-way/meson-mass-splitting.md`](../../../../folio/quantum-observable-universe/eightfold-way/meson-mass-splitting.md)
   (≈ line 135) states that within an isospin multiplet "for example `K⁺` against `K⁰`, the splitting is purely
   electromagnetic". **That contradicts the literature**: `K⁰ − K⁺` is mainly strong (`m_d > m_u`), with an EM
   part of order −1.3 to −1.9 MeV opposing it (Leutwyler; QCDSF 2016). Flagged, not edited.
3. **Weinberg/GL ratio `R` or `m_s/m̂`: no model value.** Hypercharge splittings (π vs K) are recorded as open
   (`meson-mass-splitting.md`), the GMO deviation magnitude is 1.2 % of observed
   (`2026-12-01-light-hadron-error-budget.md`), and all quark masses are open
   (`appendix-standard-model/sm-params-quark-masses.md`). So the GL route `R × SU(3) splitting` cannot be run.
4. **Constituent strand masses 311.10 / 312.39 MeV: fitted, not derived.** They were
   `dressed_mass_up` / `dressed_mass_down` in `QOU/MassTheory/HadronicMass.lean`, chosen under the retired
   convention-C pair formula so that pair Skein sums reproduce `m_p` and `m_n` (selection against the target),
   and removed from Lean on 2026-11-28
   ([`docs/audits/2026-11-28-dressed-mass-fit-removal.md`](../../../../docs/audits/2026-11-28-dressed-mass-fit-removal.md)).
   Their difference, 1.29 MeV, is `m_n − m_p` itself, so they are circular for this purpose. They survive as
   hard-coded literals in legacy Python: `computations/knot-particle-generation.py` (lines 207–208),
   `computations/generate-appendix-table.py` (line 19), and in comments of `all-elements-knot-table.py`,
   `first-20-elements.py`, `generate-appendix-table-v2.py`. Under convention D the map `(μ_u, μ_d) ↦ (m_p, m_n)`
   is a bijection (`QOU.MassTheory.PairSkeinNucleon`), so measured nucleon masses fix them only by change of variables.

## 4. Map: literature pieces to braid-model objects

| literature piece | what it is | closest model object | status |
|---|---|---|---|
| `m_d − m_u` (MS-bar, 2 GeV) | scheme-dependent quark-mass difference | flavour cell `2E₀ ln q₀ ≈ 0.882` MeV per flipped strand; the quantum-trace weight ratio `K(n)/K(p) = q⁻²` (isospin Cartan) | the cell is a unit, not a renormalised mass; there is no scale `μ` in the model, so no direct comparison. The multiple (×2 Reading) is open. |
| `g_S^{u−d}` ≈ 1.02 | nucleon matrix element of the isovector scalar density | none as such. The nearest analogue is the Cartan/weight-space trace that multiplies the cell (the quantum-trace insertion on the (2,1)/(1,2) weight spaces) | no object computes a "scalar charge". The literature product is one-body; the corpus ×2 is a two-body pair count (`TwoBodyIsovectorCount.lean`) with no literature analogue. |
| strong-part ratios Σ : N : Ξ | SU(3) octet structure, `α₂/α₁` | Cartan ratio `[2]_q : 1 : 1`; Murphy-sum `α₂/α₁ ≈ +0.056` | derived (exact in q); wrong sign of `α₂` and too-small Σ/N against lattice. |
| elastic (Born) EM, 0.75(2) MeV | charge/magnetic form-factor self-energy | intra-nucleon Coulomb on the H-cell / q-Hankel density: −0.37 MeV (pair, `c = q₀²`), −0.55 to −0.68 MeV (total-density bookkeeping); magnetic term with the wrong sign (`NucleonEMMagneticSign.lean`, audit 2026-12-03-np-em-unit-and-magnetic-sign) | closest match. The total-density (T) value −0.55 to −0.68 sits next to the elastic Born −0.75; the corpus magnetic term opposes Coulomb, while in the Born term the magnetic part is small. |
| inelastic structure functions, −0.004 MeV | resonance + DIS contributions | none | absent; numerically negligible in GLR, so its absence costs little. |
| subtraction function `m_S̄`, −0.17(16) MeV (or the WLCM value driving 1.30) | the unknown in the dispersive representation; where the scheme sits | none directly. `ChargeQuadraticSumRule.lean`'s self (`A Σq²`) vs interaction (`B Σqᵢqⱼ`) choice is a convention choice of a similar kind (self-energy absorbed or not) | analogy only. The corpus's (P) vs (T) bookkeeping differs by 3/2 exactly; that factor is a convention in the model, as `m_S̄` is the convention-sensitive piece in the literature. |
| QCD/QED convention (GRS matching scale, Dashen, Σ scheme) | defines "strong part" | none; the model has no matching scale | so the model should be scored on the total and on `Q_β`, with any strong/EM split compared only with a stated scheme. |

## 5. Findings, in order of weight

1. **The strong/EM split is a convention** (GRS 2003, FLAG 2024, BMW 2015). The spread of the "strong part"
   across conventions (1.87 to 3.5 MeV) is larger than the gap the n − p unit is trying to close. Only the total
   and `Q_β` are clean comparison targets; a strong-part comparison must name its scheme.
2. **In the Cottingham decomposition, only the elastic Born term (0.75(2)) and the subtraction function
   (−0.17(16)) matter**; inelastic parts are ~4 keV. The model's EM objects map onto the elastic term only.
3. **The literature strong mechanism is one-body**, `(m_d − m_u)·g_S^{u−d} = 2.63(27)` (PNDME) — consistent with
   the earlier corpus note; the ×2 pair count has no literature counterpart.
4. **The corpus holds a derived octet ratio that does not use `m_n − m_p`**: Σ : N : Ξ = [2]_q : 1 : 1 from the
   strange-strand Cartan term. Lattice gives 2.6 : 1 : 1.6 (QCDSF) or Σ/N = 3.2 (BMW). As a test of the flavour cell
   it predicts the strong `Σ⁻ − Σ⁺` ≈ 3.55 MeV (×2 Reading) against ≈ 8.1 MeV.
5. **No model value exists for K⁰ − K⁺, for `R = (m_s − m̂)/(m_d − m_u)`, or for any quark strand mass.** The
   311.10 / 312.39 literals are fits whose difference is `m_n − m_p`. One content block calls the in-multiplet
   kaon splitting purely electromagnetic, against the literature.

## 6. Housekeeping found (not acted on)

- `folio/references/gasser-hoferichter-leutwyler-rusetsky-2020.json` has `issued: 2020` for arXiv:1506.06747; the
  paper's v1 is 2015 and v3 is dated 30 Mar 2020 (library front matter). The published journal reference was not
  verified here.
- The corpus audit 2026-12-04 calls GLR "2020"; the published version is DOI 10.1016/j.physletb.2021.136087 (2021).
- Not held in `library/`: Gasser–Leutwyler Phys. Rep. 87 (1982), Weinberg 1977, Dashen 1969, FLAG 2024, PNDME 2018,
  CalLat 2016, Thomas–Wang–Young, Erben et al. Held: WLCM 2012, GHLR 2015, GLR 2020/21, arXiv:2008.05806,
  BMW 2015, QCDSF 2012 and 2016, ETMC 2022 proceedings, Gasser–Leutwyler NPB 250 (1985).

## Sources fetched this session

- https://www.arxiv.org/abs/1612.07733 (CalLat)
- https://arxiv.org/abs/2411.04268v2 and https://arxiv.org/pdf/2411.04268 (FLAG 2024)
- https://arxiv.org/pdf/1806.09006 (PNDME)
- https://arxiv.org/abs/hep-ph/0305260 (Gasser–Rusetsky–Scimemi)
- https://arxiv.org/abs/2003.13612 (GLR)
- https://arxiv.org/abs/1210.7777 (WLCM)
- https://arxiv.org/abs/1406.4579v1 (Thomas–Wang–Young)
- https://lattice01.phys.uconn.edu/members/luchang/links/arxiv/2014/1408.6628/1408.6628_abstract.md (Erben et al.)
- https://arxiv.org/pdf/hep-ph/9609467 (Leutwyler, light quark masses: GL 1982 and Weinberg 1977 references, Dashen, R)
- https://arxiv.org/abs/2202.01613v1 (ETMC proceedings)
- Library: `arxiv-1210.7777v1`, `arxiv-1506.06747v3`, `arxiv-2003.13612v3`, `arxiv-2008.05806v2`, `arxiv-1406.4088v2`,
  `arxiv-1206.3156v2`, `arxiv-1508.06401v2`, `arxiv-2202.01613v1`.
