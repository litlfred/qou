#!/usr/bin/env python3
"""Edge rules on the one-density (site-sum) Coulomb base (PREREGISTRATION-one-density.md). Scope (a), diagnostic."""
import importlib.util, json, sys
from pathlib import Path
HERE = Path(__file__).resolve().parent
spec = importlib.util.spec_from_file_location("mir", HERE / "mirror_probe.py")
MP = importlib.util.module_from_spec(spec); spec.loader.exec_module(MP)
P, mp = MP.P, MP.mp
sys.path.insert(0, str(HERE.parent / "one_density_three_radii"))
import one_density_probe as OD
from qou_substrate.precision import set_compute_dps
set_compute_dps()
from qou_substrate.witness import WitnessBuilder, _mpf_strict_json_default
RULES = dict(MP.RULES)
RULES["S0"] = lambda te, oe: P.half
RULES["L1"] = lambda te, oe: P.ZD if te <= 1 else P.half
RULES["TB"] = lambda te, oe: P.half if (te == 2 and oe == 2) else P.ZD
NAMES = ["S0", "L1", "TB", "TF", "TF-M", "TB-M"]
def Bfull(z, n, var):
    P.share = lambda v, te, oe: RULES[v](te, oe)
    pre = P.strong(z, n, var) - mp.mpf(OD.coulomb_site_sum(z, z + n))
    set_compute_dps()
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
        B[x] = [Bfull(x[0], x[1], v) for v in NAMES]
        if i % 400 == 0: print("progress", i, len(nuclei), flush=True)
    bands = {"A<=20": lambda a: a <= 20, "21-59": lambda a: 21 <= a <= 59, "A>=60": lambda a: a >= 60}
    out = {}
    for vi, name in enumerate(NAMES):
        row = {}; errs = {x: (B[x][vi] - ame_d[x]) / ame_d[x] for x in nuclei}
        row["mean_pct"] = mp.nstr(100 * mp.fsum(abs(e) for e in errs.values()) / len(errs), 6)
        row["weighted_pct"] = mp.nstr(100 * mp.fsum(abs(B[x][vi] - ame_d[x]) for x in nuclei) / mp.fsum(ame_d[x] for x in nuclei), 6)
        row["mean_signed_MeV"] = mp.nstr(mp.fsum(B[x][vi] - ame_d[x] for x in nuclei) / len(nuclei), 6)
        for bn, f in bands.items():
            sel = [abs(errs[x]) for x in nuclei if f(x[0] + x[1])]; row["mean_pct_" + bn] = mp.nstr(100 * mp.fsum(sel) / len(sel), 6)
        rows = []; ys = []
        for (z, n) in nuclei:
            a = mp.mpf(z + n)
            rows.append([a, a ** (mp.mpf(2) / 3), mp.mpf((n - z) ** 2) / a, mp.mpf(z * (z - 1)) / a ** (mp.mpf(1) / 3)]); ys.append(ame_d[(z, n)] - B[(z, n)][vi])
        cf = P.lsq(rows, ys)
        row["residual_projection_MeV"] = {"vol": mp.nstr(cf[0], 5), "surf": mp.nstr(cf[1], 5), "asym": mp.nstr(cf[2], 5), "coul": mp.nstr(cf[3], 5)}
        out[name] = row; print(name, json.dumps(row, default=_mpf_strict_json_default), flush=True)
    wb = WitnessBuilder("edge-link-closure-one-density", engine="mpmath", output_dir=HERE)
    wb.add_assertion("zD", computed=mp.nstr(P.ZD, 4), expected="0.6127", source="z_D = q^3/(q^2+1), proton pin")
    print(wb.save({"q0Anchor": "proton", "q0AnchorReason": "evaluator proton pin", "weight_family": "markov_y_lambda_convention_D",
                   "description": "PROBE scope (a): edge rules on the one-density site-sum Coulomb base; nothing wired.", "results": out}))
