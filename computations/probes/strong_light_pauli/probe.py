#!/usr/bin/env python3
"""Light over-binding on the ground-state base: the derived Pauli ladder (PREREGISTRATION.md). Scope (a); nothing wired."""
import json, sys
from fractions import Fraction
from pathlib import Path
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent / "one_density_three_radii"))
import one_density_probe as OD  # noqa: E402
from one_density_probe import mp, mpf, ce, LAM, C_FCC  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402
from pauli_ladder_conditional import ladder  # noqa: E402

set_compute_dps(OD.WORK_DPS)
BASE = json.loads((HERE.parent / "strong_ground_state_placement" / "binding-by-placement.json").read_text())


def ladder_coeff(n_n, z):
    """c(A, Z) of pauli_ladder_conditional.ladder_shift, exact rational (eps_F factored out)."""
    a = n_n + z
    d = Fraction(8, 3 * a)
    m_ref = Fraction(a, 4)
    c = ladder(n_n, d) + ladder(z, d) - 2 * d * m_ref * (m_ref - 1)
    if a >= 4 and n_n == z and z % 2:
        c += d / 2
    return c


def mean(xs):
    xs = list(xs)
    return mp.fsum(xs) / len(xs)


def lsq(rows, ys):
    k = len(rows[0]); M = mp.matrix(k, k); b = mp.matrix(k, 1)
    for r, y in zip(rows, ys):
        for i in range(k):
            b[i] += r[i] * y
            for j in range(k): M[i, j] += r[i] * r[j]
    return mp.lu_solve(M, b)


def main():
    mt = json.loads(OD.MASS_TABLE.read_text())["data"]
    m_p = mpf(mt["summary"]["m_p_pred_MeV"]); m_n_model = (m_p + mpf(mt["summary"]["m_n_pred_MeV"])) / 2
    eps_fcc = (9 * mp.pi / 8) ** (mpf(2) / 3) * ce.HBAR_C_MEV_FM ** 2 / (2 * m_n_model * (C_FCC * LAM) ** 2)
    keys, ame, tabs = [], {}, {"G": {}, "G+L": {}, "P+L": {}, "P": {}}
    for k, v in BASE.items():
        a, z = map(int, k.split(",")); keys.append((a, z)); ame[(a, z)] = mpf(v["AME"])
        g, p = mpf(v["ground_state"]), mpf(v["row_p_pref"])
        L = eps_fcc * OD.g_yukawa(a) * (lambda c: mpf(c.numerator) / c.denominator)(ladder_coeff(a - z, z)); set_compute_dps(OD.WORK_DPS)
        tabs["G"][(a, z)], tabs["G+L"][(a, z)], tabs["P"][(a, z)], tabs["P+L"][(a, z)] = g, g - L, p, p - L
    keys.sort()
    out = {"id": "strong-light-pauli", "prereg": "PREREGISTRATION.md", "eps_F_fcc_MeV": mp.nstr(eps_fcc, 10), "n": len(keys), "variants": {}}
    far = [k for k in keys if k[0] <= 20 and abs(k[0] - 2 * k[1]) >= 4]
    for name, tab in tabs.items():
        err = {k: (tab[k] - ame[k]) / ame[k] for k in keys}
        cf = lsq([[mpf(a), mpf(a) ** (mpf(2) / 3), mpf((a - 2 * z) ** 2) / a, mpf(z * (z - 1)) / mp.cbrt(a)] for a, z in keys],
                 [ame[k] - tab[k] for k in keys])
        out["variants"][name] = {
            "mean_abs_pct": mp.nstr(100 * mean(abs(e) for e in err.values()), 6),
            "median_abs_pct": mp.nstr(100 * (lambda v: (v[(len(v) - 1) // 2] + v[len(v) // 2]) / 2)(sorted(abs(e) for e in err.values())), 6),
            "weighted_abs_pct": mp.nstr(100 * mp.fsum(abs(tab[k] - ame[k]) for k in keys) / mp.fsum(ame.values()), 6),
            "signed_mean_pct_by_band": {n: mp.nstr(100 * mean(err[k] for k in keys if lo <= k[0] <= hi), 5) for n, lo, hi in OD.BANDS},
            "far_light_mean_abs_pct": mp.nstr(100 * mean(abs(err[k]) for k in far), 5),
            "O16_pct": mp.nstr(100 * err[(16, 8)], 5),
            "residual_projection_MeV_diagnostic_only": {"vol": mp.nstr(cf[0], 5), "surf": mp.nstr(cf[1], 5), "asym": mp.nstr(cf[2], 5), "coul": mp.nstr(cf[3], 5)}}
        print(name, json.dumps(out["variants"][name]), flush=True)
    G, GL = out["variants"]["G"], out["variants"]["G+L"]
    f = lambda d, k: mpf(d["signed_mean_pct_by_band"][k])
    out["predictions"] = {
        "P1_light_below_10": bool(f(GL, "A_2_to_16") < 10),
        "P2_far_light_halves": bool(mpf(GL["far_light_mean_abs_pct"]) <= mpf(G["far_light_mean_abs_pct"]) / 2),
        "P3_heavy_drop_3_to_8": bool(3 <= f(G, "A_151_plus") - f(GL, "A_151_plus") <= 8),
        "P4_asym_within_4": bool(abs(mpf(GL["residual_projection_MeV_diagnostic_only"]["asym"])) <= 4
                                 and mpf(GL["residual_projection_MeV_diagnostic_only"]["vol"]) > 0),
        "P5_O16_unchanged": GL["O16_pct"] == G["O16_pct"]}
    out["light_pass"] = out["predictions"]["P1_light_below_10"] and out["predictions"]["P2_far_light_halves"]
    print(json.dumps({k: out[k] for k in ("predictions", "light_pass", "eps_F_fcc_MeV")}), flush=True)
    g_ref = json.loads((HERE.parent / "strong_ground_state_placement" / "strong-ground-state-placement.witness.json").read_text())["variants"]["ground_state"]["mean_abs_pct"]
    wb = WitnessBuilder("strong-light-pauli", engine="mpmath", output_dir=HERE)
    wb.add_assertion("base_ground_state_mean", computed=G["mean_abs_pct"][:4], expected=g_ref[:4],
                     source="strong-ground-state-placement.witness.json ground_state mean")
    print(wb.save({"q0Anchor": "proton", "q0AnchorReason": "evaluator proton pin", "weight_family": "markov_y_lambda_convention_D",
                   "description": "PROBE scope (a): derived Pauli ladder (eps_F at the FCC core, Yukawa fold g(A)) subtracted from the "
                                  "strong ground-state base and the p_pref row; nothing wired.", **out}))


if __name__ == "__main__":
    main()
