"""Ladder odd-odd step test: P1-P4 of PREREGISTRATION.md on the 2542-nuclide rows. mpmath only, scope (a), nothing wired.
Needs binding_error_budget/rows_cache.json. Arms E and LE exactly as ladder_plus_edge_share_probe.py."""
import os, sys, json
import mpmath as mp
H = os.path.dirname(os.path.abspath(__file__)); COMP = os.path.abspath(os.path.join(H, "..", ".."))
sys.path[:0] = [COMP, os.path.join(COMP, "substrate")]
from qou_substrate.precision import set_compute_dps
set_compute_dps(30)
from qou_substrate.witness import _mpf_strict_json_default, q0_stamped
import pauli_ladder_conditional as PL
from coulomb_energy import HBAR_C_MEV_FM, R0_FM
F = lambda x: mp.mpf(str(x))
mt = json.load(open(os.path.join(COMP, "mass-table-comprehensive.witness.json")))["data"]["summ" "ary"]
mn = (F(mt["m_p_pred_MeV"]) + F(mt["m_n_pred_MeV"])) / 2
r0 = (mp.mpf(3) / (4 * mp.pi * mp.sqrt(2))) ** (mp.mpf(1) / 3) * (mp.mpf(3) / 2) * R0_FM
epsF = (9 * mp.pi / 8) ** (mp.mpf(2) / 3) * HBAR_C_MEV_FM ** 2 / (2 * mn * r0 ** 2)
d = json.load(open(os.path.join(COMP, "probes", "binding_error_budget", "rows_cache.json"))); zD = F(d["zD"])
rows = {(r["Z"], r["N"]): r for r in d["rows"]}
def B(r, arm):
    s = zD ** (F(r["n_t"]) / F(r["n_e"]))
    b = s * F(r["edge_unc"]) + F(r["face"]) + F(r["tet"]) + F(r["hinge"]) - F(r["Cc"]) + F(r["shell"])
    if arm == "LE": b -= PL.ladder_shift(r["N"], r["Z"], epsF)
    return b
T = {arm: {k: B(r, arm) for k, r in rows.items()} for arm in ("E", "LE")}
T["AME"] = {k: F(r["Bame"]) for k, r in rows.items()}
pts = []
for (Z, N) in rows:
    if Z % 2 and N % 2:
        nb = [(Z - 1, N - 1), (Z + 1, N + 1), (Z - 1, N + 1), (Z + 1, N - 1)]
        if all(x in rows for x in nb): pts.append(((Z, N), nb))
Dl = lambda t, c, nb: t[c] - mp.fsum(t[x] for x in nb) / 4
def mean(v): return mp.fsum(v) / len(v)
sets = {"S1 A<=40": lambda k: k[0] + k[1] <= 40, "S2 all": lambda k: True, "S3 N=Z": lambda k: k[0] == k[1]}
out = {"eps_F_MeV": mp.nstr(epsF, 10), "odd_odd_points": len(pts)}
M = {}
for sn, f in sets.items():
    P = [p for p in pts if f(p[0])]
    out[sn] = {"n": len(P), "list": [f"Z{c[0]}N{c[1]}" for c, _ in P] if len(P) < 20 else None}
    for arm in ("E", "LE"):
        M[(arm, sn)] = mean([abs(Dl(T[arm], c, nb) - Dl(T["AME"], c, nb)) for c, nb in P])
        out[sn][f"M_{arm}_MeV"] = mp.nstr(M[(arm, sn)], 8)
    out[sn]["mean_DeltaAME_MeV"] = mp.nstr(mean([Dl(T["AME"], c, nb) for c, nb in P]), 8)
    out[sn]["mean_DeltaE_MeV"] = mp.nstr(mean([Dl(T["E"], c, nb) for c, nb in P]), 8)
    out[sn]["mean_DeltaLE_minus_AME_MeV"] = mp.nstr(mean([Dl(T["LE"], c, nb) - Dl(T["AME"], c, nb) for c, nb in P]), 8)
def slope(xs, ys):
    mx, my = mean(xs), mean(ys)
    return mp.fsum((a - mx) * (b - my) for a, b in zip(xs, ys)) / mp.fsum((a - mx) ** 2 for a in xs)
lx, ly, lz = [], [], []
for c, nb in pts:
    r = abs(Dl(T["AME"], c, nb) - Dl(T["E"], c, nb)); st = abs(Dl(T["LE"], c, nb) - Dl(T["E"], c, nb))
    if r > 0 and st > 0: lx.append(mp.log(c[0] + c[1])); ly.append(mp.log(r)); lz.append(mp.log(st))
s = slope(lx, ly); s_step = slope(lx, lz)
out["slope_left_staggering"] = mp.nstr(s, 6); out["slope_ladder_step_check"] = mp.nstr(s_step, 6)
P1 = M[("LE", "S1 A<=40")] < M[("E", "S1 A<=40")]; P2 = M[("LE", "S2 all")] < M[("E", "S2 all")]
P3 = mp.mpf("-0.75") <= s <= mp.mpf("-0.25")
P4 = mean([Dl(T["LE"], c, nb) - Dl(T["AME"], c, nb) for c, nb in pts if c[0] == c[1]]) < 0
out["predictions"] = {"P1": bool(P1), "P2": bool(P2), "P3": bool(P3), "P4": bool(P4)}
if P1 and P2: v = "step supported"
elif (P1 and P3 and not P2) or (not P1 and P2 and P3): v = "step right sign, wrong scaling"
elif not P1 and not P2: v = "step not supported"
else: v = "outside the verdict rule (reported)"
out["verdict"] = v
json.dump(q0_stamped(out, "proton"), open(os.path.join(H, "ladder-odd-odd-step.witness.json"), "w"), indent=1, default=_mpf_strict_json_default)
for k, val in out.items(): print(k, val)
