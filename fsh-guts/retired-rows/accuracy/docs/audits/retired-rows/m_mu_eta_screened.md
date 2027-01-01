# Retired scorecard row: m_mu_eta_screened

Retired 2027-01-01 on the owner card tap "Yes, drop the row and open the PR". Reason: `docs/audits/2027-01-01-muon-eta-factor-is-not-a-choice.md`.

## Rendered (ACCURACY.md)

| muon mass with an assumed eta correction (unproved) | `m_mu_eta_screened` | Selected | proton-to-electron mass ratio (proton calibration fixes q0 with exact integer c = 12); electron mass (electron mass sets the overall MeV scale) |
| `m_mu_eta_screened` | Selected | — | D6 `MuonLeptonRelation`; D7 Proton identity |
| Muon $m_\mu$ with an assumed $\eta$ correction (unproved) | `105.65837554 ± 3.31e-8 MeV` | `105.65837550 ± 2.3e-6 MeV` | `2.177 × 10⁻⁶ %` | `3.13 × 10⁻⁸ %` | `+4.13 × 10⁻⁸ %` | **`+0.0171σ`** | No | **[Selected](folio/meqou-annexes/notation/glossary-estimate-status.md)** [3] |
[3] depends on rows: proton-to-electron mass ratio, electron mass: **assumed correction, not derived and not counted in the headline** ([audit](docs/audits/2027-01-01-muon-eta-correction-is-assumed.md)). It divides the muon law by $1 + E_\hbar$ with $E_\hbar = \sqrt{2\hbar_q/(\pi\sqrt{3})}\,\eta(q_0^{-1}) = 210.793\;\mathrm{ppb}$ and leaves the same factor in the proton law alone; `MuonKoszulEtaDressingPremise`, which states it, has no instance ([witness](computations/standard_model/proton12-and-muon-unconditional-closure.witness.json)); agreement [within 1σ](folio/meqou-annexes/notation/glossary-estimate-status.md#estimate-status-within-1-sigma)  
- **The assumed $\eta$ correction.** Dividing the muon law by $1 + E_\hbar$, $E_\hbar = 210.793\;\mathrm{ppb}$, gives `105.65837554 MeV` (`+0.413 ppb`). It is not derived: `screened_muonLeptonRelation_of_eta_dressing` takes the corrected law as its hypothesis, `MuonKoszulEtaDressingPremise` has no instance, and the proton law contains the same factor uncorrected. Correcting both leaves `184.2 ppb` ([audit](docs/audits/2027-01-01-muon-eta-correction-is-assumed.md)).

## Registry (computations/scorecard_epistemic_status.py)

```python
    # 2027-01-01 (owner card): the eta-corrected muon mass is an unproved assumption, never a headline.
    "m_mu_eta_screened": ("Selected", PROTON12_MUON_LEAN, "theorem screened_muonLeptonRelation_of_eta_dressing",
                          "rests on the same choice as m_mu, def:muon-lepton-relation, and on an ASSUMED correction (1 + E_hbar) hbar_q^2 m_mu = Vol(4_1) m_e, not derived: the theorem takes it as its hypothesis, "
                          "and the proton law keeps the same factor uncorrected (docs/audits/2027-01-01-muon-eta-correction-is-assumed.md); "
                          "it gives m_mu/m_e = 206.768282785 (+0.413 ppb, +0.0186 sigma; "
                          "m_mu = 105.658375539 MeV, +0.0171 sigma vs CODATA 2022); "
                          "MuonKoszulEtaDressingPremise, which states it, has zero instances"),
132:             "the +211.21 ppb (+9.70 sigma) residual is open; the eta-corrected variant (m_mu_eta_screened) is an unproved assumption"),
133-    # 2026-12-31 (W5 #22171): Route-II m_mu_type_b (Selected, 12 -> 12 - delta_k) is proved obstructed
--
137:    "m_mu_eta_screened": ("Selected", PROTON12_MUON_LEAN, "theorem screened_muonLeptonRelation_of_eta_dressing",
138-                          "rests on the same choice as m_mu, def:muon-lepton-relation, and on an ASSUMED correction (1 + E_hbar) hbar_q^2 m_mu = Vol(4_1) m_e, not derived: the theorem takes it as its hypothesis, "
--
706:    # m_mu and m_mu_eta_screened left this map on 2027-01-01 (Selected); they named conj:muon-lepton-relation,
707-    # now def:muon-lepton-relation.
--
769:    "m_mu_eta_screened": "minimal substrate leaf MinimalResidualSubstrateBridge (F31UnitWeightPremise + MuonKoszulEtaDressingPremise, zero global instances)",
770-    "neutrino_seesaw_2loop_nh2": "minimal N_H = 2 vacuum-ratio leaf SeesawTwoLoopThresholdRGQuarantinePremise (zero global instances)",
--
1006:    "m_mu_eta_screened": ["D6", "D7"],
1007-    "m_n": ["D1", "D2", "D5", "D7"],
--
1055:    "m_mu_eta_screened": [("m_p", True, "proton calibration fixes q0 with exact integer c = 12"),
1056-                          ("m_e", True, "electron mass sets the overall MeV scale")],
--
1120:    "m_mu": "muon mass", "m_mu_eta_screened": "muon mass with an assumed eta correction (unproved)", "m_tau_over_m_e": "tau-to-electron mass ratio",
1121-    "lvap_h2o_zerofit": "water enthalpy of vaporization, zero-fit Wedderburn and Koszul",
```

## Row builder (scripts/generate-accuracy-scorecard.py)

```python
        (
            f"| Muon $m_\\mu$ with an assumed $\\eta$ correction (unproved) | `{_fmt_mev_11sig(_m(_p12m_r3['m_mu_screened_MeV_85dps']))} MeV` | "
            f"`{_fmt_mev_11sig(mmu_tb_exp)} ± {_fmt_sci(mmu_tb_sexp, 2)} MeV` | "
            f"`{_fmt_sci(_m(obs['m_mu_MeV']['sigma_pred']), 3)} MeV` | `{_fmt_rel_human(_m(_p12m_r3['rel_residual_vs_CODATA2022_ppb']) / TEN_9)}` | "
            f"`{_fmt_ppq(_m(_p12m_r3['rel_residual_vs_CODATA2022_ppb']) / TEN_9)}` | "
            f"**`{_fmt_fixed(_m(_p12m_r3['pull_MeV_sigma']), 4, signed=True)}σ`** | No | "
            f"{_st('m_mu_eta_screened')}: **assumed correction, not derived and not counted in the headline** ([audit](docs/audits/2027-01-01-muon-eta-correction-is-assumed.md)). "
            f"It divides the muon law by $1 + E_\\hbar$ with $E_\\hbar = \\sqrt{{2\\hbar_q/(\\pi\\sqrt{{3}})}}\\,\\eta(q_0^{{-1}}) = {_fmt_fixed(_m(_p12m_r3['E_hbar_ppb']), 3)}\\;\\mathrm{{ppb}}$ "
            f"and leaves the same factor in the proton law alone; `MuonKoszulEtaDressingPremise`, which states it, has no instance "
            f"([witness](computations/standard_model/proton12-and-muon-unconditional-closure.witness.json)); "
            f"agreement {_ag('m_mu_eta_screened', _m(_p12m_r3['pull_MeV_sigma']))} |"
        ),
        ("m_mu_eta_screened", "$m_\\mu^{\\eta}$", _m(_p12m_r3["pull_MeV_sigma"])),
        "muon_route3_eta_screened_MeV": _hv(_m(_p12m_r3["m_mu_screened_MeV_85dps"])),
        "muon_route3_eta_screened_ppb": _hv(_m(_p12m_r3["rel_residual_vs_CODATA2022_ppb"])),
        "muon_route3_eta_screened_sigma": _hv(_m(_p12m_r3["pull_MeV_sigma"])),
        "muon_route3_gap_collapse_factor": _hv(_m(_p12m_r3["gap_collapse_factor"])),
```
