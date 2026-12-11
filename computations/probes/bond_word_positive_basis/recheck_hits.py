"""recheck_hits.py — re-check search hits with the corpus mpmath reading-3 path (40 dps, seminormal helpers).

Usage: recheck_hits.py A 'gens,comma,separated' [...]
Prints pass/fail at q0, merges, r = tau(xK)/tau(x) and -ln r / ln 2, and the Schur-Weyl trace deviation for
A <= 2 (independent trace). Nothing fitted; AME not read.
"""
import sys, json, os
import mpmath as mp
from qou_substrate.witness import _mpf_strict_json_default as _mpf_json_default
A = int(sys.argv[1]); words = [[int(c) for c in a.split(',')] for a in sys.argv[2:]]
HERE = os.path.dirname(os.path.abspath(__file__))
sys.argv = [sys.argv[0], "1", str(A)]
sys.path.insert(0, os.path.join(HERE, "..", "binding_ceiling_q0"))
import binding_ceiling_q0_probe as b  # noqa: E402
N = 3 * A
x = [(s + 3 * a, i) for a in range(A) for (s, i) in b.V(0) * 3]
trx, okx = b.corpus_trace_and_pass(x)
for w in words:
    K = [lt for s in w for lt in b.V(s)]
    tr, ok = b.corpus_trace_and_pass(x + K)
    r = tr / trx
    m = N - b.n_cycles(b.perm(x + K))
    rec = {"A": A, "word": "".join(f"V{s}" for s in w), "length": len(w), "merges": m, "pass_q0": ok,
           "ratio": mp.nstr(r, 20), "bits": mp.nstr(-mp.log(r) / mp.log(2), 15) if r > 0 else None}
    if A <= 4:
        rec["sw_dev"] = mp.nstr(abs(b.sw_trace(x + K) / b.sw_trace(x) - r), 3)
    print(json.dumps(rec, default=_mpf_json_default), flush=True)
