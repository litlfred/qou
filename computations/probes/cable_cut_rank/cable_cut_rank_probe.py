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

Usage: cable_cut_rank_probe.py [A_MAX] [--workers K]   (defaults 6, 4)
"""
from __future__ import annotations

import itertools
from qou_substrate.witness import atomic_write_json as _awj, _mpf_strict_json_default as _mpfj, q0_stamped  # noqa: E402,F401
import json
import multiprocessing as mpool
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


def tensor(field, A, route, variant, pool):
    jobs = [(field, A, route, variant, idx) for idx in itertools.product(range(5), repeat=A)]
    out = {}
    for idx, v in pool.imap_unordered(_cell, jobs, chunksize=8):
        out[idx] = v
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


def main():
    a_max = int(sys.argv[1]) if len(sys.argv) > 1 and not sys.argv[1].startswith("-") else 6
    workers = int(sys.argv[sys.argv.index("--workers") + 1]) if "--workers" in sys.argv else 4
    fields_by_A = lambda A: (["Q3/2", "p:pin", "p:rand"] if A <= 5 else ["p:pin", "p:rand"])  # noqa: E731
    out = {"issue": 12702, "bean": "qou-sv7h", "preregistration": "PREREGISTRATION.md",
           "p": str(P), "basis_TL3": [str(b) for b in BASIS], "checks": {}, "rows": []}
    r1 = k1()
    out["checks"]["K1_TL3_basis_rank"] = r1
    log(f"K1 TL3 basis Gram rank {r1}")
    assert r1 == 5
    ok, n = k2(a_max)
    out["checks"]["K2_witness_cells_reproduced_1e-38"] = {"ok": ok, "cells": n}
    log(f"K2 {n} witness cells reproduced: {ok}")
    assert ok
    coords = {f: species_coords(f) for f in ("Q3/2", "p:pin", "p:rand")}
    with mpool.Pool(workers) as pool:
        for A in range(3, a_max + 1):
            for route in ROUTES:
                for variant in (("over",) if route == "gg chain" else ("over", "under")):
                    for field in fields_by_A(A):
                        t = time.time()
                        Tt = tensor(field, A, route, variant, pool)
                        secs = round(time.time() - t, 1)
                        Ts = species_tensor(field, Tt, A, coords[field])
                        cache = {}

                        def rk(S, Tx=Tt, d=5, tag="tl"):
                            S = tuple(sorted(S))
                            Sc = tuple(k for k in range(A) if k not in S)
                            key = (tag, min(S, Sc))
                            if key not in cache:
                                cache[key] = rank(field, Tx, A, list(key[1]), d)
                            return cache[key]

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
                        out["rows"].append(row)
                        log(f"A={A} {route} {variant} {field}: prefix {list(prefix.values())} "
                            f"best order {row['best_order_max_prefix_rank']}; species prefix "
                            f"{list(sprefix.values())} best order "
                            f"{row['species_best_order_max_prefix_rank']} ({secs}s)")
                        _awj(os.path.join(HERE, "cable-cut-rank.witness.json"), q0_stamped(out, "proton"), indent=1)


if __name__ == "__main__":
    main()
