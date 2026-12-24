#!/usr/bin/env python3
"""Six-port cell budget (W6) on top of the TF edge rule (PREREGISTRATION.md). Scope (a); nothing wired."""
import importlib.util, json, sys
from pathlib import Path
HERE = Path(__file__).resolve().parent
spec = importlib.util.spec_from_file_location("elc", HERE.parent / "edge_link_closure" / "edge_link_closure_probe.py")
P = importlib.util.module_from_spec(spec); spec.loader.exec_module(P)
mp = P.mp; ev = P.ev
from qou_substrate.witness import WitnessBuilder, _mpf_strict_json_default
VARS = [("TF", "TF", 3), ("TF6", "TF", 6), ("S06", "S0", 6)]
c6 = {}
def caps6(a):
    if a not in c6:
        comp = P.prep(a); deg = [0] * a
        for u, v, _c in comp["edge_caps"]: deg[u] += 1; deg[v] += 1
        cv = [min(mp.mpf(1), mp.mpf(6) / max(1, d)) for d in deg]
        root = lambda idx: mp.fprod(cv[i] for i in idx) ** (mp.mpf(1) / len(idx))
        c6[a] = {"tri": [root(t[:3]) for t in comp["tri_caps"]], "tet": [root(t[:4]) for t in comp["tet_caps"]],
                 "hinge": [root((h[0], h[1])) for h in comp["hinge_caps"]]}
    return c6[a]
def strong(z, n, evar, ports):
    a = z + n; comp = P.prep(a)
    pp, npf = comp["p_pref"], comp["n_pref"]
    is_p = [False] * a
    for idx in (pp[:z] if z <= len(pp) else pp + npf[: z - len(pp)]): is_p[idx] = True
    b_like = ev.b_pair_mev * ev.w_like_ratio
    e = mp.fsum(P.share(evar, *c_) * (ev.b_pair_mev if is_p[u] != is_p[v] else b_like) for c_, (u, v, _c) in zip(comp["cls"], comp["edge_caps"]))
    if ports == 3:
        tri = [t[3] for t in comp["tri_caps"]]; tet = [t[4] for t in comp["tet_caps"]]; hin = [h[4] for h in comp["hinge_caps"]]
    else:
        C = caps6(a); tri, tet, hin = C["tri"], C["tet"], C["hinge"]
    wf, wt = ev.b_pair_mev * ev.rho_q1, ev.b_pair_mev * ev.rho_q1 ** 2
    cells = (wf * mp.fsum(c for (i, j, k, _), c in zip(comp["tri_caps"], tri) if (is_p[i] + is_p[j] + is_p[k]) in (1, 2))
             + wt * mp.fsum(c for (i, j, k, m, _), c in zip(comp["tet_caps"], tet) if is_p[i] + is_p[j] + is_p[k] + is_p[m] == 2)
             + ev.w_hinge * mp.fsum(c for (_u, _v, t1, t2, _), c in zip(comp["hinge_caps"], hin) if sum(is_p[x] for x in t1) == 2 and sum(is_p[x] for x in t2) == 2))
    return e + cells
def Bfull(z, n, evar, ports):
    pre = strong(z, n, evar, ports) - mp.mpf(P.coulomb_energy_mev(z, z + n))
    return pre + P.shell.delta_b(z, n, pre)
if __name__ == "__main__":
    ame_d = {}
    for e in P.ame:
        if e.get("binding_energy_total_keV"): ame_d[(int(e["Z"]), int(e["N"]))] = mp.mpf(str(e["binding_energy_total_keV"])) / 1000
    nuclei = [(int(e["Z"]), int(e["N"])) for e in P.ame
              if int(e["Z"]) + int(e["N"]) >= 2 and not e.get("binding_energy_per_A_estimated")
              and e.get("binding_energy_per_A_keV") is not None and e.get("binding_energy_total_keV")
              and mp.mpf(str(e["binding_energy_total_keV"])) > 0]
    B = {}
    for i, x in enumerate(sorted(nuclei, key=lambda x: -(x[0] + x[1]))):
        B[x] = [Bfull(x[0], x[1], ev_, p_) for _n, ev_, p_ in VARS]
        if i % 400 == 0: print("progress", i, len(nuclei), flush=True)
    bands = {"A<=20": lambda a: a <= 20, "21-59": lambda a: 21 <= a <= 59, "A>=60": lambda a: a >= 60}
    out = {}
    for vi, (name, _e, _p) in enumerate(VARS):
        row = {}; errs = {x: (B[x][vi] - ame_d[x]) / ame_d[x] for x in nuclei}
        row["mean_pct"] = mp.nstr(100 * mp.fsum(abs(e) for e in errs.values()) / len(errs), 6)
        row["weighted_pct"] = mp.nstr(100 * mp.fsum(abs(B[x][vi] - ame_d[x]) for x in nuclei) / mp.fsum(ame_d[x] for x in nuclei), 6)
        row["mean_signed_MeV"] = mp.nstr(mp.fsum(B[x][vi] - ame_d[x] for x in nuclei) / len(nuclei), 6)
        for bn, f in bands.items():
            sel = [abs(errs[x]) for x in nuclei if f(x[0] + x[1])]; row["mean_pct_" + bn] = mp.nstr(100 * mp.fsum(sel) / len(sel), 6)
        row["err_4He_pct"] = mp.nstr(100 * errs[(2, 2)], 5)
        for k in (2, 3, 4, 5):
            row["D_%d" % (4 * k)] = [mp.nstr(B[(2 * k, 2 * k)][vi] - k * B[(2, 2)][vi], 5), mp.nstr(ame_d[(2 * k, 2 * k)] - k * ame_d[(2, 2)], 5)]
        rows = []; ys = []
        for (z, n) in nuclei:
            a = mp.mpf(z + n)
            rows.append([a, a ** (mp.mpf(2) / 3), mp.mpf((n - z) ** 2) / a, mp.mpf(z * (z - 1)) / a ** (mp.mpf(1) / 3)]); ys.append(ame_d[(z, n)] - B[(z, n)][vi])
        cf = P.lsq(rows, ys)
        row["residual_projection_MeV"] = {"vol": mp.nstr(cf[0], 5), "surf": mp.nstr(cf[1], 5), "asym": mp.nstr(cf[2], 5), "coul": mp.nstr(cf[3], 5)}
        out[name] = row; print(name, json.dumps(row, default=_mpf_strict_json_default), flush=True)
    wb = WitnessBuilder("edge-link-closure-w6", engine="mpmath", output_dir=HERE)
    wb.add_assertion("zD", computed=mp.nstr(P.ZD, 4), expected="0.6127", source="z_D = q^3/(q^2+1), proton pin")
    print(wb.save({"q0Anchor": "proton", "q0AnchorReason": "evaluator proton pin", "weight_family": "markov_y_lambda_convention_D",
                   "description": "PROBE scope (a): six-port cell budget on top of TF edge rule; nothing wired.", "results": out}))
