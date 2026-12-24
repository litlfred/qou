#!/usr/bin/env python3
"""Bridge share from vertex cell multiplicity (PREREGISTRATION.md). Scope (a); nothing wired."""
from qou_substrate.witness import _mpf_strict_json_default
import json, sys
from collections import defaultdict
from multiprocessing import Pool
from pathlib import Path
import mpmath as mp
HERE = Path(__file__).resolve().parent
COMP = HERE.parents[1]
sys.path[:0] = [str(COMP), str(COMP / "substrate")]
from qou_substrate.precision import set_compute_dps
set_compute_dps()
from qou_substrate.constants import q_at
from mass_table_comprehensive import borromean_mass_prediction, M_E_MEV
from tetrahedral_3d_simplicial_binding import TetrahedralSimplicialEvaluator as T
from coulomb_energy import coulomb_energy_mev
from nuclear_shell_term import ShellTerm
from qou_substrate.witness import WitnessBuilder

q = q_at(30); nuc = borromean_mass_prediction(q, 1, 0)
ev = T(q, mp.mpf(str(M_E_MEV)), nuc["m_p_pred_MeV"], max_a=430)
shell = ShellTerm(nuc["m_p_pred_MeV"], q)
ame = json.loads((COMP / "data" / "ame2020.json").read_text())["entries"]
half = mp.mpf(1) / 2
ZD = q ** 3 / (q ** 2 + 1)
VARS = ["S0", "L", "L1", "R4b", "R4"]
cache = {}
def prep(a):
    if a not in cache: cache[a] = ev.complex_for_a(a)
    return cache[a]
def classes(comp):
    """per edge: (t_e, t_u, t_v)"""
    nt = defaultdict(int); tv = defaultdict(int)
    for t in comp["tet_caps"]:
        i, j, k, m = t[:4]
        for x in (i, j, k, m): tv[x] += 1
        for a_, b_ in ((i, j), (i, k), (i, m), (j, k), (j, m), (k, m)): nt[(min(a_, b_), max(a_, b_))] += 1
    return [(nt[(min(u, v), max(u, v))], tv[u], tv[v]) for u, v, _c in comp["edge_caps"]]
def share(var, te, tu, tv):
    if var == "S0": return half
    if var == "L": return ZD if te == 0 else half
    if var == "L1": return ZD if te <= 1 else half
    if te == 0:
        return ZD ** 2 if (tu == 1 and tv == 1) else ZD
    if var == "R4" and te == 1: return ZD
    return half
def strong(z, n, var):
    a = z + n; comp = prep(a)
    pp, npf = comp["p_pref"], comp["n_pref"]
    is_p = [False] * a
    for idx in (pp[:z] if z <= len(pp) else pp + npf[: z - len(pp)]): is_p[idx] = True
    b_like = ev.b_pair_mev * ev.w_like_ratio
    cl = classes(comp)
    e = mp.fsum(share(var, *c_) * (ev.b_pair_mev if is_p[u] != is_p[v] else b_like) for c_, (u, v, _c) in zip(cl, comp["edge_caps"]))
    wf, wt = ev.b_pair_mev * ev.rho_q1, ev.b_pair_mev * ev.rho_q1 ** 2
    cells = (wf * mp.fsum(c for i, j, k, c in comp["tri_caps"] if (is_p[i] + is_p[j] + is_p[k]) in (1, 2))
             + wt * mp.fsum(c for i, j, k, m, c in comp["tet_caps"] if is_p[i] + is_p[j] + is_p[k] + is_p[m] == 2)
             + ev.w_hinge * mp.fsum(c for _u, _v, t1, t2, c in comp["hinge_caps"] if sum(is_p[x] for x in t1) == 2 and sum(is_p[x] for x in t2) == 2))
    return e + cells
def Bfull(z, n, var):
    pre = strong(z, n, var) - mp.mpf(coulomb_energy_mev(z, z + n))
    return pre + shell.delta_b(z, n, pre)
ALPHA = {(2 * k, 2 * k) for k in (1, 2, 3, 4, 5)}
def job(args):
    z, n = args
    return (z, n, [Bfull(z, n, v) if ((z, n) in ALPHA or v != "S0") else None for v in VARS])
if __name__ == "__main__":
    out = {"classes": {}, "alpha": {}, "table": {}}
    for a in (4, 8, 12, 16, 20, 28, 40, 80, 208):
        cl = classes(prep(a)); c = defaultdict(int)
        for te, tu, tv in cl:
            k = "bridge(te0,tu=tv=1)" if (te == 0 and tu == 1 and tv == 1) else ("lone/surface(te0)" if te == 0 else f"te{min(te,2)}")
            c[k] += 1
        out["classes"][str(a)] = {"edges": len(cl), **dict(c)}
        print(a, out["classes"][str(a)], flush=True)
    ame_d = {}
    for e in ame:
        if e.get("binding_energy_total_keV"): ame_d[(int(e["Z"]), int(e["N"]))] = mp.mpf(str(e["binding_energy_total_keV"])) / 1000
    nuclei = [(int(e["Z"]), int(e["N"])) for e in ame
              if int(e["Z"]) + int(e["N"]) >= 2 and not e.get("binding_energy_per_A_estimated")
              and e.get("binding_energy_per_A_keV") is not None and e.get("binding_energy_total_keV")
              and mp.mpf(str(e["binding_energy_total_keV"])) > 0]
    need = [(2 * k, 2 * k) for k in (2, 3, 4, 5)]
    rest = [x for x in nuclei if x not in need]
    for a in sorted({z + n for z, n in nuclei}): prep(a)  # populate before fork
    rest.sort(key=lambda x: -(x[0] + x[1]))
    res = []
    with Pool(4) as p:
        for i, r in enumerate(p.imap_unordered(job, need + rest, chunksize=4)):
            res.append(r)
            if i % 100 == 0: print("progress", i, len(nuclei), flush=True)
    B = {(z, n): bs for z, n, bs in res}
    for vi, v in enumerate(VARS):
        h = B[(2, 2)][vi] - ame_d[(2, 2)]
        row = {"err_4He_MeV": mp.nstr(h, 5), "err_4He_pct": mp.nstr(100 * h / ame_d[(2, 2)], 5)}
        for k in (2, 3, 4, 5):
            Bn = B[(2 * k, 2 * k)][vi]; en = Bn - ame_d[(2 * k, 2 * k)]
            D = Bn - k * B[(2, 2)][vi]; Da = ame_d[(2 * k, 2 * k)] - k * ame_d[(2, 2)]
            row[str(4 * k)] = {"D": mp.nstr(D, 5), "D_AME": mp.nstr(Da, 5), "err_n_alpha": mp.nstr(en, 5),
                               "identity_err_minus_n_err4He": mp.nstr(en - k * h, 5)}
        if v == "S0":
            print("S0 table skipped (alpha rows only; table value 4.56 % from the committed cell probe)", flush=True); out["alpha"][v] = row; continue
        errs = [abs(B[x][vi] - ame_d[x]) / ame_d[x] for x in nuclei]
        row["N"] = len(errs)
        row["mean_pct"] = mp.nstr(100 * mp.fsum(errs) / len(errs), 6)
        row["weighted_pct"] = mp.nstr(100 * mp.fsum(abs(B[x][vi] - ame_d[x]) for x in nuclei) / mp.fsum(ame_d[x] for x in nuclei), 6)
        out["alpha"][v] = row
        print(v, json.dumps(row, default=_mpf_strict_json_default), flush=True)
    wb = WitnessBuilder("bridge-cell-property", engine="mpmath", output_dir=HERE)
    wb.add_assertion("zD", computed=mp.nstr(ZD, 4), expected="0.6127", source="z_D = q^3/(q^2+1), proton pin")
    print(wb.save({"q0Anchor": "proton", "q0AnchorReason": "evaluator proton pin", "weight_family": "markov_y_lambda_convention_D",
                   "description": "PROBE scope (a): bridge share from vertex cell multiplicity; corpus coulomb_energy_mev; nothing wired.",
                   "results": out}))
