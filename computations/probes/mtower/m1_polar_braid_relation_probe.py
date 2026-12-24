"""M1: is the polar reading a braid-group representation? SHADOW ONLY.

Polar letters: sigma -> sign(lam) on each channel, q-6j recoupling kept (as in m1_brunnian_unitary_probe.py). Checks on three
cables of colour k (all equal), every total channel J, on every basis vector (full matrices, not only traces):
  (b) braid relation  s0 s1 s0 = s1 s0 s1;
  (a) presentation independence  tr(B3-Bor) = tr(B3-Com) per channel (equal as braids, Lean bor3_eq_com3).
Prints the largest entry difference. The real letters (lam) are run as a control.
Run from computations/: python3 -I probes/mtower/m1_polar_braid_relation_probe.py [K]
"""
import os, sys
from functools import lru_cache
HERE = os.path.dirname(os.path.abspath(__file__))
K = int(sys.argv[1]) if len(sys.argv) > 1 else 4
src = open(os.path.join(HERE, "m1_brunnian_block_probe.py")).read()
src = src[:src.index("BOR = tuple(")]
sys.argv = [os.path.join(HERE, "m1_brunnian_block_probe.py"), str(K)]
g = {"__file__": os.path.join(HERE, "m1_brunnian_block_probe.py"), "__name__": "b"}
exec(compile(src, "m1_brunnian_block_probe.py", "exec"), g)
mp, MC, arb, tri, B9 = g["mp"], g["MC"], g["arb"], g["tri"], g["B9"]
real_lam = g["lam"]


@lru_cache(maxsize=None)
def lam_u(a, b, c, s):
    return arb(-1) if ((a + b - c) // 2) % 2 else arb(1)


def matrix(word, cols, J):
    es = [e for e in range(abs(cols[0] - cols[1]), cols[0] + cols[1] + 1, 2) if tri(e, cols[2], J)]
    M, c = {}, cols
    for e0 in es:
        vec, c = {e0: arb(1)}, cols
        for gen, s in word:
            vec, c = g["apply"](vec, c, gen, s, J)
        for e, v in vec.items():
            M[(e, e0)] = MC.to_mp(v)
    return M, c


def diff(M1, M2):
    keys = set(M1) | set(M2)
    return max((abs(M1.get(x, 0) - M2.get(x, 0)) for x in keys), default=mp.mpf(0))


BOR = tuple(B9.COUPLERS["B3-Bor"][1])
COM = tuple(B9.COUPLERS["B3-Com"][1])
for label, L in (("real", real_lam), ("polar", lam_u)):
    g["lam"] = L
    for k in range(1, K + 1):
        cols = (k, k, k)
        db = dw = mp.mpf(0)
        for J in range(0, 3 * k + 1):
            m1, _ = matrix(((0, 1), (1, 1), (0, 1)), cols, J)
            m2, _ = matrix(((1, 1), (0, 1), (1, 1)), cols, J)
            if m1 or m2:
                db = max(db, diff(m1, m2))
            b1, _ = matrix(BOR, cols, J)
            b2, _ = matrix(COM, cols, J)
            if b1 or b2:
                dw = max(dw, diff(b1, b2))
        print(f"{label} k={k}: max |s0s1s0 - s1s0s1| = {mp.nstr(db, 5)}   max |Bor - Com| = {mp.nstr(dw, 5)}", flush=True)
