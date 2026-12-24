"""Q_beta- median on the 1009-transition set with the Pauli-ladder terms (campaign-lead output).

Frame and set as computations/probes/composite_beta_error_split (branch claude/project-thread-0y7yza):
Q(A,Z) = Q_n(model) + B(A,Z+1) - B(A,Z); AME Q values are comparison only.
Variants (binding column B_pred_MeV = production strong - corpus Coulomb):
  V0 production;  V1 minus a_kin (N-Z)^2/A;  V2 minus the full two-species ladder energy
  E(N)+E(Z) with spacing d = 8 eps_F/(3A) (asymmetry + mean-field odd-even; A-only parts cancel in Q).
"""
import json, os, sys
from mpmath import mp, mpf, pi, nstr
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", "..", "tools", "qou-substrate", "python"))
from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402
from qou_substrate.witness import atomic_write_json  # noqa: E402

set_compute_dps(max(70, mp.dps))  # COMPUTE_DPS (qou_substrate.precision: 70 compute, 60 output)

def mmed(v):
    v = sorted(v); n = len(v)
    return v[n // 2] if n % 2 else (v[n // 2 - 1] + v[n // 2]) / 2

HERE = os.path.dirname(os.path.abspath(__file__)); ROOT = os.path.abspath(os.path.join(HERE, "..", "..", ".."))
w = json.load(open(os.path.join(ROOT, "computations/mass-table-comprehensive.witness.json")))
s = w["data"]["summary"]
m_N = (mpf(s["m_p_pred_MeV"]) + mpf(s["m_n_pred_MeV"])) / 2
eps_F = (9 * pi / 8) ** (mpf(2) / 3) * mpf("139.57039") ** 2 / (2 * m_N)
a_kin = eps_F / 3
t = json.load(open(os.path.join(ROOT, "computations/probes/tetrahedral-3d-electrical-stokes-binding-table-probe.witness.json")))
qn = mpf(t["data"]["downstream_composite_qbeta_1009"]["qbeta_free_neutron_qou_MeV"])
rows = {(r["A"], r["Z"]): mpf(r["B_pred_MeV"]) for r in w["data"]["rows"] if r.get("B_pred_MeV") is not None and r.get("B_AME_MeV") is not None}
ame = json.load(open(os.path.join(ROOT, "computations/data/ame2020.json")), parse_float=str)["entries"]
meas, has = {}, set()
for e in ame:
    Z, A = int(e["Z"]), int(e["A"])
    if e.get("binding_energy_total_keV") is not None: has.add((A, Z))
    if A < 2 or e.get("beta_decay_energy_estimated") or e.get("beta_decay_energy_keV") is None: continue
    q = mpf(str(e["beta_decay_energy_keV"])) / 1000
    if q > mpf("0.01"): meas[(A, Z)] = q
def lad(n, d):
    m = n // 2
    return d * m * (m - 1) if n % 2 == 0 else d * m * m
def B(v, A, Z):
    N = A - Z; b = rows[(A, Z)]
    if v == 1: b -= a_kin * (N - Z) ** 2 / A
    if v == 2: d = 8 * eps_F / (3 * A); b -= lad(N, d) + lad(Z, d)
    return b
def med(x):
    x = sorted(x); n = len(x); return x[n // 2] if n % 2 else (x[n // 2 - 1] + x[n // 2]) / 2
T = [(A, Z) for (A, Z) in rows if (A, Z + 1) in rows and (A, Z) in meas and (A, Z) in has and (A, Z + 1) in has]
out = {"n_transitions": len(T), "a_kin_MeV": fmt(a_kin, 12)}
for v in (0, 1, 2):
    errs = [abs(qn + B(v, A, Z + 1) - B(v, A, Z) - meas[(A, Z)]) / meas[(A, Z)] for A, Z in T]
    out[f"V{v}_median_rel_err"] = fmt(med(errs), 6)
    for lo, hi in [(1, 20), (20, 60), (60, 150), (150, 400)]:
        S = [e for (A, Z), e in zip(T, errs) if lo <= A < hi]
        out[f"V{v}_median_A{lo}-{hi-1}"] = fmt(med(S), 5)
for _k, _v in out.items(): print(_k, _v)
out.update(q0Anchor="proton", q0AnchorReason="reads the proton-pinned production mass table; no q0 evaluation of its own")
atomic_write_json(os.path.join(HERE, "beta-q-check.witness.json"), out)
