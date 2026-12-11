"""F2 on finite-difference statistics (PREREGISTRATION-diff.md). Exact ladder coefficients; eps_F an Arb ball at
256 bits; F1 mass-table witness. AME2020 the comparison side only. Nothing wired."""
import os, sys, json
from fractions import Fraction
H = os.path.dirname(os.path.abspath(__file__)); COMP = os.path.abspath(os.path.join(H, "..", ".."))
sys.path[:0] = [COMP, os.path.join(COMP, "substrate"), os.path.join(os.path.dirname(COMP), "tools", "qou-substrate", "python")]
import _path_bridge  # noqa: F401
import mpmath as mp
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
T = {P: {k: wit[k] - epsF * F(coeff(k[1], k[0], P)) for k in Bame} for P in (False, True)}
T["AME"] = Bame
mean = lambda v: mp.fsum(v) / len(v)
pts = []
for (Z, N) in Bame:
    if Z % 2 and N % 2:
        nb = [(Z - 1, N - 1), (Z + 1, N + 1), (Z - 1, N + 1), (Z + 1, N - 1)]
        if all(x in Bame for x in nb): pts.append(((Z, N), nb))
D4 = lambda t, c, nb: t[c] - mp.fsum(t[x] for x in nb) / 4
out = {}
for name, sel in (("S3", lambda c: c[0] == c[1]), ("S2", lambda c: True)):
    P_ = [p for p in pts if sel(p[0])]
    out[f"D4_{name}"] = {"n": len(P_), **{("after_P" if P else "before_T"): mp.nstr(mean([abs(D4(T[P], c, nb) - D4(Bame, c, nb)) for c, nb in P_]), 7) for P in (False, True)}}
cus = [(Z, Z) for Z in range(3, 80, 2) if all(k in Bame for k in ((Z, Z), (Z - 1, Z + 1), (Z + 1, Z - 1)))]
W = lambda t, k: t[k] - (t[(k[0] - 1, k[1] + 1)] + t[(k[0] + 1, k[1] - 1)]) / 2
out["I3"] = {"n": len(cus), "AME_mean": mp.nstr(mean([W(Bame, k) for k in cus]), 6),
             **{("after_P" if P else "before_T"): mp.nstr(mean([abs(W(T[P], k) - W(Bame, k)) for k in cus]), 7) for P in (False, True)},
             **{("mean_W_" + ("after_P" if P else "before_T")): mp.nstr(mean([W(T[P], k) for k in cus]), 6) for P in (False, True)}}
g = lambda s, k: mp.mpf(out[s][k])
V1 = g("D4_S3", "after_P") < g("D4_S3", "before_T"); V2 = g("I3", "after_P") < g("I3", "before_T"); V3 = g("D4_S2", "after_P") <= g("D4_S2", "before_T")
out["predictions"] = {"V1": bool(V1), "V2": bool(V2), "V3": bool(V3)}; out["passes_difference_score"] = bool(V1 and V2 and V3)
_awj(os.path.join(H, "diff-score.json"), out, indent=1)
for k, v in out.items(): print(k, v)
