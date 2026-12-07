#!/usr/bin/env python3
"""core_extension_binding.py — binding readout of the core-extension q0 passers (bean qou-brng).

For each word in a core-extension checkpoint that passes reading 3 at q0, the trace ratio
r = tr(x K) / tr(x) at the proton pin (tr = sum over two-row lambda of y(lambda) times the full
character, as in binding_ceiling_q0_probe.corpus_trace_and_pass), and -ln r in units of ln 2, next to
the exact merge count m, the strand-pair bound floor(3A/2) and the ceiling 3A - 1. At A = 4 the
trace is recomputed with the independent Schur-Weyl trace sw_trace. The ratio is reported, never
used to select (ruling B). AME not read; nothing fitted.

Usage: core_extension_binding.py A CHECKPOINT
"""
from __future__ import annotations
import json, sys
from pathlib import Path
import mpmath as mp
from qou_substrate.witness import _mpf_strict_json_default as _mpf_json_default

HERE = Path(__file__).resolve().parent
A = int(sys.argv[1]); CK = sys.argv[2]
N = 3 * A
sys.argv = [sys.argv[0], "1", str(A)]
sys.path[:0] = [str(HERE), str(HERE.parent / "binding_ceiling_q0"), str(HERE.parent / "nucleon_blocks")]
import binding_ceiling_q0_probe as b  # noqa: E402
from merge_cap_census import cyc_lengths  # noqa: E402
import nucleon_blocks as nb  # noqa: E402

F = nb.field("q0")
x = [(s + 3 * a, i) for a in range(A) for (s, i) in b.V(0) * 3]
pw = [nb.letters(F, b.V(0) * 3)] * A
words = [json.loads(l)["gens"] for l in open(HERE / CK) if json.loads(l)["pass_q0"]]
Kw = [nb.letters(F, [lt for s in w for lt in b.V(s)]) for w in words]
diags = [dict() for _ in words]
dx = {}
for lam in b.base.two_row(N):
    lam2 = (tuple(lam) + (0,))[:2]
    blk, P = nb.prefix_columns_from_blocks(F, lam2, A, pw)
    pos = {r: T for T, r in enumerate(blk.rows)}
    order = [pos[tuple(r)] for r in b.base.tableau_rows(lam)]
    dx[lam] = [P[T].get(T, 0) for T in order]
    for k, Kword in enumerate(Kw):
        dg, _err = nb.prefix_word_diagonal_fixed(F, lam2, P, Kword)  # fixed-point engine (PR 11673), error <= 2e-72
        diags[k][lam] = [dg[T] for T in order]
    nb._GTC.clear()


def trace(d):
    lc = b.gga.level_chars(d, N, 1)
    return mp.fsum(b.y(l) * lc[(N, l)] for l in b.base.two_row(N))


trx = trace(dx)
out = []
for w, d in zip(words, diags):
    r = trace(d) / trx
    K = [lt for s in w for lt in b.V(s)]
    m = N - len(cyc_lengths(b.perm(x + K)))
    rec = {"word": "".join(f"V{s}" for s in w), "merges": m, "pair_bound": N // 2, "ceiling": N - 1,
           "ratio": mp.nstr(r, 15), "minus_ln_r_over_ln2": mp.nstr(-mp.log(r) / mp.log(2), 12) if r > 0 else None}
    if A == 4:
        rec["sw_trace_dev"] = mp.nstr(abs(b.sw_trace(x + K) / b.sw_trace(x) - r), 3)
    out.append(rec)
    print(json.dumps(rec, default=_mpf_json_default), flush=True)
(HERE / CK.replace(".jsonl", "-binding.json")).write_text(json.dumps(out, indent=1, default=_mpf_json_default) + "\n")
