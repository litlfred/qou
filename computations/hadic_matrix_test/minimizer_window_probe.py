"""R8 step 2 (pre-registered in PREREG-minimizer-across-window.md): pass sets of the cheap states on a
grid of t, to see whether the matrix-test minimizer jumps inside the confinement window. Exact throughout."""
import os, sys, json, time
from itertools import product
from fractions import Fraction
import multiprocessing as mp
HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, HERE)
os.environ.setdefault("PBITS", "16")
import confinement_window_probe as C
H = C.H

def cost(s): return 2 * sum(s[:3]) + 4 * sum(s[3:])

CANDS = [k + m for k in product(range(7), repeat=3) for m in product(range(1, 4), repeat=2)
         if (min(k) >= 1 and cost(k + m) <= 34) or cost(k + m) <= 16]

def pd_bareiss(N):
    """exact: symmetric integer matrix N is PD iff all leading principal minors > 0 (Bareiss)"""
    d = N.nrows(); A = [[int(N[i, j]) for j in range(d)] for i in range(d)]; prev = 1
    for k in range(d):
        p = A[k][k]
        if p <= 0: return False
        for i in range(k + 1, d):
            Ai, Aik = A[i], A[i][k]
            for j in range(k + 1, d):
                Ai[j] = (Ai[j] * p - Aik * A[k][j]) // prev
        prev = p
    return True

def mat_at(P, a, b):
    D = len(P) - 1; N = P[0] * 0
    for l in range(D + 1): N += P[l] * (a ** l * b ** (D - l))
    return N

import numpy as np
def neg_witness_exact(N):
    """float eigenvector as a GUIDE only; returns True iff an exact integer w with w^T N w < 0 is found"""
    d = N.nrows(); E = [[int(N[i, j]) for j in range(d)] for i in range(d)]
    sh = max(abs(x) for r in E for x in r).bit_length() - 60
    F = np.array([[float(x >> sh) if sh > 0 else float(x) for x in r] for r in E])
    w, V = np.linalg.eigh(F)
    if w[0] >= 0: return False
    for scale in (1 << 30, 1 << 50):
        v = [int(round(x * scale)) for x in V[:, 0]]
        qf = sum(v[i] * E[i][j] * v[j] for i in range(d) for j in range(d) if v[i] and v[j])
        if qf < 0: return True
    return False

def pd_exact(N):
    if neg_witness_exact(N): return False      # certified fail
    return pd_bareiss(N)                       # exact decision

def passes(PS, k3, t):
    a, b = t.numerator, t.denominator
    if not C.alone_ok(k3, a, b): return False
    return all(pd_exact(mat_at(P, a, b)) for P in sorted(PS, key=lambda P: -P[0].nrows()))   # blocks in order (9),(8,1),...: small first

T0 = Fraction(int(H.t0.p), int(H.t0.q))
RS = [Fraction(10 + 5 * i, 100) for i in range(64)]
GRID = [C.dyadic(T0 * r) for r in RS]

def work(s):
    PS = [C.polymats(s, lam) for lam in H.BLOCKS]
    return {"state": list(s), "pass": [passes(PS, s[:3], t) for t in GRID]}

def init(): H.init()

if __name__ == "__main__":
    out = os.path.join(HERE, "minimizer_window_%s.jsonl" % os.environ.get("SHARD", "0/1").split("/")[0])
    KNOWN = {tuple(r["state"]) for r in json.load(open(os.path.join(HERE, "confinement_window.json")))}
    done = set()
    if os.path.exists(out):
        done = {tuple(json.loads(l)["state"]) for l in open(out)}
    todo = [s for s in CANDS if s not in done and s not in KNOWN]   # q0-passes: windows already exact
    print("candidates", len(CANDS), "todo", len(todo), flush=True)
    shard, nshard = (int(x) for x in os.environ.get("SHARD", "0/1").split("/"))
    todo = todo[shard::nshard]
    init(); t1 = time.time()
    with open(out, "a") as f:
        for n, s in enumerate(todo):
            r = work(s); f.write(json.dumps(r) + "\n"); f.flush()
            if n % 20 == 0: print(n, len(todo), round(time.time() - t1), "s", flush=True)
