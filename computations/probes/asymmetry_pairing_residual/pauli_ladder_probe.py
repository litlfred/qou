"""Pauli-ladder kinetic symmetry energy and mean-field odd-even term (preregistered P1-P3).

Inputs: m_pi (CAL-3 proxy), the model nucleon mass from the production summary, and the corpus
radius law R = lambda_bar_pi * A^(1/3) (an underived step in the corpus). hbar*c cancels.
Comparison (AME2020 via residual_split_probe) is read after the predictions are computed.
"""
import json, os, sys, statistics
from collections import defaultdict
from mpmath import mp, mpf, pi, nstr, sqrt
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", "..", "tools", "qou-substrate", "python"))
from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402
from qou_substrate.witness import atomic_write_json  # noqa: E402

set_compute_dps(max(70, mp.dps))  # COMPUTE_DPS (qou_substrate.precision: 70 compute, 60 output)

def mmed(v):
    v = sorted(v); n = len(v)
    return v[n // 2] if n % 2 else (v[n // 2 - 1] + v[n // 2]) / 2

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.abspath(os.path.join(HERE, "..", "..", ".."))
W = json.load(open(os.path.join(ROOT, "computations", "mass-table-comprehensive.witness.json")))
s = W["data"]["summary"]
m_pi = mpf("139.57039")
m_N = (mpf(s["m_p_pred_MeV"]) + mpf(s["m_n_pred_MeV"])) / 2
eps_F = (9 * pi / 8) ** (mpf(2) / 3) * m_pi ** 2 / (2 * m_N)
a_kin = eps_F / 3
out = {"inputs": {"m_pi_MeV": str(m_pi), "m_N_model_MeV": fmt(m_N, 15)},
       "eps_F_MeV": fmt(eps_F, 15), "P1_a_kin_MeV": fmt(a_kin, 15),
       "P2_A_times_meanfield_Delta3_even_MeV": fmt(4 * eps_F / 3, 15)}

# --- comparison (after the predictions) ---
AME = json.load(open(os.path.join(ROOT, "computations", "data", "ame2020.json")), parse_float=str)["entries"]
ame = {(int(e["Z"]), int(e["N"])): mpf(str(e["binding_energy_total_keV"])) / 1000 for e in AME
       if int(e["A"]) >= 2 and not e.get("binding_energy_per_A_estimated") and e.get("binding_energy_per_A_keV") is not None}
rows = []
for r in W["data"]["rows"]:
    zn = (r["Z"], r["N"])
    if zn in ame and r["A"] >= 4 and r.get("B_pred_MeV"):
        bp = mpf(r["B_pred_MeV"]); A = r["A"]; nz = r["N"] - r["Z"]
        rows.append(dict(Z=r["Z"], N=r["N"], A=A, BA=ame[zn], BP=bp, BK=bp - a_kin * nz * nz / A))
key = {(r["Z"], r["N"]): r for r in rows}

def iso(field, sel):
    byA = defaultdict(list)
    for r in sel: byA[r["A"]].append(r)
    num = den = 0
    for A, rs in byA.items():
        if len(rs) < 3: continue
        xs = [mpf((r["N"] - r["Z"]) ** 2) / A for r in rs]; ys = [r["BA"] - r[field] for r in rs]
        mx = sum(xs) / len(xs); my = sum(ys) / len(ys); sxx = sum((x - mx) ** 2 for x in xs)
        if sxx == 0: continue
        num += len(rs) * sum((x - mx) * (y - my) for x, y in zip(xs, ys)) / sxx; den += len(rs)
    return num / den if den else None

bands = [(4, 300), (4, 16), (17, 56), (57, 150), (151, 300)]
cmp = {}
for lo, hi in bands:
    sel = [r for r in rows if lo <= r["A"] <= hi]
    mb = lambda f: sum((r[f] - r["BA"]) / r["BA"] for r in sel) / len(sel) * 100
    ma = lambda f: sum(abs(r[f] - r["BA"]) / r["BA"] for r in sel) / len(sel) * 100
    cmp[f"A{lo}-{hi}"] = {"n": len(sel),
        "missing_asym_before": fmt(-iso("BP", sel), 6), "missing_asym_after_kin": fmt(-iso("BK", sel), 6),
        "mean_signed_pct_before": fmt(mb("BP"), 6), "mean_signed_pct_after": fmt(mb("BK"), 6),
        "mean_abs_pct_before": fmt(ma("BP"), 6), "mean_abs_pct_after": fmt(ma("BK"), 6)}
out["P1_comparison"] = cmp

# P2/P3: A*Delta3 and sqrt(A)*Delta3 of the residual R = B_AME - B_pred
def d3(get, n):
    v = [get(k) for k in (n - 1, n, n + 1)]
    if None in v: return None
    return -((-1) ** n) * (v[0] - 2 * v[1] + v[2]) / 2
acc = defaultdict(list)
for r in rows:
    Z, N, A = r["Z"], r["N"], r["A"]
    for lab, get, n in (("N", lambda k: (key[(Z, k)]["BA"] - key[(Z, k)]["BP"]) if (Z, k) in key else None, N),
                        ("Z", lambda k: (key[(k, N)]["BA"] - key[(k, N)]["BP"]) if (k, N) in key else None, Z)):
        d = d3(get, n)
        if d is None: continue
        par = "odd" if n % 2 else "even"
        acc[(lab, par, "A")].append(A * d); acc[(lab, par, "sqrtA")].append(sqrt(A) * d)
medv = {f"{a}_{b}_{c}": mmed(v) for (a, b, c), v in acc.items()}
med = {k: fmt(v, 15) for k, v in medv.items()}
out["P2_P3_residual_Delta3_medians"] = med
for lab in "NZ":
    out[f"P2_{lab}_A*(even-odd)_median_diff"] = fmt(medv[f"{lab}_even_A"] - medv[f"{lab}_odd_A"], 15)
for _k, _v in out.items(): print(_k, _v)
out.update(q0Anchor="proton", q0AnchorReason="reads the proton-pinned production mass table; no q0 evaluation of its own")
atomic_write_json(os.path.join(HERE, "pauli-ladder.witness.json"), out)
