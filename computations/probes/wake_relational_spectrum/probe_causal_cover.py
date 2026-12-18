"""Spectrum on the highest-weight causal cover (see PREREGISTRATION-causal-cover.md). mpmath, package compute dps."""
import itertools
from mpmath import mp, mpf, matrix, eigsy
import os, sys
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", "..", "tools", "qou-substrate", "python"))
from qou_substrate.precision import set_compute_dps
set_compute_dps()
from qou_substrate.constants import q_at
q = q_at()  # proton pin, full precision (was a truncated literal)
cq = 1 / (q - 1); two_c2 = 2 * cq * cq
comps = {"hbar_q": (q-1)/q, "hbar_q^2": ((q-1)/q)**2, "q-1": q-1, "|Q|": (q-1)**2/q, "1/c_q^2": (q-1)**2}

def laplacian(verts, edges):
    idx = {v: i for i, v in enumerate(verts)}; N = len(verts); L = matrix(N, N)
    for a, b in edges:
        i, j = idx[a], idx[b]; L[i, i] += 1; L[j, j] += 1; L[i, j] -= 1; L[j, i] -= 1
    return L

def graph(kind, r, n):
    rng = range(n + 1)
    verts = [m for m in itertools.product(rng, repeat=r) if kind == "B" or sum(m) <= n]
    S = set(verts); edges = []
    for m in verts:
        for i in range(r):
            m2 = list(m); m2[i] += 1; m2 = tuple(m2)
            if m2 in S: edges.append((m, m2))
    return verts, edges

rows = []
for kind, rs in (("C", (1, 2, 3)), ("B", (2, 3))):
    for r in rs:
        for n in (1, 2, 3, 4):
            verts, edges = graph(kind, r, n)
            E = eigsy(laplacian(verts, edges), eigvals_only=True)
            lam = sorted(E[i] for i in range(len(verts)))
            nz = [x for x in lam if x > mpf(10) ** -25]
            l1, lm = nz[0], nz[-1]
            print(f"{kind}({r},{n}) |V|={len(verts)} |E|={len(edges)} lam1={mp.nstr(l1,12)} lam_max={mp.nstr(lm,12)}")
            rows += [(f"{kind}({r},{n}) lam_1", l1), (f"{kind}({r},{n}) lam_max", lm)]
print("2c_q^2 =", mp.nstr(two_c2, 15))
hits = idh = 0; mx = 0
for name, lam in rows:
    rr = lam / two_c2; mx = max(mx, rr)
    for cn, cv in comps.items():
        if abs(rr / cv - 1) < mpf("0.01"):
            if abs(lam - 2) < mpf(10) ** -20 and cn == "1/c_q^2": idh += 1
            else: hits += 1; print("HIT", name, cn, mp.nstr(rr, 8), mp.nstr(cv, 8))
print("pair tests", len(rows) * 5, "identity hits (lambda=2)", idh, "non-identity hits", hits, "max r", mp.nstr(mx, 8))
