#!/usr/bin/env python3
"""Edge share keyed to the closure of the edge link (PREREGISTRATION.md, qou#12610). Scope (a); nothing wired."""
from qou_substrate.witness import _mpf_strict_json_default
import json, sys
from collections import defaultdict, Counter
from pathlib import Path
import mpmath as mp
HERE = Path(__file__).resolve().parent
COMP = HERE.parents[1]
sys.path[:0] = [str(COMP), str(COMP / "substrate")]
from qou_substrate.precision import set_compute_dps
set_compute_dps()
from qou_substrate.constants import q_at
from mass_table_comprehensive import borromean_mass_prediction, M_E_MEV
from tetrahedral_3d_simplicial_binding import TetrahedralSimplicialEvaluator as T, build_fcc_shell_ordering
from coulomb_energy import coulomb_energy_mev
from nuclear_shell_term import ShellTerm
from qou_substrate.witness import WitnessBuilder

q = q_at(30); nuc = borromean_mass_prediction(q, 1, 0)
ev = T(q, mp.mpf(str(M_E_MEV)), nuc["m_p_pred_MeV"], max_a=430)
shell = ShellTerm(nuc["m_p_pred_MeV"], q)
ame = json.loads((COMP / "data" / "ame2020.json").read_text())["entries"]
PTS = build_fcc_shell_ordering(430)
half = mp.mpf(1) / 2
ZD = q ** 3 / (q ** 2 + 1)
TH_T = mp.acos(mp.mpf(1) / 3); TH_O = mp.pi - TH_T
VARS = ["S0", "L1", "TB", "TF"]
cache = {}
def prep(a):
    if a not in cache:
        comp = ev.complex_for_a(a)
        pts = PTS[:a]; S = set(pts)
        nt = defaultdict(int)
        for t in comp["tet_caps"]:
            i, j, k, m = t[:4]
            for x, y in ((i, j), (i, k), (i, m), (j, k), (j, m), (k, m)): nt[(min(x, y), max(x, y))] += 1
        cls = []
        for u, v, _c in comp["edge_caps"]:
            pu, pv = pts[u], pts[v]
            d = [pv[i] - pu[i] for i in range(3)]
            o = 0
            for ax in range(3):
                if d[ax] == 0: continue
                c = list(pu); c[ax] += d[ax]
                six = [tuple(c[i] + (s if i == b else 0) for i in range(3)) for b in range(3) for s in (1, -1)]
                o += all(p in S for p in six)
            cls.append((nt[(min(u, v), max(u, v))], o))
        comp["cls"] = cls
        cache[a] = comp
    return cache[a]
def share(var, te, oe):
    if var == "S0": return half
    if var == "L1": return ZD if te <= 1 else half
    if var == "TB": return half if (te == 2 and oe == 2) else ZD
    phi = (te * TH_T + oe * TH_O) / (2 * mp.pi)
    return ZD ** (1 - phi) * half ** phi
def strong(z, n, var):
    a = z + n; comp = prep(a)
    pp, npf = comp["p_pref"], comp["n_pref"]
    is_p = [False] * a
    for idx in (pp[:z] if z <= len(pp) else pp + npf[: z - len(pp)]): is_p[idx] = True
    b_like = ev.b_pair_mev * ev.w_like_ratio
    e = mp.fsum(share(var, *c_) * (ev.b_pair_mev if is_p[u] != is_p[v] else b_like) for c_, (u, v, _c) in zip(comp["cls"], comp["edge_caps"]))
    wf, wt = ev.b_pair_mev * ev.rho_q1, ev.b_pair_mev * ev.rho_q1 ** 2
    cells = (wf * mp.fsum(c for i, j, k, c in comp["tri_caps"] if (is_p[i] + is_p[j] + is_p[k]) in (1, 2))
             + wt * mp.fsum(c for i, j, k, m, c in comp["tet_caps"] if is_p[i] + is_p[j] + is_p[k] + is_p[m] == 2)
             + ev.w_hinge * mp.fsum(c for _u, _v, t1, t2, c in comp["hinge_caps"] if sum(is_p[x] for x in t1) == 2 and sum(is_p[x] for x in t2) == 2))
    return e + cells
def Bfull(z, n, var):
    pre = strong(z, n, var) - mp.mpf(coulomb_energy_mev(z, z + n))
    return pre + shell.delta_b(z, n, pre)
def job(args):
    z, n = args
    return (z, n, [Bfull(z, n, v) for v in VARS])
def lsq(rows, ys):
    k = len(rows[0])
    M = mp.matrix(k, k); b = mp.matrix(k, 1)
    for r, y in zip(rows, ys):
        for i in range(k):
            b[i] += r[i] * y
            for j in range(k): M[i, j] += r[i] * r[j]
    return mp.lu_solve(M, b)
if __name__ == "__main__":
    out = {"classes": {}, "scores": {}}
    for a in (4, 8, 16, 40, 56, 208):
        c = Counter((te, oe) for te, oe in prep(a)["cls"])
        out["classes"][str(a)] = {f"t{te}o{oe}": n for (te, oe), n in sorted(c.items())}
        print("classes", a, out["classes"][str(a)], flush=True)
    ame_d = {}
    for e in ame:
        if e.get("binding_energy_total_keV"): ame_d[(int(e["Z"]), int(e["N"]))] = mp.mpf(str(e["binding_energy_total_keV"])) / 1000
    nuclei = [(int(e["Z"]), int(e["N"])) for e in ame
              if int(e["Z"]) + int(e["N"]) >= 2 and not e.get("binding_energy_per_A_estimated")
              and e.get("binding_energy_per_A_keV") is not None and e.get("binding_energy_total_keV")
              and mp.mpf(str(e["binding_energy_total_keV"])) > 0]
    for a in sorted({z + n for z, n in nuclei}): prep(a)
    work = sorted(nuclei, key=lambda x: -(x[0] + x[1]))
    res = []
    for i, x in enumerate(work):  # serial: a forked Pool deadlocks after python-flint starts its threads
        res.append(job(x))
        if i % 200 == 0: print("progress", i, len(work), flush=True)
    B = {(z, n): bs for z, n, bs in res}
    bands = {"A<=20": lambda a: a <= 20, "21-59": lambda a: 21 <= a <= 59, "A>=60": lambda a: a >= 60}
    for vi, v in enumerate(VARS):
        row = {}
        errs = {x: (B[x][vi] - ame_d[x]) / ame_d[x] for x in nuclei}
        row["N"] = len(nuclei)
        row["mean_pct"] = mp.nstr(100 * mp.fsum(abs(e) for e in errs.values()) / len(errs), 6)
        row["weighted_pct"] = mp.nstr(100 * mp.fsum(abs(B[x][vi] - ame_d[x]) for x in nuclei) / mp.fsum(ame_d[x] for x in nuclei), 6)
        row["mean_signed_MeV"] = mp.nstr(mp.fsum(B[x][vi] - ame_d[x] for x in nuclei) / len(nuclei), 6)
        for bn, f in bands.items():
            sel = [abs(errs[x]) for x in nuclei if f(x[0] + x[1])]
            row["mean_pct_" + bn] = mp.nstr(100 * mp.fsum(sel) / len(sel), 6)
        h = B[(2, 2)][vi] - ame_d[(2, 2)]
        row["err_4He_pct"] = mp.nstr(100 * h / ame_d[(2, 2)], 5)
        for k in (2, 3, 4, 5):
            if (2 * k, 2 * k) not in B: continue
            D = B[(2 * k, 2 * k)][vi] - k * B[(2, 2)][vi]; Da = ame_d[(2 * k, 2 * k)] - k * ame_d[(2, 2)]
            row["D_%d" % (4 * k)] = [mp.nstr(D, 5), mp.nstr(Da, 5)]
        rows = []; ys = []
        for (z, n) in nuclei:
            a = mp.mpf(z + n)
            rows.append([a, a ** (mp.mpf(2) / 3), mp.mpf((n - z) ** 2) / a, mp.mpf(z * (z - 1)) / a ** (mp.mpf(1) / 3)])
            ys.append(ame_d[(z, n)] - B[(z, n)][vi])
        cf = lsq(rows, ys)
        row["residual_projection_MeV"] = {"vol": mp.nstr(cf[0], 5), "surf": mp.nstr(cf[1], 5), "asym": mp.nstr(cf[2], 5), "coul": mp.nstr(cf[3], 5)}
        out["scores"][v] = row
        print(v, json.dumps(row, default=_mpf_strict_json_default), flush=True)
    wb = WitnessBuilder("edge-link-closure", engine="mpmath", output_dir=HERE)
    wb.add_assertion("zD", computed=mp.nstr(ZD, 4), expected="0.6127", source="z_D = q^3/(q^2+1), proton pin")
    print(wb.save({"q0Anchor": "proton", "q0AnchorReason": "evaluator proton pin", "weight_family": "markov_y_lambda_convention_D",
                   "description": "PROBE scope (a): edge share keyed to edge-link closure (TV boundary class); corpus coulomb_energy_mev; nothing wired.",
                   "results": out}))
