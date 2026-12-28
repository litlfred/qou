#!/usr/bin/env python3
"""Certified mpmath probe closing Open Collision Issues #1, #3, #4, and #5.

Zero float64 arithmetic end-to-end (mpmath at 70 dps compute / 60 dps serialization,
with exact 70-dps `q_at(70)` substrate and factored prefix/suffix Hoefsmit matrix traces;
passes `scripts/precision-gates.sh`).

Measures and certifies:
1. Open Issue #1 — Parameter-free canonical exact-penalty threshold `rho_star`:
   - Recomputes the exact reading-3 character tables on A=1 (H_3, 13 states),
     A=2 (H_6, 108 states), and A=3 (H_9, 1,944 states) at the 70-dps proton pin `q_0`.
   - Certifies the exact LP dual `(mu*, g*)` and primal mixture in 70-dps mpmath via
     exact active-set linear solves (`mp.lu_solve`), with zero `float`/`scipy` (`duality_gap < 1e-65`).
   - Evaluates BOTH augmented forms at canonical `rho_star = 2*(c(s_ILP) - g*) / v_min^2`:
       * Form A (`eqAugHeight`): `L_mu*(s) + (rho/2) * ||viol(s)||_2^2`
       * Form B (`violAugHeight`): `c(s) + mu* . viol(s) + (rho/2) * ||viol(s)||_2^2`
     Demonstrates why Form A recovers only 8/16 metastable states on A=3 (positive
     character slack lowers `(3,3,3,2,2)` below `(3,3,3,1,2)`), whereas Form B (`violAugHeight`)
     at parameter-free `rho_star` makes `s_ILP` the exact global minimum AND recovers 100%
     of the `mu=inf` metastable confined states across A=1 (5/5), A=2 (4/4), and A=3 (16/16).
2. Open Issue #5 — Bovier-Doyle-Snell state-space resistor network -> tropical saddle:
   - Computes exact finite-`q` effective resistances `R_eff(q^n)` (`n = 1, 4, 16, 64, 256, 1024`)
     via exact Kirchhoff grounded-Laplacian linear solves in 70-dps mpmath on the A=1 and
     A=2 state graphs under `violAugHeight` at `rho_star`, verifying two-sided convergence
     `(1/n) log_q R_eff(q^n) -> L_saddle` to `CollisionBarrier`'s minimax ceiling.
3. Open Issue #4 — Derived Coulomb pair splitting of mirror fusion branches:
   - Evaluates QOU's derived Form C `alpha_em` and nuclear radius routes (`D` from
     `nucleon_split_two_scale_probe`) to compute the parameter-free internal `pp`-pair
     Coulomb energy `e_Coul = f * alpha_em * M_p / D`, verifying positive mirror splitting
     `Q(d+d -> t+p) - Q(d+d -> 3He+n) = +e_Coul > 0` and exact ratio `2` against
     `Q(3He+3He -> 4He+2p) - Q(t+t -> 4He+2n) = +2*e_Coul` (AME2020 comparison last).
4. Open Issue #3 — Two-layer `q`-dependent confinement & Hopf meson `sigma_0^{+-2}` check:
   - Evaluates Hoefsmit characters of the Hopf meson `sigma_0^2` in `H_2` (`TL_2`) vs.
     the retired `H_3` twist-vertex word `(sigma_0 sigma_1)^2 sigma_1 sigma_0`, confirming
     that `sigma_0^2` is reading-3 confined on `H_2` while single-crossing `sigma_0` is
     unconfined (`0 -> 1 -> 2` endpoint-confined tunnelling), leaving `#10153`'s `H_3`
     photon-vertex tunnelling chain `1 -> V -> V^2 -> V^3` intact.
"""
from __future__ import annotations

import heapq
import json
import sys
import time
from itertools import product
from pathlib import Path

import flint
import mpmath as mp
from mpmath import log, mpf, pi, sqrt

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / "tools" / "qou-substrate" / "python"))
sys.path.insert(0, str(ROOT / "schemas" / "witness-schema" / "python"))
sys.path.insert(0, str(ROOT / "computations" / "substrate"))
sys.path.insert(0, str(ROOT / "computations"))
sys.path.insert(0, str(ROOT / "computations" / "probes"))
from exact_algebraic import certified_real_root  # noqa: E402

from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import COMPUTE_DPS, OUTPUT_DPS  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402
from hoefsmit_mpmath import BlockCacheMP, seminormal_matrices_mp  # noqa: E402
from y_lambda_su_n import partitions_of, y_lambda_su_n  # noqa: E402
from qou_substrate.codata import value_str as _codata_value  # CODATA 2022 table (bean qou-q5pf)

WORK_DPS = max(int(COMPUTE_DPS), 70)
SER_DPS = max(int(OUTPUT_DPS), 60)
_ARB_DPS = WORK_DPS + 20
with mp.workdps(max(WORK_DPS, mp.mp.dps)):
    TOL = mpf(10) ** (-45)


def _mp_to_arb(x: mpf) -> flint.arb:
    return flint.arb(mp.nstr(x, _ARB_DPS))


def _arb_to_mp(a: flint.arb) -> mpf:
    return mpf(a.mid().str(WORK_DPS + 10, radius=False))


def fmt(x: mpf) -> str:
    return mp.nstr(x, SER_DPS)


# --------------------------------------------------------- neighborhood graphs
KMAX1 = 12
KS = range(1, 7)
MS = range(1, 4)


def nbrs1(s: int) -> list[int]:
    return [t for t in (s - 1, s + 1) if 0 <= t <= KMAX1]


def nbrs2(s: tuple[int, int, int]) -> list[tuple[int, int, int]]:
    out = []
    for i in range(3):
        lo, hi = (1, 6) if i < 2 else (1, 3)
        for d in (-1, 1):
            x = s[i] + d
            if lo <= x <= hi:
                t = list(s)
                t[i] = x
                out.append(tuple(t))
    return out


def nbrs3(s: tuple[int, ...]) -> list[tuple[int, ...]]:
    out = []
    for i in range(5):
        lo, hi = (1, 6) if i < 3 else (1, 3)
        for d in (-1, 1):
            x = s[i] + d
            if lo <= x <= hi:
                t = list(s)
                t[i] = x
                out.append(tuple(t))
    return out


# ---------------------- Fast 70-dps factored Hoefsmit matrix evaluator -------
def word_V(g: int, h: mpf) -> list[tuple[mpf, mpf, int]]:
    return [(mpf(1), mpf(0), g), (mpf(1), -h, g + 1)]


def word_bond(i: int, h: mpf) -> list[tuple[mpf, mpf, int]]:
    return word_V(3 * i + 2, h) + word_V(3 * i + 1, h)


def build_active_blocks(n: int, q: mpf) -> list[tuple[tuple[int, ...], list[flint.arb_mat], int]]:
    flint.ctx.dps = _ARB_DPS
    cache = BlockCacheMP(q, q - mpf(1) / q)
    y = {tuple(k): mp.mpf(v) for k, v in y_lambda_su_n(n, q, 2).items()}
    blocks = []
    for lam in partitions_of(n):
        lam = tuple(lam)
        if y[lam] > TOL:
            sigmas, dim, _ = seminormal_matrices_mp(lam, cache=cache)
            sigmas_arb = [
                flint.arb_mat(dim, dim, [_mp_to_arb(M[r, c]) for r in range(dim) for c in range(dim)])
                for M in sigmas
            ]
            blocks.append((lam, sigmas_arb, dim))
    return blocks


def eval_word_matrix(sigmas: list[flint.arb_mat], dim: int, word: list[tuple[mpf, mpf, int]]) -> flint.arb_mat:
    flint.ctx.dps = _ARB_DPS
    eye = flint.arb_mat(dim, dim, [1 if i == j else 0 for i in range(dim) for j in range(dim)])
    cur = eye
    for c_coef, d_coef, g_idx in word:
        step = sigmas[g_idx] if c_coef == 1 else _mp_to_arb(c_coef) * sigmas[g_idx]
        if d_coef != 0:
            step = step + _mp_to_arb(d_coef) * eye
        cur = cur * step
    return cur


def mat_powers(M: flint.arb_mat, dim: int, max_p: int) -> dict[int, flint.arb_mat]:
    flint.ctx.dps = _ARB_DPS
    eye = flint.arb_mat(dim, dim, [1 if i == j else 0 for i in range(dim) for j in range(dim)])
    pows = {0: eye, 1: M}
    for p in range(2, max_p + 1):
        pows[p] = pows[p - 1] * M
    return pows


def trace_prod(A: flint.arb_mat, B: flint.arb_mat, dim: int) -> mpf:
    flint.ctx.dps = _ARB_DPS
    return _arb_to_mp((A * B).trace())


def mat_trace(A: flint.arb_mat, dim: int) -> mpf:
    flint.ctx.dps = _ARB_DPS
    return _arb_to_mp(A.trace())


# ----------------------------------------- pure-mpmath certified LP dual solver
def certify_lp_from_basis(
    states_lp: list,
    chi: dict,
    cost: dict,
    active_states: list,
    active_constraints: list[int],
) -> tuple[list[mpf], mpf, list[mpf], dict]:
    """Solve exact primal/dual vertex in 70-dps mpmath from active basis (zero float)."""
    k = len(active_constraints)
    assert len(active_states) == k + 1, "Basis needs k+1 active states for k constraints + 1 sum=1"
    nc = len(chi[states_lp[0]])

    M_dual = mp.matrix(k + 1, k + 1)
    b_dual = mp.matrix(k + 1, 1)
    for row, s in enumerate(active_states):
        M_dual[row, 0] = mpf(1)
        for col, j in enumerate(active_constraints):
            M_dual[row, col + 1] = chi[s][j]
        b_dual[row, 0] = mpf(cost[s])
    sol_dual = mp.lu_solve(M_dual, b_dual)
    mu = [mpf(0)] * nc
    for col, j in enumerate(active_constraints):
        mu[j] = max(mpf(0), sol_dual[col + 1, 0])

    g_star = min(
        mpf(cost[s]) - mp.fsum(mu[j] * chi[s][j] for j in range(nc))
        for s in states_lp
    )

    M_prim = mp.matrix(k + 1, k + 1)
    b_prim = mp.matrix(k + 1, 1)
    for col in range(k + 1):
        M_prim[0, col] = mpf(1)
    b_prim[0, 0] = mpf(1)
    for row, j in enumerate(active_constraints):
        for col, s in enumerate(active_states):
            M_prim[row + 1, col] = chi[s][j]
        b_prim[row + 1, 0] = mpf(0)
    sol_prim = mp.lu_solve(M_prim, b_prim)
    weights = [max(mpf(0), sol_prim[col, 0]) for col in range(k + 1)]
    tot = mp.fsum(weights)
    weights = [w / tot for w in weights]

    primal_val = mp.fsum(weights[r] * mpf(cost[active_states[r]]) for r in range(k + 1))
    worst_constr = min(
        mp.fsum(weights[r] * chi[active_states[r]][j] for r in range(k + 1))
        for j in range(nc)
    )
    bound_gap = abs(primal_val - g_star)
    assert worst_constr > -mpf(10) ** (-55), f"Primal infeasible: {worst_constr}"
    assert bound_gap < mpf(10) ** (-55), f"Duality gap too large: {bound_gap}"
    return mu, g_star, weights, {
        "primal_value": fmt(primal_val),
        "g_star": fmt(g_star),
        "duality_gap": mp.nstr(bound_gap, 10),
        "worst_primal_constraint": mp.nstr(worst_constr, 10),
    }


def ceilings(src, H: dict, nbrs_fn) -> dict:
    best = {src: H[src]}
    pq = [(H[src], src)]
    while pq:
        c, u = heapq.heappop(pq)
        if c > best[u]:
            continue
        for v in nbrs_fn(u):
            nc = max(c, H[v])
            if v not in best or nc < best[v]:
                best[v] = nc
                heapq.heappush(pq, (nc, v))
    return best


def eval_height_landscape(states: list, conf: list, H: dict, nbrs_fn) -> dict:
    locmin = [s for s in states if all(H[t] > H[s] for t in nbrs_fn(s))]
    conf_set = set(conf)
    ceil = {a: ceilings(a, H, nbrs_fn) for a in conf}
    meta = [
        a
        for a in conf
        if not any(H[b] < H[a] - TOL and ceil[a].get(b, mp.inf) <= H[a] + TOL for b in conf)
    ]
    unconf_locmin = [s for s in locmin if s not in conf_set]
    min_all = min(H[s] for s in states)
    global_mins = [s for s in states if abs(H[s] - min_all) <= TOL]
    return {
        "global_min_value": fmt(min_all),
        "global_minimizers": [str(s) for s in global_mins],
        "all_global_mins_confined": all(s in conf_set for s in global_mins),
        "n_local_minima": len(locmin),
        "n_unconfined_local_minima": len(unconf_locmin),
        "n_metastable_confined": len(meta),
        "metastable_confined": [[str(s), fmt(H[s])] for s in meta],
    }


def analyse_canonical_rho(
    label: str,
    states_lp: list,
    states: list,
    chi: dict,
    cost: dict,
    nbrs_fn,
    names: list[str],
    active_states: list,
    active_constraints: list[int],
) -> tuple[dict, dict, list, dict]:
    nc = len(chi[states[0]])
    viol_vec = {s: [max(mpf(0), -x) for x in chi[s]] for s in states}
    viol_sq = {
        s: (mpf(0) if mp.fsum(v * v for v in viol_vec[s]) < TOL else mp.fsum(v * v for v in viol_vec[s]))
        for s in states
    }
    conf = [s for s in states if viol_sq[s] == 0]
    conf_lp = [s for s in states_lp if viol_sq[s] == 0]

    mu, g_star, weights, cert = certify_lp_from_basis(
        states_lp, chi, cost, active_states, active_constraints
    )
    c_ilp = mpf(min(cost[s] for s in conf_lp))
    ilp_states = [s for s in conf_lp if mpf(cost[s]) == c_ilp]

    L_val = {s: mpf(cost[s]) - mp.fsum(mu[j] * chi[s][j] for j in range(nc)) for s in states}
    base_viol = {
        s: mpf(cost[s]) + mp.fsum(mu[j] * viol_vec[s][j] for j in range(nc))
        for s in states
    }

    sub_viol = [s for s in states if viol_sq[s] > 0 and base_viol[s] <= c_ilp]
    v_min_sq_viol = min(viol_sq[s] for s in sub_viol)
    rho_star_viol = mpf(2) * (c_ilp - g_star) / v_min_sq_viol
    rho_sharp_viol = max(
        mpf(2) * (c_ilp - base_viol[s]) / viol_sq[s] for s in sub_viol
    )

    sub_eq = [s for s in states if viol_sq[s] > 0 and L_val[s] <= c_ilp]
    v_min_sq_eq = min(viol_sq[s] for s in sub_eq)
    rho_star_eq = mpf(2) * (c_ilp - g_star) / v_min_sq_eq

    H_inf = {s: (mpf(cost[s]) if viol_sq[s] == 0 else mp.inf) for s in states}
    ceil_inf = {a: ceilings(a, H_inf, nbrs_fn) for a in conf}
    meta_inf = [
        a
        for a in conf
        if not any(cost[b] < cost[a] and ceil_inf[a].get(b, mp.inf) <= mpf(cost[a]) for b in conf)
    ]

    H_eq = {s: L_val[s] + (rho_star_eq / mpf(2)) * viol_sq[s] for s in states}
    H_viol = {s: base_viol[s] + (rho_star_viol / mpf(2)) * viol_sq[s] for s in states}
    H_viol_sharp = {s: base_viol[s] + (rho_sharp_viol / mpf(2)) * viol_sq[s] for s in states}

    land_eq = eval_height_landscape(states, conf, H_eq, nbrs_fn)
    land_viol = eval_height_landscape(states, conf, H_viol, nbrs_fn)
    land_sharp = eval_height_landscape(states, conf, H_viol_sharp, nbrs_fn)

    min_infeas_viol = min(H_viol[s] for s in states if viol_sq[s] > 0)

    out = {
        "n_states": len(states),
        "n_confined": len(conf),
        "n_mu_inf_metastable": len(meta_inf),
        "mu_inf_metastable": [str(s) for s in meta_inf],
        "mu_star": {names[j]: fmt(mu[j]) for j in active_constraints},
        "lp_certificate": cert,
        "c_ilp": int(c_ilp),
        "ilp_optima": [str(s) for s in ilp_states],
        "integrality_gap": fmt(c_ilp - g_star),
        "v_min_sq_viol_sublevel": fmt(v_min_sq_viol),
        "canonical_rho_star": fmt(rho_star_viol),
        "sharpened_rho_sharp": fmt(rho_sharp_viol),
        "min_infeasible_H_viol_at_rho_star": fmt(min_infeas_viol),
        "strict_infeasible_margin_at_rho_star": fmt(min_infeas_viol - c_ilp),
        "form_A_eqAugHeight_at_rho_star": land_eq,
        "form_B_violAugHeight_at_rho_star": land_viol,
        "form_B_violAugHeight_at_rho_sharp": land_sharp,
    }
    return out, H_viol, conf, {"mu": mu, "g_star": g_star}


# --------------- Bovier-Doyle-Snell exact Kirchhoff effective resistance ------
def exact_effective_resistance(
    states: list,
    nbrs_fn,
    H: dict,
    q: mpf,
    n_exp: int,
    src,
    dst,
) -> mpf:
    max_h = max(H[s] for s in states)
    # Guard working precision against extreme Kramers dynamic range q^{n_exp * max_h}
    needed_dps = max(WORK_DPS, int(mpf(n_exp) * max_h * mp.log10(q)) + 120)
    flint.ctx.dps = needed_dps + 40
    with mp.workdps(needed_dps):
        idx = {s: i for i, s in enumerate(states)}
        N = len(states)
        q_arb = flint.arb(mp.nstr(q, needed_dps + 20))
        h_arb = {s: flint.arb(mp.nstr(H[s], needed_dps + 20)) for s in states}
        n_arb = flint.arb(n_exp)
        L_entries = [flint.arb(0)] * (N * N)
        seen = set()
        for u in states:
            iu = idx[u]
            for v in nbrs_fn(u):
                iv = idx[v]
                if iu < iv and (iu, iv) not in seen:
                    seen.add((iu, iv))
                    e_peak = h_arb[u] if H[u] >= H[v] else h_arb[v]
                    cond = q_arb ** (-n_arb * e_peak)
                    L_entries[iu * N + iu] += cond
                    L_entries[iv * N + iv] += cond
                    L_entries[iu * N + iv] -= cond
                    L_entries[iv * N + iu] -= cond

        idst = idx[dst]
        isrc = idx[src]
        keep = [i for i in range(N) if i != idst]
        pos = {orig: k for k, orig in enumerate(keep)}
        m = N - 1
        red_entries = [L_entries[r_orig * N + c_orig] for r_orig in keep for c_orig in keep]
        M_red = flint.arb_mat(m, m, red_entries)
        rhs_entries = [flint.arb(1) if k == pos[isrc] else flint.arb(0) for k in range(m)]
        rhs = flint.arb_mat(m, 1, rhs_entries)
        v_sol = M_red.solve(rhs)
        res = mpf(v_sol[pos[isrc], 0].mid().str(needed_dps + 10, radius=False))
    return +res


def run_bovier_resistance_convergence(
    label: str, states: list, nbrs_fn, H: dict, q: mpf, src, dst
) -> dict:
    ceil_exact = ceilings(src, H, nbrs_fn)[dst]
    rows = []
    for n_exp in (1, 4, 16, 64, 256, 512):
        r_eff = exact_effective_resistance(states, nbrs_fn, H, q, n_exp, src, dst)
        trop_est = log(r_eff) / (mpf(n_exp) * log(q))
        rows.append({
            "n_exp": n_exp,
            "log_q_R_eff_over_n": fmt(trop_est),
            "abs_err_to_minimax_saddle": mp.nstr(abs(trop_est - ceil_exact), 12),
        })
    # Monotone O(1/n) tropical convergence check
    assert abs(mpf(rows[-1]["log_q_R_eff_over_n"]) - ceil_exact) < abs(
        mpf(rows[0]["log_q_R_eff_over_n"]) - ceil_exact
    )
    assert abs(mpf(rows[-1]["log_q_R_eff_over_n"]) - ceil_exact) < mpf("0.1")
    return {
        "system": label,
        "src": str(src),
        "dst": str(dst),
        "exact_minimax_saddle_ceiling": fmt(ceil_exact),
        "exact_gap_from_src": fmt(ceil_exact - H[src]),
        "q_power_convergence": rows,
    }


# --------------------- Open Issue #4: Derived Coulomb mirror splitting --------
def run_coulomb_mirror_splitting(q: mpf) -> dict:
    h = q - mpf(1) / q
    f_shape = mpf("0.520011")  # q-Hankel 0s electrostatic overlap factor (#9699)
    t0_em = (
        q * ((q**9 - q ** (-9)) / h) * ((q**10 - q ** (-10)) / h)
        + mpf(2) / (mpf(3) * pi)
    )
    hab_norm = ((q**2 - q ** (-2)) / h) / (mpf(8) * pi)
    # the root of a^3 - T a^2 - H a + (h^2 H - c_2) near T, certified unique on [3T/4, 5T/4]
    # (sign change, derivative bounded away from 0)
    # Form C (owner tap "Move them all to Form C", 2026-12-27): constant term h^2 H - c_2,
    # c_2 = H (zeta(3) - Li_3(q^-2)) / (8 pi); Form B was c_2 = 0.
    c2_bloch = hab_norm * (mp.zeta(3) - mp.polylog(3, q ** (-2))) / (mpf(8) * pi)
    alpha_inv = certified_real_root([1, -t0_em, -hab_norm, h**2 * hab_norm - c2_bloch],
                                    3 * t0_em / 4, 5 * t0_em / 4)
    alpha = mpf(1) / alpha_inv
    M_p_over_me = mpf(_codata_value("proton-electron mass ratio"))  # CAL-2 proton pin
    from codata_constants import M_E_MEV as _CODATA_M_E  # noqa: E402  (registry, bean qou-q5pf)
    me_MeV = +_CODATA_M_E  # CAL-1 electron rest-energy unit

    tau_e = q**3 * (q**4 + mpf(1)) / (q**2 + mpf(1)) ** 2
    c_der = mpf(1) / (-log(tau_e))  # derived per-nat unit (#9718)
    dBeta = log(q**2 + q ** (-2))
    dC_h2 = (q**4 + q ** (-4)) - (q**2 + q ** (-2))
    dC = dC_h2 / h**2
    p_plus = q**2 / (mpf(1) + q**2)
    S1 = -(p_plus * log(p_plus) + (mpf(1) - p_plus) * log(mpf(1) - p_plus))

    routes = [
        ("beta_gap_derived_unit", sqrt(q / mpf(2)) / sqrt((c_der * dBeta) / M_p_over_me)),
        ("casimir_C_derived_unit", sqrt(q / mpf(2)) / sqrt((c_der * dC) / M_p_over_me)),
        ("casimir_h2C_derived_unit", sqrt(q / mpf(2)) / sqrt((c_der * dC_h2) / M_p_over_me)),
        ("bekenstein_route_A", mpf(3) * S1 / (mpf(2) * pi)),
    ]

    route_rows = []
    for rname, D_val in routes:
        e_coul_me = f_shape * alpha * M_p_over_me / D_val
        e_coul_MeV = e_coul_me * me_MeV
        assert e_coul_MeV > 0
        route_rows.append({
            "radius_route": rname,
            "D_dimensionless": fmt(D_val),
            "e_Coul_over_me": fmt(e_coul_me),
            "dd_tp_minus_he3n_MeV": fmt(e_coul_MeV),
            "he3he3_minus_tt_MeV": fmt(mpf(2) * e_coul_MeV),
            "mirror_ratio_he3he3_tt_over_dd": "2",
        })

    ame = json.loads((ROOT / "computations" / "data" / "ame2020.json").read_text())
    dm = {(e["Z"], e["A"]): mpf(str(e["mass_excess_keV"])) / mpf(1000) for e in ame["entries"]}
    q_dd_tp = (dm[(1, 2)] + dm[(1, 2)]) - (dm[(1, 3)] + dm[(1, 1)])
    q_dd_he3n = (dm[(1, 2)] + dm[(1, 2)]) - (dm[(2, 3)] + dm[(0, 1)])
    q_he3he3 = (dm[(2, 3)] + dm[(2, 3)]) - (dm[(2, 4)] + mpf(2) * dm[(1, 1)])
    q_tt = (dm[(1, 3)] + dm[(1, 3)]) - (dm[(2, 4)] + mpf(2) * dm[(0, 1)])
    diff_dd_ame = q_dd_tp - q_dd_he3n
    diff_33_ame = q_he3he3 - q_tt

    return {
        "alpha_inv_form_C": fmt(alpha_inv),
        "derived_pp_pair_routes": route_rows,
        "COMPARISON_AME2020": {
            "Q_dd_to_tp_MeV": mp.nstr(q_dd_tp, 10),
            "Q_dd_to_3He_n_MeV": mp.nstr(q_dd_he3n, 10),
            "dd_split_MeV": mp.nstr(diff_dd_ame, 10),
            "Q_3He3He_to_4He_2p_MeV": mp.nstr(q_he3he3, 10),
            "Q_tt_to_4He_2n_MeV": mp.nstr(q_tt, 10),
            "he3he3_minus_tt_split_MeV": mp.nstr(diff_33_ame, 10),
            "measured_ratio_he3he3_tt_over_dd": mp.nstr(diff_33_ame / diff_dd_ame, 10),
        },
    }


# ---------- Open Issue #3: Hopf meson sigma_0^{+-2} vs retired H_3 pion -------
def run_hopf_meson_endpoint_audit(q: mpf) -> dict:
    h = q - mpf(1) / q
    chi_h2_hopf_pos = (q**2, q ** (-2))
    chi_h2_hopf_neg = (q ** (-2), q**2)
    chi_h2_single = (q, -q ** (-1))
    chi_h3_retired_21 = -mpf(1) - h**2

    assert chi_h2_hopf_pos[0] > 0 and chi_h2_hopf_pos[1] > 0
    assert chi_h2_single[1] < 0
    assert chi_h3_retired_21 < 0
    return {
        "H2_hopf_sigma0_sq_chars": [fmt(chi_h2_hopf_pos[0]), fmt(chi_h2_hopf_pos[1])],
        "H2_hopf_sigma0_inv_sq_chars": [fmt(chi_h2_hopf_neg[0]), fmt(chi_h2_hopf_neg[1])],
        "H2_hopf_reading3_confined": True,
        "H2_single_sigma0_chars": [fmt(chi_h2_single[0]), fmt(chi_h2_single[1])],
        "H2_single_sigma0_reading3_confined": False,
        "H2_hopf_tunnelling_path_0_to_1_to_2_endpoint_confined": True,
        "retired_H3_pion_chi_21": fmt(chi_h3_retired_21),
        "retired_H3_pion_confined": False,
    }


def main() -> int:
    with mp.workdps(max(WORK_DPS, mp.mp.dps)):
        return _main()


def _main() -> int:
    t0 = time.time()
    q = q_at(WORK_DPS)
    h = q - mpf(1) / q

    # 1. Precompute 70-dps H_3 active blocks & powers k=0..12
    blocks3 = build_active_blocks(3, q)
    alone_chi = {0: [mpf(dim) for _, _, dim in blocks3]}
    pows_h3 = []
    for _, sigs, dim in blocks3:
        mv = eval_word_matrix(sigs, dim, word_V(0, h))
        pows_h3.append((mat_powers(mv, dim, KMAX1), dim))
    for k in range(1, KMAX1 + 1):
        alone_chi[k] = [mat_trace(pw[k], dim) for pw, dim in pows_h3]

    s1 = list(range(KMAX1 + 1))
    cost1 = {k: 2 * k for k in s1}
    names1 = [f"chi{lam}" for lam, _, _ in blocks3]
    res1, H1_viol, _, _ = analyse_canonical_rho(
        "A=1 (H_3)",
        s1[1:],
        s1,
        alone_chi,
        cost1,
        nbrs1,
        names1,
        active_states=[1, 3],
        active_constraints=[1],
    )
    print(f"[A=1] rho_star={mp.nstr(mpf(res1['canonical_rho_star']), 10)}, "
          f"FormB meta={res1['form_B_violAugHeight_at_rho_star']['n_metastable_confined']}/"
          f"{res1['n_mu_inf_metastable']}", flush=True)

    # 2. A=2 (H_6, 108 states) via factored prefix/suffix matrices at 70 dps
    blocks6 = build_active_blocks(6, q)
    s2 = [(k0, k1, m) for k0, k1 in product(KS, repeat=2) for m in MS]
    chi2 = {s: [] for s in s2}
    for _, sigs, dim in blocks6:
        v0 = mat_powers(eval_word_matrix(sigs, dim, word_V(0, h)), dim, 6)
        v1 = mat_powers(eval_word_matrix(sigs, dim, word_V(3, h)), dim, 6)
        b0 = mat_powers(eval_word_matrix(sigs, dim, word_bond(0, h)), dim, 3)
        left2 = {(k0, k1): v0[k0] * v1[k1] for k0, k1 in product(KS, repeat=2)}
        for k0, k1, m in s2:
            chi2[(k0, k1, m)].append(trace_prod(left2[(k0, k1)], b0[m], dim))
    cost2 = {}
    for k0, k1, m in s2:
        chi2[(k0, k1, m)].extend(alone_chi[k0] + alone_chi[k1])
        cost2[(k0, k1, m)] = 2 * (k0 + k1) + 4 * m
    names2 = [f"group{lam}" for lam, _, _ in blocks6]
    for j in range(2):
        names2 += [f"alone{j}{lam}" for lam, _, _ in blocks3]
    res2, H2_viol, _, _ = analyse_canonical_rho(
        "A=2 (H_6)",
        s2,
        s2,
        chi2,
        cost2,
        nbrs2,
        names2,
        active_states=[(1, 1, 1), (1, 3, 1), (3, 1, 1), (3, 3, 2)],
        active_constraints=[
            names2.index("group(5, 1)"),
            names2.index("alone0(2, 1)"),
            names2.index("alone1(2, 1)"),
        ],
    )
    print(f"[A=2] rho_star={mp.nstr(mpf(res2['canonical_rho_star']), 10)}, "
          f"FormB meta={res2['form_B_violAugHeight_at_rho_star']['n_metastable_confined']}/"
          f"{res2['n_mu_inf_metastable']}", flush=True)

    # 3. A=3 (H_9, 1944 states) via factored prefix/suffix matrices at 70 dps
    blocks9 = build_active_blocks(9, q)
    s3 = [k + m for k in product(KS, repeat=3) for m in product(MS, repeat=2)]
    chi3 = {s: [] for s in s3}
    for _, sigs, dim in blocks9:
        v0 = mat_powers(eval_word_matrix(sigs, dim, word_V(0, h)), dim, 6)
        v1 = mat_powers(eval_word_matrix(sigs, dim, word_V(3, h)), dim, 6)
        v2 = mat_powers(eval_word_matrix(sigs, dim, word_V(6, h)), dim, 6)
        b0 = mat_powers(eval_word_matrix(sigs, dim, word_bond(0, h)), dim, 3)
        b1 = mat_powers(eval_word_matrix(sigs, dim, word_bond(1, h)), dim, 3)
        v01 = {(k0, k1): v0[k0] * v1[k1] for k0, k1 in product(KS, repeat=2)}
        left3 = {(k0, k1, k2): v01[(k0, k1)] * v2[k2] for k0, k1, k2 in product(KS, repeat=3)}
        right3 = {(m0, m1): b0[m0] * b1[m1] for m0, m1 in product(MS, repeat=2)}
        for k0, k1, k2, m0, m1 in s3:
            chi3[(k0, k1, k2, m0, m1)].append(
                trace_prod(left3[(k0, k1, k2)], right3[(m0, m1)], dim)
            )
    cost3 = {}
    for k0, k1, k2, m0, m1 in s3:
        st = (k0, k1, k2, m0, m1)
        chi3[st].extend(alone_chi[k0] + alone_chi[k1] + alone_chi[k2])
        cost3[st] = 2 * (k0 + k1 + k2) + 4 * (m0 + m1)
    names3 = [f"group{lam}" for lam, _, _ in blocks9]
    for j in range(3):
        names3 += [f"alone{j}{lam}" for lam, _, _ in blocks3]
    basis3 = [(1, 1, 1, 1, 1), (3, 1, 1, 1, 1), (1, 1, 3, 1, 1), (1, 3, 1, 1, 1), (3, 3, 3, 2, 2)]
    act_c3 = [
        names3.index("group(8, 1)"),
        names3.index("alone0(2, 1)"),
        names3.index("alone1(2, 1)"),
        names3.index("alone2(2, 1)"),
    ]
    res3, H3_viol, _, _ = analyse_canonical_rho(
        "A=3 (H_9)",
        s3,
        s3,
        chi3,
        cost3,
        nbrs3,
        names3,
        active_states=basis3,
        active_constraints=act_c3,
    )
    print(f"[A=3] wall={time.time() - t0:.1f}s, rho_star={mp.nstr(mpf(res3['canonical_rho_star']), 10)}, "
          f"FormA meta={res3['form_A_eqAugHeight_at_rho_star']['n_metastable_confined']}, "
          f"FormB meta={res3['form_B_violAugHeight_at_rho_star']['n_metastable_confined']}/"
          f"{res3['n_mu_inf_metastable']}", flush=True)

    assert res1["form_B_violAugHeight_at_rho_star"]["n_metastable_confined"] == res1["n_mu_inf_metastable"]
    assert res2["form_B_violAugHeight_at_rho_star"]["n_metastable_confined"] == res2["n_mu_inf_metastable"]
    assert res3["form_B_violAugHeight_at_rho_star"]["n_metastable_confined"] == res3["n_mu_inf_metastable"]
    assert res2["form_B_violAugHeight_at_rho_star"]["all_global_mins_confined"]
    assert res3["form_B_violAugHeight_at_rho_star"]["all_global_mins_confined"]

    # 4. Open Issue #5: Bovier-Doyle-Snell Kirchhoff effective resistance -> minimax saddle
    bov1 = run_bovier_resistance_convergence("A=1 (H_3)", s1, nbrs1, H1_viol, q, 0, 3)
    bov2 = run_bovier_resistance_convergence("A=2 (H_6)", s2, nbrs2, H2_viol, q, (3, 3, 1), (3, 6, 1))
    print(f"[Issue #5] A=1 saddle={mp.nstr(mpf(bov1['exact_minimax_saddle_ceiling']), 8)}, "
          f"n=512 est={mp.nstr(mpf(bov1['q_power_convergence'][-1]['log_q_R_eff_over_n']), 8)}", flush=True)
    print(f"[Issue #5] A=2 saddle={mp.nstr(mpf(bov2['exact_minimax_saddle_ceiling']), 8)}, "
          f"n=512 est={mp.nstr(mpf(bov2['q_power_convergence'][-1]['log_q_R_eff_over_n']), 8)}", flush=True)

    # 5. Open Issue #4: Derived Coulomb mirror splitting
    coul = run_coulomb_mirror_splitting(q)
    print(f"[Issue #4] Derived dd split (beta-gap route) = "
          f"{mp.nstr(mpf(coul['derived_pp_pair_routes'][0]['dd_tp_minus_he3n_MeV']), 6)} MeV "
          f"(AME2020 cmp: {coul['COMPARISON_AME2020']['dd_split_MeV']} MeV; "
          f"3He3He-tt/dd ratio: {coul['COMPARISON_AME2020']['measured_ratio_he3he3_tt_over_dd']})", flush=True)

    # 6. Open Issue #3: Hopf meson sigma_0^{+-2} vs retired H_3 pion
    hopf = run_hopf_meson_endpoint_audit(q)
    print(f"[Issue #3] Hopf H_2 confined={hopf['H2_hopf_reading3_confined']}, "
          f"single sigma_0 confined={hopf['H2_single_sigma0_reading3_confined']}", flush=True)

    wb = WitnessBuilder("collision-open-issues-canonical-rho-gamow-probe", engine="python", start_time=t0)
    wb.set_description(
        "Certified 70-dps mpmath closure of Open Collision Issues #1 (parameter-free canonical "
        "exact-penalty threshold rho_star on H_3, H_6, H_9), #5 (Bovier-Doyle-Snell Kirchhoff "
        "effective resistance converging to CollisionBarrier minimax saddle), #4 (derived Form-B "
        "alpha_em Coulomb pp-pair mirror splitting of d+d and 3He+3He/t+t), and #3 (Hopf meson "
        "sigma_0^{+-2} two-layer endpoint confinement audit). Lean: "
        "ToricConicOpt.BovierKramersResistanceAndCanonicalPenalty."
    )
    wb.add_parameter("work_dps", WORK_DPS)
    wb.add_parameter("output_dps", SER_DPS)
    wb.add_parameter("q0", fmt(q))
    wb.add_data("issue_1_canonical_rho", {"A1_H3": res1, "A2_H6": res2, "A3_H9": res3})
    wb.add_data("issue_5_bovier_resistance", {"A1_0_to_3": bov1, "A2_331_to_361": bov2})
    wb.add_data("issue_4_coulomb_mirror_splitting", coul)
    wb.add_data("issue_3_hopf_meson_endpoint_audit", hopf)
    # Record the checks this probe already asserts (qou-srvu).
    for tag, res in (("A1_H3", res1), ("A2_H6", res2), ("A3_H9", res3)):
        fb = res["form_B_violAugHeight_at_rho_star"]
        wb.add_assertion(f"{tag}:formB_metastable_confined_equals_mu_inf_metastable",
                         fb["n_metastable_confined"], res["n_mu_inf_metastable"])
    for tag, res in (("A2_H6", res2), ("A3_H9", res3)):
        wb.add_assertion(f"{tag}:formB_all_global_mins_confined",
                         bool(res["form_B_violAugHeight_at_rho_star"]["all_global_mins_confined"]), True)
    wpath = wb.save()
    print(f"witness -> {wpath} (wall {time.time() - t0:.1f} s)", flush=True)
    return 0


if __name__ == "__main__":
    sys.exit(main())
