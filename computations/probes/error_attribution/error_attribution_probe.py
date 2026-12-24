"""error_attribution_probe.py: where the error enters each scored computation (diagnostic, issue #11256).

Every scored row in ACCURACY.md is a model value compared with a measured one. This probe splits the
error of the large-N rows (binding over 2542 nuclides, rest mass, 1009-type composite Q_beta, 1051-type
derived Q_alpha) and of the precision rows (m_mu, m_tau/m_e, alpha_EM Form B) into named sources by
ABLATION (switch one piece off, or set it to a reference value, and re-score) and by exact algebraic
splits where the observable is a sum of pieces. Sources:

  (a) input pins and calibrations      (q0 proton pin, structural integers, scan-selected scales)
  (b) truncation / approximation       (three-strand port cap, lattice Coulomb vs corpus Coulomb)
  (c) numerics and constants            (AME rounding in computations/data/ame2020.json)
  (d) missing physics                   (asymmetry, pairing, shell, surface; strong deficit)
  (e) the data side                     (CODATA 2018 vs 2022, PDG vs CODATA, alpha measurement spread)

Nothing here enters a prediction, a witness consumed by the scorecard, or a proof. Measured values
(AME2020, CODATA, PDG, alpha measurements) are comparison-side only. The reference Coulomb energies
a_C Z(Z-1)/A^(1/3) and the least-squares shapes are DIAGNOSTICS: their coefficients are fitted to the
residual on purpose, to measure how much of the residual a missing term of that shape could carry.
They are never proposed as model terms. mpmath throughout.
"""
from __future__ import annotations

import json
import os
import sys
import time

HERE = os.path.dirname(os.path.abspath(__file__))
COMP = os.path.normpath(os.path.join(HERE, "..", ".."))
sys.path.insert(0, COMP)
sys.path.insert(0, os.path.join(COMP, "substrate"))
sys.path.insert(0, os.path.join(COMP, "..", "tools", "qou-substrate", "python"))
import mpmath as mp  # noqa: E402
import _path_bridge  # noqa: F401, E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import atomic_write_json  # noqa: E402
import mass_table_comprehensive as mtc  # noqa: E402
from tetrahedral_3d_simplicial_binding import TetrahedralSimplicialEvaluator, solve_form_b_alpha  # noqa: E402
from coulomb_energy import coulomb_energy_mev  # noqa: E402
from nuclear_shell_term import ShellTerm  # noqa: E402

T0 = time.time()
MT = os.path.join(COMP, "mass-table-comprehensive.witness.json")
MAGIC = [2, 8, 20, 28, 50, 82, 126, 184]
S = mp.nstr
F = lambda x: mp.mpf(str(x))
HBARC_STR = "197.3269804"
ALPHA_INV_REF_STR = "137.035999177"  # CODATA 2022, comparison side only
M_E_STR = "0.51099895069"
DNP_EXP_STR = "1.29333251"  # m_n - m_p, CODATA 2022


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


def log(msg):
    print(f"[{time.time() - T0:7.1f}s] {msg}", flush=True)


def stats(errs):
    a = sorted(abs(e) for e in errs)
    return {"n": len(a), "mean_abs": S(mp.fsum(a) / len(a), 5), "median_abs": S(a[len(a) // 2], 5),
            "mean_signed": S(mp.fsum(errs) / len(errs), 5)}


def uncapped_strong(ev, Z, N):
    """Same four strong pieces with every port cap and bond share set to 1 (ablation of the cap/share)."""
    A = Z + N
    comp = ev.complex_for_a(A)
    p_pref, n_pref = comp["p_pref"], comp["n_pref"]
    z_lab = min(Z, N)
    is_p = [False] * A
    for i in (p_pref[:z_lab] if z_lab <= len(p_pref) else p_pref + n_pref[: z_lab - len(p_pref)]):
        is_p[i] = True
    b_like = ev.b_pair_mev * ev.w_like_ratio
    nE = len(comp["edge_caps"])
    npn = sum(1 for u, v, _c in comp["edge_caps"] if is_p[u] != is_p[v])
    E = b_like * nE + (ev.b_pair_mev - b_like) * npn
    Fs = ev.b_pair_mev * ev.rho_q1 * sum(1 for i, j, k, _c in comp["tri_caps"] if (is_p[i] + is_p[j] + is_p[k]) in (1, 2))
    T = ev.b_pair_mev * ev.rho_q1 ** 2 * sum(1 for i, j, k, m, _c in comp["tet_caps"] if is_p[i] + is_p[j] + is_p[k] + is_p[m] == 2)
    H = ev.w_hinge * sum(1 for _u, _v, t1, t2, _c in comp["hinge_caps"]
                         if sum(is_p[x] for x in t1) == 2 and sum(is_p[x] for x in t2) == 2)
    return E + Fs + T + H


def golden(cost, lo, hi, it=60):
    a, b, g = F(lo), F(hi), (mp.sqrt(5) - 1) / 2
    for _ in range(it):
        c1, c2 = b - g * (b - a), a + g * (b - a)
        if cost(c1) < cost(c2):
            b = c2
        else:
            a = c1
    return (a + b) / 2


def shapes(o):
    A, Z, N = F(o["A"]), o["Z"], o["N"]
    par = 1 if (Z % 2 == 0 and N % 2 == 0) else (-1 if (Z % 2 and N % 2) else 0)
    return {"volume": A, "surface": A ** (F(2) / 3), "asymmetry": F((N - Z) ** 2) / A,
            "coulomb": F(Z * (Z - 1)) / A ** (F(1) / 3), "pairing": par / mp.sqrt(A),
            "shell": F(shell_dist(Z) + shell_dist(N))}


def _solve_sub(XtX_full, Xty_full, idxs, y, sh_vals):
    k = len(idxs)
    M = mp.matrix(k, k)
    b = mp.matrix(k, 1)
    for r, ir in enumerate(idxs):
        b[r] = Xty_full[ir]
        for c, ic in enumerate(idxs):
            M[r, c] = XtX_full[ir, ic]
    coef = mp.lu_solve(M, b)
    # Normal-equation identity: RSS = y^T y - c^T X^T y; compute direct sum of squares for exactness.
    rss = mp.fsum((yi - mp.fsum(coef[a] * row[idxs[a]] for a in range(k))) ** 2 for row, yi in zip(sh_vals, y))
    return [coef[a] for a in range(k)], rss


def _build_shape_gram(out):
    names = list(shapes(out[0]).keys())
    sh_vals = [[s[nm] for nm in names] for s in (shapes(o) for o in out)]
    k = len(names)
    XtX = mp.matrix(k, k)
    for row in sh_vals:
        for a in range(k):
            ra = row[a]
            for c in range(a, k):
                XtX[a, c] += ra * row[c]
    for a in range(k):
        for c in range(a):
            XtX[a, c] = XtX[c, a]
    return names, sh_vals, XtX


def shape_shares(out, key, gram=None):
    """R^2 of the residual Bame - B[key] on each shape alone, all six, and each shape's unique share."""
    y = [o["Bame"] - o[key] for o in out]
    tss = mp.fsum(v * v for v in y)
    names, sh_vals, XtX = gram if gram is not None else _build_shape_gram(out)
    k = len(names)
    Xty = [mp.fsum(row[a] * yi for row, yi in zip(sh_vals, y)) for a in range(k)]
    alone = {names[i]: 1 - _solve_sub(XtX, Xty, [i], y, sh_vals)[1] / tss for i in range(k)}
    coef, rss_all = _solve_sub(XtX, Xty, list(range(k)), y, sh_vals)
    r2_all = 1 - rss_all / tss
    unique = {}
    for i, nm in enumerate(names):
        rest = [j for j in range(k) if j != i]
        unique[nm] = r2_all - (1 - _solve_sub(XtX, Xty, rest, y, sh_vals)[1] / tss)
    return {"residual_rms_MeV": S(mp.sqrt(tss / len(y)), 5),
            "share_alone": {k: S(v, 4) for k, v in alone.items()},
            "share_unique_given_other_five": {k: S(v, 4) for k, v in unique.items()},
            "share_all_six": S(r2_all, 4), "rms_after_all_six_MeV": S(mp.sqrt(rss_all / len(y)), 5),
            "diagnostic_coefficients_MeV_NOT_MODEL_TERMS": {nm: S(c, 5) for nm, c in zip(names, coef)}}


def binding_block(out, ev):
    log("binding: production (contact budget - site-sum Coulomb + shell), references, ablations")
    hbarc = F(HBARC_STR)
    alpha_ref = 1 / F(ALPHA_INV_REF_STR)
    res = {}
    res["production_B_pred"] = stats([(o["Bp"] - o["Bame"]) / o["Bame"] for o in out])
    res["ablation_shell_term_off"] = stats([(o["S"] - o["Cc"] - o["Bame"]) / o["Bame"] for o in out])
    res["ablation_coulomb_off"] = stats([(o["S"] + o["Bsh"] - o["Bame"]) / o["Bame"] for o in out])
    res["ablation_lattice_casimir_coulomb"] = stats([(o["S"] - o["C"] + o["Bsh"] - o["Bame"]) / o["Bame"] for o in out])
    res["ablation_port_cap_off"] = stats([(o["Su"] - o["Cc"] + o["Bsh"] - o["Bame"]) / o["Bame"] for o in out])
    # exact split dB = dS + dC against a reference Coulomb (comparison side, two textbook radii)
    split = {}
    for r0 in ("1.2", "1.25"):
        aC = F(3) / 5 * hbarc * alpha_ref / F(r0)
        sS = sC = mp.mpf(0)
        rows = []
        for o in out:
            Cref = aC * o["Z"] * (o["Z"] - 1) / F(o["A"]) ** (F(1) / 3)
            dS = (o["S"] + o["Bsh"]) - (o["Bame"] + Cref)   # strong+shell error if Cref were the true Coulomb
            dC = -(o["Cc"] - Cref)                          # Coulomb-part contribution to dB
            sS += dS * dS
            sC += dC * dC
            rows.append((dS / o["Bame"], dC / o["Bame"]))
        pb = [o for o in out if (o["Z"], o["N"]) == (82, 126)][0]
        Cpb = aC * 82 * 81 / F(208) ** (F(1) / 3)
        split[f"r0_{r0}fm"] = {
            "a_C_MeV": S(aC, 5),
            "strong_part_error": stats([a for a, _ in rows]),
            "coulomb_part_error": stats([b for _, b in rows]),
            "sum_sq_share_strong": S(sS / (sS + sC), 4), "sum_sq_share_coulomb": S(sC / (sS + sC), 4),
            "Pb208_C_corpus_over_C_ref": S(pb["Cc"] / Cpb, 5)}
    res["split_strong_vs_coulomb_vs_reference_coulomb"] = split
    # strong deficit: one overall scale on the strong part with production Coulomb and shell held fixed
    s_ratios = [(o["S"] / o["Bame"], (o["Bsh"] - o["Cc"] - o["Bame"]) / o["Bame"]) for o in out]
    cost = lambda s: mp.fsum(abs(s * sr + rr) for sr, rr in s_ratios) / len(s_ratios)
    sb = golden(cost, "0.8", "2.0")
    res["strong_scale_with_corpus_coulomb"] = {"s_best_diagnostic": S(sb, 6), "mean_abs_at_s_best": S(cost(sb), 5),
                                               "mean_abs_at_1": S(cost(F(1)), 5)}
    # data side: AME uncertainty and the rounding of computations/data/ame2020.json (B total stored to 1e-3 keV)
    rat = sorted(o["sigB"] / abs(o["Bp"] - o["Bame"]) for o in out)
    res["data_side_AME_sigma_over_residual"] = {"median": S(rat[len(rat) // 2], 4), "max": S(rat[-1], 4)}
    gram = _build_shape_gram(out)
    res["residual_shapes_production"] = shape_shares(out, "Bp", gram=gram)
    for o in out:
        o["Bs"] = sb * o["S"] - o["Cc"] + o["Bsh"]
    res["residual_shapes_after_strong_scale_diagnostic"] = shape_shares(out, "Bs", gram=gram)
    res["residual_shapes_beta_column"] = shape_shares(out, "Bb", gram=gram)
    bands = {}
    for lo, hi in [(2, 16), (17, 56), (57, 150), (151, 400)]:
        sel = [o for o in out if lo <= o["A"] <= hi]
        bands[f"{lo}-{hi}"] = {
            "production": stats([(o["Bp"] - o["Bame"]) / o["Bame"] for o in sel]),
            "shell_off": stats([(o["S"] - o["Cc"] - o["Bame"]) / o["Bame"] for o in sel]),
            "coulomb_off": stats([(o["S"] + o["Bsh"] - o["Bame"]) / o["Bame"] for o in sel]),
            "port_cap_off": stats([(o["Su"] - o["Cc"] + o["Bsh"] - o["Bame"]) / o["Bame"] for o in sel]),
            "mean_C_corpus_over_S": S(mp.fsum(o["Cc"] / o["S"] for o in sel) / len(sel), 4)}
    res["by_band"] = bands
    return res


def rest_mass_block(out, dmn):
    """M = Z m_p + N m_n - B exactly, m_p pinned, so dM = N dm_n - dB."""
    log("rest mass split")
    sn = sb = mp.mpf(0)
    frac = []
    for o in out:
        a, b = o["N"] * dmn, -(o["Bp"] - o["Bame"])
        sn += a * a
        sb += b * b
        frac.append(abs(b) / (abs(a) + abs(b)))
    frac.sort()
    return {"dm_n_MeV": S(dmn, 6), "sum_sq_share_neutron_mass": S(sn / (sn + sb), 4),
            "sum_sq_share_binding": S(sb / (sn + sb), 4), "median_abs_binding_fraction": S(frac[len(frac) // 2], 4),
            "note": "the two pieces have opposite sign for most nuclides (m_n short, B short), so they partly cancel"}


def qbeta_block(byzn, ddnp, key):
    """Q_beta-(Z->Z+1) = (m_n - m_p - m_e) + B(Z+1) - B(Z); error = d(dnp) + dB(Z+1) - dB(Z)."""
    errs_full, errs_bind_exact, errs_dnp_exact, s1, s2 = [], [], [], mp.mpf(0), mp.mpf(0)
    for (Z, N), o in byzn.items():
        d = byzn.get((Z + 1, N - 1))
        if d is None:
            continue
        if o["Qb_ame"] is None:
            continue
        qexp = o["Qb_ame"]  # AME atomic Q_beta- (same selection as the scorecard: not estimated, > 0.01 MeV)
        if qexp <= F("0.01"):
            continue
        db = (d[key] - d["Bame"]) - (o[key] - o["Bame"])
        errs_full.append((ddnp + db) / qexp)
        errs_bind_exact.append(ddnp / qexp)
        errs_dnp_exact.append(db / qexp)
        s1 += ddnp * ddnp
        s2 += db * db
    return {"binding_column": key, "n_transitions": len(errs_full), "as_scored": stats(errs_full),
            "if_binding_difference_exact": stats(errs_bind_exact), "if_nucleon_split_exact": stats(errs_dnp_exact),
            "sum_sq_share_nucleon_split": S(s1 / (s1 + s2), 4), "sum_sq_share_binding_difference": S(s2 / (s1 + s2), 4)}


def qalpha_block(byzn, alpha_err, key):
    """Q_alpha = B(Z-2,N-2) + B(4He) - B(Z,N); error = dB(daughter) + dB(4He) - dB(parent)."""
    full, alpha_exact, s1, s2 = [], [], mp.mpf(0), mp.mpf(0)
    for (Z, N), o in byzn.items():
        d = byzn.get((Z - 2, N - 2))
        if d is None:
            continue
        if o["A"] < 6 or Z < 2 or N < 2:
            continue
        qexp = d["Bame"] + F("28.29566") - o["Bame"]
        if qexp <= F("0.5"):  # scorecard selection
            continue
        diff = (d[key] - d["Bame"]) - (o[key] - o["Bame"])
        full.append((diff + alpha_err) / qexp)
        alpha_exact.append(diff / qexp)
        s1 += alpha_err * alpha_err
        s2 += diff * diff
    return {"binding_column": key, "dB_4He_MeV": S(alpha_err, 6), "n_transitions": len(full), "as_scored": stats(full),
            "if_4He_exact": stats(alpha_exact), "sum_sq_share_4He": S(s1 / (s1 + s2), 4),
            "sum_sq_share_parent_daughter_difference": S(s2 / (s1 + s2), 4)}


def precision_rows(q0, sig_q0):
    """m_tau/m_e (Koide resolvent), alpha_EM Form B, m_mu: input floor, edition and measurement spread."""
    log("precision rows")
    m_e = F(M_E_STR)
    out = {}
    hbar = 1 - 1 / q0
    vol41 = 2 * mp.clsin(2, mp.pi / 3)
    mmu_me = vol41 / hbar ** 2
    out["m_mu"] = {"model_ratio": S(mmu_me, 15)}
    for ed, v in (("CODATA2022", "206.7682827"), ("CODATA2018", "206.7682830")):
        out["m_mu"][f"residual_ppb_vs_{ed}"] = S((mmu_me / F(v) - 1) * 10 ** 9, 6)
    dlog = abs(mp.diff(lambda x: mp.log(vol41 / (1 - 1 / x) ** 2), q0))
    out["m_mu"]["input_floor_ppb_from_sigma_q0"] = S(dlog * sig_q0 * 10 ** 9, 4)

    def koide_tau(me, mmu):
        a, b = mp.sqrt(me), mp.sqrt(mmu)
        # (me + mmu + x^2) = (2/3) (a + b + x)^2  ->  x^2/3 - (4/3)(a+b) x + me + mmu - (2/3)(a+b)^2 = 0
        A2, B1, C0 = F(1) / 3, -F(4) / 3 * (a + b), me + mmu - F(2) / 3 * (a + b) ** 2
        x = (-B1 + mp.sqrt(B1 ** 2 - 4 * A2 * C0)) / (2 * A2)
        return x ** 2
    t_model = koide_tau(F(1), mmu_me)
    t_meas = koide_tau(F(1), F("206.7682827"))
    refs = {"CODATA2022": (F("3477.23"), F("0.23")), "PDG2024": (F("1776.93") / m_e, F("0.09") / m_e)}
    out["m_tau_over_m_e"] = {"koide_with_model_mmu": S(t_model, 10), "koide_with_measured_mmu": S(t_meas, 10),
                             "mmu_input_contribution_ppm": S((t_model / t_meas - 1) * 10 ** 6, 5)}
    for k, (v, s) in refs.items():
        out["m_tau_over_m_e"][f"residual_ppm_vs_{k}"] = S((t_model / v - 1) * 10 ** 6, 5)
        out["m_tau_over_m_e"][f"pull_vs_{k}"] = S((t_model - v) / s, 4)
    out["m_tau_over_m_e"]["edition_spread_ppm"] = S((refs["CODATA2022"][0] / refs["PDG2024"][0] - 1) * 10 ** 6, 5)

    a_inv = 1 / solve_form_b_alpha(q0)
    meas = {"CODATA2022": ("137.035999177", "0.000000021"), "CODATA2018": ("137.035999084", "0.000000021"),
            "Cs_Parker2018": ("137.035999046", "0.000000027"), "Rb_Morel2020": ("137.035999206", "0.000000011"),
            "g2_Fan2023": ("137.035999166", "0.000000015")}
    al = {"model_alpha_inv": S(a_inv, 15)}
    for k, (v, s) in meas.items():
        al[f"residual_ppb_vs_{k}"] = S((a_inv / F(v) - 1) * 10 ** 9, 5)
        al[f"pull_vs_{k}"] = S((a_inv - F(v)) / F(s), 4)
    dl = abs(mp.diff(lambda x: mp.log(1 / solve_form_b_alpha(x)), q0))
    al["input_floor_ppb_from_sigma_q0"] = S(dl * sig_q0 * 10 ** 9, 4)
    al["measurement_spread_Rb_minus_Cs_ppb"] = S((F(meas["Rb_Morel2020"][0]) / F(meas["Cs_Parker2018"][0]) - 1) * 10 ** 9, 5)
    out["alpha_em_form_B"] = al
    return out


def main():
    set_compute_dps(max(85, mtc.COMPUTE_DPS))
    mt = json.load(open(MT))
    s = mt["data"]["summary"]
    wit = {(r["Z"], r["N"]): r for r in mt["data"]["rows"] if r.get("B_pred_MeV")}
    ame = json.load(open(os.path.join(COMP, "data", "ame2020.json")), parse_float=str)["entries"]
    rows = [e for e in ame if int(e["A"]) >= 2 and not e.get("binding_energy_per_A_estimated")
            and e.get("binding_energy_per_A_keV") is not None and (int(e["Z"]), int(e["N"])) in wit]
    log(f"measured rows with a production B_pred: {len(rows)}")
    q0 = mtc.q_at(mtc.COMPUTE_DPS)
    m_p_pred = mtc.borromean_mass_prediction(q0, 1, 0)["m_p_pred_MeV"]
    set_compute_dps(max(mp.mp.dps, mtc.COMPUTE_DPS))
    ev = TetrahedralSimplicialEvaluator(q0, F(mtc.M_E_MEV), m_p_pred, max_a=430)
    shell_term = ShellTerm(m_p_pred, q0)

    # Pass 1: production strong contact budget + production site-sum Coulomb, then prefetch shell terms in parallel.
    pre_rows = []
    shell_items = []
    for i, e in enumerate(rows):
        Z, N = int(e["Z"]), int(e["N"])
        pcs = ev.strong_contact_budget_pieces(Z, N)
        Sv = pcs["S"]
        Cc = F(coulomb_energy_mev(Z, Z + N))
        comp = ev.complex_for_a(Z + N)
        C_ = ev.e_coul_cas_mev * comp["coul_by_z"][Z] if Z < len(comp["coul_by_z"]) else ev.evaluate(Z, N)["coul_cas_MeV"]
        pre_rows.append((e, Z, N, Sv, C_, Cc))
        shell_items.append((Z, N, Sv - Cc))
        if i % 500 == 0:
            log(f"pre {i}/{len(rows)} A={Z + N}")
    log(f"prefetching ShellTerm for {len(shell_items)} nuclides")
    shell_term.prefetch(shell_items)

    out, worst = [], mp.mpf(0)
    for i, (e, Z, N, Sv, C_, Cc) in enumerate(pre_rows):
        Bsh = shell_term.delta_b(Z, N, Sv - Cc)
        Bp = Sv - Cc + Bsh
        w = wit[(Z, N)]
        worst = max(worst, abs(Bp - F(w["B_pred_MeV"])))
        out.append({"Z": Z, "N": N, "A": Z + N, "S": Sv, "Bsh": Bsh, "C": C_, "Cc": Cc,
                    "Su": uncapped_strong(ev, Z, N), "Bp": Bp, "Bb": F(w["B_3d_beta_MeV"]),
                    "Bame": F(e["binding_energy_total_keV"]) / 1000,
                    "sigB": F(e["binding_energy_per_A_unc_keV"]) * (Z + N) / 1000,
                    "Qb_ame": (None if e.get("beta_decay_energy_estimated") or e.get("beta_decay_energy_keV") is None
                               else F(e["beta_decay_energy_keV"]) / 1000)})
    log(f"max |S - C_corpus + B_shell - B_pred(witness)| = {S(worst, 5)}")
    W = {"description": __doc__.strip(), "exploratory": True, "issue": 11256, "q0Anchor": "proton",
         "n_nuclides": len(out), "reproduces_production_B_pred": bool(worst < F("1.5e-6")),
         "max_abs_diff_vs_witness_MeV": S(worst, 5)}
    W["binding"] = binding_block(out, ev)
    dmn = F(s["m_n_pred_MeV"]) - F("939.56542194")
    W["rest_mass"] = rest_mass_block(out, dmn)
    byzn = {(o["Z"], o["N"]): o for o in out}
    ddnp = (F(s["m_n_pred_MeV"]) - F(s["m_p_pred_MeV"])) - F(DNP_EXP_STR)
    W["composite_qbeta"] = [qbeta_block(byzn, ddnp, "Bp"), qbeta_block(byzn, ddnp, "Bb")]
    r4 = ev.evaluate(2, 2)
    bp4_pre = ev.strong_contact_budget_mev(2, 2) - F(coulomb_energy_mev(2, 4))
    a_err_p = bp4_pre + shell_term.delta_b(2, 2, bp4_pre) - F("28.29566")
    a_err_b = r4["b_pred_beta_MeV"] - F("28.29566")
    W["derived_qalpha"] = [qalpha_block(byzn, a_err_p, "Bp"), qalpha_block(byzn, a_err_b, "Bb")]
    W["precision_rows"] = precision_rows(q0, F("9.213e-13"))
    W["seconds"] = int(time.time() - T0)
    atomic_write_json(os.path.join(HERE, "error-attribution.witness.json"), W, indent=1)
    print("wrote error-attribution.witness.json; keys:", ", ".join(k for k in W if k != "description"))


if __name__ == "__main__":
    main()
