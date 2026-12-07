#!/usr/bin/env python3
"""TF with the cell-count closed fraction (PREREGISTRATION-count.md). Scope (a); nothing wired."""
import importlib.util, json
from pathlib import Path
HERE = Path(__file__).resolve().parent
spec = importlib.util.spec_from_file_location("elc", HERE / "edge_link_closure_probe.py")
P = importlib.util.module_from_spec(spec); spec.loader.exec_module(P)
mp, q, ZD = P.mp, P.q, P.ZD
from qou_substrate.witness import WitnessBuilder, _mpf_strict_json_default
ZB = 1 / (q * (q ** 2 + 1))            # mirror image of z_D (q -> 1/q)
G = 1 / (q + 1 / q)                    # sqrt(z_D * zbar_D) = 1/[2]_q
M = (ZD + ZB) / 2
def phi(te, oe): return (te * P.TH_T + oe * P.TH_O) / (2 * mp.pi)
def kf(te, oe): return mp.mpf(te + oe) / 4      # cell-count closed fraction
RULES = {"TF": lambda te, oe: ZD ** (1 - phi(te, oe)) * P.half ** phi(te, oe),
         "TF-C": lambda te, oe: ZD ** (1 - kf(te, oe)) * P.half ** kf(te, oe),
         "TF-CG": lambda te, oe: q ** (2 - 2 * kf(te, oe)) * G}
NAMES = list(RULES)
P.VARS = NAMES
P.share = lambda var, te, oe: RULES[var](te, oe)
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
        B[x] = P.job(x)[2]
        if i % 400 == 0: print("progress", i, len(nuclei), flush=True)
    bands = {"A<=20": lambda a: a <= 20, "21-59": lambda a: 21 <= a <= 59, "A>=60": lambda a: a >= 60}
    out = {"G": mp.nstr(G, 8), "M": mp.nstr(M, 8), "scores": {}}
    for vi, name in enumerate(NAMES):
        row = {}; errs = {x: (B[x][vi] - ame_d[x]) / ame_d[x] for x in nuclei}
        row["mean_pct"] = mp.nstr(100 * mp.fsum(abs(e) for e in errs.values()) / len(errs), 6)
        row["weighted_pct"] = mp.nstr(100 * mp.fsum(abs(B[x][vi] - ame_d[x]) for x in nuclei) / mp.fsum(ame_d[x] for x in nuclei), 6)
        row["mean_signed_MeV"] = mp.nstr(mp.fsum(B[x][vi] - ame_d[x] for x in nuclei) / len(nuclei), 6)
        for bn, f in bands.items():
            sel = [abs(errs[x]) for x in nuclei if f(x[0] + x[1])]; row["mean_pct_" + bn] = mp.nstr(100 * mp.fsum(sel) / len(sel), 6)
        row["err_4He_pct"] = mp.nstr(100 * errs[(2, 2)], 5)
        rows = []; ys = []
        for (z, n) in nuclei:
            a = mp.mpf(z + n)
            rows.append([a, a ** (mp.mpf(2) / 3), mp.mpf((n - z) ** 2) / a, mp.mpf(z * (z - 1)) / a ** (mp.mpf(1) / 3)]); ys.append(ame_d[(z, n)] - B[(z, n)][vi])
        cf = P.lsq(rows, ys)
        row["residual_projection_MeV"] = {"vol": mp.nstr(cf[0], 5), "surf": mp.nstr(cf[1], 5), "asym": mp.nstr(cf[2], 5), "coul": mp.nstr(cf[3], 5)}
        out["scores"][name] = row; print(name, json.dumps(row, default=_mpf_strict_json_default), flush=True)
    wb = WitnessBuilder("edge-link-closure-count", engine="mpmath", output_dir=HERE)
    wb.add_assertion("TFCG_closed_is_G", computed=mp.nstr(RULES["TF-CG"](2, 2), 6), expected=mp.nstr(G, 6), source="k = 4"); wb.add_assertion("G_is_inverse_q2", computed=mp.nstr(G, 6), expected=mp.nstr(mp.sqrt(ZD * ZB), 6), source="sqrt(z_D zbar_D) = 1/[2]_q")
    print(wb.save({"q0Anchor": "proton", "q0AnchorReason": "evaluator proton pin", "weight_family": "markov_y_lambda_convention_D",
                   "description": "PROBE scope (a): TF with the cell-count closed fraction k/4; nothing wired.", "results": out}))
