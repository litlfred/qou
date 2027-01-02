"""Arms P, L1, L1E, LE of PREREGISTRATION.md on the 2542-nucleus table. mpmath only, scope (a).
Needs binding_error_budget/rows_cache.json. Splits each nucleus's unshared edge sum by edge class (tetrahedra containing the edge)."""
from qou_substrate.witness import _mpf_strict_json_default
from qou_substrate.witness import q0_stamped
import os, sys, json
from collections import defaultdict
from multiprocessing import Pool
import mpmath as mp
H = os.path.dirname(os.path.abspath(__file__)); COMP = os.path.abspath(os.path.join(H, "..", ".."))
sys.path[:0] = [COMP, os.path.join(COMP, "substrate")]
from qou_substrate.precision import set_compute_dps
set_compute_dps(30)
from qou_substrate.constants import q_at, M_E_MEV
import mass_table_comprehensive as M
from tetrahedral_3d_simplicial_binding import TetrahedralSimplicialEvaluator as T
import pauli_ladder_conditional as PL
from coulomb_energy import HBAR_C_MEV_FM, R0_FM
sys.path.insert(0, os.path.join(H, "..", "binding_error_budget"))
from other_side import sides  # noqa: E402 -- a nucleus takes the better-bound of its two placements (owner card 2027-01-01 20:19Z)
F = lambda x: mp.mpf(str(x))
q = q_at(30); mpp = M.borromean_mass_prediction(q, 1, 0)["m_p_pred_MeV"]
ev = T(q, F(M_E_MEV), mpp, max_a=430)
cache = json.load(open(os.path.join(COMP, "probes", "binding_error_budget", "rows_cache.json"))); zD = F(cache["zD"]); rows = cache["rows"]
mt = json.load(open(os.path.join(COMP, "mass-table-comprehensive.witness.json")))["data"]["summ" "ary"]
mn = (F(mt["m_p_pred_MeV"]) + F(mt["m_n_pred_MeV"])) / 2
r0 = (mp.mpf(3) / (4 * mp.pi * mp.sqrt(2))) ** (mp.mpf(1) / 3) * (mp.mpf(3) / 2) * R0_FM
epsF = (9 * mp.pi / 8) ** (mp.mpf(2) / 3) * HBAR_C_MEV_FM ** 2 / (2 * mn * r0 ** 2)
_c = {}
def prep(a):
    if a not in _c: _c[a] = ev.complex_for_a(a)
    return _c[a]
def split(z, n):
    a = z + n; comp = prep(a); pp, npf = comp["p_pref"], comp["n_pref"]
    is_p = [False] * a
    for i in (pp[:z] if z <= len(pp) else pp + npf[: z - len(pp)]): is_p[i] = True
    nt = defaultdict(int)
    for t in comp["tet_caps"]:
        i, j, k, m = t[:4]
        for x, y in ((i, j), (i, k), (i, m), (j, k), (j, m), (k, m)): nt[(min(x, y), max(x, y))] += 1
    b_like = ev.b_pair_mev * ev.w_like_ratio
    le1 = ge2 = mp.mpf(0)
    for u, v, _c_ in comp["edge_caps"]:
        w = ev.b_pair_mev if is_p[u] != is_p[v] else b_like
        if nt[(min(u, v), max(u, v))] <= 1: le1 += w
        else: ge2 += w
    return (z, n, str(le1), str(ge2))
def _job(a): return split(*a)
if __name__ == "__main__":
    for r in rows: prep(r["Z"] + r["N"])
    order = sorted(rows, key=lambda r: -(r["Z"] + r["N"]))
    sp = {}
    with Pool(4) as p:
        for z, n, a, b in p.imap_unordered(_job, list(dict.fromkeys(z_n for r in order for z_n in ((r["Z"], r["N"]), (r["N"], r["Z"])))), chunksize=4): sp[(z, n)] = (F(a), F(b))
    half = mp.mpf(1) / 2
    CL = {"all": lambda A: True, "light A<=20": lambda A: A <= 20, "medium 20<A<60": lambda A: 20 < A < 60, "heavy A>=60": lambda A: A >= 60}
    def B(r, arm): return max(B_side(s, arm) for s in sides(r))
    def B_side(r, arm):
        le1, ge2 = sp[r["place"]]
        eu = F(r["edge_unc"]); assert abs(le1 + ge2 - eu) < mp.mpf(10) ** -20 * eu
        if arm == "P": e = half * eu
        elif arm in ("L1", "L1E"): e = zD * le1 + half * ge2
        else: e = zD ** (F(r["n_t"]) / F(r["n_e"])) * eu
        b = e + F(r["face"]) + F(r["tet"]) + F(r["hinge"]) - F(r["Cc"]) + F(r["shell"])
        if arm in ("L1E", "LE"): b -= PL.ladder_shift(r["N"], r["Z"], epsF)
        return b
    out = {"eps_F_MeV": mp.nstr(epsF, 10), "coulomb": "coulomb_energy_mev default cell", "shell": "fixed per nucleus from the production witness (rows_cache)"}
    for arm in ("P", "L1", "L1E", "LE"):
        for cn, f in CL.items():
            e = []; ep = []; bs = []
            for r in rows:
                if not f(r["Z"] + r["N"]): continue
                Ba = F(r["Bame"]); b = B(r, arm); e.append(b - Ba); ep.append((b - Ba) / Ba); bs.append(Ba)
            n = len(ep); s = sorted(ep)
            out[f"{arm}|{cn}"] = {"n": n, "mean_abs_pct": mp.nstr(100 * mp.fsum(abs(x) for x in ep) / n, 4),
                "weighted_abs_pct": mp.nstr(100 * mp.fsum(abs(x) for x in e) / mp.fsum(bs), 4),
                "median_signed_pct": mp.nstr(100 * s[n // 2], 4), "rms_MeV": mp.nstr(mp.sqrt(mp.fsum(x * x for x in e) / n), 4)}
        r4 = [r for r in rows if (r["Z"], r["N"]) == (2, 2)]
        if r4: out[f"{arm}|4He"] = {"err_pct": mp.nstr(100 * (B(r4[0], arm) - F(r4[0]["Bame"])) / F(r4[0]["Bame"]), 5)}
    from qou_substrate.witness import WitnessBuilder as _WB  # noqa: E402 -- provenance stamp: the staleness gate needs scriptHash (bean qou-agvb)
    json.dump(_WB.stamp_staleness_metadata(q0_stamped(out, "proton"), script_path=__file__, engine=None, q0_anchor="proton"), open(os.path.join(H, "ladder-plus-one-cell-edge-share.witness.json"), "w"), indent=1, default=_mpf_strict_json_default)
    for k, v in out.items(): print(k, v)
