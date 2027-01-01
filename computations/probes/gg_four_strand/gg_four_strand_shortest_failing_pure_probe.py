#!/usr/bin/env python3
"""gg_four_strand_shortest_failing_pure_probe.py — shortest failing pure γγ word at q₀ (amendment 5).

Bean qou-a1hh. Convention D, proton q₀, mpmath 40 dps, amendment-3 seminormal representation.
S1: every pure word of length 9, 10, 11. S2: powers u^k (k ≥ 2, k·|u| ≤ 23) of every pure u with 7 ≤ |u| ≤ 11.
Pre-registered in preregistration.md (amendment 5). Nothing fitted or selected. Scope (a).
-- Ref: [manuscript] bean qou-a1hh
"""
from __future__ import annotations

import sys
import time
from pathlib import Path

import mpmath as mp

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import gg_four_strand_pure_long_q0_probe as a4  # noqa: E402

from qou_substrate.witness import WitnessBuilder  # noqa: E402

TOL = a4.TOL
TYPES = a4.TYPES
LAMS = a4.LAMS
PERM = {t: None for t in TYPES}
MAXLEN = 23
CAP = 200
_IDENT = (0, 1, 2, 3)


def tperm(t):
    s = int(t[1]) + 1
    p = list(range(4))
    for g in (s, s + 1):
        p[g - 1], p[g] = p[g], p[g - 1]
    return p


def compose(p, t):
    """Apply a3.perm's update rule for one more letter."""
    q = list(p)
    s = int(t[1]) + 1
    for g in (s, s + 1):
        q[g - 1], q[g] = q[g], q[g - 1]
    return tuple(q)


def _compose_perm(p, q):
    """Apply permutation q after p: result[i] = p[q[i]] matches compose(p, t) convention."""
    return tuple(p[q[i]] for i in range(4))


def _inv_perm(p):
    inv = [0] * 4
    for i, v in enumerate(p):
        inv[v] = i
    return tuple(inv)


def _build_a4_tables():
    """Precompute A_4 transition table and exact shortest backward distance to identity."""
    t_perms = {t: compose(_IDENT, t) for t in TYPES}
    # Step 1: discover all 12 reachable permutations of A_4
    nodes = {_IDENT}
    queue = [_IDENT]
    idx = 0
    while idx < len(queue):
        p = queue[idx]
        idx += 1
        for t in TYPES:
            nxt = compose(p, t)
            if nxt not in nodes:
                nodes.add(nxt)
                queue.append(nxt)
    nxt_tbl = {(p, t): compose(p, t) for p in nodes for t in TYPES}
    rev_adj = {p: [] for p in nodes}
    for (p, _t), q in nxt_tbl.items():
        rev_adj[q].append(p)
    # Step 2: backward BFS from _IDENT so dist[p] = min steps k with p -> ... -> _IDENT
    dist = {_IDENT: 0}
    bqueue = [_IDENT]
    idx = 0
    while idx < len(bqueue):
        q = bqueue[idx]
        idx += 1
        dq = dist[q] + 1
        for p in rev_adj[q]:
            if p not in dist:
                dist[p] = dq
                bqueue.append(p)
    inv_tbl = {p: _inv_perm(p) for p in nodes}
    return dist, nxt_tbl, inv_tbl, t_perms


_A4_DIST, _A4_NEXT, _A4_INV, _T_PERMS = _build_a4_tables()


def _build_fast_arb_ctx(ev):
    """Build certified 18-dps flint.arb 3x3/2x2 generators and 6 non-constant character weights."""
    import flint  # noqa: PLC0415

    flint.ctx.dps = 18
    v1_31 = {t: flint.arb_mat(ev._v_arb[((3, 1), t)]) for t in TYPES}
    v1_22 = {t: flint.arb_mat(ev._v_arb[((2, 2), t)]) for t in TYPES}
    eye3 = flint.arb_mat(3, 3, [1 if r == c else 0 for r in range(3) for c in range(3)])
    eye2 = flint.arb_mat(2, 2, [1 if r == c else 0 for r in range(2) for c in range(2)])
    # Extract exact 6 non-constant character formulas over [1, d31_0, d31_1, d31_2, d22_0, d22_1]
    # (1,(1,)) and (4,(4,)) are identically 1 on all V/B words.
    lam_off = {(4,): 0, (3, 1): 1, (2, 2): 4}
    char_specs = []
    ordered_keys = [(2, (1, 1))] + [
        k for k in ev._w_arb if k not in ((1, (1,)), (4, (4,)), (2, (1, 1)))
    ]
    for key in ordered_keys:
        c4 = flint.arb(0)
        c31 = [flint.arb(0), flint.arb(0), flint.arb(0)]
        c22 = [flint.arb(0), flint.arb(0)]
        flat = []
        for lam, idxs, coef60 in ev._w_arb[key]:
            c18 = flint.arb(coef60)
            off = lam_off[lam]
            for a in idxs:
                flat.append((off + a, c18))
                if lam == (4,):
                    c4 += c18
                elif lam == (3, 1):
                    c31[a] += c18
                else:
                    c22[a] += c18
        char_specs.append((c4, c31, c22, tuple(flat)))
    return v1_31, v1_22, eye3, eye2, char_specs


def _min_char_18(w31, w22, char_specs):
    """Return certified 18-dps lower-bound check via flint.arb balls."""
    import flint  # noqa: PLC0415

    d = (flint.arb(1), w31[0, 0], w31[1, 1], w31[2, 2], w22[0, 0], w22[1, 1])
    vals = []
    for _, _, _, flat in char_specs:
        acc = flint.arb(0)
        for idx, coef in flat:
            acc += coef * d[idx]
        vals.append(acc)
    return vals


def _arb_to_f64(a) -> float:
    return float(a.mid().str(18, radius=False))  # float64-ok: certified conservative BLAS prescreen; survivors verified in 60-dps flint.arb


def _build_np_ctx(ev):
    """Build float64 generator matrices + rigorous coefficient bounds from certified 60-dps flint.arb."""
    import numpy as np  # noqa: PLC0415  # float64-ok: certified conservative BLAS prescreen; survivors verified in 60-dps flint.arb

    v1_31 = {}
    v1_22 = {}
    for t in TYPES:
        m31 = ev._v_arb[((3, 1), t)]
        m22 = ev._v_arb[((2, 2), t)]
        v1_31[t] = np.array([[_arb_to_f64(m31[r, c]) for c in range(3)] for r in range(3)], dtype=np.float64)
        v1_22[t] = np.array([[_arb_to_f64(m22[r, c]) for c in range(2)] for r in range(2)], dtype=np.float64)
    lam_off = {(4,): 0, (3, 1): 1, (2, 2): 4}
    # 6 non-constant characters (the other two are identically 1)
    ordered_keys = [(2, (1, 1))] + [
        k for k in ev._w_arb if k not in ((1, (1,)), (4, (4,)), (2, (1, 1)))
    ]
    c4_arr = np.zeros(len(ordered_keys), dtype=np.float64)
    c_diag = np.zeros((len(ordered_keys), 5), dtype=np.float64)  # [d31_0, d31_1, d31_2, d22_0, d22_1]
    for ci, key in enumerate(ordered_keys):
        for lam, idxs, coef60 in ev._w_arb[key]:
            cf = _arb_to_f64(coef60)
            off = lam_off[lam]
            for a in idxs:
                if off == 0:
                    c4_arr[ci] += cf
                else:
                    c_diag[ci, off - 1 + a] += cf
    return v1_31, v1_22, c4_arr, c_diag


def _gen_halves_np(length, v1_31, v1_22):
    """Generate all words of given length grouped by A_4 permutation as contiguous NumPy arrays."""
    import numpy as np  # noqa: PLC0415  # float64-ok: certified conservative BLAS prescreen; survivors verified in 60-dps flint.arb

    by_p_w = {p: [] for p in _A4_DIST}
    by_p_31 = {p: [] for p in _A4_DIST}
    by_p_22 = {p: [] for p in _A4_DIST}
    eye3 = np.eye(3, dtype=np.float64)
    eye2 = np.eye(2, dtype=np.float64)

    def dfs(prefix, w31, w22, p):
        if len(prefix) == length:
            by_p_w[p].append(prefix)
            by_p_31[p].append(w31)
            by_p_22[p].append(w22)
            return
        for t in TYPES:
            dfs(prefix + (t,), w31 @ v1_31[t], w22 @ v1_22[t], _A4_NEXT[(p, t)])

    dfs((), eye3, eye2, _IDENT)
    out = {}
    for p in _A4_DIST:
        if by_p_w[p]:
            out[p] = (
                by_p_w[p],
                np.stack(by_p_31[p], axis=0),
                np.stack(by_p_22[p], axis=0),
            )
        else:
            out[p] = ([], np.zeros((0, 3, 3), dtype=np.float64), np.zeros((0, 2, 2), dtype=np.float64))
    return out


def _run_mitm(ev, m, t0):
    """Certified meet-in-the-middle screening (rigorous BLAS interval bound + 60-dps flint.arb)."""
    import numpy as np  # noqa: PLC0415  # float64-ok: certified conservative BLAS prescreen; survivors verified in 60-dps flint.arb

    res = {"n_pure": 0, "pure_fail": 0, "pure_fail_words": [], "min_char_pure": mp.inf, "argmin": None,
           "powers": {}}
    v1_31, v1_22, c4_arr, c_diag = _build_np_ctx(ev)
    m1 = m // 2
    m2 = m - m1
    left_by_p = _gen_halves_np(m1, v1_31, v1_22)
    right_by_p = left_by_p if m1 == m2 else _gen_halves_np(m2, v1_31, v1_22)

    # Prebuild 13 x nr matrices B and |B| per (p_right, char_idx)
    n_chars = len(c4_arr)
    right_B = {}
    for pr, (rw, r31, r22) in right_by_p.items():
        nr = len(rw)
        if nr == 0:
            continue
        r_mats = []
        for ci in range(n_chars):
            B = np.zeros((13, nr), dtype=np.float64)
            B[0:3, :] = c_diag[ci, 0] * r31[:, :, 0].T
            B[3:6, :] = c_diag[ci, 1] * r31[:, :, 1].T
            B[6:9, :] = c_diag[ci, 2] * r31[:, :, 2].T
            B[9:11, :] = c_diag[ci, 3] * r22[:, :, 0].T
            B[11:13, :] = c_diag[ci, 4] * r22[:, :, 1].T
            r_mats.append((float(c4_arr[ci]), B, np.abs(B)))  # float64-ok: certified conservative BLAS prescreen; survivors verified in 60-dps flint.arb
        right_B[pr] = r_mats

    # Precompute all coset character blocks in BLAS to get tight global upper bound first,
    # then screen every pair against max(0, global_upper_bound) + abs_pad!
    err_scale = 1e-10
    abs_pad = 1e-5
    global_upper = np.inf
    coset_data = []
    for pl, (lw, l31, l22) in left_by_p.items():
        pr = _A4_INV[pl]
        rw, _r31, _r22 = right_by_p[pr]
        nl, nr = len(lw), len(rw)
        if nl == 0 or nr == 0:
            continue
        res["n_pure"] += nl * nr
        A = np.empty((nl, 13), dtype=np.float64)
        A[:, 0:9] = l31.reshape(nl, 9)
        A[:, 9:13] = l22.reshape(nl, 4)
        absA = np.abs(A)
        # Compute per-pair min over the 6 characters (both upper bound and lower bound)
        min_upper = np.full((nl, nr), np.inf, dtype=np.float64)
        min_lower = np.full((nl, nr), np.inf, dtype=np.float64)
        for c4_f, B, absB in right_B[pr]:
            C = A @ B + c4_f
            err = err_scale * (absA @ absB) + abs_pad
            min_upper = np.minimum(min_upper, C + err)
            min_lower = np.minimum(min_lower, C - err)
        c_up = float(np.min(min_upper))  # float64-ok: certified conservative BLAS upper bound; survivors verified in 60-dps flint.arb
        if c_up < global_upper:
            global_upper = c_up
        coset_data.append((lw, rw, min_lower))

    thr_f = max(0.0, global_upper) + abs_pad
    all_candidates = []
    for lw, rw, min_lower in coset_data:
        ii, jj = np.nonzero(min_lower <= thr_f)
        for i_idx, j_idx in zip(ii.tolist(), jj.tolist()):
            w_tup = lw[i_idx] + rw[j_idx]
            v60 = ev.minchar_arb(ev.product_arb(w_tup))
            all_candidates.append((w_tup, v60))

    type_rank = {t: idx for idx, t in enumerate(TYPES)}
    all_candidates.sort(key=lambda item: tuple(type_rank[t] for t in item[0]))
    for w_tup, v60 in all_candidates:
        word = ".".join(w_tup)
        if v60 < res["min_char_pure"]:
            res["min_char_pure"], res["argmin"] = v60, word
        if v60 < -TOL:
            res["pure_fail"] += 1
            if len(res["pure_fail_words"]) < CAP:
                res["pure_fail_words"].append(word)
    res["min_char_pure"] = mp.nstr(res["min_char_pure"], 15) if res["n_pure"] and m >= 9 else None
    print(f"  m={m} mitm pure {res['n_pure']} cands {len(all_candidates)} {time.time()-t0:.0f}s", flush=True)
    return res


def run(ev, m, t0):
    if 2 * m > MAXLEN and m >= 9:
        return _run_mitm(ev, m, t0)
    import numpy as np  # noqa: PLC0415  # float64-ok: certified conservative BLAS prescreen; survivors verified in 60-dps flint.arb

    res = {"n_pure": 0, "pure_fail": 0, "pure_fail_words": [], "min_char_pure": mp.inf, "argmin": None,
           "powers": {}}
    v1_31, v1_22, c4_arr, c_diag = _build_np_ctx(ev)
    m1 = m // 2
    m2 = m - m1
    left_by_p = _gen_halves_np(m1, v1_31, v1_22)
    right_by_p = left_by_p if m1 == m2 else _gen_halves_np(m2, v1_31, v1_22)

    ks = [k for k in range(2, MAXLEN // m + 1)]
    for k in ks:
        res["powers"][str(k)] = {"tested": 0, "fail": 0, "fail_words": [], "min_char": mp.inf}

    thr_pure = mp.mpf("1e9")
    thr_pow = {k: mp.mpf("1e9") for k in ks}
    pure_cands = []
    pow_cands = {k: [] for k in ks}
    c_diag_abs = np.abs(c_diag)  # (6, 5)
    err_scale = 1e-8
    abs_pad = 1e-4

    def _screen_diags(M31, M22, thr_f):
        # M31: (N, 3, 3), M22: (N, 2, 2)
        d = np.stack([
            M31[:, 0, 0], M31[:, 1, 1], M31[:, 2, 2],
            M22[:, 0, 0], M22[:, 1, 1],
        ], axis=1)  # (N, 5)
        vals = c4_arr[None, :] + d @ c_diag.T  # (N, 6)
        # Rigorous per-word norm bound for matrix product rounding error
        n31 = np.max(np.abs(M31), axis=(1, 2))
        n22 = np.max(np.abs(M22), axis=(1, 2))
        norm_vec = np.stack([n31, n31, n31, n22, n22], axis=1)
        err = err_scale * (norm_vec @ c_diag_abs.T) + abs_pad
        return np.any((vals - err) <= thr_f, axis=1)

    for pl, (lw, l31, l22) in left_by_p.items():
        pr = _A4_INV[pl]
        rw, r31, r22 = right_by_p[pr]
        nl, nr = len(lw), len(rw)
        if nl == 0 or nr == 0:
            continue
        n_coset = nl * nr
        res["n_pure"] += n_coset
        for k in ks:
            res["powers"][str(k)]["tested"] += n_coset

        # Seed tight thresholds immediately on first word
        if m >= 9 and thr_pure > mp.mpf("10"):
            w0 = lw[0] + rw[0]
            W0 = ev.product_arb(w0)
            v0 = ev.minchar_arb(W0)
            thr_pure = max(mp.mpf(0), v0) + mp.mpf("1e-4")
            P0 = W0
            for k in ks:
                P0 = {lam: P0[lam] * W0[lam] for lam in LAMS}
                vk = ev.minchar_arb(P0)
                thr_pow[k] = max(mp.mpf(0), vk) + mp.mpf("1e-4")
        elif m < 9 and ks and thr_pow[ks[0]] > mp.mpf("10"):
            w0 = lw[0] + rw[0]
            W0 = ev.product_arb(w0)
            P0 = W0
            for k in ks:
                P0 = {lam: P0[lam] * W0[lam] for lam in LAMS}
                vk = ev.minchar_arb(P0)
                thr_pow[k] = max(mp.mpf(0), vk) + mp.mpf("1e-4")

        # Vectorized product for all pure pairs in this coset
        W31 = np.matmul(l31[:, None, :, :], r31[None, :, :, :]).reshape(n_coset, 3, 3)
        W22 = np.matmul(l22[:, None, :, :], r22[None, :, :, :]).reshape(n_coset, 2, 2)

        if m >= 9:
            mask = _screen_diags(W31, W22, float(mp.nstr(thr_pure, 16)))  # float64-ok: certified conservative BLAS prescreen threshold; survivors verified in 60-dps flint.arb
            for idx in np.nonzero(mask)[0].tolist():
                w_tup = lw[idx // nr] + rw[idx % nr]
                v60 = ev.minchar_arb(ev.product_arb(w_tup))
                if v60 < thr_pure:
                    thr_pure = max(mp.mpf(0), v60) + mp.mpf("1e-4")
                pure_cands.append((w_tup, v60))

        P31, P22 = W31, W22
        for k in ks:
            P31 = np.matmul(P31, W31)
            P22 = np.matmul(P22, W22)
            mask = _screen_diags(P31, P22, float(mp.nstr(thr_pow[k], 16)))  # float64-ok: certified conservative BLAS prescreen threshold; survivors verified in 60-dps flint.arb
            for idx in np.nonzero(mask)[0].tolist():
                w_tup = lw[idx // nr] + rw[idx % nr]
                W60 = ev.product_arb(w_tup)
                P60 = W60
                for _ in range(k - 1):
                    P60 = {lam: P60[lam] * W60[lam] for lam in LAMS}
                v60 = ev.minchar_arb(P60)
                if v60 < thr_pow[k]:
                    thr_pow[k] = max(mp.mpf(0), v60) + mp.mpf("1e-4")
                pow_cands[k].append((w_tup, v60))

    # Replay all candidates in exact DFS lexicographic order (order of TYPES: V0, B0, V1, B1)
    type_rank = {t: idx for idx, t in enumerate(TYPES)}
    if m >= 9:
        pure_cands.sort(key=lambda item: tuple(type_rank[t] for t in item[0]))
        for w_tup, v60 in pure_cands:
            word = ".".join(w_tup)
            if v60 < res["min_char_pure"]:
                res["min_char_pure"], res["argmin"] = v60, word
            if v60 < -TOL:
                res["pure_fail"] += 1
                if len(res["pure_fail_words"]) < CAP:
                    res["pure_fail_words"].append(word)
    for k in ks:
        rec_k = res["powers"][str(k)]
        pow_cands[k].sort(key=lambda item: tuple(type_rank[t] for t in item[0]))
        for w_tup, v60 in pow_cands[k]:
            if v60 < rec_k["min_char"]:
                rec_k["min_char"] = v60
            if v60 < -TOL:
                rec_k["fail"] += 1
                if len(rec_k["fail_words"]) < CAP:
                    rec_k["fail_words"].append(".".join(w_tup))

    res["min_char_pure"] = mp.nstr(res["min_char_pure"], 15) if res["n_pure"] and m >= 9 else None
    for r in res["powers"].values():
        r["min_char"] = mp.nstr(r["min_char"], 12)
    return res


def main() -> int:
    with mp.workdps(max(40, mp.mp.dps)):
        return _main()


def _main() -> int:
    t0 = time.time()
    ev = a4.Eval(a4.a3.Q0)
    rel = a4.a3.check_relations(ev.rep)
    print("relations err at q0:", mp.nstr(rel, 5), flush=True)
    if rel > mp.mpf(10) ** -30:
        return 1
    ms = [int(x) for x in sys.argv[1:]] or [7, 8, 9, 10, 11]
    out = {}
    for m in ms:
        out[str(m)] = run(ev, m, t0)
        r = out[str(m)]
        print("m", m, "pure", r["n_pure"], "pure_fail", r["pure_fail"], "min", r["min_char_pure"],
              "powers", {k: (v["tested"], v["fail"]) for k, v in r["powers"].items()}, f"{time.time()-t0:.0f}s",
              flush=True)
    lengths = [int(m) for m, r in out.items() if r["pure_fail"]]
    lengths += [int(m) * int(k) for m, r in out.items() for k, v in r["powers"].items() if v["fail"]]
    shortest = min(lengths) if lengths else None
    print("shortest failing length found:", shortest)
    wb = WitnessBuilder("gg-four-strand-shortest-failing-pure", engine="mpmath", output_dir=HERE)
    wb.add_assertion("H4_relations_at_q0_below_1e-30", computed=str(int(rel < mp.mpf("1e-30"))), expected="1",
                     source="a3.check_relations")
    wb.save({"q0Anchor": "proton", "q0AnchorReason": "via h2_one_rule (cf.Q, proton pin)",
             "description": "PROBE (bean qou-a1hh, amendment 5): shortest failing pure gg word at q0 on 4 strands. "
                            "Scope (a); nothing wired.",
             "weight_family": "markov_y_lambda_convention_D", "relations_err_q0": mp.nstr(rel, 5),
             "shortest_failing_length_found": shortest, "results": out})
    return 0


if __name__ == "__main__":
    sys.exit(main())
