"""Ladder spacing from the corpus oscillator shells (preregistered Q1-Q4, bean qou-o16c).

Shell capacities (N+1)(N+2) per species, degenerate inside a shell; hbar*omega from the corpus
radius law by rms matching (see PREREGISTRATION.md). Inputs: m_pi (CAL-3), model m_N.
AME2020 values are comparison only.
"""
import json, os, sys
from mpmath import mp, mpf, pi
with mp.workdps(max(70, mp.dps)):  # COMPUTE_DPS (qou_substrate.precision: 70 compute, 60 output)
    HERE = os.path.dirname(os.path.abspath(__file__)); ROOT = os.path.abspath(os.path.join(HERE, "..", "..", ".."))
    sys.path.insert(0, os.path.join(ROOT, "tools", "qou-substrate", "python"))
    sys.path.insert(0, os.path.join(ROOT, "computations"))
    from exact_algebraic import real_root_in  # noqa: E402
    from qou_substrate.precision import fmt  # noqa: E402
    from qou_substrate.witness import atomic_write_json  # noqa: E402

    W = json.load(open(os.path.join(ROOT, "computations", "mass-table-comprehensive.witness.json")))
    s = W["data"]["summary"]
    m_pi = mpf("139.57039"); m_N = (mpf(s["m_p_pred_MeV"]) + mpf(s["m_n_pred_MeV"])) / 2
    eps_F = (9 * pi / 8) ** (mpf(2) / 3) * m_pi ** 2 / (2 * m_N)
    _S = {0: mpf(0)}
    def S(n):  # sum of (N_i + 3/2) over n nucleons of one species, shells filled in order
        if n in _S: return _S[n]
        tot = mpf(0); left = n; N = 0
        while left > 0:
            k = min((N + 1) * (N + 2), left); tot += k * (N + mpf(3) / 2); left -= k; N += 1
        _S[n] = tot; return tot
    def hw(A):
        return m_pi ** 2 * (S(A // 2) + S(A - A // 2)) / (m_N * mpf(3) / 5 * mpf(A) ** (mpf(5) / 3))
    def E_HO(Z, N):
        return hw(Z + N) * (S(N) + S(Z))
    def mmed(v):
        v = sorted(v); n = len(v); return v[n // 2] if n % 2 else (v[n // 2 - 1] + v[n // 2]) / 2
    out = {"inputs": {"m_pi_MeV": "139.57039", "m_N_model_MeV": fmt(m_N, 15)}}

    # Q1 smooth spacing
    q1 = {}
    for A in (16, 40, 100, 208, 300):
        nt = mpf(A) / 2
        # (x+1)(x+2)(x+3)/3 = A/2  <=>  2x^3 + 12x^2 + 22x + 12 - 3A = 0, increasing on x > -1: one root in (0, A)
        NF = real_root_in([2, 12, 22, 12 - 3 * A], 0, A).approx()
        dHO = 2 * hw(A) / ((NF + 1) * (NF + 2))
        q1[str(A)] = {"hw_MeV": fmt(hw(A), 12), "A_d_HO": fmt(A * dHO, 10), "ratio_to_FG": fmt(A * dHO / (8 * eps_F / 3), 8)}
    out["Q1_spacing"] = q1; out["Q1_A_d_FG"] = fmt(8 * eps_F / 3, 12)

    # AME comparison
    AME = json.load(open(os.path.join(ROOT, "computations", "data", "ame2020.json")), parse_float=str)["entries"]
    ame = {(int(e["Z"]), int(e["N"])): mpf(str(e["binding_energy_total_keV"])) / 1000 for e in AME
           if int(e["A"]) >= 2 and not e.get("binding_energy_per_A_estimated") and e.get("binding_energy_per_A_keV") is not None}
    rows = []
    for r in W["data"]["rows"]:
        zn = (r["Z"], r["N"])
        if zn in ame and r["A"] >= 4 and r.get("B_pred_MeV"):
            bp = mpf(r["B_pred_MeV"])
            rows.append(dict(Z=r["Z"], N=r["N"], A=r["A"], BA=ame[zn], BP=bp, BH=bp - E_HO(r["Z"], r["N"])))
    key = {(r["Z"], r["N"]): r for r in rows}
    def iso(field, sel):
        by = {}
        for r in sel: by.setdefault(r["A"], []).append(r)
        num = den = 0
        for A, rs in by.items():
            if len(rs) < 3: continue
            xs = [mpf((r["N"] - r["Z"]) ** 2) / A for r in rs]; ys = [r["BA"] - r[field] for r in rs]
            mx = sum(xs) / len(xs); my = sum(ys) / len(ys); sxx = sum((x - mx) ** 2 for x in xs)
            if sxx == 0: continue
            num += len(rs) * sum((x - mx) * (y - my) for x, y in zip(xs, ys)) / sxx; den += len(rs)
        return num / den
    q2 = {}
    for lo, hi in [(4, 300), (4, 16), (17, 56), (57, 150), (151, 300)]:
        sel = [r for r in rows if lo <= r["A"] <= hi]
        a0, a1 = -iso("BP", sel), -iso("BH", sel)
        q2[f"A{lo}-{hi}"] = {"missing_before": fmt(a0, 8), "missing_after_HO": fmt(a1, 8), "fraction_removed": fmt((a0 - a1) / a0, 6)}
    out["Q2_isobar_curvature"] = q2

    def d3(get, n):
        v = [get(k) for k in (n - 1, n, n + 1)]
        if None in v: return None
        return -((-1) ** n) * (v[0] - 2 * v[1] + v[2]) / 2
    acc = {}
    for r in rows:
        Z, N, A = r["Z"], r["N"], r["A"]
        for lab, get, n in (("N", lambda k: E_HO(Z, k) if (Z, k) in key else None, N),
                            ("Z", lambda k: E_HO(k, N) if (k, N) in key else None, Z)):
            d = d3(get, n)
            if d is None: continue
            # sign: binding = -energy, so the HO term's binding Delta3 is -d
            acc.setdefault((lab, "odd" if n % 2 else "even"), []).append(-A * d)
    med = {f"{a}_{b}": mmed(v) for (a, b), v in acc.items()}
    out["Q3_A_Delta3_HO_median"] = {k: fmt(v, 10) for k, v in med.items()}
    out["Q3_A_even_minus_odd"] = {lab: fmt(med[f"{lab}_even"] - med[f"{lab}_odd"], 10) for lab in "NZ"}

    # Q4 beta
    t = json.load(open(os.path.join(ROOT, "computations/probes/tetrahedral-3d-electrical-stokes-binding-table-probe.witness.json")))
    qn = mpf(t["data"]["downstream_composite_qbeta_1009"]["qbeta_free_neutron_qou_MeV"])
    brow = {(r["A"], r["Z"]): mpf(r["B_pred_MeV"]) for r in W["data"]["rows"] if r.get("B_pred_MeV") is not None and r.get("B_AME_MeV") is not None}
    meas, has = {}, set()
    for e in AME:
        Z, A = int(e["Z"]), int(e["A"])
        if e.get("binding_energy_total_keV") is not None: has.add((A, Z))
        if A < 2 or e.get("beta_decay_energy_estimated") or e.get("beta_decay_energy_keV") is None: continue
        q = mpf(str(e["beta_decay_energy_keV"])) / 1000
        if q > mpf("0.01"): meas[(A, Z)] = q
    T = [(A, Z) for (A, Z) in brow if (A, Z + 1) in brow and (A, Z) in meas and (A, Z) in has and (A, Z + 1) in has]
    def Bv(v, A, Z):
        b = brow[(A, Z)]
        return b - E_HO(Z, A - Z) if v else b
    for v in (0, 1):
        errs = [abs(qn + Bv(v, A, Z + 1) - Bv(v, A, Z) - meas[(A, Z)]) / meas[(A, Z)] for A, Z in T]
        out[f"Q4_V{v}_median_rel_err"] = fmt(mmed(errs), 8)
    out["Q4_n"] = len(T)
    out.update(q0Anchor="proton", q0AnchorReason="reads the proton-pinned production mass table; no q0 evaluation of its own")
    for k, v in out.items(): print(k, v)
    atomic_write_json(os.path.join(HERE, "oscillator-ladder.witness.json"), out)
