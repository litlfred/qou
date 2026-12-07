# Retired 2026-12-07: one-sided weak-vertex factor applied to Q_β (ACCURACY rows)

Owner card tap 2026-12-07 17:45Z, verbatim option "Restate blocks and retire the rows". Reason: under reading R2 a vertex factor acts on the rate, not on the Q-value (audit docs/audits/2026-12-07-weak-amplitude-e0-narrowing.md §3). Snapshot of ACCURACY.md at ba01ba5da90 and of the generator code that produced the rows.

## ACCURACY.md lines

135:| Neutron mass $m_n$ (scored) | — | **`450.72 ppm`** one-sided vertex $(1+o)^{-2}$ ([others](#table-34a-free-neutron-conditional-split-weak-couplings-g_a0-v_ud-kms-passivity-gamma_p-neutron-lifetime-tau_n--transfer-matrix-benchmarks)) on [`conj:decay-energy-scale`](folio/quantum-observable-universe/observations/decay-energy-scale.md), [`conj:one-sided-vertex-normalisation`](folio/quantum-observable-universe/observations/one-sided-vertex-normalisation.md); scored `367.18 ppm` | `5.11e-10` | CODATA 2022 |
136:| $\Delta m_{np}$ (scored) | — | **`32.74%`** one-sided vertex $(1+o)^{-2}$ ([others](#table-34a-free-neutron-conditional-split-weak-couplings-g_a0-v_ud-kms-passivity-gamma_p-neutron-lifetime-tau_n--transfer-matrix-benchmarks)) on [`conj:decay-energy-scale`](folio/quantum-observable-universe/observations/decay-energy-scale.md), [`conj:one-sided-vertex-normalisation`](folio/quantum-observable-universe/observations/one-sided-vertex-normalisation.md); scored `26.67%` | `2.94e-7` | CODATA 2022 ($m_n - m_p$) |
145:| Free-neutron $Q_{\beta^-}$ (scored) | — | **`54.13%`** one-sided vertex $(1+o)^{-2}$ ([others](#table-34a-free-neutron-conditional-split-weak-couplings-g_a0-v_ud-kms-passivity-gamma_p-neutron-lifetime-tau_n--transfer-matrix-benchmarks)) on [`conj:decay-energy-scale`](folio/quantum-observable-universe/observations/decay-energy-scale.md), [`conj:one-sided-vertex-normalisation`](folio/quantum-observable-universe/observations/one-sided-vertex-normalisation.md); scored `44.10%` | `4.86e-7` | AME2020 |
235:| `m_n_one_sided_vertex` | [C3: the β-decay energy scale](folio/quantum-observable-universe/observations/decay-energy-scale.md) (`conj:decay-energy-scale`); [A one-sided right-handed weight replaces the symmetric average at both weak vertices of $Q_\beta$](folio/quantum-observable-universe/observations/one-sided-vertex-normalisation.md) (`conj:one-sided-vertex-normalisation`) | `QOU.QBeta.DecayConjectures.DecayEnergyScale`, `QOU.Nuclear.OneSidedVertexNormalisation.TwoVertexOneSided` | — |
302:| `m_n_one_sided_vertex` | Conditional | `conj:decay-energy-scale`, `conj:one-sided-vertex-normalisation` | D1 C3 `DecayEnergyScale`; D3 One-sided vertex `OneSidedVertexNormalised` / `TwoVertexOneSided` |
356:| D3 | One-sided vertex `OneSidedVertexNormalised` / `TwoVertexOneSided` | `QOU/Nuclear/OneSidedVertexNormalisation.lean` | Open (labelled comparison column). | `m_n_one_sided_vertex` |
380:| Neutron $m_n$ | `939.22043361 ± 2.95e-7 MeV` | `939.56542194 ± 4.8e-7 MeV` | `5.1 × 10⁻⁸ %` | `3.14 × 10⁻⁸ %` | `-3.6718 × 10⁻² %` (scored); best: **`4.5072 × 10⁻² %`** one-sided vertex $(1+o)^{-2}$ ([others](#table-34a-free-neutron-conditional-split-weak-couplings-g_a0-v_ud-kms-passivity-gamma_p-neutron-lifetime-tau_n--transfer-matrix-benchmarks)) on [`conj:decay-energy-scale`](folio/quantum-observable-universe/observations/decay-energy-scale.md), [`conj:one-sided-vertex-normalisation`](folio/quantum-observable-universe/observations/one-sided-vertex-normalisation.md) | `-718725.69σ` | No | **[Conditional](folio/quantum-observable-universe/notation/glossary-estimate-status.md)** on [`conj:decay-energy-scale`](folio/quantum-observable-universe/observations/decay-energy-scale.md) [8] |
381:| Nucleon split $\Delta m_{np}$ | `0.948344179 ± 2.97e-10 MeV` | `1.293332510 ± 3.8e-7 MeV` | `2.9381 × 10⁻⁵ %` | `3.13 × 10⁻⁸ %` | `-26.67 %` (scored); best: **`32.74 %`** one-sided vertex $(1+o)^{-2}$ ([others](#table-34a-free-neutron-conditional-split-weak-couplings-g_a0-v_ud-kms-passivity-gamma_p-neutron-lifetime-tau_n--transfer-matrix-benchmarks)) on [`conj:decay-energy-scale`](folio/quantum-observable-universe/observations/decay-energy-scale.md), [`conj:one-sided-vertex-normalisation`](folio/quantum-observable-universe/observations/one-sided-vertex-normalisation.md) | `-907864.03σ` | No | **[Conditional](folio/quantum-observable-universe/notation/glossary-estimate-status.md)** on [`conj:decay-energy-scale`](folio/quantum-observable-universe/observations/decay-energy-scale.md) [9] |
622:| Neutron $m_n$, labelled comparison with EM insertion | $m_p + m_e + Q + \Delta_{\mathrm{EM}}$, raw all-pairs charge insertion $\Delta_{\mathrm{EM}} = -0.0565\;\mathrm{MeV}$ (closed form `deltaT_allPairs_raw_eq`) | `939.163928 MeV` | not computed | `939.565422 MeV` | n/a (no recorded uncertainty) | `-4.2732 × 10⁻² %` (scored); best: **`4.5072 × 10⁻² %`** one-sided vertex $(1+o)^{-2}$ ([others](#table-34a-free-neutron-conditional-split-weak-couplings-g_a0-v_ud-kms-passivity-gamma_p-neutron-lifetime-tau_n--transfer-matrix-benchmarks)) on [`conj:decay-energy-scale`](folio/quantum-observable-universe/observations/decay-energy-scale.md), [`conj:one-sided-vertex-normalisation`](folio/quantum-observable-universe/observations/one-sided-vertex-normalisation.md) | — | **[Conditional](folio/quantum-observable-universe/notation/glossary-estimate-status.md)** on [`conj:decay-energy-scale`](folio/quantum-observable-universe/observations/decay-energy-scale.md), [`conj:em-insertion-adds-to-qbeta`](folio/quantum-observable-universe/observations/em-insertion-adds-to-qbeta.md) [11] |
623:| Neutron $m_n$, labelled comparison with one-sided weak vertex $(1+o)^{-2}$ | $m_p + m_e + Q\cdot(1+o)^{-2}$, $o = \tanh\ln q = 0.103964$ | `939.141940 MeV` | not computed | `939.565422 MeV` | n/a (no recorded uncertainty) | `-4.5072 × 10⁻² %` (scored); best: **`4.5072 × 10⁻² %`** one-sided vertex $(1+o)^{-2}$ ([others](#table-34a-free-neutron-conditional-split-weak-couplings-g_a0-v_ud-kms-passivity-gamma_p-neutron-lifetime-tau_n--transfer-matrix-benchmarks)) on [`conj:decay-energy-scale`](folio/quantum-observable-universe/observations/decay-energy-scale.md), [`conj:one-sided-vertex-normalisation`](folio/quantum-observable-universe/observations/one-sided-vertex-normalisation.md) | — | **[Conditional](folio/quantum-observable-universe/notation/glossary-estimate-status.md)** on [`conj:decay-energy-scale`](folio/quantum-observable-universe/observations/decay-energy-scale.md), [`conj:one-sided-vertex-normalisation`](folio/quantum-observable-universe/observations/one-sided-vertex-normalisation.md) [12] |
624:| Neutron $m_n$, labelled comparison with one-sided weak vertex $(1-o)^{2}$ | $m_p + m_e + Q\cdot(1-o)^{2}$, $o = \tanh\ln q = 0.103964$ | `939.134225 MeV` | not computed | `939.565422 MeV` | n/a (no recorded uncertainty) | `-4.5893 × 10⁻² %` (scored); best: **`4.5072 × 10⁻² %`** one-sided vertex $(1+o)^{-2}$ ([others](#table-34a-free-neutron-conditional-split-weak-couplings-g_a0-v_ud-kms-passivity-gamma_p-neutron-lifetime-tau_n--transfer-matrix-benchmarks)) on [`conj:decay-energy-scale`](folio/quantum-observable-universe/observations/decay-energy-scale.md), [`conj:one-sided-vertex-normalisation`](folio/quantum-observable-universe/observations/one-sided-vertex-normalisation.md) | — | **[Conditional](folio/quantum-observable-universe/notation/glossary-estimate-status.md)** on [`conj:decay-energy-scale`](folio/quantum-observable-universe/observations/decay-energy-scale.md), [`conj:one-sided-vertex-normalisation`](folio/quantum-observable-universe/observations/one-sided-vertex-normalisation.md) [13] |
625:| Neutron $m_n$, labelled comparison with one-sided weak vertex $1/(1+2o)$ | $m_p + m_e + Q\cdot1/(1+2o)$, $o = \tanh\ln q = 0.103964$ | `939.145151 MeV` | not computed | `939.565422 MeV` | n/a (no recorded uncertainty) | `-4.4730 × 10⁻² %` (scored); best: **`4.5072 × 10⁻² %`** one-sided vertex $(1+o)^{-2}$ ([others](#table-34a-free-neutron-conditional-split-weak-couplings-g_a0-v_ud-kms-passivity-gamma_p-neutron-lifetime-tau_n--transfer-matrix-benchmarks)) on [`conj:decay-energy-scale`](folio/quantum-observable-universe/observations/decay-energy-scale.md), [`conj:one-sided-vertex-normalisation`](folio/quantum-observable-universe/observations/one-sided-vertex-normalisation.md) | — | **[Conditional](folio/quantum-observable-universe/notation/glossary-estimate-status.md)** on [`conj:decay-energy-scale`](folio/quantum-observable-universe/observations/decay-energy-scale.md), [`conj:one-sided-vertex-normalisation`](folio/quantum-observable-universe/observations/one-sided-vertex-normalisation.md) [14] |
626:| Neutron $m_n$, labelled comparison with one-sided weak vertex $1/(1+o\oplus o)$ | $m_p + m_e + Q\cdot1/(1+o\oplus o)$, $o = \tanh\ln q = 0.103964$ | `939.145819 MeV` | not computed | `939.565422 MeV` | n/a (no recorded uncertainty) | `-4.4659 × 10⁻² %` (scored); best: **`4.5072 × 10⁻² %`** one-sided vertex $(1+o)^{-2}$ ([others](#table-34a-free-neutron-conditional-split-weak-couplings-g_a0-v_ud-kms-passivity-gamma_p-neutron-lifetime-tau_n--transfer-matrix-benchmarks)) on [`conj:decay-energy-scale`](folio/quantum-observable-universe/observations/decay-energy-scale.md), [`conj:one-sided-vertex-normalisation`](folio/quantum-observable-universe/observations/one-sided-vertex-normalisation.md) | — | **[Conditional](folio/quantum-observable-universe/notation/glossary-estimate-status.md)** on [`conj:decay-energy-scale`](folio/quantum-observable-universe/observations/decay-energy-scale.md), [`conj:one-sided-vertex-normalisation`](folio/quantum-observable-universe/observations/one-sided-vertex-normalisation.md) [15] |
627:| Neutron $m_n$, labelled comparison with one-sided weak vertex $1/((1+qo)(1+o/q))$ | $m_p + m_e + Q\cdot1/((1+qo)(1+o/q))$, $o = \tanh\ln q = 0.103964$ | `939.141607 MeV` | not computed | `939.565422 MeV` | n/a (no recorded uncertainty) | `-4.5108 × 10⁻² %` (scored); best: **`4.5072 × 10⁻² %`** one-sided vertex $(1+o)^{-2}$ ([others](#table-34a-free-neutron-conditional-split-weak-couplings-g_a0-v_ud-kms-passivity-gamma_p-neutron-lifetime-tau_n--transfer-matrix-benchmarks)) on [`conj:decay-energy-scale`](folio/quantum-observable-universe/observations/decay-energy-scale.md), [`conj:one-sided-vertex-normalisation`](folio/quantum-observable-universe/observations/one-sided-vertex-normalisation.md) | — | **[Conditional](folio/quantum-observable-universe/notation/glossary-estimate-status.md)** on [`conj:decay-energy-scale`](folio/quantum-observable-universe/observations/decay-energy-scale.md), [`conj:one-sided-vertex-normalisation`](folio/quantum-observable-universe/observations/one-sided-vertex-normalisation.md) [16] |
628:| Neutron $\beta$-decay $Q$, labelled comparison with one-sided weak vertex $(1+o)^{-2}$ | $Q\cdot(1+o)^{-2}$ | `0.35885 MeV` | not computed | `0.78233 MeV` | n/a (no recorded uncertainty) | `-54.13 %` | — | **[Conditional](folio/quantum-observable-universe/notation/glossary-estimate-status.md)** on [`conj:decay-energy-scale`](folio/quantum-observable-universe/observations/decay-energy-scale.md), [`conj:one-sided-vertex-normalisation`](folio/quantum-observable-universe/observations/one-sided-vertex-normalisation.md) [17] |
652:[12] principal: right-handed one-sided weight at both weak vertices (`TwoVertexOneSided`); **handed, not reversal-consistent as a factor on $Q$** (reversal acts as $q\mapsto q^{-1}$ and maps it to $(1-o)^{-2}$; static reading only through $q^{-2}$ in $E_0$, [audit](docs/audits/2026-12-07-neutron-static-reading.md)); conditional on `C1–C3` and `TwoVertexOneSided` (`conj:one-sided-vertex-normalisation`); exponent 2 (vertex count) and the replace-the-average step are underived; selected after a first null (`0` hits within 1 % vs null `0.41`), so a selection flag, not a prediction; $Q$ moves `0.437345` to `0.358852 MeV`; downstream $\Delta m_{np}$ becomes `0.869850 MeV` (`-32.74 %` against the scored `-26.67 %`); never Derived, the scored $m_n$ row is unchanged; [audit](docs/audits/2026-12-06-weak-vertex-factor-on-neutron-q.md); agreement [discrepant](folio/quantum-observable-universe/notation/glossary-estimate-status.md) Spread or comparison: `-882254.2σ`.  
653:[13] backup: left-handed twin; conditional on `C1–C3` and `TwoVertexOneSided` (`conj:one-sided-vertex-normalisation`); exponent 2 (vertex count) and the replace-the-average step are underived; selected after a first null (`0` hits within 1 % vs null `0.41`), so a selection flag, not a prediction; $Q$ moves `0.437345` to `0.351136 MeV`; downstream $\Delta m_{np}$ becomes `0.862135 MeV` (`-33.34 %` against the scored `-26.67 %`); never Derived, the scored $m_n$ row is unchanged; [audit](docs/audits/2026-12-06-weak-vertex-factor-on-neutron-q.md); agreement [discrepant](folio/quantum-observable-universe/notation/glossary-estimate-status.md) Spread or comparison: `-898327.9σ`.  
654:[14] backup: first-order form of (1+o)^{-2}, no framework of its own; conditional on `C1–C3` and `TwoVertexOneSided` (`conj:one-sided-vertex-normalisation`); exponent 2 (vertex count) and the replace-the-average step are underived; selected after a first null (`0` hits within 1 % vs null `0.41`), so a selection flag, not a prediction; $Q$ moves `0.437345` to `0.362063 MeV`; downstream $\Delta m_{np}$ becomes `0.873061 MeV` (`-32.50 %` against the scored `-26.67 %`); never Derived, the scored $m_n$ row is unchanged; [audit](docs/audits/2026-12-06-weak-vertex-factor-on-neutron-q.md); agreement [discrepant](folio/quantum-observable-universe/notation/glossary-estimate-status.md) Spread or comparison: `-875564.7σ`.  
657:[17] conditional on `C1–C3` and `TwoVertexOneSided`; exponent 2 underived, selection flag as in the $m_n$ rows; scored $Q$ row unchanged; never Derived; agreement [discrepant](folio/quantum-observable-universe/notation/glossary-estimate-status.md)  

## Generator code (scripts/generate-accuracy-scorecard.py)

```python
              "rydberg_form_b_eV": "rydberg_form_b", "rydberg_form_c_eV": "rydberg_form_c", "v_ew_GeV": "v_weak",
              "q_beta_base_MeV": "q_beta_free_neutron"}
    def relfloor(x: dict[str, Any]) -> mpf:
        return _m(x["sigma_exp"]) / abs(_m(x["exp"]))
    f = (1 + o) ** -2
    q_v = q_sc * f
    neutron_best = {"m_n_MeV": _m(obs["m_n_MeV"]["pred"]) - q_sc + q_v, "q_beta_base_MeV": q_v,
                    "delta_m_np_MeV": _m(obs["delta_m_np_MeV"]["pred"]) - q_sc + q_v}
    link = f"#table-34a-free-neutron-conditional-split-weak-couplings-g_a0-v_ud-kms-passivity-gamma_p-neutron-lifetime-tau_n--transfer-matrix-benchmarks"
    rows: list[str] = []
    for key, (src, tag) in _OBS_SOURCES.items():
        x = obs[key]
        fl = relfloor(x)
        rid = rid_of.get(key)
        er = es_rows.get(rid, {}) if rid else {}
        st = er.get("status", "Unclassified")
        if st == "Derived":
            lk = f" [theorem]({er['basis']})" if er.get("basis") else " (no theorem link recorded)"
        elif st == "Conditional":
            cj = [f"[`{c['label']}`]({c['md']})" for c in er.get("conjectures", [])]
            lk = " on " + ", ".join(cj) if cj else " (no paper conjecture link recorded)"
        else:
            lk = ""
        if x.get("is_calibration_pin"):
            cell_d, cell_c = "input", "input"
        else:
            e = abs(_m(x["rel_ppb"])) / TEN_9
            val = f"`{_fmt_rel_human(e, signed=False)}`"
            cell_d, cell_c = "—", "—"
            if st == "Derived":
                cell_d = val + lk
            elif st == "Conditional":
                cell_c = val + lk
            else:
                cell_c = f"{val} ({st}){lk}"
            if key in neutron_best:
                ev = es_rows.get("m_n_one_sided_vertex", {})
                cjv = [f"[`{c['label']}`]({c['md']})" for c in ev.get("conjectures", [])]
                lkv = " on " + ", ".join(cjv) if cjv else " (no paper conjecture link recorded)"
                eb = abs(neutron_best[key] - _m(x["exp"])) / abs(_m(x["exp"]))
                _NEUTRON_BEST[key] = (f"**`{_fmt_rel_human(eb, signed=False)}`** one-sided vertex $(1+o)^{{-2}}$ ([others]({link}))" + lkv)
                cell_c = f"**`{_fmt_rel_human(eb, signed=False)}`** one-sided vertex $(1+o)^{{-2}}$ ([others]({link})){lkv}; scored `{_fmt_rel_human(e, signed=False)}`"
        rows.append(f"| {_OBS_LABELS[key]} | {cell_d} | {cell_c} | `{_e(fl, 3)}` | {src} |")
# ...
    _mn_sc_rel = (_m(_mn_o["pred"]) - _m(_mn_o["exp"])) / _m(_mn_o["exp"])
    _vf = json.loads((REPO_ROOT / "computations/probes/neutron_vertex_factor/result.json").read_text())
    _o = _m(_vf["o"])
    _vf_note = (
        "exponent 2 (vertex count) and the replace-the-average step are underived; selected after a first null "
        f"(`{_vf['hits_within_1pct']}` hits within 1 % vs null `{_fmt_fixed(_m(_vf['null_hits_expected']), 2)}`), so a selection flag, not a prediction"
    )
    for _vlabel, _vmult, _vrole in (
        ("(1+o)^{-2}", (1 + _o) ** -2, "principal: right-handed one-sided weight at both weak vertices (`TwoVertexOneSided`); **handed, not reversal-consistent as a factor on $Q$** (reversal acts as $q\\mapsto q^{-1}$ and maps it to $(1-o)^{-2}$; static reading only through $q^{-2}$ in $E_0$, [audit](docs/audits/2026-12-07-neutron-static-reading.md))"),
        ("(1-o)^{2}", (1 - _o) ** 2, "backup: left-handed twin"),
        ("1/(1+2o)", 1 / (1 + 2 * _o), "backup: first-order form of (1+o)^{-2}, no framework of its own"),
        ("1/(1+o\\oplus o)", 1 / (1 + 2 * _o / (1 + _o ** 2)), "backup: composed-rapidity reading, differs from the product reading by exactly $1+o^2$ (Lean `sq_one_add_eq_compose`, class `ComposedRapidityVertex`)"),
        ("1/((1+qo)(1+o/q))", 1 / ((1 + ((1 + _o) / (1 - _o)) ** _m("0.5") * _o) * (1 + _o / ((1 + _o) / (1 - _o)) ** _m("0.5"))), "backup: quantum Hilbert-series reading $1/(1+[2]_q o+o^2)$ from the $U_q(\\mathfrak{su}_2)$ Hilbert series $\\sum[n+1]_q t^n$ at $t=-o$ (Lean `hilbert_factor`, class `QuantumHilbertVertex`); counted in the selection null set, F_req was seen before it was written"),
    ):
        _q_v = _q_sc * _vmult
        _mn_v = _m(_mn_o["pred"]) - _q_sc + _q_v
        _dnp_exp = _m(obs["delta_m_np_MeV"]["exp"])
        _dnp_v = _m(obs["delta_m_np_MeV"]["pred"]) - _q_sc + _q_v
        _dnp_rel = (_dnp_v - _dnp_exp) / _dnp_exp
        _mn_v_rel = (_mn_v - _m(_mn_o["exp"])) / _m(_mn_o["exp"])
        _mn_v_pull = (_mn_v - _m(_mn_o["exp"])) / _m(_mn_o["sigma_exp"])
        beta_bench_rows.append(
            f"| Neutron $m_n$, labelled comparison with one-sided weak vertex ${_vlabel}$ | $m_p + m_e + Q\\cdot{_vlabel}$, $o = \\tanh\\ln q = {_fmt_fixed(_o, 6)}$ | "
            f"`{_fmt_fixed(_mn_v, 6)} MeV` | `{_fmt_fixed(_m(_mn_o['exp']), 6)} MeV` | "
            f"`{_fmt_rel_human(_mn_v_rel)}` | `{_fmt_ppq(_mn_v_rel)}` | `{_fmt_fixed(_mn_v_pull, 1, signed=True)}σ` | "
            f"{_st('m_n_one_sided_vertex')}: {_vrole}; conditional on `C1–C3` and `{'ComposedRapidityVertex' if 'oplus' in _vlabel else ('QuantumHilbertVertex' if '(1+qo)' in _vlabel else 'TwoVertexOneSided')}` (`conj:one-sided-vertex-normalisation`); {_vf_note}; "
            f"$Q$ moves `{_fmt_fixed(_q_sc, 6)}` to `{_fmt_fixed(_q_v, 6)} MeV`; downstream $\\Delta m_{{np}}$ becomes `{_fmt_fixed(_dnp_v, 6)} MeV` (`{_fmt_rel_human(_dnp_rel)}` against the scored `{_fmt_rel_human((_m(obs['delta_m_np_MeV']['pred']) - _dnp_exp) / _dnp_exp)}`); never Derived, the scored $m_n$ row is unchanged; "
            f"[audit](docs/audits/2026-12-06-weak-vertex-factor-on-neutron-q.md); agreement [discrepant]({gl_rel}) |"
        )
    obs_target_section = _observational_target_block(REPO_ROOT, obs, ame, loaded["computations/probes/beta_error_floor/beta-error-floor.witness.json"]["data"], _q_sc, _o, gl_rel, es_rows)
    _qb = obs["q_beta_base_MeV"]
    _qb_v = _m(_qb["pred"]) - _q_sc + _q_sc * (1 + _o) ** -2
    _qb_rel = (_qb_v - _m(_qb["exp"])) / _m(_qb["exp"])
    beta_bench_rows.append(
        f"| Neutron $\\beta$-decay $Q$, labelled comparison with one-sided weak vertex $(1+o)^{{-2}}$ | $Q\\cdot(1+o)^{{-2}}$ | "
        f"`{_fmt_fixed(_qb_v, 5)} MeV` | `{_fmt_fixed(_m(_qb['exp']), 5)} MeV` | `{_fmt_rel_human(_qb_rel)}` | `{_fmt_ppq(_qb_rel)}` | "
        f"n/a | "
        f"{_st('m_n_one_sided_vertex')}: conditional on `C1–C3` and `TwoVertexOneSided`; exponent 2 underived, selection flag as in the $m_n$ rows; scored $Q$ row unchanged; never Derived; agreement [discrepant]({gl_rel}) |"
    )
    beta_bench_rows.append(
        f"| Electroweak VEV $v_{{\\mathrm{{weak}}}}$ ($N_v = {_fmt_fixed(nv_pred, 6)}$) | "
        f"Bring–Schwinger fixed point $1/\\alpha_v = T_{{\\mathrm{{EW}}}} - \\alpha_v H(1 - \\hbar_q^2 \\alpha_v)$ | "
```

## ACCURACY.md §1c paragraph (lines 168–179)

**What the Conditional neutron improvement does and does not move.** The one-sided weak-vertex factor $(1+o)^{-2}$, $o = \tanh\ln q_0 = 0.103964$, multiplies the free-neutron $Q$ only. It is Conditional on `conj:one-sided-vertex-normalisation` (exponent 2 and the replace-the-average step are not derived; selected after a first null, so a selection flag), never Derived. Its effect on the consumers, from the committed comparison run (scored / Conditional, mean and median error):

| Consumer | Scored (mean / median) | With the Conditional neutron (mean / median) |
|---|---:|---:|
| Rest mass, production ($m_{\mathrm{symbolic}}$), 2542 nuclei | `0.06224%` / `0.05798%` | `0.05224%` / `0.04754%` |
| Rest mass, ruled law without EM, 2542 nuclei | `0.60781%` / `0.61881%` | `0.59729%` / `0.60826%` |
| Composite $\beta^-$ $Q$ (1009 AME2020), production $m_{\mathrm{symbolic}}$ | `119.867%` / `371.557%` | `121.467%` / `380.696%` |
| Composite $\beta^-$ $Q$, ruled law (Table 3.4b) | `81.991%` / `109.443%` | `84.644%` / `103.431%` |
| Composite $\beta^-$ $Q$, ruled law with EM and twist | `125.861%` / `1221.906%` | `124.110%` / `1211.061%` |
| Binding energy $B_{\mathrm{pred}}$, 2542 nuclei | `6.107%` mean | `6.107%` mean (byte-identical: $B$ does not use $m_n$) |

Reading: the factor repairs the neutron rest mass (`+177 ppm` to `-4.5 ppm`) and with it every absolute nuclear mass, about `0.010` points of mean error; it does **not** change the binding error at all. For the composite $\beta^-$ $Q$ of nuclei it shifts every transition by the same `0.170 MeV`, which is `1.1%`, `2.0%`, `3.3%` and `8.7%` of the median $Q$ in the four mass bands (from the $Q_n/Q$ ratios of Section 1b), against model errors of `71%` to `301%`; the median ruled-law error rises from `82.0%` to `84.6%` while the mean falls, because the composite error is a binding difference. Comparison run and consumers: [`computations/probes/shifted_nucleon_mass/`](computations/probes/shifted_nucleon_mass/), [audit](docs/audits/2026-12-06-shifted-nucleon-mass-consumers.md); the weak-vertex candidates and their backups are in Table 3.4a.

## computations/scorecard_epistemic_status.py entries

```python
338:    "m_n_one_sided_vertex": ("Conditional", "folio/quantum-observable-universe/lean/QOU/Nuclear/OneSidedVertexNormalisation.lean",
339-                             "class OneSidedVertexNormalised",
340-                             "labelled comparison column for m_n: scored Q times (1+o)^-2, o = tanh(ln q), one-sided right-handed weight at two weak "
341-                             "vertices; conditional on C1-C3 and TwoVertexOneSided; exponent 2 underived, selected after a first null; never Derived"),
342-    "q_beta_nine_strand": ("Conditional", "computations/qbeta/qbeta-nine-strand-kms-amplitude.witness.json",
--
457:    "m_n_one_sided_vertex": ["conj:decay-energy-scale", "conj:one-sided-vertex-normalisation"],
458-    "delta_m_np": ["conj:decay-energy-scale"],
459-    # Owner tap 2026-12-04 ("Form C; Form B as its truncation"): Form B is Form C with c2 = 0
460-    # (formB_formC_exclusive), scored as Form C's one-loop truncation, not a separate conjecture.
461-    "alpha_form_b": ["conj:alpha-em-two-loop-bloch-schwinger"],
--
618:    "m_n_one_sided_vertex": ["D1", "D3"],
619-    "kashaev_hbar_readout": ["D8"],
620-    "deuteron_counit_skein": ["C1"],
621-    "ruled_trace_2h": ["C2"],
622-    "tetrahedral_3d_simplicial": _PROD + ["A8", "A9", "A15"],
```
