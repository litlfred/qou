#!/usr/bin/env python3
"""Exact ablation of the composite beta-minus Q-value error (diagnostic only).

Q_pred(Z,N) = Q_n^QOU + B_pred(Z+1,N-1) - B_pred(Z,N)   (Table 3.4b form)
Q_AME(Z,N)  = Q_n^exp + B_AME(Z+1,N-1)  - B_AME(Z,N)    (atomic masses, e-binding ignored)

so the error splits EXACTLY, transition by transition, into
    dQ = dQ_n + [dB(daughter) - dB(parent)],   dB = B_pred - B_AME,
and dB itself splits into strong and Coulomb where the witness carries E_C.

Measured values (AME2020, CODATA Q_n) enter ONLY as the comparison boundary.
Nothing here is wired, fitted, or used in a proof. No float64 arithmetic:
all values are parsed from strings into mpmath.mpf.
Inputs: computations/mass-table-comprehensive.witness.json (B_pred, B_3d_beta,
B_3d_cas, E_C_corpus), computations/master-atlas-80dps.witness.json (Q_n^QOU),
computations/data/ame2020.json.
"""
from __future__ import annotations

import json
from pathlib import Path

import sys

import mpmath as mp

REPO = Path(__file__).resolve().parents[3]
OUT = Path(__file__).with_name("composite-qbeta-error-ablation.witness.json")
sys.path.insert(0, str(REPO / "tools" / "qou-substrate" / "python"))
from qou_substrate.witness import atomic_write_json  # noqa: E402


def M(x) -> mp.mpf:
    return mp.mpf(str(x))


def med(xs):
    s = sorted(xs)
    n = len(s)
    return s[n // 2] if n % 2 else (s[n // 2 - 1] + s[n // 2]) / 2


def mean(xs):
    return mp.fsum(xs) / len(xs)


def nstr(x, d=6):
    return mp.nstr(x, d)


def main() -> int:
    with mp.workdps(max(70, mp.mp.dps)):
        return _main()


def _main() -> int:
    mt = json.loads((REPO / "computations/mass-table-comprehensive.witness.json").read_text(), parse_float=str)
    ma = json.loads((REPO / "computations/master-atlas-80dps.witness.json").read_text(), parse_float=str)
    ame = json.loads((REPO / "computations/data/ame2020.json").read_text(), parse_float=str)
    qn_qou = M(ma["data"]["observables"]["q_beta_base_MeV"]["pred"])
    qn_exp = M(ma["data"]["observables"]["q_beta_base_MeV"]["exp"])
    rows = {(int(r["Z"]), int(r["N"])): r for r in mt["data"]["rows"]}
    ame_zn = {(int(e["Z"]), int(e["N"])): e for e in ame["entries"]}

    def bame(z, n):
        e = ame_zn.get((z, n))
        if e is None or e.get("binding_energy_per_A_estimated") or e.get("binding_energy_total_keV") is None:
            return None
        return M(e["binding_energy_total_keV"]) / 1000

    variants = {"beta_gap": "B_3d_beta_MeV", "casimir": "B_3d_cas_MeV", "corpus_coulomb": "B_pred_MeV"}
    trans = []
    for e in ame["entries"]:
        z, n, a = int(e["Z"]), int(e["N"]), int(e["A"])
        if a < 2 or e.get("beta_decay_energy_estimated") or e.get("beta_decay_energy_keV") is None:
            continue
        q = M(e["beta_decay_energy_keV"]) / 1000
        if q <= mp.mpf("0.01"):
            continue
        p, d = rows.get((z, n)), rows.get((z + 1, n - 1))
        if p is None or d is None or not p.get("B_3d_beta_MeV") or not d.get("B_3d_beta_MeV"):
            continue
        bp, bd = bame(z, n), bame(z + 1, n - 1)
        if bp is None or bd is None:
            continue
        t = {"Z": z, "N": n, "A": a, "Q": q, "Qb": qn_exp + bd - bp}
        for k, f in variants.items():
            t["dB_" + k] = (M(d[f]) - bd) - (M(p[f]) - bp)
        if p.get("E_C_corpus_MeV") and d.get("E_C_corpus_MeV"):
            t["dEC_pred"] = M(d["E_C_corpus_MeV"]) - M(p["E_C_corpus_MeV"])
        trans.append(t)

    out = {"n_transitions": len(trans), "Qn_qou_MeV": nstr(qn_qou, 12), "Qn_exp_MeV": nstr(qn_exp, 12),
           "dQn_MeV": nstr(qn_qou - qn_exp, 12)}
    # D1: identity check, AME closes the atomic Q to electron-binding level
    clos = [abs(t["Qb"] - t["Q"]) for t in trans]
    out["D1_ame_closure_max_keV"] = nstr(max(clos) * 1000, 6)
    qs = [t["Q"] for t in trans]
    out["median_Q_AME_MeV"] = nstr(med(qs), 6)
    out["frac_Q_below_1MeV"] = nstr(mp.mpf(sum(1 for x in qs if x < 1)) / len(qs), 4)

    par = lambda t: ("ee" if t["Z"] % 2 == 0 and t["N"] % 2 == 0 else
                     "oo" if t["Z"] % 2 and t["N"] % 2 else "oddA")
    for k in variants:
        dB = [t["dB_" + k] for t in trans]
        full = [abs(qn_qou - qn_exp + t["dB_" + k]) / t["Q"] for t in trans]
        bind_only = [abs(t["dB_" + k]) / t["Q"] for t in trans]
        qn_only = [abs(qn_qou - qn_exp) / t["Q"] for t in trans]
        # share of squared error from the Qn constant vs binding difference
        se_tot = mp.fsum((qn_qou - qn_exp + x) ** 2 for x in dB)
        se_qn = len(dB) * (qn_qou - qn_exp) ** 2
        se_b = mp.fsum(x ** 2 for x in dB)
        res = {
            "median_rel_err_full": nstr(med(full), 5),
            "mean_rel_err_full": nstr(mean(full), 5),
            "median_rel_err_if_Qn_exact": nstr(med(bind_only), 5),
            "median_rel_err_if_binding_exact": nstr(med(qn_only), 5),
            "median_signed_dB_diff_MeV": nstr(med(dB), 5),
            "median_abs_dB_diff_MeV": nstr(med([abs(x) for x in dB]), 5),
            "sq_err_share_Qn": nstr(se_qn / se_tot, 4),
            "sq_err_share_binding": nstr(se_b / se_tot, 4),
            "sq_err_cross_term_share": nstr((se_tot - se_qn - se_b) / se_tot, 4),
        }
        # parity classes: pairing shows up as a class-dependent offset in dB_diff
        pc = {}
        for cls in ("ee", "oo", "oddA"):
            xs = [t["dB_" + k] for t in trans if par(t) == cls]
            pc[cls] = {"n": len(xs), "median_dB_diff_MeV": nstr(med(xs), 5),
                       "median_abs_MeV": nstr(med([abs(x) for x in xs]), 5)}
        res["by_parent_parity"] = pc
        # mass bands
        bands = [(2, 16), (17, 56), (57, 150), (151, 400)]
        res["by_A_band"] = {}
        for lo, hi in bands:
            xs = [t for t in trans if lo <= t["A"] <= hi]
            res["by_A_band"][f"{lo}-{hi}"] = {
                "n": len(xs),
                "median_signed_dB_diff_MeV": nstr(med([t["dB_" + k] for t in xs]), 5),
                "median_rel_full": nstr(med([abs(qn_qou - qn_exp + t["dB_" + k]) / t["Q"] for t in xs]), 5),
            }
        # neutron-excess dependence: slope of dB_diff against (N-Z)/A within bands (diagnostic)
        out[k] = res

    # Coulomb vs strong split, corpus-Coulomb variant (E_C stored)
    cc = [t for t in trans if "dEC_pred" in t]
    if cc:
        # Coulomb-only reference: lit Coulomb gradient would need an imported a_C; instead
        # report the predicted Coulomb step and the strong-part step separately.
        strong_step = [t["dB_corpus_coulomb"] + t["dEC_pred"] for t in cc]  # dB_diff with Coulomb removed from pred
        out["corpus_coulomb_split"] = {
            "n": len(cc),
            "median_pred_coulomb_step_MeV": nstr(med([t["dEC_pred"] for t in cc]), 5),
            "median_signed_dB_diff_MeV": nstr(med([t["dB_corpus_coulomb"] for t in cc]), 5),
            "median_signed_dB_diff_strong_only_pred_MeV": nstr(med(strong_step), 5),
        }

    # Attribution reading (DIAGNOSTIC, not a model): least squares of the binding-difference
    # error dB_diff on the isobaric gradients of the textbook mass-formula terms. Each regressor
    # is the exact daughter-minus-parent step of that term's SHAPE, so a coefficient reads
    # "how much of this term's gradient the model is missing" in MeV. Shapes only; no
    # coefficient is imported. Magic sets 28,50,82,126 for the shell-crossing flag.
    magic = {2, 8, 20, 28, 50, 82, 126}

    def shapes(t):
        z, n, a = t["Z"], t["N"], mp.mpf(t["A"])
        a13 = mp.cbrt(a)
        asym = (mp.mpf((n - 1 - (z + 1)) ** 2) - mp.mpf((n - z) ** 2)) / a  # step of (N-Z)^2/A
        coul = (mp.mpf((z + 1) * z) - mp.mpf(z * (z - 1))) / a13           # step of Z(Z-1)/A^(1/3)
        def pair(zz, nn):
            return (1 if zz % 2 == 0 and nn % 2 == 0 else -1 if zz % 2 and nn % 2 else 0) / mp.sqrt(a)
        pr = pair(z + 1, n - 1) - pair(z, n)                                 # step of delta(Z,N)/sqrt(A)
        shell = 1 if (z in magic or (z + 1) in magic or n in magic or (n - 1) in magic) else 0
        return [mp.mpf(1), asym, coul, pr, mp.mpf(shell)]

    names = ["const", "asym_step_(N-Z)^2/A", "coul_step_Z(Z-1)/A^1/3", "pair_step_d/sqrtA", "shell_cross"]
    out["attribution_reading"] = {"note": "y = dB_diff (MeV); regressors are term-shape steps; "
                                  "a coefficient c means the model's binding lacks c * shape (sign: "
                                  "binding convention, B = +...). Diagnostic only."}
    for k in variants:
        X = [shapes(t) for t in trans]
        y = [t["dB_" + k] for t in trans]
        p_ = len(names)
        XtX = mp.matrix(p_, p_)
        Xty = mp.matrix(p_, 1)
        for xi, yi in zip(X, y):
            for i in range(p_):
                Xty[i] += xi[i] * yi
                for j in range(p_):
                    XtX[i, j] += xi[i] * xi[j]
        beta = mp.lu_solve(XtX, Xty)
        resid = [yi - mp.fsum(beta[i] * xi[i] for i in range(p_)) for xi, yi in zip(X, y)]
        sst = mp.fsum((yi - mean(y)) ** 2 for yi in y)
        sse = mp.fsum(r ** 2 for r in resid)
        # leave-one-term-out: share of explained variance lost when a term is dropped
        loo = {}
        for drop in range(1, p_):
            keep = [i for i in range(p_) if i != drop]
            A_ = mp.matrix(len(keep), len(keep)); b_ = mp.matrix(len(keep), 1)
            for xi, yi in zip(X, y):
                for ii, i in enumerate(keep):
                    b_[ii] += xi[i] * yi
                    for jj, j in enumerate(keep):
                        A_[ii, jj] += xi[i] * xi[j]
            bb = mp.lu_solve(A_, b_)
            sse_d = mp.fsum((yi - mp.fsum(bb[ii] * xi[i] for ii, i in enumerate(keep))) ** 2 for xi, yi in zip(X, y))
            loo[names[drop]] = nstr((sse_d - sse) / sst, 4)
        # median rel error of Q after removing the fitted reading (diagnostic ceiling, NOT a prediction)
        qn_err = qn_qou - qn_exp
        after = [abs(qn_err + r) / t["Q"] for r, t in zip(resid, trans)]
        partial = {}
        for label, idx in (("asym_only", [1]), ("asym_pair", [1, 3]), ("asym_pair_const", [0, 1, 3]),
                           ("pair_only", [3])):
            rr = [abs(qn_err + yi - mp.fsum(beta[i] * xi[i] for i in idx)) / t["Q"]
                  for xi, yi, t in zip(X, y, trans)]
            partial[label] = nstr(med(rr), 4)
        out["attribution_reading"][k] = {
            "median_rel_err_after_removing_DIAGNOSTIC": partial,
            "coef_MeV": {names[i]: nstr(beta[i], 5) for i in range(p_)},
            "R2": nstr(1 - sse / sst, 4),
            "variance_share_lost_if_dropped": loo,
            "residual_rms_MeV": nstr(mp.sqrt(sse / len(y)), 5),
            "median_rel_err_after_reading_removed_DIAGNOSTIC": nstr(med(after), 4),
        }


    # ---- alpha: Q_a = B(Z-2,N-2) + B(4He) - B(Z,N); same exact split, same shape reading ----
    al = []
    for (z, n), r in rows.items():
        if z < 4 or n < 4 or (z - 2, n - 2) not in rows or not r.get("B_3d_beta_MeV"):
            continue
        d = rows[(z - 2, n - 2)]
        if not d.get("B_3d_beta_MeV"):
            continue
        bp, bd, ba = bame(z, n), bame(z - 2, n - 2), bame(2, 2)
        if bp is None or bd is None:
            continue
        q = bd + ba - bp
        if q <= mp.mpf("0.5"):
            continue
        t = {"Z": z, "N": n, "A": z + n, "Q": q}
        # 4He is not a row of the mass table; its error is one constant shared by every
        # transition, so it is set to zero here (alpha particle taken exact) and absorbed
        # in the reading's constant. This isolates the parent/daughter part.
        for k, f in variants.items():
            t["dQ_" + k] = (M(d[f]) - bd) - (M(r[f]) - bp)
        al.append(t)

    def ashapes(t):
        z, n, a = t["Z"], t["N"], mp.mpf(t["A"])
        ad = a - 4
        asym = mp.mpf((n - z) ** 2) / ad - mp.mpf((n - z) ** 2) / a
        coul = mp.mpf((z - 2) * (z - 3)) / mp.cbrt(ad) - mp.mpf(z * (z - 1)) / mp.cbrt(a)
        surf = mp.cbrt(ad) ** 2 - mp.cbrt(a) ** 2
        par = lambda zz, nn, aa: (1 if zz % 2 == 0 and nn % 2 == 0 else -1 if zz % 2 and nn % 2 else 0) / mp.sqrt(aa)
        pr = par(z - 2, n - 2, ad) - par(z, n, a)
        shell = 1 if (z in magic or (z - 2) in magic or (z - 1) in magic or n in magic or (n - 2) in magic or (n - 1) in magic) else 0
        return [mp.mpf(1), asym, coul, surf, pr, mp.mpf(shell)]

    anames = ["const", "asym_step", "coul_step", "surface_step_A^2/3", "pair_step", "shell_cross"]
    out["alpha"] = {"n": len(al), "median_Q_AME_MeV": nstr(med([t["Q"] for t in al]), 5)}
    for k in variants:
        X = [ashapes(t) for t in al]
        y = [t["dQ_" + k] for t in al]
        p_ = len(anames)
        XtX = mp.matrix(p_, p_); Xty = mp.matrix(p_, 1)
        for xi, yi in zip(X, y):
            for i in range(p_):
                Xty[i] += xi[i] * yi
                for j in range(p_):
                    XtX[i, j] += xi[i] * xi[j]
        bta = mp.lu_solve(XtX, Xty)
        res = [yi - mp.fsum(bta[i] * xi[i] for i in range(p_)) for xi, yi in zip(X, y)]
        out["alpha"][k] = {
            "median_rel_err": nstr(med([abs(yi) / t["Q"] for yi, t in zip(y, al)]), 4),
            "median_signed_dQ_MeV": nstr(med(y), 5),
            "reading_coef_MeV": {anames[i]: nstr(bta[i], 5) for i in range(p_)},
            "R2": nstr(1 - mp.fsum(r ** 2 for r in res) / mp.fsum((yi - mean(y)) ** 2 for yi in y), 4),
            "median_rel_err_after_reading_DIAGNOSTIC": nstr(med([abs(r) / t["Q"] for r, t in zip(res, al)]), 4),
        }

    # worst offenders (beta_gap)
    worst = sorted(trans, key=lambda t: -abs(qn_qou - qn_exp + t["dB_beta_gap"]) / t["Q"])[:10]
    out["worst_beta_gap"] = [{"Z": t["Z"], "N": t["N"], "A": t["A"], "Q_AME": nstr(t["Q"], 5),
                              "Q_pred": nstr(qn_qou + t["dB_beta_gap"] + t["Qb"] - qn_exp, 5)} for t in worst]
    out = {"description": (__doc__ or "").strip(), "exploratory": True, "q0Anchor": "proton",
           "q0AnchorReason": "reads B_pred and Q_n from witnesses computed at the proton pin", **out}
    atomic_write_json(str(OUT), out, indent=1)
    print("wrote", OUT, "median beta_gap", out["beta_gap"]["median_rel_err_full"], "production", out["corpus_coulomb"]["median_rel_err_full"])
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
