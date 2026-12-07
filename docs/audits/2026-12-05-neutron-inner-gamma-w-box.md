# Inner radiative correction Δ_R^V and the γW box: what the model can supply

Bean `qou-serz` (parent `qou-2tzh`), related `qou-jbnv`. Date 2026-12-05.

**Verdict: scope-(a) negative.** The model cannot derive Δ_R^V today. Of its four leading terms,
the model fixes the overall factor α/2π (conditional α, Form B) and the coefficients of the two
logarithms. The second coefficient is 6Q̄ = 3Y and is 1 only if the quark hypercharge Y is 1/3,
and Y = 1/3 is Conditional on named choices N37 and N42 (see [the hypercharge inputs audit](2026-12-05-hypercharge-inputs.md)). Every scale and hadronic constant (M_Z, m_A, C_Born, A_g, and the
whole Seng et al. dispersion integral) has no model counterpart. Importing them would be
fitting. This is a statement about the construction available now, not a structural exclusion.

## 1. Literature (read first)

- Sirlin, Rev. Mod. Phys. 50 (1978) 573. Current-algebra derivation of the semileptonic
  corrections; the short-distance log carries the average charge Q̄ of the quark doublet.
  (Recalled; the paywalled PDF was not re-read this session. The coefficient `3(1+2Q̄) = 4`
  checks against the `2α/π · ln(M_Z/μ)` enhancement of Marciano–Sirlin 1993 and against the
  `1/12` asymptotic normalisation below.)
- Marciano & Sirlin, PRL 96 (2006) 032002, arXiv:hep-ph/0510099, eq. 4:
  `RC = (α/2π)[ḡ(E_m) + 3 ln(m_Z/m_p) + ln(m_Z/m_A) + A_g + 2C_Born]`, with
  C_Born = 0.829 (eq. 15, dipole form factors, g_A, μ_p + μ_n), A_g = −0.34 at m_A = 1.2 GeV.
  Result Δ_R^V = 0.02361(38).
- Seng, Gorchtein, Patel & Ramsey-Musolf, PRL 121 (2018) 241804, arXiv:1807.10197:
  `□_γW^VA = (3α/2π) ∫ dQ²/Q² · M_W²/(M_W²+Q²) · M₃⁽⁰⁾(1,Q²)` (eq. 9), with the first
  Nachtmann moment of F₃⁽⁰⁾ (eq. 10); F₃⁽⁰⁾ = Born (magnetic Sachs and axial form factors,
  eq. 13) + πN (χPT) + Regge (fitted to νp/ν̄p data) below 2 GeV², pQCD above with
  ∫F_pQCD dx = 1/12 at leading order (eq. 14). Δ_R^V = 2□ + … = 0.02467(22).
- Seng et al., PRD 100 (2019) 013001, arXiv:1812.03352: long paper; □ = ½(Δ_R^V)_γW (eq. 16).
- Cirigliano et al., PRL 129 (2022) 121801: the axial δ_RC^λ ∈ [1.4, 2.6] % separating physical λ
  from QCD g_A (bean item 2; same box with the axial current, same verdict).

Consistency check done here: 2□ at large Q² is
`2 · (3α/2π) · (1/12) · ln(M_W²/Λ²) = (α/2π) · ln(M_W/Λ)`, i.e. the unit coefficient of
Marciano–Sirlin's `ln(m_Z/m_A)`, which is `6Q̄` at Q̄ = 1/6.

## 2. Corpus grep

No inner-box object exists: `C_Born`, `Δ_R^V`, `γW box` appear only as comparison values in
`neutron_outer_rc_and_ft_ratio_probe.py`, the scorecard and the two neutron observation blocks.
No model M_Z: `sm8w_ewsb_vew_mh_mz_rg` runs sin²θ_W to M_Z and misses by 48 %; the only model
electroweak scale is v_weak (conditional). Quark hypercharge: open in
`eightfold-way/flavor-charge-assignments` (Y is not a function of the writhe).

## 3. Term by term (probe `neutron_inner_box_decomposition_probe.py`, model α)

| term | value | model status |
|---|---|---|
| α/2π | 0.0011614097 | conditional (Form B α) |
| 3 ln(M_Z/m_p) | 0.015946 | coefficient 3: gauge structure; M_Z not in model |
| 6Q̄ ln(M_Z/m_A) | 0.0050296 | 6Q̄ = 3Y, open Y; m_A not in model |
| 2C_Born | 0.0019256 | form factors not in model |
| A_g | −0.00039488 | structure functions not in model |
| sum | 0.0225064 | MS 2006 total 0.02361, Seng 0.02467 |

Sensitivities: ∂Δ_R^V/∂Y = 0.01509, so a 0.01 change in Y moves Δ_R^V by 1.5 × 10⁻⁴. Replacing
M_Z by the model's v_weak moves Δ_R^V by +0.00461 (Lean `innerBracket_scale`, `k = v/M_Z`):
choosing the high scale is choosing the answer, so it is not done.

## 4. Effect on the τ_n row (diagnostic, comparison side only)

The conditional row τ_n^{f_C,out} = 916.04 s (+4.29 %). Dividing by (1 + Δ_R^V) would give
894.92 s (+1.88 %, MS 2006) or 893.99 s (+1.77 %, Seng 2018). The rest of the miss is |V_ud|² and
(1 + 3g_A²), as already attributed in the outer probe. Nothing is wired: the inner factor is not a
model number. The τ_n/Ft ratio (`rate_ratio_eq`) needs no Δ_R^V and remains the clean test.

## 5. Lean

`QOU/Transcendental/StandardModel/NeutronInnerRadiativeBox.lean`, lean-direct
(`-DautoImplicit=false -s 65536`) exit 0, no `sorryAx`:
- `doubletAvgCharge_eq`: Q̄ = Y/2 over any field (isospin cancels).
- `axialLogCoeff_eq`, `leadingLogCoeff_eq` (need `2 ≠ 0`; false in characteristic 2, found by
  the verifier with a `ZMod 2` counterexample): 6Q̄ = 3Y, 3(1 + 2Q̄) = 3 + 3Y.
- `axialLogCoeff_eq_one_iff`, `leadingLogCoeff_eq_four_iff`: the coefficients are 1 and 4 iff Y = 1/3.
- `InnerRadiativeBoxClass` (conjecture, no instance) and `deltaRV_scale_shift`.

## 6. What would close it

An instance of `InnerRadiativeBoxClass` needs, from the model: the quark hypercharge (Conditional on N37, N42; class `HyperchargeInputs` has no instance),
an electroweak scale for M_Z (needs sin²θ_W running), and nucleon form factors and F₃⁽⁰⁾ to
replace C_Born and A_g. Each is its own open item; none is a γW-box problem in isolation.
