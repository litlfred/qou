#!/usr/bin/env python3
"""Octahedral cells as the extensive strong term (PREREGISTRATION.md). Scope (a); nothing wired."""
import importlib.util, json, sys
from pathlib import Path
HERE = Path(__file__).resolve().parent
EL = HERE.parent / "edge_link_closure"
spec = importlib.util.spec_from_file_location("elc", EL / "edge_link_closure_probe.py")
P = importlib.util.module_from_spec(spec); spec.loader.exec_module(P)
mp, ev = P.mp, P.ev
sys.path.insert(0, str(HERE.parent / "one_density_three_radii"))
import one_density_probe as OD
from qou_substrate.precision import set_compute_dps
set_compute_dps()
from qou_substrate.witness import WitnessBuilder, _mpf_strict_json_default
W_OCT = {"OV": ev.b_pair_mev * ev.rho_q1 ** 4, "OV-any": ev.b_pair_mev * ev.rho_q1 ** 4, "O4": 4 * ev.b_pair_mev * ev.rho_q1 ** 2}
NAMES = ["TF", "OV", "OV-any", "O4"]
octs = {}
def octahedra(a):
    if a not in octs:
        comp = P.prep(a); pts = P.PTS[:a]; idx = {p: i for i, p in enumerate(pts)}
        deg = [0] * a
        for u, v, _c in comp["edge_caps"]: deg[u] += 1; deg[v] += 1
        cap = [min(mp.mpf(1), mp.mpf(3) / max(1, d)) for d in deg]
        cents = set()
        for p in pts:
            for ax in range(3):
                for s in (1, -1):
                    c = list(p); c[ax] += s; cents.add(tuple(c))
        res = []
        for c in cents:
            six = [tuple(c[i] + (s if i == b else 0) for i in range(3)) for b in range(3) for s in (1, -1)]
            if all(x in idx for x in six):
                ids = [idx[x] for x in six]
                res.append((ids, mp.fprod(cap[i] for i in ids) ** (mp.mpf(1) / 6)))
        octs[a] = res
    return octs[a]
def isp(z, a):
    comp = P.prep(a); pp, npf = comp["p_pref"], comp["n_pref"]; s = [False] * a
    for i in (pp[:z] if z <= len(pp) else pp + npf[: z - len(pp)]): s[i] = True
    return s
def oct_term(z, n, var):
    if var == "TF": return mp.mpf(0)
    a = z + n; s = isp(z, a)
    sel = (lambda ids: True) if var == "OV-any" else (lambda ids: sum(s[i] for i in ids) == 3)
    return W_OCT[var] * mp.fsum(c for ids, c in octahedra(a) if sel(ids))
def B(z, n, var, coul):
    pre = P.strong(z, n, "TF") + oct_term(z, n, var) - coul
    set_compute_dps()
    return pre + P.shell.delta_b(z, n, pre)
def score(Bd, ame_d, nuclei, vi):
    row = {}; errs = {x: (Bd[x][vi] - ame_d[x]) / ame_d[x] for x in nuclei}
    row["mean_pct"] = mp.nstr(100 * mp.fsum(abs(e) for e in errs.values()) / len(errs), 6)
    row["weighted_pct"] = mp.nstr(100 * mp.fsum(abs(Bd[x][vi] - ame_d[x]) for x in nuclei) / mp.fsum(ame_d[x] for x in nuclei), 6)
    row["mean_signed_MeV"] = mp.nstr(mp.fsum(Bd[x][vi] - ame_d[x] for x in nuclei) / len(nuclei), 6)
    for bn, f in {"A<=20": lambda a: a <= 20, "21-59": lambda a: 21 <= a <= 59, "A>=60": lambda a: a >= 60}.items():
        sel = [abs(errs[x]) for x in nuclei if f(x[0] + x[1])]; row["mean_pct_" + bn] = mp.nstr(100 * mp.fsum(sel) / len(sel), 6)
    row["err_4He_pct"] = mp.nstr(100 * errs[(2, 2)], 5)
    rows = []; ys = []
    for (z, n) in nuclei:
        a = mp.mpf(z + n)
        rows.append([a, a ** (mp.mpf(2) / 3), mp.mpf((n - z) ** 2) / a, mp.mpf(z * (z - 1)) / a ** (mp.mpf(1) / 3)]); ys.append(ame_d[(z, n)] - Bd[(z, n)][vi])
    cf = P.lsq(rows, ys)
    row["residual_projection_MeV"] = {"vol": mp.nstr(cf[0], 5), "surf": mp.nstr(cf[1], 5), "asym": mp.nstr(cf[2], 5), "coul": mp.nstr(cf[3], 5)}
    return row
if __name__ == "__main__":
    out = {"w_oct": {k: mp.nstr(v, 6) for k, v in W_OCT.items()}, "oct_counts": {}, "production": {}, "one_density": {}}
    for a in (4, 8, 16, 40, 56, 208):
        out["oct_counts"][str(a)] = len(octahedra(a)); print("octahedra", a, out["oct_counts"][str(a)], flush=True)
    ame_d = {}
    for e in P.ame:
        if e.get("binding_energy_total_keV"): ame_d[(int(e["Z"]), int(e["N"]))] = mp.mpf(str(e["binding_energy_total_keV"])) / 1000
    nuclei = [(int(e["Z"]), int(e["N"])) for e in P.ame
              if int(e["Z"]) + int(e["N"]) >= 2 and not e.get("binding_energy_per_A_estimated")
              and e.get("binding_energy_per_A_keV") is not None and e.get("binding_energy_total_keV")
              and mp.mpf(str(e["binding_energy_total_keV"])) > 0]
    Bp, Bo = {}, {}
    for i, x in enumerate(sorted(nuclei, key=lambda x: -(x[0] + x[1]))):
        z, n = x
        cp = mp.mpf(P.coulomb_energy_mev(z, z + n)); co = mp.mpf(OD.coulomb_site_sum(z, z + n)); set_compute_dps()
        Bp[x] = [B(z, n, v, cp) for v in NAMES]; Bo[x] = [B(z, n, v, co) for v in NAMES]
        if i % 400 == 0: print("progress", i, len(nuclei), flush=True)
    for vi, name in enumerate(NAMES):
        out["production"][name] = score(Bp, ame_d, nuclei, vi); out["one_density"][name] = score(Bo, ame_d, nuclei, vi)
        print("production", name, json.dumps(out["production"][name], default=_mpf_strict_json_default), flush=True)
        print("one_density", name, json.dumps(out["one_density"][name], default=_mpf_strict_json_default), flush=True)
    wb = WitnessBuilder("octahedral-cells", engine="mpmath", output_dir=HERE)
    wb.add_assertion("no_octahedra_A4", computed=str(out["oct_counts"]["4"]), expected="0", source="K4 has no octahedron")
    print(wb.save({"q0Anchor": "proton", "q0AnchorReason": "evaluator proton pin", "weight_family": "markov_y_lambda_convention_D",
                   "description": "PROBE scope (a): octahedral cells as extensive strong term; nothing wired.", "results": out}))
