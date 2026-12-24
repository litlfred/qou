"""Independent exact cross-check of QOU/Nuclear/NucleonSU4Characters.lean.

Method differs from the Lean file: states are semistandard tableaux (Kostka route), not Gelfand-Tsetlin
patterns; dimensions by hook-content, not Weyl; Casimir from definition. Exact integers only.
No measured value enters. Run: python3 -I nucleon_su4_p_shell.py
"""
from itertools import product
from math import comb
from fractions import Fraction

def conj(shape):
    return tuple(sum(1 for r in shape if r > j) for j in range(max(shape) if shape else 0))

def hook_content_dim(shape, N):
    c = conj(shape); num = 1; den = 1
    for i, r in enumerate(shape):
        for j in range(r):
            num *= N + j - i
            den *= (r - j - 1) + (c[j] - i - 1) + 1
    assert num % den == 0
    return num // den

def ssyt(shape, N):
    """all semistandard tableaux entries 0..N-1, as content tuples (row-by-row fill)."""
    cells = [(i, j) for i, r in enumerate(shape) for j in range(r)]
    out = []
    def rec(k, filled):
        if k == len(cells):
            cnt = [0]*N
            for v in filled.values(): cnt[v] += 1
            out.append(tuple(cnt)); return
        i, j = cells[k]
        lo = 0
        if j > 0: lo = max(lo, filled[(i, j-1)])
        up = filled.get((i-1, j))
        if up is not None: lo = max(lo, up + 1)
        for v in range(lo, N):
            filled[(i, j)] = v; rec(k+1, filled); del filled[(i, j)]
    rec(0, {})
    return out

def casimir4x(shape):
    r = list(shape) + [0]*(4-len(shape))
    n = sum(r)
    return 4*sum(x*x for x in r) + 4*sum(x*(5-2*(i+1)) for i, x in enumerate(r)) - n*n

def content(shape):
    return sum(j - i for i, r in enumerate(shape) for j in range(r))

def branching(shape):
    conts = ssyt(shape, 4)
    M = {}
    for x1, x2, x3, x4 in conts:   # p-up, p-down, n-up, n-down
        k = (x1-x2+x3-x4, x1+x2-x3-x4)
        M[k] = M.get(k, 0) + 1
    g = lambda s, t: M.get((s, t), 0)
    n = sum(shape); res = []
    for s in range(n+1):
        for t in range(n+1):
            m = g(s, t) - g(s+2, t) - g(s, t+2) + g(s+2, t+2)
            if m: res.append((s, t, m))
    return res

def dim_su3(alpha):
    l = [alpha[0]+2, alpha[1]+1, alpha[2]]
    return (l[0]-l[1])*(l[0]-l[2])*(l[1]-l[2])//2

box = [(a, b, c) for a in range(5) for b in range(a+1) for c in range(b+1)]
assert len(box) == 35
tot = {}
rows = []
for al in box:
    sh = conj(tuple(x for x in al if x))
    sh = tuple(sh) + (0,)*(4-len(sh))
    d4 = hook_content_dim(tuple(x for x in sh if x), 4) if sum(sh) else 1
    d3 = dim_su3(al)
    m = sum(al)
    tot[m] = tot.get(m, 0) + d3*d4
    br = branching(tuple(x for x in sh if x)) if sum(sh) else [(0, 0, 1)]
    assert sum(mm*(s+1)*(t+1) for s, t, mm in br) == d4 and all(mm > 0 for _, _, mm in br)
    c4 = casimir4x(sh); ct = content(tuple(x for x in sh if x)); n = sum(sh)
    assert c4 == 8*ct + 16*n - n*n
    assert content(tuple(x for x in al if x)) == -ct   # content flips under conjugation
    rows.append((m, al, sh, d3, d4, c4, ct, br))
for m in range(13):
    assert tot[m] == comb(12, m), (m, tot[m])
assert sum(tot.values()) == 4096
print("p-shell: 35 shapes, Howe sums = C(12,m) for m=0..12, total 4096; Casimir=8*content+16n-n^2 and content flip verified")
print("m  orbital   spin-isospin  dim3 dim4  4C   content  (2S,2T):mult")
for m, al, sh, d3, d4, c4, ct, br in rows:
    print(f"{m:2d} {str(al):9s} {str(sh):13s} {d3:3d} {d4:4d} {c4:4d} {ct:4d}   " + " ".join(f"({s},{t}):{mm}" for s, t, mm in br))
# s-shell
for k in range(5):
    sh = (1,)*k
    d = hook_content_dim(sh, 4) if k else 1
    print("s-shell k=%d dim %d 4C %d branching %s" % (k, d, casimir4x(sh + (0,)*(4-k)), branching(sh) if k else [(0,0,1)]))

import json, os
out = {"note": "exact; no measured value; independent of the Lean file (SSYT route, hook-content dims)",
       "p_shell": [{"m": m, "orbital": list(al), "spin_isospin": list(sh), "dim_su3": d3, "dim_su4": d4,
                    "casimir_x4": c4, "content": ct, "branching_2S_2T_mult": [list(b) for b in br]}
                   for m, al, sh, d3, d4, c4, ct, br in rows],
       "howe_totals": {str(m): tot[m] for m in sorted(tot)}}
with open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "result.json"), "w") as f:
    json.dump(out, f, indent=1)
