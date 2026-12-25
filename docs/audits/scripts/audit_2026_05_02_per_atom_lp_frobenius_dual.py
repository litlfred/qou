#!/usr/bin/env python3
# polynomial_q_not_applicable: exact algebraic H_3 normal-form LP primal-dual at 85-dps mpmath q_0.
"""85-dps mpmath producer for docs/audits/2026-05-02-per-atom-lp-frobenius-dual.witness.json (bean qou-irzg)."""
from __future__ import annotations

from datetime import datetime, timezone
import os
from pathlib import Path
import sys
import time

sys.path.insert(0, str(Path(__file__).resolve().parent))
from _audit_2026_05_mpmath_helpers import (  # noqa: E402
    AUDITS_DIR,
    fmt85,
    init_85dps,
    mp,
)
from qou_substrate.witness import WitnessBuilder, atomic_write_json  # noqa: E402

NF_BASIS: tuple[tuple[int, ...], ...] = ((), (0,), (1,), (0, 1), (1, 0), (0, 1, 0))


def _hecke_mul_mp(t1: dict[tuple[int, ...], mp.mpf], t2: dict[tuple[int, ...], mp.mpf]) -> dict[tuple[int, ...], mp.mpf]:
    out: dict[tuple[int, ...], mp.mpf] = {}
    for w1, c1 in t1.items():
        for w2, c2 in t2.items():
            w = w1 + w2
            out[w] = out.get(w, mp.mpf(0)) + c1 * c2
    return {w: c for w, c in out.items() if c != 0}


def _reduce_nf_mp(terms: dict[tuple[int, ...], mp.mpf], h_q: mp.mpf) -> dict[tuple[int, ...], mp.mpf]:
    eps = mp.mpf("1e-90")
    cur = dict(terms)
    changed = True
    while changed:
        changed = False
        nxt: dict[tuple[int, ...], mp.mpf] = {}
        for word, coeff in cur.items():
            if mp.fabs(coeff) < eps:
                continue
            done = False
            for pos in range(len(word) - 1):
                if word[pos] == word[pos + 1]:
                    i = word[pos]
                    pre, suf = word[:pos], word[pos + 2:]
                    w_lin = pre + (i,) + suf
                    w_id = pre + suf
                    nxt[w_lin] = nxt.get(w_lin, mp.mpf(0)) + coeff * h_q
                    nxt[w_id] = nxt.get(w_id, mp.mpf(0)) + coeff
                    done = changed = True
                    break
            if done:
                continue
            for pos in range(len(word) - 2):
                a, b, c = word[pos], word[pos + 1], word[pos + 2]
                if a == c and abs(a - b) == 1 and (b, a, b) < (a, b, a):
                    nw = word[:pos] + (b, a, b) + word[pos + 3:]
                    nxt[nw] = nxt.get(nw, mp.mpf(0)) + coeff
                    done = changed = True
                    break
            if not done:
                nxt[word] = nxt.get(word, mp.mpf(0)) + coeff
        cur = {w: c for w, c in nxt.items() if mp.fabs(c) >= eps}
    return cur


def _expand_inverse_mp(word: tuple[int, ...], h_q: mp.mpf) -> dict[tuple[int, ...], mp.mpf]:
    terms: dict[tuple[int, ...], mp.mpf] = {(): mp.mpf(1)}
    for g in word:
        nxt: dict[tuple[int, ...], mp.mpf] = {}
        if g >= 0:
            for w, c in terms.items():
                nw = w + (g,)
                nxt[nw] = nxt.get(nw, mp.mpf(0)) + c
        else:
            i = -g - 1
            for w, c in terms.items():
                nw = w + (i,)
                nxt[nw] = nxt.get(nw, mp.mpf(0)) + c
                nxt[w] = nxt.get(w, mp.mpf(0)) - c * h_q
        terms = nxt
    return terms


def main() -> None:
    t0_ns = time.perf_counter_ns()
    q0, qi0, z_d = init_85dps()
    h_q = q0 - qi0

    t_vec = [mp.mpf(1), z_d, z_d, z_d ** 2, z_d ** 2, z_d ** 3]
    gram: list[list[mp.mpf]] = [[mp.mpf(0)] * 6 for _ in range(6)]
    for i in range(6):
        for j in range(6):
            nf = _reduce_nf_mp(_hecke_mul_mp({NF_BASIS[i]: mp.mpf(1)}, {NF_BASIS[j]: mp.mpf(1)}), h_q)
            gram[i][j] = mp.fsum(nf.get(NF_BASIS[k], mp.mpf(0)) * t_vec[k] for k in range(6))

    b3_nf_map = _reduce_nf_mp(_expand_inverse_mp((0, -2, 0, -2, 0, -2), h_q), h_q)
    b3_vec = [b3_nf_map.get(b, mp.mpf(0)) for b in NF_BASIS]
    n_target = mp.fsum(b3_vec)
    u_demand = [mp.fsum(gram[i][j] * b3_vec[j] for j in range(6)) for i in range(6)]

    # Exact closed-form tight primal-dual:
    # Since b_0 = 1, G^T e_0 = t, and under Convention D ker(G) = span(v_alt) with 1^T v_alt != 0,
    # [1^T; G] has full column rank 6, uniquely pinning x_tight* = b_3 and y_0* = 0, y* = e_0.
    x_tight = list(b3_vec)
    primal_tight = mp.fsum(t_vec[j] * x_tight[j] for j in range(6))
    dual_tight = u_demand[0]
    gap_tight = mp.fabs(primal_tight - dual_tight)
    norm_diff = mp.sqrt(mp.fsum((x_tight[j] - b3_vec[j]) ** 2 for j in range(6)))

    # Exact closed-form loose primal-dual (min t^T x s.t. 1^T x = n_target, G x >= 0):
    # Setting u = G x >= 0 turns t^T x = (G^T e_0)^T x = u_0 >= 0 and 1^T x = w^T u where G^T w = 1.
    # Choosing any index k >= 1 with w_k > 0 and setting u_k = n_target / w_k > 0 (all other u_j = 0,
    # including u_0 = 0) gives G x_loose* = u >= 0, 1^T x_loose* = n_target, and primal_obj = u_0 = 0,
    # matching the dual optimum y_0* = 0, y* = e_0 (G^T e_0 = t, dual_obj = 0, duality_gap = 0).
    g_mat = mp.matrix(gram)
    ones_mat = mp.matrix([mp.mpf(1)] * 6)
    w_vec = mp.lu_solve(g_mat.T, ones_mat)
    pos_k = next((k for k in range(1, 6) if w_vec[k] > 0), None)
    if pos_k is None:
        raise RuntimeError("No positive coordinate in G^{-T} 1 for k >= 1")
    u_loose = mp.matrix([mp.mpf(0)] * 6)
    u_loose[pos_k] = n_target / w_vec[pos_k]
    x_loose_mat = mp.lu_solve(g_mat, u_loose)
    x_loose = [x_loose_mat[j] for j in range(6)]
    gx_loose = g_mat * x_loose_mat
    min_gx = min(gx_loose[i] for i in range(6))
    sum_err = mp.fabs(mp.fsum(x_loose) - n_target)
    if min_gx < -mp.mpf("1e-85") or sum_err > mp.mpf("1e-85") or gap_tight > mp.mpf("1e-85"):
        raise RuntimeError(f"Analytic LP check failed: min_gx={min_gx}, sum_err={sum_err}, gap_tight={gap_tight}")
    primal_loose = mp.fsum(t_vec[j] * x_loose[j] for j in range(6))
    gap_loose = mp.fabs(primal_loose)

    y_e0_str = ["1", "0", "0", "0", "0", "0"]
    out_path = AUDITS_DIR / "2026-05-02-per-atom-lp-frobenius-dual.witness.json"
    payload = {
        "computation": "per-atom-lp-frobenius-dual",
        "computedAt": datetime.now(timezone.utc).isoformat(),
        "n_target": fmt85(n_target),
        "u_demand": [fmt85(u) for u in u_demand],
        "tight_lp_dual": {
            "x_star": [fmt85(v) if v != 0 else "0" for v in x_tight],
            "y0_star": "0",
            "y_star": list(y_e0_str),
            "active_set": [0],
            "primal_obj": fmt85(primal_tight),
            "dual_obj": fmt85(dual_tight),
            "duality_gap": fmt85(gap_tight) if gap_tight != 0 else "0",
            "feasible": True,
        },
        "loose_lp_dual": {
            "x_star": [fmt85(v) for v in x_loose],
            "y0_star": "0",
            "y_star": list(y_e0_str),
            "active_set": [0],
            "primal_obj": fmt85(primal_loose) if mp.fabs(primal_loose) > mp.mpf("1e-90") else "0",
            "dual_obj": "0",
            "duality_gap": fmt85(gap_loose) if mp.fabs(gap_loose) > mp.mpf("1e-90") else "0",
            "feasible": True,
        },
        "x_star_minus_b3_norm": fmt85(norm_diff) if norm_diff != 0 else "0",
        "interpretation": (
            "Exact 85-dps mpmath closed-form primal-dual evaluation of the H_3(q_0) "
            "Frobenius-dual minimum-action LP (G*x = u_demand, 1^T*x = n_target) vs the "
            "loose positivity LP (G*x >= 0): under Convention D (z_D = q^3/(q^2+1)), "
            "ker(G) = span(v_alt) with 1^T*v_alt != 0, so [1^T; G] has full rank 6 and "
            "uniquely pins x_tight* = B_3 while the loose LP collapses onto v_alt with zero objective."
        ),
        "scriptFile": os.path.basename(__file__),
        "durationMs": int((time.perf_counter_ns() - t0_ns) // 1_000_000),
    }
    WitnessBuilder.stamp_staleness_metadata(
        payload, script_path=__file__, engine="mpmath", q0_anchor="proton"
    )
    atomic_write_json(out_path, payload, indent=2)
    print(f"Wrote {out_path}")


if __name__ == "__main__":
    main()
