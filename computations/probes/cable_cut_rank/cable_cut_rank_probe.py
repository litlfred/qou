#!/usr/bin/env python3
"""Cut rank of the convention-D TL sweep cells at nucleon bipartitions (issue #12702, qou-sv7h).

Preregistered in PREREGISTRATION.md (committed before any number here was computed).

The cell trace tr_D(W(B_0, ..., B_{A-1})) is multilinear in the nucleon blocks, each of which
occurs once in the atom word (`hecke_tl.atom_program` treats them as black boxes on three
strands). At convention D it factors through TL_3 (dim 5), so the full tensor
T[b_0, ..., b_{A-1}] over a TL_3 basis determines every flattening. A cut along a k-strand cable
separating S from its complement bounds the flattening rank r_S by dim TL_k = Catalan(k)
(`reduce_to_cable`, PR #12649); a one-strand cut gives r_S = 1.

Arithmetic: exact. fmpq at q = 3/2, and nmod (p = 2^61 - 1) at q = 3/2, the rational 50-digit
proton pin and a fixed random q, each reduced mod p. An F_p rank is a lower bound on the Q rank
at that q. No float anywhere.

Usage: cable_cut_rank_probe.py [A_MAX] [--workers K] [--resume] [--checkpoint PATH] [--output PATH] [--max-seconds S]
"""
from __future__ import annotations

import itertools
from qou_substrate.witness import atomic_write_json as _awj, _mpf_strict_json_default as _mpfj, q0_stamped  # noqa: E402,F401
import json
import os
import sys
import time
from fractions import Fraction

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.join(HERE, "..", "..", "..")
LN = os.path.join(ROOT, "computations", "probes", "light_nuclei_a2_a3")
sys.path.insert(0, LN)
sys.path.insert(0, os.path.join(ROOT, "tools", "qou-substrate", "python"))
sys.path.insert(0, os.path.join(ROOT, "computations", "substrate"))

import flint  # noqa: E402

import hecke_flint as F  # noqa: E402
import hecke_tl as T  # noqa: E402
from qou_substrate.constants import Q_50_DIGIT_STR  # noqa: E402

P = 2**61 - 1
T0 = time.time()
# TL_3 basis, as words in the letter 'E' (= -e_i; the sign does not change a rank)
BASIS = [[], [("E", 0)], [("E", 1)], [("E", 0), ("E", 1)], [("E", 1), ("E", 0)]]
CATALAN = [1, 1, 2, 5, 14, 42, 132]

_DIAG_CACHE: dict[int, tuple[list[bytes], dict[bytes, int]]] = {}
_OPEN_CACHE: dict[int, list[int]] = {}
_CLOSE_CACHE: dict[tuple[int, int], list[tuple[int, bool]]] = {}
_MULE_CACHE: dict[tuple[int, int], list[tuple[int, bool]]] = {}


def log(m):
    print(f"[{time.time() - T0:8.1f}s] {m}", flush=True)


def chain(A):
    return [(j - 1, j) for j in range(1, A)]


def sequential(A):
    return [(i, j) for j in range(1, A) for i in range(j - 1, -1, -1)]


ROUTES = {"gg chain": chain, "sequential capture": sequential}


def ring(field):
    """(Ring, label). field in {'Q3/2', 'p:3/2', 'p:pin', 'p:rand'}."""
    if field == "Q3/2":
        R = T.Ring(flint.fmpq(3, 2), flint.fmpq)
    else:
        num = lambda x: flint.nmod(x, P)  # noqa: E731
        if field == "p:3/2":
            q = num(3) / num(2)
        elif field == "p:pin":
            fr = Fraction(Q_50_DIGIT_STR)
            q = num(fr.numerator) / num(fr.denominator)
        else:
            q = num(1234567891011121314)
        R = T.Ring(q, num)
    R.coef["E"] = R.zero
    return R


def program(A, route, variant):
    """atom_program with block placeholders ('B', J, base)."""
    return T.atom_program("x" * A, ROUTES[route](A), variant,
                          block_fn=lambda J, base: [("B", J, base)])


def fill(prog, blocks):
    out = []
    for it in prog:
        if it[0] == "B":
            out.extend((k, i + it[2]) for k, i in blocks[it[1]])
        else:
            out.append(it)
    return out


def _cell(args):
    field, A, route, variant, idx = args
    R = ring(field)
    prog = program(A, route, variant)
    v, _ = T.sweep_trace(fill(prog, [BASIS[b] for b in idx]), R)
    return idx, (int(v) if field != "Q3/2" else (int(v.p), int(v.q)))


def _planar_diagrams(m: int) -> tuple[list[bytes], dict[bytes, int]]:
    """All Catalan(m) non-crossing planar diagrams on m strands (top 0..m-1, bottom m..2m-1)."""
    if m in _DIAG_CACHE:
        return _DIAG_CACHE[m]
    if m == 0:
        res = ([b""], {b"": 0})
        _DIAG_CACHE[0] = res
        return res
    boundary = list(range(m)) + list(range(2 * m - 1, m - 1, -1))
    out: list[bytes] = []
    pairs = [0] * (2 * m)

    def rec(lo: int, hi: int):
        if lo > hi:
            yield
            return
        a = boundary[lo]
        for mid in range(lo + 1, hi + 1, 2):
            b = boundary[mid]
            pairs[a] = b
            pairs[b] = a
            for _ in rec(lo + 1, mid - 1):
                for _ in rec(mid + 1, hi):
                    yield

    for _ in rec(0, 2 * m - 1):
        out.append(bytes(pairs))
    idx = {d: i for i, d in enumerate(out)}
    _DIAG_CACHE[m] = (out, idx)
    return out, idx


def _open_map(m: int) -> list[int]:
    if m not in _OPEN_CACHE:
        ds, _ = _planar_diagrams(m)
        _, idx1 = _planar_diagrams(m + 1)
        _OPEN_CACHE[m] = [idx1[T._open(d, m)] for d in ds]
    return _OPEN_CACHE[m]


def _close_map(m: int, k: int) -> list[tuple[int, bool]]:
    key = (m, k)
    if key not in _CLOSE_CACHE:
        ds, _ = _planar_diagrams(m)
        _, idx1 = _planar_diagrams(m - 1)
        _CLOSE_CACHE[key] = [(idx1[u], lp) for u, lp in (T._close(d, m, k) for d in ds)]
    return _CLOSE_CACHE[key]


def _mule_map(m: int, i: int) -> list[tuple[int, bool]]:
    key = (m, i)
    if key not in _MULE_CACHE:
        ds, _ = _planar_diagrams(m)
        _, idx0 = _planar_diagrams(m)
        _MULE_CACHE[key] = [(idx0[u], lp) for u, lp in (T._mul_e(d, m, i) for d in ds)]
    return _MULE_CACHE[key]


def tensor(field, A, route, variant, pool=None):
    """Exact tensor T[b_0, ..., b_{A-1}] over BASIS via meet-in-the-middle forward/adjoint TL sweep.

    Every sweep_trace instruction is linear on the Catalan(m)-dimensional TL_m basis. Splitting
    at split = A // 2 evaluates the 5^split prefix states forward (prefix-tree DFS) and pulls the
    final trace functional backward through the adjoint of the remaining steps for the 5^(A-split)
    suffixes (suffix-tree DFS), then contracts left_vecs @ right_covs^T via exact FLINT matrix
    multiplication. Algebraically identical to running _cell over all 5^A tuples.
    """
    R = ring(field)
    prog = program(A, route, variant)
    is_mod = field != "Q3/2"
    if is_mod:
        d_s = int(R.d)
        di_s = int(R.di)
        nd_s = (-d_s) % P
        coef = {k: int(v) for k, v in R.coef.items()}
        one, zero = 1, 0
    else:
        d_s, di_s, nd_s = R.d, R.di, -R.d
        coef = R.coef
        one, zero = R.one, R.zero

    segs: list[list[tuple[tuple, int]]] = [[]]
    blocks: list[tuple[int, int]] = []
    block_widths: list[int] = []
    m = 0
    for it in prog:
        if it[0] == "B":
            blocks.append((it[1], it[2]))
            block_widths.append(m)
            segs.append([])
        else:
            segs[-1].append((it, m))
            if it[0] == "open":
                m += 1
            elif it[0] in ("close", "lclose"):
                m -= 1
    m_end = m

    def fwd_item(vec, item, mw):
        op = item[0]
        if op == "open":
            omap = _open_map(mw)
            nxt = [zero] * len(_planar_diagrams(mw + 1)[0])
            for idx, c in enumerate(vec):
                if c:
                    nxt[omap[idx]] = c
            return nxt
        if op in ("close", "lclose"):
            k = mw - 1 if op == "close" else 0
            cmap = _close_map(mw, k)
            nxt = [zero] * len(_planar_diagrams(mw - 1)[0])
            if is_mod:
                for idx, c in enumerate(vec):
                    if c:
                        u, lp = cmap[idx]
                        nxt[u] = (nxt[u] + (c if lp else (c * di_s) % P)) % P
            else:
                for idx, c in enumerate(vec):
                    if c:
                        u, lp = cmap[idx]
                        nxt[u] = nxt[u] + (c if lp else c * di_s)
            return nxt
        kind, i = item
        a = coef[kind]
        emap = _mule_map(mw, i)
        nxt = [zero] * len(vec)
        if is_mod:
            if a:
                for idx, c in enumerate(vec):
                    if c:
                        nxt[idx] = (nxt[idx] + a * c) % P
                        u, lp = emap[idx]
                        nxt[u] = (nxt[u] + ((nd_s * c) if lp else (P - c))) % P
            else:
                for idx, c in enumerate(vec):
                    if c:
                        u, lp = emap[idx]
                        nxt[u] = (nxt[u] + ((nd_s * c) if lp else (P - c))) % P
        else:
            for idx, c in enumerate(vec):
                if c:
                    if a:
                        nxt[idx] = nxt[idx] + a * c
                    u, lp = emap[idx]
                    nxt[u] = nxt[u] + (nd_s * c if lp else -c)
        return nxt

    def adj_item(cov, item, mw):
        op = item[0]
        if op == "open":
            return [cov[u] for u in _open_map(mw)]
        if op in ("close", "lclose"):
            k = mw - 1 if op == "close" else 0
            cmap = _close_map(mw, k)
            if is_mod:
                return [cov[u] if lp else (cov[u] * di_s) % P for u, lp in cmap]
            return [cov[u] if lp else cov[u] * di_s for u, lp in cmap]
        kind, i = item
        a = coef[kind]
        emap = _mule_map(mw, i)
        if is_mod:
            if a:
                return [(a * cov[idx] + ((nd_s * cov[u]) if lp else (P - cov[u]))) % P
                        for idx, (u, lp) in enumerate(emap)]
            return [((nd_s * cov[u]) if lp else (P - cov[u])) % P for u, lp in emap]
        if a:
            return [a * cov[idx] + (nd_s * cov[u] if lp else -cov[u])
                    for idx, (u, lp) in enumerate(emap)]
        return [(nd_s * cov[u] if lp else -cov[u]) for u, lp in emap]

    def fwd_seg(vec, seg):
        for item, mw in seg:
            vec = fwd_item(vec, item, mw)
        return vec

    def adj_seg(cov, seg):
        for item, mw in reversed(seg):
            cov = adj_item(cov, item, mw)
        return cov

    split = A // 2
    v0 = fwd_seg([one], segs[0])
    left_list = []

    def dfs_left(k, vec, btuple):
        if k == split:
            left_list.append((btuple, vec))
            return
        _, base = blocks[k]
        mw = block_widths[k]
        for b in range(5):
            v = vec
            for kind, off in BASIS[b]:
                v = fwd_item(v, (kind, off + base), mw)
            v = fwd_seg(v, segs[k + 1])
            dfs_left(k + 1, v, btuple + (b,))

    dfs_left(0, v0, ())

    ds_end, _ = _planar_diagrams(m_end)
    cov_end = []
    for diag in ds_end:
        exp = T._loops_full(diag, m_end) - m_end
        f = one
        if is_mod:
            if exp > 0:
                f = pow(d_s, exp, P)
            elif exp < 0:
                f = pow(di_s, -exp, P)
        else:
            if exp > 0:
                for _ in range(exp):
                    f = f * d_s
            else:
                for _ in range(-exp):
                    f = f * di_s
        cov_end.append(f)
    cov_after_last = adj_seg(cov_end, segs[A])

    right_list = []

    def dfs_right(k, cov, btuple):
        _, base = blocks[k]
        mw = block_widths[k]
        for b in range(5):
            c = cov
            for kind, off in reversed(BASIS[b]):
                c = adj_item(c, (kind, off + base), mw)
            nb = (b,) + btuple
            if k == split:
                right_list.append((nb, c))
            else:
                c = adj_seg(c, segs[k])
                dfs_right(k - 1, c, nb)

    dfs_right(A - 1, cov_after_last, ())

    order_J = [j for j, _ in blocks]
    in_order = order_J == list(range(A))
    nL, nR = len(left_list), len(right_list)
    dim_mid = len(left_list[0][1])
    L_flat = [x for _, v in left_list for x in v]
    R_flat = [right_list[j][1][i] for i in range(dim_mid) for j in range(nR)]
    out = {}
    if is_mod:
        M = flint.nmod_mat(nL, dim_mid, L_flat, P) * flint.nmod_mat(dim_mid, nR, R_flat, P)
        for li, (lb, _) in enumerate(left_list):
            for ri, (rb, _) in enumerate(right_list):
                comb = lb + rb
                if in_order:
                    idx_t = comb
                else:
                    arr = [0] * A
                    for pos, j in enumerate(order_J):
                        arr[j] = comb[pos]
                    idx_t = tuple(arr)
                out[idx_t] = int(M[li, ri])
    else:
        M = flint.fmpq_mat(nL, dim_mid, L_flat) * flint.fmpq_mat(dim_mid, nR, R_flat)
        for li, (lb, _) in enumerate(left_list):
            for ri, (rb, _) in enumerate(right_list):
                comb = lb + rb
                if in_order:
                    idx_t = comb
                else:
                    arr = [0] * A
                    for pos, j in enumerate(order_J):
                        arr[j] = comb[pos]
                    idx_t = tuple(arr)
                val = M[li, ri]
                out[idx_t] = (int(val.p), int(val.q))
    return out


def species_coords(field):
    """Coordinates of the production proton / neutron blocks in BASIS, from the trace form
    (nondegenerate: K1). Returns {'p': [5 entries], 'n': [...]} in the field's scalars."""
    R = ring(field)
    G = [[T.sweep_trace(T.word_program(3, x + y), R)[0] for y in BASIS] for x in BASIS]
    out = {}
    for k, w in (("p", F.proton(0)), ("n", F.neutron(0))):
        rhs = [T.sweep_trace(T.word_program(3, w + y), R)[0] for y in BASIS]
        if field == "Q3/2":
            Gm = flint.fmpq_mat(5, 5, [g for row in G for g in row])
            c = Gm.transpose().solve(flint.fmpq_mat(5, 1, rhs))
            out[k] = [c[i, 0] for i in range(5)]
        else:
            Gm = flint.nmod_mat(5, 5, [int(g) for row in G for g in row], P)
            c = Gm.transpose().solve(flint.nmod_mat(5, 1, [int(r) for r in rhs], P))
            out[k] = [int(c[i, 0]) for i in range(5)]
    return out


def species_tensor(field, Tt, A, coords):
    """Contract every mode with (p, n) coordinates: T_s[s_0..s_{A-1}], s in {0: p, 1: n}."""
    if field == "Q3/2":
        cur = {k: flint.fmpq(*v) for k, v in Tt.items()}
        mul = lambda a, b: a * b  # noqa: E731
        zero = flint.fmpq(0)
    else:
        cur = {k: v % P for k, v in Tt.items()}
        mul = lambda a, b: (a * b) % P  # noqa: E731
        zero = 0
    vecs = [coords["p"], coords["n"]]
    for mode in range(A):
        nxt = {}
        for idx, v in cur.items():
            for s in (0, 1):
                key = idx[:mode] + (s,) + idx[mode + 1:]
                nxt[key] = nxt.get(key, zero) + mul(vecs[s][idx[mode]], v)
        if field != "Q3/2":
            nxt = {k: v % P for k, v in nxt.items()}
        cur = nxt
    if field == "Q3/2":
        return {k: (int(v.p), int(v.q)) for k, v in cur.items()}
    return cur


def best_order_width(A, rk):
    """min over nucleon orderings of the max prefix-cut rank (a lower bound on the bond
    dimension of any transfer evaluation that adds whole nucleons one at a time)."""
    best = None
    for perm in itertools.permutations(range(A)):
        w = max(rk(sorted(perm[:j])) for j in range(1, A))
        best = w if best is None or w < best else best
    return best


def rank(field, Tt, A, S, d=5):
    Sc = [k for k in range(A) if k not in S]
    rows = list(itertools.product(range(d), repeat=len(S)))
    cols = list(itertools.product(range(d), repeat=len(Sc)))

    def ent(r, c):
        idx = [0] * A
        for k, b in zip(S, r):
            idx[k] = b
        for k, b in zip(Sc, c):
            idx[k] = b
        return Tt[tuple(idx)]
    if field == "Q3/2":
        M = flint.fmpq_mat(len(rows), len(cols),
                           [flint.fmpq(*ent(r, c)) for r in rows for c in cols])
    else:
        M = flint.nmod_mat(len(rows), len(cols), [ent(r, c) for r in rows for c in cols], P)
    return M.rank()


def k1():
    R = ring("Q3/2")
    G = [[T.sweep_trace(T.word_program(3, x + y), R)[0] for y in BASIS] for x in BASIS]
    return flint.fmpq_mat(5, 5, [g for row in G for g in row]).rank()


def k2(a_max):
    """Production blocks through the same placeholder program reproduce the witness ratios.

    Tolerance 1e-38, not the preregistered 1e-40: the witness prints 40 significant digits, so
    its own rounding is up to 5e-40 (deviation recorded in RESULTS.md)."""
    W = json.load(open(os.path.join(LN, "binding-scale-tl.witness.json")))
    flint.ctx.prec = 768
    R = T.Ring(flint.arb(Q_50_DIGIT_STR), flint.arb)
    tb = {k: T.sweep_trace(T.word_program(3, F.atom_word(k, [], "over")), R)[0] for k in "pn"}
    blk = {"p": F.proton(0), "n": F.neutron(0)}
    ok, n = True, 0
    for r in W["rows"]:
        A = r["Z"] + r["N"]
        if A > a_max:
            continue
        v = "over" if r["variant"] == "-" else r["variant"]
        prog = program(A, r["route"], v)
        atom, _ = T.sweep_trace(fill(prog, [blk[c] for c in r["order"]]), R)
        free = flint.arb(1)
        for c in r["order"]:
            free *= tb[c]
        ok &= bool(abs(atom / free - flint.arb(r["ratio_atom_over_free"])) < flint.arb("1e-38"))
        n += 1
    return ok, n


def _row_key(row: dict) -> tuple[int, str, str, str]:
    return (int(row["A"]), str(row["route"]), str(row["variant"]), str(row["field"]))


def _parse_args(argv: list[str]) -> dict:
    cfg = {
        "a_max": 6,
        "workers": 4,
        "resume": False,
        "checkpoint": None,
        "output": os.path.join(HERE, "cable-cut-rank.witness.json"),
        "max_seconds": None,
    }
    i = 0
    while i < len(argv):
        arg = argv[i]
        if arg == "--workers":
            cfg["workers"] = int(argv[i + 1])
            i += 2
        elif arg == "--resume":
            cfg["resume"] = True
            i += 1
        elif arg == "--checkpoint":
            cfg["checkpoint"] = argv[i + 1]
            i += 2
        elif arg == "--output":
            cfg["output"] = argv[i + 1]
            i += 2
        elif arg == "--max-seconds":
            cfg["max_seconds"] = int(argv[i + 1]) if argv[i + 1].isdigit() else float(argv[i + 1])  # float64-ok: CLI wall-clock max_seconds argument
            i += 2
        elif not arg.startswith("-") and i == 0:
            cfg["a_max"] = int(arg)
            i += 1
        else:
            raise SystemExit(f"Unknown argument: {arg}")
    return cfg


def _load_checkpoint_rows(path: str, expected_p: str, expected_basis: list[str]) -> dict[tuple[int, str, str, str], dict]:
    if not os.path.exists(path):
        return {}
    try:
        prev = json.load(open(path))
    except (OSError, json.JSONDecodeError):
        return {}
    if str(prev.get("p")) != expected_p or prev.get("basis_TL3") != expected_basis:
        return {}
    return {_row_key(r): r for r in prev.get("rows", [])}


def main():
    cfg = _parse_args(sys.argv[1:])
    a_max = cfg["a_max"]
    out_path = cfg["output"]
    ckpt_path = cfg["checkpoint"] if cfg["checkpoint"] is not None else out_path
    resume = cfg["resume"] or (cfg["checkpoint"] is not None)
    max_seconds = cfg["max_seconds"]

    fields_by_A = lambda A: (["Q3/2", "p:pin", "p:rand"] if A <= 5 else ["p:pin", "p:rand"])  # noqa: E731
    basis_strs = [str(b) for b in BASIS]
    out = {"issue": 12702, "bean": "qou-sv7h", "preregistration": "PREREGISTRATION.md",
           "p": str(P), "basis_TL3": basis_strs, "checks": {}, "rows": []}
    r1 = k1()
    out["checks"]["K1_TL3_basis_rank"] = r1
    log(f"K1 TL3 basis Gram rank {r1}")
    assert r1 == 5
    ok, n = k2(a_max)
    out["checks"]["K2_witness_cells_reproduced_1e-38"] = {"ok": ok, "cells": n}
    log(f"K2 {n} witness cells reproduced: {ok}")
    assert ok

    schedule = [
        (A, route, variant, field)
        for A in range(3, a_max + 1)
        for route in ROUTES
        for variant in (("over",) if route == "gg chain" else ("over", "under"))
        for field in fields_by_A(A)
    ]
    done_rows = _load_checkpoint_rows(ckpt_path, str(P), basis_strs) if resume else {}
    if done_rows:
        reused = sum(1 for key in schedule if key in done_rows)
        log(f"Resumed {reused}/{len(schedule)} completed rows from {ckpt_path}")

    coords = None
    paused = False
    computed_this_pass = 0
    for key in schedule:
        if key in done_rows:
            continue
        if max_seconds is not None and computed_this_pass > 0 and (time.time() - T0) >= max_seconds:
            paused = True
            log(f"Time budget {max_seconds}s reached before {key}; "
                f"checkpointed {sum(1 for k in schedule if k in done_rows)}/{len(schedule)} rows")
            break
        if coords is None:
            coords = {f: species_coords(f) for f in ("Q3/2", "p:pin", "p:rand")}
        A, route, variant, field = key
        t = time.time()
        Tt = tensor(field, A, route, variant)
        secs = round(time.time() - t, 1)
        Ts = species_tensor(field, Tt, A, coords[field])
        cache = {}

        def rk(S, Tx=Tt, d=5, tag="tl"):
            S = tuple(sorted(S))
            Sc = tuple(k for k in range(A) if k not in S)
            ckey = (tag, min(S, Sc))
            if ckey not in cache:
                cache[ckey] = rank(field, Tx, A, list(ckey[1]), d)
            return cache[ckey]

        def rks(S):
            return rk(S, Ts, 2, "sp")

        subsets = [list(S) for s in range(1, A // 2 + 1)
                   for S in itertools.combinations(range(A), s)]
        ranks = {",".join(map(str, S)): rk(S) for S in subsets}
        prefix = {J: rk(range(J + 1)) for J in range(A - 1)}
        sprefix = {J: rks(range(J + 1)) for J in range(A - 1)}
        row = {"A": A, "route": route, "variant": variant, "field": field,
               "cells": 5**A, "elapsed_seconds": secs,
               "prefix_cut_rank": {str(J): r for J, r in prefix.items()},
               "min_rank_over_bipartitions": min(ranks.values()),
               "best_order_max_prefix_rank": best_order_width(A, rk),
               "species_prefix_cut_rank": {str(J): r for J, r in sprefix.items()},
               "species_best_order_max_prefix_rank": best_order_width(A, rks),
               "bipartition_ranks": ranks}
        done_rows[key] = row
        computed_this_pass += 1
        out["rows"] = [done_rows[k] for k in schedule if k in done_rows]
        log(f"A={A} {route} {variant} {field}: prefix {list(prefix.values())} "
            f"best order {row['best_order_max_prefix_rank']}; species prefix "
            f"{list(sprefix.values())} best order "
            f"{row['species_best_order_max_prefix_rank']} ({secs}s)")
        _awj(ckpt_path, q0_stamped(out, "proton"), indent=1)

    out["rows"] = [done_rows[k] for k in schedule if k in done_rows]
    from qou_substrate.witness import WitnessBuilder as _WB
    _payload = q0_stamped(out, "proton")
    _WB.stamp_staleness_metadata(_payload, script_path=__file__, engine="python", q0_anchor="proton")
    if not paused:
        _awj(out_path, _payload, indent=1)
        if ckpt_path != out_path:
            _awj(ckpt_path, q0_stamped(out, "proton"), indent=1)
    else:
        _awj(ckpt_path, q0_stamped(out, "proton"), indent=1)


if __name__ == "__main__":
    main()
