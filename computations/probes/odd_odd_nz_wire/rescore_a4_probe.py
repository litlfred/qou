"""F2 rescore on A >= 4 (PREREGISTRATION-A4.md). Reads the regenerated mass-table witness (F1 wired).
Ladder coefficients exact (Fraction), eps_F an Arb ball at 256 bits; AME2020 comparison side only."""
import os, sys, json
from fractions import Fraction
H = os.path.dirname(os.path.abspath(__file__)); COMP = os.path.abspath(os.path.join(H, "..", ".."))
sys.path[:0] = [COMP, os.path.join(COMP, "substrate")]
import _path_bridge  # noqa: F401
import mpmath as mp
sys.path.insert(0, os.path.join(os.path.dirname(COMP), 'tools', 'qou-substrate', 'python'))
from qou_substrate.precision import set_compute_dps
from qou_substrate.witness import atomic_write_json as _awj, _mpf_strict_json_default as _mpfj, q0_stamped  # noqa: E402,F401
set_compute_dps(40)
from flint import arb, ctx
ctx.prec = 256
from coulomb_energy import HBAR_C_MEV_FM, R0_FM
import pauli_ladder_conditional as PL
import certified_cut as cc
mt = json.load(open(os.path.join(COMP, "mass-table-comprehensive.witness.json")))["data"]
wit = {(int(r["Z"]), int(r["N"])): mp.mpf(str(r["B_pred_MeV"])) for r in mt["rows"] if r.get("B_pred_MeV") is not None}
ame = json.load(open(os.path.join(COMP, "data", "ame2020.json")), parse_float=str)["entries"]
F = lambda x: mp.mpf(x.numerator) / x.denominator
Bame = {}
for e in ame:
    Z, N = int(e["Z"]), int(e["N"])
    if Z + N < 2 or e.get("binding_energy_per_A_estimated") or e.get("binding_energy_per_A_keV") is None or (Z, N) not in wit: continue
    Bame[(Z, N)] = F(Fraction(str(e["binding_energy_total_keV"])) / 1000)
summ = mt["summary"]; mn = (cc.fr(summ["m_p_pred_MeV"]) + cc.fr(summ["m_n_pred_MeV"])) / 2
pi, s2 = arb.pi(), arb(2).sqrt()
r0f = (3 / (4 * pi * s2)).root(3) * cc.ball(Fraction(3, 2) * cc.fr(R0_FM))
epsF = mp.mpf(((9 * pi / 8).root(3) ** 2 * cc.ball(cc.fr(HBAR_C_MEV_FM) ** 2) / (2 * cc.ball(mn) * r0f ** 2)).mid().str(50, radius=False))
def coeff(N, Z, P):
    a = N + Z; d = Fraction(8, 3 * a); mr = Fraction(a, 4)
    c = PL.ladder(N, d) + PL.ladder(Z, d) - 2 * d * mr * (mr - 1)
    if P and a >= 4 and Z == N and Z % 2: c += d / 2
    return c
cond = {P: {k: b - epsF * F(coeff(k[1], k[0], P)) for k, b in wit.items()} for P in (False, True)}
def stats(t, keys):
    rel = sorted(abs(t[k] - Bame[k]) / Bame[k] for k in keys); n = len(rel)
    return {"n": n, "mean_abs_pct": mp.nstr(100 * mp.fsum(rel) / n, 7), "median_abs_pct": mp.nstr(100 * rel[n // 2], 7),
            "rms_MeV": mp.nstr(mp.sqrt(mp.fsum((t[k] - Bame[k]) ** 2 for k in keys) / n), 7)}
K4 = [k for k in Bame if sum(k) >= 4]; K16 = [k for k in K4 if sum(k) <= 16]
out = {"F1_witness_used": True}
for P in (False, True):
    nm = "after_P" if P else "before_T"
    out[nm] = {"A>=4": stats(cond[P], K4), "4<=A<=16": stats(cond[P], K16)}
pts = [((Z, Z), [(Z - 1, Z - 1), (Z + 1, Z + 1), (Z - 1, Z + 1), (Z + 1, Z - 1)]) for Z in range(1, 60, 2)]
pts = [p for p in pts if p[0] in Bame and all(x in Bame for x in p[1])]
D = lambda t: mp.fsum(t[c] - mp.fsum(t[x] for x in nb) / 4 for c, nb in pts) / len(pts)
dA, dB, dC = D(Bame), D(cond[False]), D(cond[True])
out["nz_odd_odd"] = {"n": len(pts), "AME": mp.nstr(dA, 6), "before_T": mp.nstr(dB, 6), "after_P": mp.nstr(dC, 6)}
t3d = json.load(open(os.path.join(COMP, "probes", "tetrahedral-3d-electrical-stokes-binding-table-probe.witness.json")))["data"]["downstream_composite_qbeta_1009"]
qn = mp.mpf(str(t3d["qbeta_free_neutron_qou_MeV"]))
meas, hasb = {}, set()
for e in ame:
    Z, A = int(e["Z"]), int(e["A"])
    if e.get("binding_energy_total_keV") is not None: hasb.add((Z, A - Z))
    if A < 4 or e.get("beta_decay_energy_estimated") or e.get("beta_decay_energy_keV") is None: continue
    qv = Fraction(str(e["beta_decay_energy_keV"])) / 1000
    if qv > Fraction(1, 100): meas[(Z, A - Z)] = F(qv)
trans = [k for k in meas if k in wit and (k[0] + 1, k[1] - 1) in wit and k in hasb and (k[0] + 1, k[1] - 1) in hasb]
for P in (False, True):
    t = cond[P]; errs = [abs(qn + t[(Z + 1, N - 1)] - t[(Z, N)] - meas[(Z, N)]) / meas[(Z, N)] for Z, N in trans]
    out[f"qbeta_A>=4_{'after_P' if P else 'before_T'}"] = {"n": len(errs), "mean_abs_pct": mp.nstr(100 * mp.fsum(errs) / len(errs), 7)}
W3 = mp.mpf(out["after_P"]["A>=4"]["mean_abs_pct"]) <= mp.mpf(out["before_T"]["A>=4"]["mean_abs_pct"])
W4 = abs(dC - dA) < abs(dB - dA)
W5 = mp.mpf(out["qbeta_A>=4_after_P"]["mean_abs_pct"]) - mp.mpf(out["qbeta_A>=4_before_T"]["mean_abs_pct"]) <= mp.mpf("0.5")
out["predictions"] = {"W3'": bool(W3), "W4": bool(W4), "W5'": bool(W5)}; out["wire_F2_A>=4"] = bool(W3 and W4)
_awj(os.path.join(H, "rescore-a4.json"), out, indent=1)
for k, v in out.items(): print(k, v)
