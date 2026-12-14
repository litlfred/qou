#!/usr/bin/env python3
"""Where the alpha-decay Q error of the production binding comes from (scope a, diagnostic only).

Nothing is fitted and nothing is wired. AME2020 (library/ame-2020) is the comparison side only.
mpmath throughout (repo compute dps); medians are taken on mpf values.

Frame (exact, atomic masses, B = Z*D_H + N*D_n - D):
    Q_alpha(Z, N) = B(Z-2, N-2) + B(2, 2) - B(Z, N)
    dQ_alpha      = e(Z-2, N-2) - e(Z, N) + e(2, 2),     e = B_model - B_AME
The production table has no 4He row, so B(2, 2) is the measured value (e(2, 2) = 0): the
numbers below isolate the parent-daughter step, which carries 98 % of the error
(docs/audits/2026-12-04-error-attribution.md).

D1  smooth / rough split.  For each transition, "smooth" is the mean dQ of the other transitions
    with the same N - Z within |dA| <= 8; "rough" is the rest.  The same filter is applied to the
    model's strong step, its Coulomb step, its shell step and to Q_AME itself.
D2  cell anatomy of the strong step at the worst stretch (A = 202..226), from the production
    evaluator's own edge / face / tetrahedron / hinge counts.
D3  Coulomb counterfactual: production Coulomb (ball, c = q0^2) swapped for the FCC site-sum
    Coulomb of PR #12608 (d = 3/2 lambda_pi, a = lambda_pi/2; 1.8 % on 36 mirror pairs), no other change.
D4  the same alpha numbers on the placement arms of PR #12901 (row p_pref, S_A average, ground state).
"""
from __future__ import annotations

import collections
import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
for p in (ROOT / "computations", ROOT / "computations/probes/coulomb_lattice_strand_sum",
          ROOT / "computations/probes/coulomb_alpha_one_radius"):
    sys.path.insert(0, str(p))
import _path_bridge  # noqa: F401,E402
import mpmath as mp  # noqa: E402

from _precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)

set_compute_dps()
mpf = mp.mpf


def median(v):
    v = sorted(v)
    n = len(v)
    return v[n // 2] if n % 2 else (v[n // 2 - 1] + v[n // 2]) / 2


def load():
    ame = json.loads((ROOT / "library/ame-2020/values.json").read_text(), parse_float=str)
    dH = mpf(ame["h-1"]["mass_excess_keV"]) / 1000
    dN = mpf(ame["n-1"]["mass_excess_keV"]) / 1000
    BA, est = {}, {}
    for v in ame.values():
        if isinstance(v, dict) and "Z" in v:
            k = (v["Z"], v["N"])
            BA[k] = v["Z"] * dH + v["N"] * dN - mpf(v["mass_excess_keV"]) / 1000
            est[k] = bool(v.get("estimated"))
    mt = json.loads((ROOT / "computations/mass-table-comprehensive.witness.json").read_text(), parse_float=str)
    comp = {}
    for r in mt["data"]["rows"]:
        k = (r["Z"], r["N"])
        if r.get("B_pred_MeV") is not None and k not in comp:
            comp[k] = r
    return BA, est, comp, dN - dH


def g(r, key):
    return mpf(r[key]) if r.get(key) else mpf(0)


def alpha_rows(B, BA, est):
    e = {k: B[k] - BA[k] for k in B if k in BA and not est[k]}
    out = []
    for (Z, N) in e:
        d = (Z - 2, N - 2)
        if d in e:
            Q = BA[d] + BA[(2, 2)] - BA[(Z, N)]
            if Q > mpf("0.5"):
                out.append({"Z": Z, "N": N, "A": Z + N, "I": N - Z, "Q": Q, "dq": e[d] - e[(Z, N)]})
    return out, e


def split(rows, key):
    by = collections.defaultdict(list)
    for t in rows:
        by[t["I"]].append(t)
    sm, rg = [], []
    for t in rows:
        nb = [u[key] for u in by[t["I"]] if u is not t and abs(u["A"] - t["A"]) <= 8]
        if len(nb) >= 2:
            s = mp.fsum(nb) / len(nb)
            sm.append(s)
            rg.append(t[key] - s)
    return sm, rg


def summary(rows):
    sm, rg = split(rows, "dq")
    tot = mp.fsum(t["dq"] ** 2 for t in rows)
    return {"n": len(rows),
            "median_abs_rel_pct": median([100 * abs(t["dq"]) / t["Q"] for t in rows]),
            "median_abs_MeV": median([abs(t["dq"]) for t in rows]),
            "median_signed_MeV": median([t["dq"] for t in rows]),
            "median_signed_heavy_A_gt_150_MeV": median([t["dq"] for t in rows if t["A"] > 150]),
            "median_abs_smooth_MeV": median([abs(x) for x in sm]),
            "median_abs_rough_MeV": median([abs(x) for x in rg]),
            "rough_share_of_sum_sq": mp.fsum(x ** 2 for x in rg) / tot}


def main() -> int:
    BA, est, comp, _qn = load()
    BP = {k: mpf(r["B_pred_MeV"]) for k, r in comp.items()}
    rows, e = alpha_rows(BP, BA, est)
    out = {"D1_production": summary(rows)}

    def S(r):
        return g(r, "B_pred_MeV") + g(r, "E_C_corpus_MeV") - g(r, "B_shell_MeV")
    for t in rows:
        rp, rd = comp[(t["Z"], t["N"])], comp[(t["Z"] - 2, t["N"] - 2)]
        t["dS"], t["dEC"], t["dsh"] = S(rd) - S(rp), g(rp, "E_C_corpus_MeV") - g(rd, "E_C_corpus_MeV"), \
            g(rd, "B_shell_MeV") - g(rp, "B_shell_MeV")
    out["D1_rough_by_component_median_abs_MeV"] = {
        k: median([abs(x) for x in split(rows, k)[1]]) for k in ("dS", "dEC", "dsh", "Q")}

    # D2: cell anatomy of the strong step across A = 202..226
    import tetrahedral_3d_simplicial_binding as T
    from q_parameter import q_at
    from codata_constants import M_E_MEV, M_P_MEV_VALIDATION
    ev = T.TetrahedralSimplicialEvaluator(q_at(40), mpf(str(M_E_MEV)), mpf(str(M_P_MEV_VALIDATION)), max_a=300)

    def parts(Z, N):
        A = Z + N
        c = ev.complex_for_a(A)
        pp, npf = c["p_pref"], c["n_pref"]
        z = min(Z, N)
        is_p = [False] * A
        for idx in (pp[:z] if z <= len(pp) else pp + npf[: z - len(pp)]):
            is_p[idx] = True
        bl = ev.b_pair_mev * ev.w_like_ratio
        return {"edge": mp.fsum(ev.b_pair_mev if is_p[u] != is_p[v] else bl for u, v, _ in c["edge_caps"]) / 2,
                "face": ev.b_pair_mev * ev.rho_q1 * mp.fsum(
                    cc for i, j, k, cc in c["tri_caps"] if (is_p[i] + is_p[j] + is_p[k]) in (1, 2)),
                "tet": ev.b_pair_mev * ev.rho_q1 ** 2 * mp.fsum(
                    cc for i, j, k, m, cc in c["tet_caps"] if is_p[i] + is_p[j] + is_p[k] + is_p[m] == 2),
                "hinge": ev.w_hinge * mp.fsum(cc for _u, _v, t1, t2, cc in c["hinge_caps"]
                                              if sum(is_p[x] for x in t1) == 2 and sum(is_p[x] for x in t2) == 2)}
    d2 = []
    for (Z, N) in [(80, 122), (82, 124), (84, 126), (86, 128), (88, 130), (90, 132), (91, 133), (92, 134)]:
        a, b = parts(Z, N), parts(Z - 2, N - 2)
        row = {k: b[k] - a[k] for k in a}
        row["total"] = mp.fsum(row.values())
        d2.append({"Z": Z, "N": N, "A": Z + N, "step_daughter_minus_parent_MeV": row})
    out["D2_cell_anatomy"] = d2

    # D3: Coulomb counterfactual
    import lattice_strand_sum_probe as L
    P = L.P
    q0 = P.q_at(dps=P.WORK_DPS)
    hbar_c = (P.codata("Planck constant").value / (2 * mp.pi) * P.codata("speed of light in vacuum").value
              / (P.codata("elementary charge").value * mpf("1e6"))) * mpf("1e15")
    lam = hbar_c / P.ALPHA.M_PI_CHARGED_MEV
    aq = 1 / P.ALPHA.solve_form_b_alpha_inv(q0)
    cache = {}

    def ec_site(Z, A):
        if Z < 2:
            return mpf(0)
        if A not in cache:
            cache[A] = L.S_sum(L.pair_distances(A), mpf(3) / 2 * lam, lam / 2, aq, hbar_c)
        return mpf(Z * (Z - 1)) / (A * (A - 1)) * cache[A]
    BP2 = {k: BP[k] + g(comp[k], "E_C_corpus_MeV") - ec_site(k[0], sum(k)) for k in e}
    out["D3_site_coulomb"] = summary(alpha_rows(BP2, BA, est)[0])

    # D4: PR #12901 placement arms
    bb = json.loads((ROOT / "computations/probes/strong_ground_state_placement/binding-by-placement.json").read_text())
    for arm in ("row_p_pref", "S_A_average", "ground_state"):
        B = {(Z, A - Z): mpf(v[arm]) for kk, v in bb.items() for A, Z in [tuple(map(int, kk.split(",")))]}
        out[f"D4_{arm}"] = summary(alpha_rows(B, BA, est)[0])

    def ser(x):
        if isinstance(x, dict):
            return {k: ser(v) for k, v in x.items()}
        if isinstance(x, list):
            return [ser(v) for v in x]
        return mp.nstr(x, 8) if isinstance(x, mp.mpf) else x
    out = ser(out)
    (HERE / "diagnose.out.json").write_text(json.dumps(out, indent=1, ensure_ascii=False, default=_mpf_strict_json_default) + "\n")
    print(json.dumps(out, indent=1, ensure_ascii=False, default=_mpf_strict_json_default))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
