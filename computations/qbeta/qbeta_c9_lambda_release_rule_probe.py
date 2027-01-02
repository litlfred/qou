"""C9-Λ round 6: which release rule is forced? (issue #10846, PR #11124)

Preregistration: docs/audits/2026-12-03-c9-lambda-release-rule-preregistration.md.
Lean: QOU/Nuclear/NineStrandReleaseRule.lean (release_of_split_trace, release_eq_iff_shift).

1. Recomputes the six-strand lepton sector traces t_L (2 ups) and t_Omega (3 ups) of
   V0^2 V1 = s0 s1^-1 s0 s1^-1 s1 s2^-1 directly from the Jimbo R-matrix on (C^2)^(x6), and
   checks them against the closed forms used in qbeta_nine_strand_kms_amplitude_probe.py, and the
   full K_{2rho} quantum trace against (q^2+1)^3 (q^4+1)/q^8.
2. Scores rules R1..R7q on the ruled unit Lambda = m_e/(-ln tau_e). The measured Q_beta enters
   only at the comparison.
"""
from __future__ import annotations

import sys
from pathlib import Path

_HERE = Path(__file__).resolve()
for _p in (_HERE.parents[1], _HERE.parents[2] / "tools" / "qou-substrate" / "python"):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

from mpmath import mp  # noqa: E402
from qou_substrate.codata import codata  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.witness import atomic_write_json, WitnessBuilder as _WB  # noqa: E402

DPS = 50
N = 6
WORD = [(0, 1), (1, -1), (0, 1), (1, -1), (1, 1), (2, -1)]  # V0^2 V1


def fmt(x, d=30):
    return mp.nstr(x, d)


def apply_gen(vec, i, sign, q):
    """Apply Jimbo R-check (eigenvalues q, -1/q) or its inverse on strands i, i+1.
    vec: dict basis-tuple -> coeff; 1 = up, 0 = down."""
    h = q - 1 / q
    out = {}

    def add(k, c):
        out[k] = out.get(k, 0) + c

    for b, c in vec.items():
        a, bb = b[i], b[i + 1]
        if a == bb:
            add(b, (q if sign > 0 else 1 / q) * c)
            continue
        sw = list(b)
        sw[i], sw[i + 1] = bb, a
        sw = tuple(sw)
        # on (x, y) with x != y: R(x,y) = (y,x) + h*(x,y) if x < y  (one standard choice)
        add(sw, c)
        if (a < bb) == (sign > 0):
            add(b, (h if sign > 0 else -h) * c)
    return out


def word_matrix_traces(q, word=None, n=None):
    """Weight-resolved traces of a word on (C^2)^(x n): {ups: trace}."""
    word = WORD if word is None else word
    n = N if n is None else n
    tr = {u: mp.mpf(0) for u in range(n + 1)}
    for idx in range(2 ** n):
        b = tuple((idx >> k) & 1 for k in range(n))
        v = {b: mp.mpf(1)}
        for i, s in word:
            v = apply_gen(v, i, s, q)
        tr[sum(b)] += v.get(b, 0)
    return tr


def qbinom(n, k, q):
    def qint(m):
        return (q**m - q**(-m)) / (q - 1 / q)

    def qfact(m):
        r = mp.mpf(1)
        for j in range(1, m + 1):
            r *= qint(j)
        return r

    return qfact(n) / (qfact(k) * qfact(n - k))


def main():
    with mp.workdps(max(DPS, mp.dps)):
        _main()


def _main():
    q = mp.mpf(q_at(DPS))
    q2, q4, q6 = q**2, q**4, q**6
    me = mp.mpf(codata("electron mass energy equivalent in MeV").value_str)
    mn = mp.mpf(codata("neutron mass energy equivalent in MeV").value_str)
    mpr = mp.mpf(codata("proton mass energy equivalent in MeV").value_str)
    qb_exp = mn - mpr - me  # comparison only

    # 1. direct sector traces
    trw = word_matrix_traces(q)
    tL_cf = -(4 * q6 - 8 * q4 + 4 * q2 - 3) / q4
    tO_cf = -2 * (3 * q6 - 5 * q4 + 3 * q2 - 2) / q4
    full_cf = (q2 + 1) ** 3 * (q4 + 1) / q**8
    kfull = mp.fsum(q ** (2 * u - N) * trw[u] for u in range(N + 1))
    # match closed forms to weight spaces, allowing the up/down relabelling
    cands = {u: trw[u] for u in range(N + 1)}
    match_L = [u for u in cands if abs(cands[u] - tL_cf) < mp.mpf(10) ** (-40)]
    match_O = [u for u in cands if abs(cands[u] - tO_cf) < mp.mpf(10) ** (-40)]
    kfull_rel = abs(kfull / full_cf - 1)
    kfull_flip = abs(mp.fsum(q ** (N - 2 * u) * trw[u] for u in range(N + 1)) / full_cf - 1)

    tL, tO = tL_cf, tO_cf
    lnq = mp.log(q)
    tau_e = q**3 * (q4 + 1) / (q2 + 1) ** 2
    lam = me / (-mp.log(tau_e))
    need = qb_exp / lam
    need_shift = need - 2 * lnq
    r2 = mp.log(tL / (q2 * tO))
    r3 = mp.log(tL / tO)
    full = full_cf
    rules = {
        "R1_split_Markov_trace (forced by Wenzl 3.1)": mp.mpf(0),
        "R2_one_charge_resolved_functional (forced)": r2,
        "R3_mixed_sector_trace": r3,
        "R4a_sqrt_R2": r2 / 2,
        "R4b_sqrt_R3": r3 / 2,
        "R5_K_rho_half_weight": mp.log(tL / (q * tO)),
        "R6_sector_probability": mp.log((tL / full) / (tO / full)),
        "R7_per_weight_dim_C(6,u)": r3 + mp.log(mp.mpf(20) / 15),
        "R7q_per_q_binomial": r3 + mp.log(qbinom(N, 3, q) / qbinom(N, 2, q)),
    }
    scored = {}
    for k, s in rules.items():
        rel = 2 * lnq + s
        qb = lam * rel
        scored[k] = {
            "shift_lnZL_minus_lnZOmega": fmt(s),
            "release_over_Lambda": fmt(rel),
            "Q_beta_MeV": fmt(qb, 20),
            "rel_err_pct": fmt(100 * (qb / qb_exp - 1), 8),
        }
    alpha = need_shift / r2

    res = {
        "description": "C9-Lambda round 6: which release rule is forced (Wenzl 3.1 vs one charge-resolved functional), scored on the ruled unit",
        "q0Anchor": "proton",
        "q0Value": fmt(q, 40),
        "preregistration": "docs/audits/2026-12-03-c9-lambda-release-rule-preregistration.md",
        "jimbo_check": {
            "weight_traces": {str(u): fmt(trw[u]) for u in range(N + 1)},
            "t_L_closed_form": fmt(tL_cf),
            "t_Omega_closed_form": fmt(tO_cf),
            "t_L_matches_ups": match_L,
            "t_Omega_matches_ups": match_O,
            "K2rho_full_trace_rel_err_vs_closed_form": fmt(kfull_rel, 5),
            "K2rho_full_trace_rel_err_flipped_grading": fmt(kfull_flip, 5),
        },
        "ruled_unit_Lambda_over_me": fmt(lam / me),
        "needed_release_over_Lambda": fmt(need),
        "needed_shift": fmt(need_shift),
        "rules": scored,
        "alpha_needed_shift_over_R2_shift": fmt(alpha),
        "note": ("Comparison only: Q_beta(exp) = m_n - m_p - m_e (CODATA). R1 and R2 are the only "
                 "rules a single functional forces; alpha is reported post hoc and not proposed. "
                 "Scope (a)."),
    }
    # ---- round 7: scales x rules grid (preregistration round7-core-and-scale) ----
    e0_order0 = me / (q * (q - 1))
    vol_b3 = 8 * mp.catalan
    scales = {
        "m_e_CAL1_unit": me,
        "ruled_unit_me_over_-ln_tau_e": lam,
        "8G_me": me * vol_b3,
        "E0_order0_me_over_q(q-1)": e0_order0,
    }
    grid = {}
    all_cells = []
    for sk, sv in scales.items():
        row = {}
        for rk, shift in rules.items():
            qb = sv * (2 * lnq + shift)
            err = 100 * (qb / qb_exp - 1)
            all_cells.append((sk, rk, err))
            if rk.startswith(("R1_", "R2_")):
                row[rk] = {"Q_beta_MeV": fmt(qb, 20), "rel_err_pct": fmt(err, 8)}
        grid[sk] = row
    within3 = [f"{a} | {b} | {mp.nstr(e, 6)}" for a, b, e in all_cells if abs(e) < 3]
    within10 = [f"{a} | {b} | {mp.nstr(e, 6)}" for a, b, e in all_cells if abs(e) < 10]
    res["round7"] = {
        "preregistration": "docs/audits/2026-12-03-c9-lambda-round7-core-and-scale-preregistration.md",
        "R2_release_over_Lambda": fmt(2 * lnq + r2),
        "R2_needed_Lambda_over_me": fmt(qb_exp / (me * (2 * lnq + r2))),
        "grid_forced_rules": grid,
        "selection_check": {
            "cells_total": len(all_cells),
            "cells_within_3pct": within3,
            "cells_within_10pct": within10,
        },
        "note": ("R2 x m_e was seen while drafting the preregistration (post hoc). Lambda = m_e has "
                 "no anchor-state derivation (needs L(Z_X) = -1). Reading only."),
    }
    # ---- round 8: anchor for Lambda read by the R2 functional ----
    e_word = [(0, 1), (1, 1), (0, 1)]  # sigma1 sigma2 sigma1 on strands 0..2
    te = word_matrix_traces(q, e_word, 3)
    dims = {0: 1, 1: 3, 2: 3, 3: 1}
    a1 = te[1] / dims[1]
    a1b = te[2] / dims[2]
    a2 = mp.fsum(q ** (2 * u - 3) * te[u] for u in range(4)) / mp.fsum(q ** (2 * u - 3) * dims[u] for u in range(4))
    a2m = mp.fsum(q ** (3 - 2 * u) * te[u] for u in range(4)) / mp.fsum(q ** (3 - 2 * u) * dims[u] for u in range(4))
    release_R2 = 2 * lnq + r2
    anchors = {
        "A1_sector_u1_normalised": a1,
        "A1_check_u2": a1b,
        "A2_normalised_quantum_trace_K": a2,
        "A2_check_K_inverse": a2m,
        "tau_e_convention_D_for_reference": tau_e,
        "POSTHOC_t_Omega_neutral_lepton_sector": tO,
    }
    r8 = {}
    for k, z in anchors.items():
        if z <= 0 or z >= 1:
            r8[k] = {"Z": fmt(z), "note": "not in (0,1): no positive temperature"}
            continue
        lam_x = me / (-mp.log(z))
        qb = lam_x * release_R2
        r8[k] = {"Z": fmt(z), "Lambda_over_me": fmt(lam_x / me), "Q_beta_MeV": fmt(qb, 20),
                 "rel_err_pct": fmt(100 * (qb / qb_exp - 1), 8)}
    res["round8"] = {
        "preregistration": "docs/audits/2026-12-03-c9-lambda-round8-r2-anchor-preregistration.md",
        "electron_weight_traces": {str(u): fmt(te[u]) for u in range(4)},
        "needed_Z_X": fmt(mp.e ** (-me * release_R2 / qb_exp)),
        "anchors": r8,
        "note": "Principled: A1 and A2. t_Omega anchor was seen while drafting (post hoc). Reading only.",
    }
    # ---- round 9: three derivations (preregistration round9-three-derivations) ----
    c_e = te[1]

    def score(z):
        if z <= 0 or z >= 1:
            return {"Z": fmt(z), "note": "not in (0,1): no positive temperature"}
        lam_x = me / (-mp.log(z))
        qb = lam_x * release_R2
        return {"Z": fmt(z), "Lambda_over_me": fmt(lam_x / me), "Q_beta_MeV": fmt(qb, 20),
                "rel_err_pct": fmt(100 * (qb / qb_exp - 1), 8)}

    # D1: tower limit along the charge +1 sector 2u - (3+m) = 1
    d1_direct = {}
    for m in (0, 2, 4, 6):
        n = 3 + m
        u = (n + 1) // 2
        tw = word_matrix_traces(q, e_word, n)
        d1_direct[str(m)] = score(tw[u] / mp.binomial(n, u))
    d1_closed = {}
    for m in (0, 2, 4, 6, 20, 100, 1000, 10000):
        n = 3 + m
        u = (n + 1) // 2
        z = c_e * mp.fsum(mp.binomial(m, u - a) for a in range(4) if 0 <= u - a <= m) / mp.binomial(n, u)
        d1_closed[str(m)] = score(z)
    d1_limit = score(c_e / 2)
    # D2: quantum-dimension normalisation
    d2_n3 = score(c_e / qbinom(3, 1, q))
    d2_tower = {}
    for m in (0, 2, 4, 6, 20, 100):
        n = 3 + m
        u = (n + 1) // 2
        z = c_e * mp.fsum(mp.binomial(m, u - a) for a in range(4) if 0 <= u - a <= m) / qbinom(n, u, q)
        d2_tower[str(m)] = score(z)
    # D3: the other cost-minimal lepton words, sector by sector
    words = {
        "V0^2V1": WORD,
        "V0V1V0": [(0, 1), (1, -1), (1, 1), (2, -1), (0, 1), (1, -1)],
        "V1V0^2": [(1, 1), (2, -1), (0, 1), (1, -1), (0, 1), (1, -1)],
    }
    d3 = {}
    for k, w in words.items():
        tw = word_matrix_traces(q, w, N)
        rr = mp.log(tw[2] / tw[3])
        d3[k] = {"t_L_2ups": fmt(tw[2]), "t_Omega_3ups": fmt(tw[3]),
                 "all_sectors": {str(u): fmt(tw[u], 20) for u in range(N + 1)},
                 "R2_release_over_Lambda": fmt(rr), "R2_on_ruled_unit_rel_err_pct":
                 fmt(100 * (lam * rr / qb_exp - 1), 8)}
    res["round9"] = {
        "preregistration": "docs/audits/2026-12-03-c9-lambda-round9-three-derivations-preregistration.md",
        "electron_sector_trace_c": fmt(c_e),
        "D1_tower_direct": d1_direct,
        "D1_tower_closed_form": d1_closed,
        "D1_limit_c_over_2": d1_limit,
        "D2_qdim_n3": d2_n3,
        "D2_qdim_tower": d2_tower,
        "D3_words": d3,
        "note": "Readings only. D1 limit arithmetic was done while drafting (disclosed).",
    }
    # ---- round 10: core clock (statistical dimension) + dimension-normalised rules ----
    def qi(m):
        return (q**m - q**(-m)) / (q - 1 / q)

    release_R1 = 2 * lnq
    Ds = {"A1_[2]": qi(2), "A2_[2]^2": qi(2)**2, "A3_[2]^3": qi(2)**3,
          "A4_[2]^6": qi(2)**6, "A5_[4]": qi(4), "A6_[4]^2": qi(4)**2}
    r10a = {}
    errs = []
    for k, D in Ds.items():
        lam_x = me / mp.log(D)
        cell = {"D": fmt(D), "Lambda_over_me": fmt(lam_x / me)}
        for rn, rel in (("R1", release_R1), ("R2", release_R2)):
            qb = lam_x * rel
            e = 100 * (qb / qb_exp - 1)
            errs.append(e)
            cell[rn + "_rel_err_pct"] = fmt(e, 8)
        r10a[k] = cell
    b1 = mp.log((tL / mp.binomial(6, 2)) / (tO / mp.binomial(6, 3)))
    b2 = mp.log((tL / qbinom(6, 2, q)) / (tO / qbinom(6, 3, q)))
    r10b = {}
    for k, rel in (("B1_classical_dim", b1), ("B2_quantum_dim", b2)):
        qb = lam * rel
        e = 100 * (qb / qb_exp - 1)
        errs.append(e)
        r10b[k] = {"release_over_Lambda": fmt(rel), "rel_err_pct": fmt(e, 8)}
    # chance of >=1 of 14 cells within 10 %: log-uniform over observed spread of Q/Q_exp
    ratios = [1 + e / 100 for e in errs if e > -100]
    lo, hi = min(ratios), max(ratios)
    p1 = (mp.log(mp.mpf("1.1")) - mp.log(mp.mpf("0.9"))) / (mp.log(hi) - mp.log(lo))
    p1 = min(p1, 1)
    res["round10"] = {
        "preregistration": "docs/audits/2026-12-04-c9-lambda-round10-core-clock-and-functionals-preregistration.md",
        "route_A_statistical_dimension": r10a,
        "route_B_dimension_normalised": r10b,
        "cells": len(errs),
        "cells_within_10pct": sum(1 for e in errs if abs(e) < 10),
        "chance_at_least_one_within_10pct": fmt(1 - (1 - p1) ** len(errs), 6),
        "note": "Readings only.",
    }
    # ---- round 11: thermodynamic anchor quantities of the K-weighted Gibbs state ----
    states = {
        "spin_half": [(1, 1, 0), (1, 1, 1)],                 # (n, mult, u) on 1 strand
        "full_3strand": [(3, 1, 0), (3, 3, 1), (3, 3, 2), (3, 1, 3)],
        "spin_three_half": [(3, 1, 0), (3, 1, 1), (3, 1, 2), (3, 1, 3)],
    }
    r11 = {}
    errs11 = []
    for name, lev in states.items():
        w = [(m, q ** (2 * u - n), -(2 * u - n) * lnq) for n, m, u in lev]
        Zs = mp.fsum(m * x for m, x, _ in w)
        E = mp.fsum(m * x * h for m, x, h in w) / Zs
        S = -mp.fsum(m * (x / Zs) * mp.log(x / Zs) for m, x, _ in w)
        cell = {"Z": fmt(Zs), "mean_energy": fmt(E), "entropy": fmt(S),
                "check_S_eq_lnZ_plus_E": fmt(S - (mp.log(Zs) + E))}
        for qn, val in (("E", abs(E)), ("S", S)):
            lam_x = me / val
            for rn, rel in (("R1", release_R1), ("R2", release_R2)):
                e = 100 * (lam_x * rel / qb_exp - 1)
                errs11.append(e)
                cell[qn + "_" + rn + "_rel_err_pct"] = fmt(e, 8)
            cell[qn + "_Lambda_over_me"] = fmt(lam_x / me)
        r11[name] = cell
    ratios11 = [1 + e / 100 for e in errs11 if e > -100]
    p11 = min(1, (mp.log(mp.mpf("1.1")) - mp.log(mp.mpf("0.9"))) / (mp.log(max(ratios11)) - mp.log(min(ratios11))))
    res["round11"] = {
        "preregistration": "docs/audits/2026-12-04-c9-lambda-round11-thermodynamic-anchor-preregistration.md",
        "targets": {"R1_Lambda_over_me": fmt(qb_exp / (me * release_R1)), "R2_Lambda_over_me": fmt(qb_exp / (me * release_R2)), "R1_lnD": fmt(me * release_R1 / qb_exp), "R2_lnD": fmt(me * release_R2 / qb_exp)},
        "states": r11,
        "cells": len(errs11),
        "cells_within_10pct": sum(1 for e in errs11 if abs(e) < 10),
        "chance_at_least_one_within_10pct": fmt(1 - (1 - p11) ** len(errs11), 6),
        "note": "Readings only.",
    }
    # ---- round 12: anchor read by the release's own functional ----
    lam_r1 = me / release_R1
    qb_r1 = lam_r1 * release_R1
    r2_steps = {str(u): fmt(mp.log(te[u] / te[u + 1])) for u in range(3)}
    r2_steps_dim = {str(u): fmt(mp.log((te[u] / mp.binomial(3, u)) / (te[u + 1] / mp.binomial(3, u + 1))))
                    for u in range(3)}
    r2_steps_qdim = {str(u): fmt(mp.log((te[u] / qbinom(3, u, q)) / (te[u + 1] / qbinom(3, u + 1, q))))
                     for u in range(3)}
    res["round12"] = {
        "preregistration": "docs/audits/2026-12-05-c9-lambda-round12-same-functional-anchor-preregistration.md",
        "R1_same_functional": {"Lambda_over_me": fmt(lam_r1 / me), "Q_beta_MeV": fmt(qb_r1, 20),
                               "rel_err_pct": fmt(100 * (qb_r1 / qb_exp - 1), 8)},
        "R2_electron_unit_steps_ln": r2_steps,
        "R2_electron_unit_steps_dim_normalised_ln": r2_steps_dim,
        "R2_electron_unit_steps_qdim_normalised_ln": r2_steps_qdim,
        "note": "R2 central step u=1->2 is the one-unit charge step of the electron; all-sector trace constancy makes it 0.",
    }
    out = _HERE.with_name("qbeta-c9-lambda-release-rule.witness.json")
    atomic_write_json(out, _WB.stamp_staleness_metadata(res, script_path=__file__, engine="mpmath", q0_anchor="proton"), indent=1)
    print(out)
    print("jimbo", res["jimbo_check"])
    for k, v in scored.items():
        print(f"{k:48s} {v['release_over_Lambda'][:10]} {v['rel_err_pct']}")
    print("need", fmt(need, 12), "alpha", fmt(alpha, 12))
    print("round7", res["round7"]["grid_forced_rules"])
    print("R2 needs Lambda/me", res["round7"]["R2_needed_Lambda_over_me"])
    print("within3", res["round7"]["selection_check"]["cells_within_3pct"])
    print("round8", res["round8"])
    print("round9", res["round9"])
    print("round10", res["round10"])
    print("round11", res["round11"])
    print("round12", res["round12"])
    print("within10", res["round7"]["selection_check"]["cells_within_10pct"])


if __name__ == "__main__":
    main()
