"""binding_error_anatomy_probe.py: where the production binding error comes from (diagnostic, exploratory).

Production B_pred (mass_table_comprehensive -> TetrahedralSimplicialEvaluator, Casimir Coulomb) is
B = E + F + T + H - C, with
  E  edge sum:   b_pair * [w_like * sum cap_e + (1 - w_like) * sum_{pn edges} cap_e]
  F  face sum:   b_pair * rho * sum_{mixed faces} cap_f
  T  tet sum:    b_pair * rho^2 * sum_{2p2n tets} cap_t
  H  hinge sum:  b_pair * rho^2 * eta_TV * sum_{2p2n hinge pairs} cap_h
  C  Coulomb:    f_s * alpha(Form B) * m_p / r_cas * sum_{pp} 1/d
  b_pair = m_e * (1 + q0)/hbar^3 * b1_K2   (the "linear spectral measure" is the factor (1+q0)/hbar^3)

Checks (all diagnostic; nothing here enters production or any proof):
  D1  reproduce B_pred of the committed mass-table witness to 1e-6 MeV on every measured nuclide
  D2  share of each term and the signed residual r = B_AME - B_pred, by A band
  D3  how much of r each textbook shape would absorb (least squares, one shape at a time and all
      together): volume A, surface A^(2/3), asymmetry (N-Z)^2/A, Coulomb Z(Z-1)/A^(1/3), pairing
      parity/sqrt(A), shell (distance to the nearest magic Z and N). A large share means that
      physics is missing or mis-weighted; it is NOT a proposal to add a fitted term.
  D5  the Coulomb unit: implied nucleon spacing, and the error if only Coulomb is rescaled
  D4  the single overall scale s minimizing mean |s*(E+F+T+H) - C - B_AME| / B_AME: how far the
      strong scale (the spectral-measure factor) is from what the data wants.
AME values are comparison only. mpmath throughout; least squares in mpmath.
"""
from __future__ import annotations

import json
from pprint import pformat
import os
import sys
import time

HERE = os.path.dirname(os.path.abspath(__file__))
COMP = os.path.normpath(os.path.join(HERE, "..", ".."))
sys.path.insert(0, COMP)
sys.path.insert(0, os.path.join(COMP, "substrate"))
sys.path.insert(0, os.path.join(COMP, "..", "tools", "qou-substrate", "python"))
import mpmath as mp  # noqa: E402

from tetrahedral_3d_simplicial_binding import TetrahedralSimplicialEvaluator  # noqa: E402
from qou_substrate.witness import atomic_write_json  # noqa: E402

T0 = time.time()
MT = os.path.join(COMP, "mass-table-comprehensive.witness.json")
MAGIC = [2, 8, 20, 28, 50, 82, 126, 184]


def terms(ev, Z, N):
    """Re-evaluate with the four strong pieces kept separate (same code path as evaluate)."""
    A = Z + N
    comp = ev.complex_for_a(A)
    p_pref, n_pref = comp["p_pref"], comp["n_pref"]
    is_p = [False] * A
    if Z <= len(p_pref):
        for i in p_pref[:Z]:
            is_p[i] = True
    else:
        for i in p_pref:
            is_p[i] = True
        for i in n_pref[: Z - len(p_pref)]:
            is_p[i] = True
    b_like = ev.b_pair_mev * ev.w_like_ratio
    pn = mp.fsum(c for u, v, c in comp["edge_caps"] if is_p[u] != is_p[v])
    E = b_like * comp["sum_all_ce"] + (ev.b_pair_mev - b_like) * pn
    F = ev.b_pair_mev * ev.rho_q1 * mp.fsum(c for i, j, k, c in comp["tri_caps"] if (is_p[i] + is_p[j] + is_p[k]) in (1, 2))
    T = ev.b_pair_mev * ev.rho_q1 ** 2 * mp.fsum(c for i, j, k, m, c in comp["tet_caps"] if is_p[i] + is_p[j] + is_p[k] + is_p[m] == 2)
    H = ev.w_hinge * mp.fsum(c for _u, _v, t1, t2, c in comp["hinge_caps"]
                             if sum(is_p[x] for x in t1) == 2 and sum(is_p[x] for x in t2) == 2)
    r = ev.evaluate(Z, N)
    C = r["coul_cas_MeV"]
    assert abs((E + F + T + H) - r["b_strong_MeV"]) < mp.mpf(10) ** -60
    return E, F, T, H, C, r["b_pred_cas_MeV"]


def shell_dist(x):
    return min(abs(x - m) for m in MAGIC)


def lstsq(X, y):
    """Least squares via normal equations in mpmath; returns coefficients and residual sum of squares."""
    k = len(X[0])
    M = mp.matrix(k, k)
    b = mp.matrix(k, 1)
    for row, yi in zip(X, y):
        for a in range(k):
            b[a] += row[a] * yi
            for c in range(k):
                M[a, c] += row[a] * row[c]
    coef = mp.lu_solve(M, b)
    rss = mp.fsum((yi - mp.fsum(coef[a] * row[a] for a in range(k))) ** 2 for row, yi in zip(X, y))
    return [coef[a] for a in range(k)], rss


def d5(out, ev):
    """D5: the Coulomb scale. The production unit e_coul_cas (MeV per 1/d, d in nearest-neighbour
    distances) implies a nearest-neighbour spacing hbar c * alpha / e_coul. Compare with 2.06 fm, the
    FCC nearest-neighbour distance at saturation density 0.16 fm^-3 (comparison only), and report the
    mean error if the Coulomb term alone is rescaled to that spacing (diagnostic, not a proposal)."""
    hc = mp.mpf("197.3269804")
    a_cas = hc * ev.alpha_em / ev.e_coul_cas_mev
    a_beta = hc * ev.alpha_em / ev.e_coul_beta_mev
    a_sat = (mp.mpf(4) / mp.mpf("0.16")) ** (mp.mpf(1) / 3) / mp.sqrt(2)
    k = a_cas / a_sat
    err = lambda kk: mp.fsum(abs(o["E"] + o["F"] + o["T"] + o["H"] - kk * o["C"] - o["Bame"]) / o["Bame"] for o in out) / len(out)
    pb = [o for o in out if (o["Z"], o["N"]) == (82, 126)][0]
    return {"implied_NN_spacing_fm_cas": mp.nstr(a_cas, 5), "implied_NN_spacing_fm_beta": mp.nstr(a_beta, 5),
            "saturation_NN_spacing_fm": mp.nstr(a_sat, 5), "coulomb_scale_factor": mp.nstr(k, 5),
            "Pb208_C_production_MeV": mp.nstr(pb["C"], 5), "Pb208_C_at_saturation_spacing_MeV": mp.nstr(k * pb["C"], 5),
            "Pb208_strong_MeV": mp.nstr(pb["E"] + pb["F"] + pb["T"] + pb["H"], 6), "Pb208_B_AME_MeV": mp.nstr(pb["Bame"], 6),
            "mean_abs_rel_err_production": mp.nstr(err(mp.mpf(1)), 5),
            "mean_abs_rel_err_coulomb_rescaled_only": mp.nstr(err(k), 5)}


def d6(out):
    """D6: replace the evaluator Coulomb with the corpus Coulomb `coulomb_energy.coulomb_energy_mev(Z, A, cell="one")`
    (CAL-3 length lambda-bar_pi * A^(1/3), alpha derived from q0, derived shapes for A <= 16, ball above).
    No measured value enters; the strong part is unchanged."""
    from coulomb_energy import coulomb_energy_mev
    for o in out:
        o["Ccorp"] = mp.mpf(coulomb_energy_mev(o["Z"], o["A"], cell="one"))
    def stats(sel):
        errs = sorted(abs(o["E"] + o["F"] + o["T"] + o["H"] - o["Ccorp"] - o["Bame"]) / o["Bame"] for o in sel)
        sgn = mp.fsum((o["E"] + o["F"] + o["T"] + o["H"] - o["Ccorp"] - o["Bame"]) / o["Bame"] for o in sel) / len(sel)
        return {"n": len(sel), "mean_abs": mp.nstr(mp.fsum(errs) / len(errs), 5),
                "median_abs": mp.nstr(errs[len(errs) // 2], 5), "mean_signed": mp.nstr(sgn, 5),
                "within_10pct": sum(1 for e in errs if e <= mp.mpf("0.1"))}
    pb = [o for o in out if (o["Z"], o["N"]) == (82, 126)][0]
    res = {"all": stats(out), "Pb208_C_corpus_MeV": mp.nstr(pb["Ccorp"], 5)}
    for lo, hi in [(2, 16), (17, 56), (57, 150), (151, 400)]:
        res[f"{lo}-{hi}"] = stats([o for o in out if lo <= o["A"] <= hi])
    return res


def _main():
    mt = json.load(open(MT))
    s = mt["data"]["summary"]
    bp = {(r["Z"], r["N"]): r.get("B_3d_cas_MeV") or r["B_pred_MeV"] for r in mt["data"]["rows"] if r.get("B_pred_MeV")}  # lattice-Coulomb column (production B_pred moved to corpus Coulomb 2026-12-04)
    ame = json.load(open(os.path.join(COMP, "data", "ame2020.json")), parse_float=str)["entries"]
    # same measured set as mass_table_comprehensive (A >= 2, not estimated, binding given)
    rows = [{"Z": int(e["Z"]), "N": int(e["N"]), "A": int(e["A"]), "B_pred_MeV": bp[(int(e["Z"]), int(e["N"]))],
             "B_AME_MeV": mp.mpf(str(e["binding_energy_total_keV"])) / 1000}
            for e in ame if int(e["A"]) >= 2 and not e.get("binding_energy_per_A_estimated")
            and e.get("binding_energy_per_A_keV") is not None and (int(e["Z"]), int(e["N"])) in bp]
    print(f"[{time.time()-T0:6.1f}s] rows with B_pred and an error: {len(rows)}", flush=True)
    from q_parameter import q_at  # noqa: E402
    from codata_constants import M_E_MEV  # noqa: E402
    ev = TetrahedralSimplicialEvaluator(q_at(85), mp.mpf(str(M_E_MEV)), mp.mpf(s["m_p_pred_MeV"]), max_a=430)
    out, worst = [], mp.mpf(0)
    for i, r in enumerate(rows):
        Z, N = r["Z"], r["N"]
        E, F, T, H, C, B = terms(ev, Z, N)
        worst = max(worst, abs(B - mp.mpf(r["B_pred_MeV"])))
        out.append({"Z": Z, "N": N, "A": Z + N, "E": E, "F": F, "T": T, "H": H, "C": C, "B": B, "Bame": r["B_AME_MeV"]})
        if i % 250 == 0:
            print(f"[{time.time()-T0:6.1f}s] {i}/{len(rows)} A={Z+N}", flush=True)
    D1 = worst < mp.mpf("1.5e-6")
    print("D1 max |B - witness| =", mp.nstr(worst, 5), D1, flush=True)

    bands = [(2, 16), (17, 56), (57, 150), (151, 400)]
    D2 = {}
    for lo, hi in bands:
        sel = [o for o in out if lo <= o["A"] <= hi]
        tot = lambda key: mp.fsum(o[key] for o in sel)
        Bs = tot("Bame")
        D2[f"{lo}-{hi}"] = {
            "n": len(sel),
            "E_share_of_Bame": mp.nstr(tot("E") / Bs, 5), "F_share": mp.nstr(tot("F") / Bs, 5),
            "T_share": mp.nstr(tot("T") / Bs, 5), "H_share": mp.nstr(tot("H") / Bs, 5),
            "C_share": mp.nstr(tot("C") / Bs, 5),
            "mean_signed_rel_err": mp.nstr(mp.fsum((o["B"] - o["Bame"]) / o["Bame"] for o in sel) / len(sel), 5),
            "mean_abs_rel_err": mp.nstr(mp.fsum(abs(o["B"] - o["Bame"]) / o["Bame"] for o in sel) / len(sel), 5),
            "mean_residual_per_nucleon_MeV": mp.nstr(mp.fsum((o["Bame"] - o["B"]) / o["A"] for o in sel) / len(sel), 5),
        }
    print(pformat(D2), flush=True)

    # D3: residual r = Bame - B against textbook shapes
    def shapes(o):
        A, Z, N = mp.mpf(o["A"]), o["Z"], o["N"]
        par = 1 if (Z % 2 == 0 and N % 2 == 0) else (-1 if (Z % 2 and N % 2) else 0)
        return {"volume": A, "surface": A ** (mp.mpf(2) / 3), "asymmetry": mp.mpf((N - Z) ** 2) / A,
                "coulomb": mp.mpf(Z * (Z - 1)) / A ** (mp.mpf(1) / 3), "pairing": par / mp.sqrt(A),
                "shell": mp.mpf(shell_dist(Z) + shell_dist(N))}
    y = [o["Bame"] - o["B"] for o in out]
    tss = mp.fsum(v * v for v in y)
    names = list(shapes(out[0]).keys())
    D3 = {"residual_rms_MeV": mp.nstr(mp.sqrt(tss / len(y)), 5), "share_absorbed_alone": {}}
    for nm in names:
        _, rss = lstsq([[shapes(o)[nm]] for o in out], y)
        D3["share_absorbed_alone"][nm] = mp.nstr(1 - rss / tss, 4)
    coef, rss = lstsq([[shapes(o)[nm] for nm in names] for o in out], y)
    D3["all_six"] = {"share_absorbed": mp.nstr(1 - rss / tss, 4), "rms_after_MeV": mp.nstr(mp.sqrt(rss / len(y)), 5),
                     "coefficients_MeV": {nm: mp.nstr(c, 5) for nm, c in zip(names, coef)}}
    print(pformat(D3), flush=True)

    # D4: best overall strong scale (diagnostic): golden-section on s in [0.5, 1.5]
    def cost(sc):
        return mp.fsum(abs(sc * (o["E"] + o["F"] + o["T"] + o["H"]) - o["C"] - o["Bame"]) / o["Bame"] for o in out) / len(out)
    a, b = mp.mpf("0.5"), mp.mpf("1.5")
    g = (mp.sqrt(5) - 1) / 2
    for _ in range(60):
        c1, c2 = b - g * (b - a), a + g * (b - a)
        if cost(c1) < cost(c2):
            b = c2
        else:
            a = c1
    s_best = (a + b) / 2
    D4 = {"s_best": mp.nstr(s_best, 6), "mean_abs_rel_err_at_s_best": mp.nstr(cost(s_best), 5),
          "mean_abs_rel_err_at_1": mp.nstr(cost(mp.mpf(1)), 5)}
    print(pformat(D4), flush=True)
    D5 = d5(out, ev)
    print(pformat(D5), flush=True)
    D6 = d6(out)
    print(pformat(D6), flush=True)
    atomic_write_json(os.path.join(HERE, "binding-error-anatomy.witness.json"), {
        "description": __doc__.strip(), "exploratory": True, "q0Anchor": "proton",
        "n_nuclides": len(out), "D1_reproduces_witness": bool(D1), "D1_max_abs_diff_MeV": mp.nstr(worst, 5),
        "D2_by_band": D2, "D3_residual_shapes": D3, "D4_overall_scale": D4, "D5_coulomb_scale": D5, "D6_corpus_coulomb": D6,
        "seconds": int(time.time() - T0)}, indent=1)


if __name__ == "__main__":
    with mp.workdps(max(85, mp.mp.dps)):
        _main()
