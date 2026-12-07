#!/usr/bin/env python3
"""Second-neighbour strong pairs from the one-density Yukawa range (PREREGISTRATION.md). Scope (a); nothing wired."""
import importlib.util, json
from pathlib import Path
import numpy as np
HERE = Path(__file__).resolve().parent
def _load(name, rel):
    spec = importlib.util.spec_from_file_location(name, HERE.parent / rel)
    mod = importlib.util.module_from_spec(spec); spec.loader.exec_module(mod); return mod
C = _load("gsc", "strong_ground_state_coulomb/probe.py")
L = _load("lpa", "strong_light_pauli/probe.py")
G, P, O, OD, mp = C.G, C.P, C.O, C.OD, C.mp
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402
set_compute_dps(OD.WORK_DPS)
# Yukawa ratio of a pair at sqrt(k/2) nearest-neighbour spacings (lattice d2 = k), d = (3/2) lambda, a = lambda/2: d/a = 3
Y = {k: mp.exp(-3 * (mp.sqrt(mp.mpf(k) / 2) - 1)) / mp.sqrt(mp.mpf(k) / 2) for k in (4, 6)}
HALF = mp.mpf(1) / 2

def pair_counts(a, s, k):
    d2 = C.d2mat(a); iu = np.triu_indices(a, 1); sel = d2[iu] == k
    ii, jj = iu[0][sel], iu[1][sel]
    mixed = int(np.sum(s[ii] != s[jj])); return mixed, int(len(ii)) - mixed

def extra(a, s, ks):
    return mp.fsum(Y[k] * HALF * (G.B_PN * m + G.B_LIKE * l) for k in ks for m, l in [pair_counts(a, s, k)])

def mean(xs):
    xs = list(xs); return mp.fsum(xs) / len(xs)

def main():
    print("y2", mp.nstr(Y[4], 12), "y3", mp.nstr(Y[6], 12), flush=True)
    bulk = {}
    for name, ks in (("NN2", (4,)), ("NN23", (4, 6))):
        As = [120, 160, 200, 240, 280, 320, 360, 400, 428]
        x = [1 / mp.cbrt(a) for a in As]; yv = [extra(a, G.pref_placement(a, a // 2), ks) / a for a in As]
        n = len(x); mx, my = mp.fsum(x) / n, mp.fsum(yv) / n
        b = mp.fsum((xi - mx) * (yi - my) for xi, yi in zip(x, yv)) / mp.fsum((xi - mx) ** 2 for xi in x)
        bulk[name] = {"bulk_MeV": mp.nstr(my - b * mx, 8), "surface_MeV": mp.nstr(-b, 8)}
    print("bulk", bulk, flush=True)
    mt = json.loads(OD.MASS_TABLE.read_text())["data"]
    m_p = mp.mpf(mt["summary"]["m_p_pred_MeV"]); m_n = (m_p + mp.mpf(mt["summary"]["m_n_pred_MeV"])) / 2
    shell = OD.ShellAtCell(m_p, OD.Q0, OD.C_FCC)
    eps_fcc = (9 * mp.pi / 8) ** (mp.mpf(2) / 3) * OD.ce.HBAR_C_MEV_FM ** 2 / (2 * m_n * (OD.C_FCC * OD.LAM) ** 2)
    rows = {}
    for r in mt["rows"]:
        if r.get("B_pred_MeV") is None or int(r["A"]) < 2: continue
        rows[(int(r["A"]), int(r["Z"]))] = (mp.mpf(r["B_pred_MeV"]), mp.mpf(r["E_C_corpus_MeV"] or 0), mp.mpf(r["B_shell_MeV"] or 0))
    base = json.loads((HERE.parent / "strong_ground_state_placement" / "binding-by-placement.json").read_text())
    keys = sorted(tuple(map(int, k.split(","))) for k in base)
    ame = {k: mp.mpf(base[f"{k[0]},{k[1]}"]["AME"]) for k in keys}
    arms = {"ROW": (), "NN2": (4,), "NN23": (4, 6)}
    tab = {x: {} for x in arms}
    for i, (A, Z) in enumerate(sorted(keys, key=lambda k: -k[0])):
        bp, ec, bs = rows[(A, Z)]
        b_strong = bp - bs + ec
        oct_ = O.oct_term(Z, A - Z, "OV-any"); s0 = P.strong(Z, A - Z, "S0"); st = P.strong(Z, A - Z, "TF")
        ecv = OD.coulomb_site_sum(Z, A); set_compute_dps(OD.WORK_DPS)
        lad = eps_fcc * OD.g_yukawa(A) * (lambda c: mp.mpf(c.numerator) / c.denominator)(L.ladder_coeff(A - Z, Z)); set_compute_dps(OD.WORK_DPS)
        s = G.pref_placement(A, Z)
        for name, ks in arms.items():
            pre = b_strong - s0 + st + oct_ - ecv + (extra(A, s, ks) if ks else 0)
            tab[name][(A, Z)] = pre + shell.delta_b(Z, A - Z, pre) - lad
        if i % 400 == 0: print("progress", i, len(keys), A, Z, flush=True)
    out = {"id": "strong-second-neighbour", "prereg": "PREREGISTRATION.md", "n": len(keys),
           "y2": mp.nstr(Y[4], 12), "y3": mp.nstr(Y[6], 12), "bulk_N_eq_Z_extra": bulk, "variants": {}}
    for name in arms:
        t = tab[name]; err = {k: (t[k] - ame[k]) / ame[k] for k in keys}
        v = sorted(abs(e) for e in err.values())
        out["variants"][name] = {"mean_abs_pct": mp.nstr(100 * mean(abs(e) for e in err.values()), 6),
                                 "median_abs_pct": mp.nstr(100 * (v[(len(v) - 1) // 2] + v[len(v) // 2]) / 2, 6),
                                 "weighted_abs_pct": mp.nstr(100 * mp.fsum(abs(t[k] - ame[k]) for k in keys) / mp.fsum(ame.values()), 6),
                                 "signed_mean_pct_by_band": {n: mp.nstr(100 * mean(err[k] for k in keys if lo <= k[0] <= hi), 5) for n, lo, hi in OD.BANDS}}
        print(name, json.dumps(out["variants"][name]), flush=True)
    band = lambda n, b: mp.mpf(out["variants"][n]["signed_mean_pct_by_band"][b])
    out["P1_bulk_in_0.4_0.8"] = bool(mp.mpf("0.4") <= mp.mpf(bulk["NN2"]["bulk_MeV"]) <= mp.mpf("0.8"))
    out["P2_heavy_in_-5_-1"] = bool(-5 <= band("NN2", "A_151_plus") <= -1)
    out["P3_light_moves_lt_3"] = bool(band("NN2", "A_2_to_16") - band("ROW", "A_2_to_16") < 3)
    out["P4_NN23_within_1"] = all(abs(band("NN23", b) - band("NN2", b)) < 1 for b, _lo, _hi in OD.BANDS)
    out["pass"] = bool(band("NN2", "A_151_plus") - band("ROW", "A_151_plus") >= 3 and band("NN2", "A_2_to_16") - band("ROW", "A_2_to_16") <= 3
                       and mp.mpf(out["variants"]["NN2"]["mean_abs_pct"]) < mp.mpf("7.21041"))
    print(json.dumps({k: v for k, v in out.items() if k != "variants"}), flush=True)
    wb = WitnessBuilder("strong-second-neighbour", engine="mpmath", output_dir=HERE)
    wb.add_assertion("ROW_is_ladder_row", computed=out["variants"]["ROW"]["mean_abs_pct"][:4], expected="7.21",
                     source="strong-light-pauli.witness.json P+L mean 7.21041 %")
    print(wb.save({"q0Anchor": "proton", "q0AnchorReason": "evaluator proton pin", "weight_family": "markov_y_lambda_convention_D",
                   "description": "PROBE scope (a): second (and third) neighbour strong pairs at the one-density Yukawa ratio on the "
                                  "ladder row; nothing wired.", **out}))

if __name__ == "__main__":
    main()
