"""Light-band shell probe: tests T0-T3 of PREREGISTRATION.md on the A <= 20 rows. mpmath only, scope (a), nothing wired.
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
rows = {(r["Z"], r["N"]): r for r in d["rows"] if r["Z"] + r["N"] <= 20}

def B(r, arm):
    s = zD ** (F(r["n_t"]) / F(r["n_e"]))
    b = s * F(r["edge_unc"]) + F(r["face"]) + F(r["tet"]) + F(r["hinge"]) - F(r["Cc"]) + F(r["shell"])
    if arm == "LE": b -= PL.ladder_shift(r["N"], r["Z"], epsF)
    return b

TAB = {arm: {k: B(r, arm) for k, r in rows.items()} for arm in ("E", "LE")}
TAB["AME"] = {k: F(r["Bame"]) for k, r in rows.items()}
CLOS, OFF = {2, 8}, {4, 5, 6, 10, 11, 12}

def d2_points():
    pts = []  # (kind, n0, key_center, keys)
    for (Z, N) in rows:
        for kind, k0, km, kp in (("n", N, (Z, N - 2), (Z, N + 2)), ("p", Z, (Z - 2, N), (Z + 2, N))):
            if km in rows and kp in rows and (k0 in CLOS or k0 in OFF):
                pts.append((kind, k0, (Z, N), km, kp))
    return pts
P = d2_points()
D2 = lambda t, c, m, p: 2 * t[c] - t[m] - t[p]
def mean(v): return mp.fsum(v) / len(v)
out = {"population": len(rows), "eps_F_MeV": mp.nstr(epsF, 10), "points": {}}
clos = [p for p in P if p[1] in CLOS]; off = [p for p in P if p[1] in OFF]
out["points"] = {"closure": len(clos), "off": len(off), "closure_list": [f"{k}{n0}@Z{c[0]}N{c[1]}" for k, n0, c, _, _ in clos]}
# T0
a_c = mean([D2(TAB["AME"], c, m, p) for _, _, c, m, p in clos]); a_o = mean([D2(TAB["AME"], c, m, p) for _, _, c, m, p in off])
out["T0"] = {"AME_mean_D2_closure": mp.nstr(a_c, 8), "AME_mean_D2_off": mp.nstr(a_o, 8), "ratio": mp.nstr(a_c / a_o, 6), "holds": bool(a_c >= 2 * a_o)}
# T1
def miss(arm, pts): return mean([abs(D2(TAB[arm], c, m, p) - D2(TAB["AME"], c, m, p)) for _, _, c, m, p in pts])
G = {}
for arm in ("E", "LE"):
    mc, mo = miss(arm, clos), miss(arm, off); G[arm] = mc / mo
    out[f"T1_{arm}"] = {"miss_closure_MeV": mp.nstr(mc, 8), "miss_off_MeV": mp.nstr(mo, 8), "G": mp.nstr(G[arm], 6)}
out["T1_increment"] = {"G_inc_closure_MeV": mp.nstr(miss("LE", clos) - miss("E", clos), 8), "G_inc_off_MeV": mp.nstr(miss("LE", off) - miss("E", off), 8)}
# per-point detail
out["T1_points"] = [{"pt": f"{k}{n0}@Z{c[0]}N{c[1]}", "AME": mp.nstr(D2(TAB["AME"], c, m, p), 6), "E": mp.nstr(D2(TAB["E"], c, m, p), 6), "LE": mp.nstr(D2(TAB["LE"], c, m, p), 6)} for k, n0, c, m, p in P]
# T2 Spearman
def ranks(v):
    o = sorted(range(len(v)), key=lambda i: v[i]); r = [mp.mpf(0)] * len(v); i = 0
    while i < len(o):
        j = i
        while j + 1 < len(o) and v[o[j + 1]] == v[o[i]]: j += 1
        for k in range(i, j + 1): r[o[k]] = mp.mpf(i + j) / 2 + 1
        i = j + 1
    return r
def spearman(x, y):
    rx, ry = ranks(x), ranks(y); mx, my = mean(rx), mean(ry)
    return mp.fsum((a - mx) * (b - my) for a, b in zip(rx, ry)) / mp.sqrt(mp.fsum((a - mx) ** 2 for a in rx) * mp.fsum((b - my) ** 2 for b in ry))
keys = sorted(rows); A = [mp.mpf(z + n) for z, n in keys]
e = {arm: [(TAB[arm][k] - TAB["AME"][k]) / (k[0] + k[1]) for k in keys] for arm in ("E", "LE")}
inc = [a - b for a, b in zip(e["LE"], e["E"])]
rho_LE, rho_inc, rho_E = spearman(e["LE"], A), spearman(inc, A), spearman(e["E"], A)
out["T2"] = {"rho_eLE_A": mp.nstr(rho_LE, 6), "rho_increment_A": mp.nstr(rho_inc, 6), "rho_eE_A": mp.nstr(rho_E, 6)}
out["mean_e_MeV_per_nucleon"] = {arm: mp.nstr(mean(e[arm]), 6) for arm in ("E", "LE")}
out["mean_increment_by_A"] = {}
for a in range(2, 21):
    v = [x for x, k in zip(inc, keys) if k[0] + k[1] == a]
    if v: out["mean_increment_by_A"][a] = mp.nstr(mean(v), 6)
# T3 Wigner
W = {"E": {}, "LE": {}}
for a in range(4, 21, 2):
    c = (a // 2, a // 2); nb = [(a // 2 - 1, a // 2 + 1), (a // 2 + 1, a // 2 - 1)]
    if c in rows and all(x in rows for x in nb):
        for arm in ("E", "LE"):
            ee = lambda k: (TAB[arm][k] - TAB["AME"][k]) / a
            W[arm][a] = ee(c) - mean([ee(x) for x in nb])
out["T3"] = {arm: {str(a): mp.nstr(v, 6) for a, v in W[arm].items()} for arm in W}
out["T3_mean"] = {arm: mp.nstr(mean(list(W[arm].values())), 6) if W[arm] else None for arm in W}
# verdict
p0 = out["T0"]["holds"]
if p0 and G["LE"] >= 2 and G["LE"] > G["E"]: v = "shell effect"
elif p0 and G["LE"] < 2 and abs(rho_inc) >= mp.mpf("0.6"): v = "not a shell effect (smooth finite-size band)"
else: v = "undecided"
out["predictions"] = {"P0": p0, "P1 G(LE)<2": bool(G["LE"] < 2), "P2 |rho_inc|>=0.6": bool(abs(rho_inc) >= mp.mpf("0.6")),
                      "P3 mean W(LE)<0": bool(W["LE"] and mean(list(W["LE"].values())) < 0)}
out["verdict"] = v
json.dump(q0_stamped(out, "proton"), open(os.path.join(H, "light-band-shell.witness.json"), "w"), indent=1, default=_mpf_strict_json_default)
for k, val in out.items():
    if k != "T1_points": print(k, val)
