"""Stability of results under the quantum-pressure term (issue #11300). Preregistered: PREREGISTRATION.md.

S1 scale balance tau -> lam*tau (symbolic); S2 discrete quantum pressure on Rep U_q(sl2) (symbolic);
S3 intra-level force on the 2-row Hecke tower at q = 1, q0, 2 (exact rationals / mpmath);
S5 Fermi-gas a_kin -> lam*a_kin on the #11262 frame; S6 grep of production producers.
AME / measured Q values are comparison only and never feed back.
"""
import json, os, re, sys
import sympy as sp
from mpmath import mp, mpf, pi
with mp.workdps(max(70, mp.dps)):  # COMPUTE_DPS (qou_substrate.precision: 70 compute, 60 output)
    HERE = os.path.dirname(os.path.abspath(__file__)); ROOT = os.path.abspath(os.path.join(HERE, "..", "..", ".."))
    sys.path.insert(0, os.path.join(ROOT, "tools", "qou-substrate", "python"))
    from qou_substrate.precision import fmt  # noqa: E402
    from qou_substrate.witness import atomic_write_json  # noqa: E402
    from qou_substrate.constants import q_at  # noqa: E402
    out = {}

    # ---------- S1: E(s) = K/s^2 - kappa/s, K = tau n^2 ----------
    tau, kap, lam, s, n, m = sp.symbols("tau kappa lam s n m", positive=True)
    E = lambda t, nn: sp.simplify(-kap**2 / (4 * t * nn**2))
    K = tau * n**2
    smin = sp.solve(sp.diff(K / s**2 - kap / s, s), s)[0]
    assert sp.simplify((K / s**2 - kap / s).subs(s, smin) - E(tau, n)) == 0
    ratio = sp.simplify(E(lam * tau, n) / E(lam * tau, m) - E(tau, n) / E(tau, m))
    abs_move = sp.simplify(E(lam * tau, n) / E(tau, n))
    q, W = sp.symbols("q W_e", positive=True)
    # q-form: tau_e W_e = 1/(2q^2) and kappa = alpha/q with hbar_q c_q = 1/q  ->  E_1/W_e = alpha^2/2
    al = sp.symbols("alpha", positive=True)
    e1_over_W = sp.simplify(E(1 / (2 * q**2 * W), 1).subs(kap, al / q) / W)
    out["S1"] = {"ratio_shift_under_tau_scaling": str(ratio), "absolute_level_factor": str(abs_move),
                 "E1_over_We_with_tauW=1/(2q^2)": str(e1_over_W),
                 "scale_s_at_minimum": str(smin), "scale_factor_under_tau_scaling": str(sp.simplify(smin.subs(tau, lam * tau) / smin))}
    assert ratio == 0 and e1_over_W == -al**2 / 2

    # ---------- S2: Rep U_q(sl2), fusion graph of V1, amplitude d_n = [n+1]_q ----------
    qq, kk = sp.symbols("q k", positive=True)
    qi = lambda j: (qq**j - qq**(-j)) / (qq - 1 / qq)
    def Q(nn, kscale=1):
        nb = [nn - 1, nn + 1] if nn >= 1 else [1]
        return sp.simplify(-kscale * sum(qi(b + 1) / qi(nn + 1) - 1 for b in nb))
    Qb, Q0 = Q(3), Q(0)
    hq = 1 - 1 / qq
    q0 = q_at() if callable(q_at) else q_at
    q0s = sp.Rational(str(mp.nstr(mpf(q0), 40)))
    out["S2"] = {"Q_bulk": str(sp.factor(Qb)), "Q_bulk_equals_-q*hbar_q^2": sp.simplify(Qb + qq * hq**2) == 0,
                 "Q_boundary_V0": str(sp.simplify(Q0)), "bulk_force_Q4-Q3": str(sp.simplify(Q(4) - Q(3))),
                 "boundary_force_Q1-Q0": str(sp.simplify(Q(1) - Q0)),
                 "Q_bulk_at_q1": str(sp.limit(Qb, qq, 1)), "Q_V0_at_q1": str(sp.limit(Q0, qq, 1)),
                 "Q_bulk_at_q0": str(sp.N(Qb.subs(qq, q0s), 15)),
                 "series_Q_bulk_about_q1": str(sp.series(Qb, qq, 1, 4).removeO()),
                 "kappa_scaling_force_factor": str(sp.simplify((Q(1, kk) - Q(0, kk)) / (Q(1) - Q(0))))}
    assert out["S2"]["Q_bulk_equals_-q*hbar_q^2"]

    # ---------- S3: 2-row Hecke tower, Markov weights omega = [l1-l2+1]_q/[2]_q^n ----------
    def force_table(qv):
        rows = {}
        for nn in range(1, 9):
            parts = [(a, nn - a) for a in range(nn, (nn - 1) // 2, -1) if a >= nn - a]
            vals = {}
            for (a, b) in parts:
                up = [(a + 1, b)] + ([(a, b + 1)] if b + 1 <= a else [])
                om = lambda x, y, N: qi(x - y + 1).subs(qq, qv) / qi(2).subs(qq, qv)**N if qv != 1 else sp.Integer(x - y + 1) / 2**N
                w0 = om(a, b, nn)
                vals[(a, b)] = sp.nsimplify(sp.simplify(-sum(om(x, y, nn + 1) / w0 - 1 for (x, y) in up)))
            rows[nn] = {f"{k}": str(v) for k, v in vals.items()}
        return rows
    t1, t2, tq0 = force_table(1), force_table(sp.Integer(2)), force_table(q0s)
    out["S3"] = {"Qup_markov_q=1": t1, "identical_at_q=1,2,q0": t1 == t2 == tq0}

    # ---------- S5: a_kin -> lam * a_kin on the #11262 frame ----------
    w = json.load(open(os.path.join(ROOT, "computations/mass-table-comprehensive.witness.json")))
    sm = w["data"]["summary"]
    m_N = (mpf(sm["m_p_pred_MeV"]) + mpf(sm["m_n_pred_MeV"])) / 2
    eps_F = (9 * pi / 8) ** (mpf(2) / 3) * mpf("139.57039") ** 2 / (2 * m_N)
    a_kin = eps_F / 3
    AME = json.load(open(os.path.join(ROOT, "computations/data/ame2020.json")), parse_float=str)["entries"]
    ameB = {(int(e["Z"]), int(e["N"])): mpf(str(e["binding_energy_total_keV"])) / 1000 for e in AME
            if int(e["A"]) >= 2 and not e.get("binding_energy_per_A_estimated") and e.get("binding_energy_per_A_keV") is not None}
    prow = [r for r in w["data"]["rows"] if (r["Z"], r["N"]) in ameB and r["A"] >= 4 and r.get("B_pred_MeV")]
    def missing_curv(l):
        from collections import defaultdict
        byA = defaultdict(list)
        for r in prow: byA[r["A"]].append(r)
        num = den = 0
        for A, rs in byA.items():
            if len(rs) < 3: continue
            xs = [mpf((r["N"] - r["Z"]) ** 2) / A for r in rs]
            ys = [ameB[(r["Z"], r["N"])] - (mpf(r["B_pred_MeV"]) - l * a_kin * x) for r, x in zip(rs, xs)]
            mx = sum(xs) / len(xs); my = sum(ys) / len(ys); sxx = sum((x - mx) ** 2 for x in xs)
            if sxx == 0: continue
            num += len(rs) * sum((x - mx) * (y - my) for x, y in zip(xs, ys)) / sxx; den += len(rs)
        return -num / den
    t = json.load(open(os.path.join(ROOT, "computations/probes/tetrahedral-3d-electrical-stokes-binding-table-probe.witness.json")))
    qn = mpf(t["data"]["downstream_composite_qbeta_1009"]["qbeta_free_neutron_qou_MeV"])
    Bp = {(r["A"], r["Z"]): mpf(r["B_pred_MeV"]) for r in w["data"]["rows"] if r.get("B_pred_MeV") is not None and r.get("B_AME_MeV") is not None}
    meas, has = {}, set()
    for e in AME:
        Z, A = int(e["Z"]), int(e["A"])
        if e.get("binding_energy_total_keV") is not None: has.add((A, Z))
        if A < 2 or e.get("beta_decay_energy_estimated") or e.get("beta_decay_energy_keV") is None: continue
        qv = mpf(str(e["beta_decay_energy_keV"])) / 1000
        if qv > mpf("0.01"): meas[(A, Z)] = qv
    T = [(A, Z) for (A, Z) in Bp if (A, Z + 1) in Bp and (A, Z) in meas and (A, Z) in has and (A, Z + 1) in has]
    def med(x):
        x = sorted(x); k = len(x); return x[k // 2] if k % 2 else (x[k // 2 - 1] + x[k // 2]) / 2
    def qbeta_med(l):
        B = lambda A, Z: Bp[(A, Z)] - l * a_kin * mpf((A - 2 * Z) ** 2) / A
        return med([abs(qn + B(A, Z + 1) - B(A, Z) - meas[(A, Z)]) / meas[(A, Z)] for A, Z in T])
    out["S5"] = {"a_kin_MeV": fmt(a_kin, 12), "n_isobar_rows": len(prow), "n_qbeta": len(T),
                 "scan": {str(l): {"missing_curvature_MeV": fmt(missing_curv(mpf(l)), 6), "qbeta_median_rel": fmt(qbeta_med(mpf(l)), 6)}
                          for l in ("0", "0.5", "1", "1.5", "2")},
                 "total_binding_affected": "no: a_kin(N-Z)^2/A is not in production; probe-only term"}

    # ---------- S6: production producers carrying a kinetic / quantum-pressure term ----------
    prod = ["computations/mass_table_comprehensive.py", "computations/scorecard_epistemic_status.py"]
    pat = re.compile(r"kinetic|quantum.?pressure|bohm|weizs|a_kin|eps_F|laplacian", re.I)
    out["S6"] = {p: [ln.strip()[:120] for ln in open(os.path.join(ROOT, p)) if pat.search(ln)] for p in prod}

    print(json.dumps(out, indent=1, default=str)[:6000])
    out.update(q0Anchor="proton", q0AnchorReason="S2/S3 evaluate at the proton-pinned q0; S5 reads the proton-pinned production mass table")
    atomic_write_json(os.path.join(HERE, "quantum-pressure-stability.witness.json"), out)
