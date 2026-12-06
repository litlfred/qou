"""q-deformation audit of binding coefficients (see PREREGISTRATION.md). mpmath only; nothing wired."""
import sys, json, os, statistics
from qou_substrate.precision import set_compute_dps  # noqa: E402
HERE = os.path.dirname(os.path.abspath(__file__))
COMP = os.path.normpath(os.path.join(HERE, "..", ".."))
for p in (COMP, os.path.join(COMP, "substrate"), os.path.join(COMP, "..", "tools", "qou-substrate", "python")):
    sys.path.insert(0, p)
import mpmath as mp
set_compute_dps(50)
from q_parameter import q_at
from codata_constants import M_E_MEV
from coulomb_energy import coulomb_energy_mev, R0_FM, HBAR_C_MEV_FM

q = q_at(50)
def qn(x):  # [x]_q, x may be half-integer
    return (q ** x - q ** (-x)) / (q - 1 / q)
MT = os.path.join(COMP, "mass-table-comprehensive.witness.json")
summ = json.load(open(MT))["data"]["summary"]
ame = {}
for e in json.load(open(os.path.join(COMP, "data", "ame2020.json")), parse_float=str)["entries"]:
    if e.get("binding_energy_total_keV") is not None and not e.get("binding_energy_per_A_estimated"):
        ame[(int(e["Z"]), int(e["N"]))] = mp.mpf(str(e["binding_energy_total_keV"])) / 1000
out = {"q0": mp.nstr(q, 20)}
BANDS = [("A5-16", 5, 16), ("A17-40", 17, 40), ("A41-80", 41, 80), ("A81-120", 81, 120)]

# ---- TC ----
def pairs(kind, Z):
    if kind == "TC0": return mp.mpf(Z * (Z - 1))
    if kind == "TC1": return qn(Z) * qn(Z - 1)
    if kind == "TC2": return qn(Z) * qn(Z - 1) * 2 / qn(2)
def EC(kind, Z, A):
    if Z < 2: return mp.mpf(0)
    return mp.mpf(coulomb_energy_mev(Z, A)) / (Z * (Z - 1)) * pairs(kind, Z)
mir = []
for (Zl, Nl), Bl in sorted(ame.items()):
    A = Zl + Nl
    if Nl == Zl + 1 and A % 2 == 1 and 5 <= A <= 120 and (Zl + 1, Zl) in ame:
        mir.append((Zl, A, Bl - ame[(Zl + 1, Zl)]))
tc = {"n_pairs": len(mir)}
for kind in ("TC0", "TC1", "TC2"):
    res = {}
    for name, lo, hi in BANDS:
        sub = [(Zl, A, d) for Zl, A, d in mir if lo <= A <= hi]
        if not sub: continue
        ratios = [(EC(kind, Zl + 1, A) - EC(kind, Zl, A)) / d for Zl, A, d in sub]
        res[name] = dict(n=len(sub), median_ratio=mp.nstr(mp.mpf(statistics.median([float(r) for r in ratios])), 5),
                         mean_abs_err=mp.nstr(mp.fsum(abs(r - 1) for r in ratios) / len(ratios), 5))
    tc[kind] = res
out["TC_mirror_displacement"] = tc
out["TC_qnumbers"] = {f"[{n}]_q/{n}": mp.nstr(qn(n) / n, 6) for n in (2, 8, 20, 50, 82)}

# ---- TA ----
m_n = (mp.mpf(summ["m_p_pred_MeV"]) + mp.mpf(summ["m_n_pred_MeV"])) / 2
r0 = (mp.mpf(3) / (4 * mp.pi * mp.sqrt(2))) ** (mp.mpf(1) / 3) * mp.mpf(3) / 2 * R0_FM
eps_f = (9 * mp.pi / 8) ** (mp.mpf(2) / 3) * HBAR_C_MEV_FM ** 2 / (2 * m_n * r0 ** 2)
a_kin = eps_f / 3
def cas(kind, T):
    return {"TA0": T * T, "TA1": T * (T + 1), "TA2": qn(T) * qn(T + 1), "TA3": qn(T) ** 2}[kind]
def ladder(kind, N, Z):
    return a_kin * 4 * cas(kind, mp.mpf(abs(N - Z)) / 2) / (N + Z)
BANDS_A = [("A17-56", 17, 56), ("A57-150", 57, 150), ("A151-300", 151, 300)]
ta = {"a_kin_MeV": mp.nstr(a_kin, 8)}
curv = {k: {b[0]: [] for b in BANDS_A} for k in ("AME", "TA0", "TA1", "TA2", "TA3")}
for (Z, N), B in ame.items():
    A = Z + N
    if N - Z < 4 or (Z, N - 2) not in ame or (Z, N + 2) not in ame: continue
    for name, lo, hi in BANDS_A:
        if lo <= A <= hi:
            curv["AME"][name].append((ame[(Z, N + 2)] - 2 * B + ame[(Z, N - 2)]) / 4)
            for k in ("TA0", "TA1", "TA2", "TA3"):  # the term is SUBTRACTED from binding: B_pred = base - ladder
                curv[k][name].append(-(ladder(k, N + 2, Z) - 2 * ladder(k, N, Z) + ladder(k, N - 2, Z)) / 4)
ta["mean_fixedZ_d2B_dN2"] = {k: {b: mp.nstr(mp.fsum(v) / len(v), 5) for b, v in d.items() if v} for k, d in curv.items()}
ta["n_chains"] = {b: len(v) for b, v in curv["AME"].items()}
ta["cited_production_without_ladder_PR11877"] = {"A17-56": -0.003, "A57-150": -0.122, "A151-300": -0.001}
out["TA_asymmetry_curvature"] = ta

# ---- TP ----
z = q ** 3 / (q ** 2 + 1)
mu_plus = (z + 1 / q) / (q + 1 / q)
f = q ** 2 * (q ** 2 - 1) / (q ** 4 + 1)
U1 = mp.mpf(str(M_E_MEV)) / f
P = -U1 * mp.log(mu_plus)
def stag(Bf, Z, N):
    return (-1) ** N * (Bf(Z, N + 1) - 2 * Bf(Z, N) + Bf(Z, N - 1)) / 2
mdl = lambda Z, N: P * (N // 2 + Z // 2)
tp = {"P_MeV": mp.nstr(P, 8), "U1_MeV": mp.nstr(U1, 8), "mu_plus": mp.nstr(mu_plus, 8),
      "pair_weight_q": mp.nstr(q ** 2 / (q ** 2 + 1) ** 2, 8), "pair_weight_classical": 0.25,
      "pair_weight_ratio": mp.nstr(4 * q ** 2 / (q ** 2 + 1) ** 2, 8),
      "classical_limit": "U1 = m_e/f with f(q=1) = 0: the pair scale has no q=1 limit"}
bands = {}
for (Z, N), B in ame.items():
    A = Z + N
    if A < 17 or A > 300 or (Z, N + 1) not in ame or (Z, N - 1) not in ame: continue
    key = "A17-56" if A <= 56 else ("A57-150" if A <= 150 else "A151-300")
    bands.setdefault(key, []).append(stag(lambda a, b: ame[(a, b)], Z, N))
tp["AME_delta3_mean_MeV"] = {k: mp.nstr(mp.fsum(v) / len(v), 5) for k, v in bands.items()}
tp["model_P_delta3_MeV"] = mp.nstr(stag(lambda a, b: mdl(a, b), 20, 20), 6)
out["TP_pairing"] = tp

# ---- TS ----
if "--skip-ts" not in sys.argv:
    from tetrahedral_3d_simplicial_binding import TetrahedralSimplicialEvaluator
    ev = TetrahedralSimplicialEvaluator(q, mp.mpf(str(M_E_MEV)), mp.mpf(summ["m_p_pred_MeV"]), max_a=64)
    shares = {"TS0_half": mp.mpf(1) / 2, "TS1_zD": z, "TS2_inv_q2": 1 / qn(2)}
    errs = {k: {} for k in shares}
    for (Z, N), B in sorted(ame.items()):
        A = Z + N
        if 2 <= A <= 60 and Z >= 1 and N >= 1:
            C = mp.mpf(coulomb_energy_mev(Z, A))
            for k, s in shares.items():
                errs[k][(Z, N)] = (ev.strong_contact_budget_mev(Z, N, s) - C - B) / B
    ts = {"shares": {k: mp.nstr(s, 8) for k, s in shares.items()}}
    for k in shares:
        e = errs[k]
        ts[k] = dict(n=len(e), mean_abs=mp.nstr(mp.fsum(abs(v) for v in e.values()) / len(e), 5),
                     median_abs=mp.nstr(mp.mpf(statistics.median([float(abs(v)) for v in e.values()])), 5),
                     signed_light={nm: mp.nstr(v, 5) for nm, v in
                                   (("2H", e[(1, 1)]), ("3H", e[(1, 2)]), ("3He", e[(2, 1)]), ("4He", e[(2, 2)]))})
    out["TS_edge_share"] = ts
print(json.dumps(out, indent=1, default=str))
json.dump(out, open(os.path.join(HERE, "q-deformation-audit.out.json"), "w"), indent=1, default=str)
