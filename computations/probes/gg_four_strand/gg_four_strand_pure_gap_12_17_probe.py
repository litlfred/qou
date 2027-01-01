#!/usr/bin/env python3
"""gg_four_strand_pure_gap_12_17_probe.py — pure γγ words of length 12..17 at q₀ (amendment 6).

Bean qou-a1hh. Convention D, proton q₀, mpmath 40 dps, amendment-3 seminormal representation.
G1: every pure word of length 12. G2: 20000 seeded pure words for each m = 13..17.
Pre-registered in preregistration.md (amendment 6). Nothing fitted or selected. Scope (a).
-- Ref: [manuscript] bean qou-a1hh
"""
from __future__ import annotations

import random
import sys
import time
from pathlib import Path

import mpmath as mp

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import gg_four_strand_shortest_failing_pure_probe as a5  # noqa: E402

from qou_substrate.witness import WitnessBuilder  # noqa: E402

a4 = a5.a4
TOL = a4.TOL


def g2(ev, m, n=20000):
    import numpy as np  # noqa: PLC0415  # float64-ok: certified conservative prescreen; survivors verified in mpmath

    v1_31, v1_22, c4_arr, c_diag = a5._build_np_ctx(ev)
    nodes = list(a5._A4_DIST.keys())
    p2i = {p: idx for idx, p in enumerate(nodes)}
    id_idx = p2i[a5._IDENT]
    types = a4.TYPES
    nxt_arr = np.array([[p2i[a5._A4_NEXT[(p, t)]] for t in types] for p in nodes], dtype=np.int8)
    v31_list = [v1_31[t] for t in types]
    v22_list = [v1_22[t] for t in types]

    # Exact bit-identical C MT19937 stream matching CPython random.Random(6000 + m).choice(types)
    rng_init = random.Random(6000 + m)
    st_init = rng_init.getstate()[1]
    bg = np.random.MT19937()
    bg.state = {
        "bit_generator": "MT19937",
        "state": {"key": np.array(st_init[:624], dtype=np.uint32), "pos": int(st_init[624])},
    }
    gen = np.random.Generator(bg)

    words, seen = [], set()
    w_chunks = []
    leftover = np.empty(0, dtype=np.int8)
    powers = (np.int64(4) ** np.arange(m, dtype=np.int64))
    chunk_raw = max(2_000_000, n * m * 3)
    while len(words) < n:
        raw = gen.integers(0, 1 << 32, size=chunk_raw, dtype=np.uint32)
        r = (raw >> np.uint32(29)).astype(np.int8)
        valid = r[r < 4]
        if len(leftover):
            valid = np.concatenate([leftover, valid])
        n_cand = len(valid) // m
        leftover = valid[n_cand * m:]
        if n_cand == 0:
            continue
        mat = valid[:n_cand * m].reshape(n_cand, m)
        st = np.full(n_cand, id_idx, dtype=np.int8)
        for pos in range(m):
            st = nxt_arr[st, mat[:, pos]]
        pure_rows = mat[st == id_idx]
        if len(pure_rows) == 0:
            continue
        # Deduplicate via exact 2-bit integer packing (2*17 = 34 bits < 63 bits)
        codes = pure_rows.astype(np.int64) @ powers
        keep = []
        for idx_r, code in enumerate(codes.tolist()):
            if code not in seen:
                seen.add(code)
                keep.append(idx_r)
                row = pure_rows[idx_r]
                words.append(tuple(types[int(x)] for x in row))
                if len(words) == n:
                    break
        if keep:
            w_chunks.append(pure_rows[keep])
        chunk_raw = max(500_000, (n - len(words)) * m * 30)

    w_idxs = np.concatenate(w_chunks, axis=0)

    M31 = np.broadcast_to(np.eye(3, dtype=np.float64), (n, 3, 3)).copy()
    M22 = np.broadcast_to(np.eye(2, dtype=np.float64), (n, 2, 2)).copy()
    for pos in range(m):
        col = w_idxs[:, pos]
        for ti in range(4):
            sel = col == ti
            if np.any(sel):
                M31[sel] = M31[sel] @ v31_list[ti]
                M22[sel] = M22[sel] @ v22_list[ti]
    d = np.stack([
        M31[:, 0, 0], M31[:, 1, 1], M31[:, 2, 2],
        M22[:, 0, 0], M22[:, 1, 1],
    ], axis=1)
    vals = c4_arr[None, :] + d @ c_diag.T
    n31 = np.max(np.abs(M31), axis=(1, 2))
    n22 = np.max(np.abs(M22), axis=(1, 2))
    norm_vec = np.stack([n31, n31, n31, n22, n22], axis=1)
    # Rigorous error bound: length <= 17 product in float64 has rounding < 2e-14 * norm
    err = 1e-11 * (norm_vec @ np.abs(c_diag).T) + 1e-6  # float64-ok: conservative error enclosure for float64 prescreen
    v_mid = np.min(vals, axis=1)
    v_err = np.max(err, axis=1)

    best_upper = float(np.min(v_mid + v_err))  # float64-ok: prescreen upper bound; survivors verified in mpmath
    cand_mask = ((v_mid - v_err) <= 0.0) | ((v_mid - v_err) <= best_upper)
    fails, fail_words = 0, []
    vmin, arg = mp.inf, None
    for idx in np.nonzero(cand_mask)[0].tolist():
        ts = words[idx]
        v60 = ev.minchar_arb(ev.product_arb(ts))
        if v60 < vmin:
            vmin, arg = v60, ".".join(ts)
        if v60 < -TOL:
            fails += 1
            if len(fail_words) < 200:
                fail_words.append(".".join(ts))
    return {"n": n, "fail": fails, "fail_words": fail_words, "min_char": mp.nstr(vmin, 12), "argmin": arg}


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
    out = {"G1": {}, "G2": {}}
    if "--skip-g1" not in sys.argv:
        r = a5.run(ev, 12, t0)
        r.pop("powers", None)
        out["G1"]["12"] = r
        print("G1 m=12 pure", r["n_pure"], "fail", r["pure_fail"], "min", r["min_char_pure"],
              f"{time.time()-t0:.0f}s", flush=True)
    for m in range(13, 18):
        out["G2"][str(m)] = g2(ev, m)
        g = out["G2"][str(m)]
        print("G2 m", m, "fail", g["fail"], "min", g["min_char"], f"{time.time()-t0:.0f}s", flush=True)
    lengths = [12] if out["G1"].get("12", {}).get("pure_fail") else []
    lengths += [int(m) for m, g in out["G2"].items() if g["fail"]]
    shortest = min(lengths) if lengths else None
    print("shortest failing length found in 12..17:", shortest)
    wb = WitnessBuilder("gg-four-strand-pure-gap-12-17", engine="mpmath", output_dir=HERE)
    wb.add_assertion("H4_relations_at_q0_below_1e-30", computed=str(int(rel < mp.mpf("1e-30"))), expected="1",
                     source="a3.check_relations")
    wb.save({"q0Anchor": "proton", "q0AnchorReason": "via h2_one_rule (cf.Q, proton pin)",
             "description": "PROBE (bean qou-a1hh, amendment 6): pure gg words of length 12-17 at q0 on 4 strands. "
                            "Scope (a); nothing wired.",
             "weight_family": "markov_y_lambda_convention_D", "relations_err_q0": mp.nstr(rel, 5),
             "shortest_failing_length_found_12_17": shortest, "results": out})
    return 0


if __name__ == "__main__":
    sys.exit(main())
