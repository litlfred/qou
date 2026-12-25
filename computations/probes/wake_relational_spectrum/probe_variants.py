"""Variants V1 (q^depth weights) and V2 (directed Reeb operator); see PREREGISTRATION-variants.md. mpmath, package compute dps."""
import itertools
from mpmath import mp, mpf, matrix, eigsy, eig, svd_r, norm
import os, sys
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", "..", "tools", "qou-substrate", "python"))
from qou_substrate.precision import set_compute_dps
set_compute_dps()
from qou_substrate.constants import q_at
q = q_at()  # proton pin, full precision (was a truncated literal)
cq = 1/(q-1); two_c2 = 2*cq*cq
comps = {"hbar_q": (q-1)/q, "hbar_q^2": ((q-1)/q)**2, "q-1": q-1, "|Q|": (q-1)**2/q, "1/c_q^2": (q-1)**2}
def cover(r, n):
    V = [m for m in itertools.product(range(n+1), repeat=r) if sum(m) <= n]; S = set(V); E = []
    for m in V:
        for i in range(r):
            m2 = list(m); m2[i] += 1; m2 = tuple(m2)
            if m2 in S: E.append((m, m2))
    return V, E
rows = []; ident = 0; hits = 0; mx = 0
def record(name, val):
    global hits, ident, mx
    rows.append((name, val)); rr = val/two_c2; mx = max(mx, rr)
    for cn, cv in comps.items():
        if abs(rr/cv-1) < mpf("0.01"):
            if cn == "1/c_q^2" and abs(val-2) < mpf(10)**-20: ident += 1
            else: hits += 1; print("HIT", name, cn, mp.nstr(rr, 8), mp.nstr(cv, 8))
for r in (1, 2, 3):
    for n in (1, 2, 3, 4):
        V, E = cover(r, n); idx = {v: i for i, v in enumerate(V)}; N = len(V)
        for s in (1, -1):  # V1
            L = matrix(N, N)
            for a, b in E:
                w = q**(s*sum(a)); i, j = idx[a], idx[b]; L[i,i] += w; L[j,j] += w; L[i,j] -= w; L[j,i] -= w
            ev = sorted(eigsy(L, eigvals_only=True)[i] for i in range(N)); nz = [x for x in ev if x > mpf(10)**-25]
            print(f"V1 s={s:+d} C({r},{n}) lam1={mp.nstr(nz[0],10)} lam_max={mp.nstr(nz[-1],10)}")
            record(f"V1 s={s:+d} C({r},{n}) lam1", nz[0]); record(f"V1 s={s:+d} C({r},{n}) lam_max", nz[-1])
        for tag, w in (("V2a", mpf(1)), ("V2b", q)):  # V2
            L = matrix(N, N)
            for a, b in E: L[idx[a], idx[a]] += w; L[idx[a], idx[b]] -= w
            outd = sorted(L[i, i] for i in range(N))
            # eigenvalues of a triangular-in-topological-order matrix = diagonal; verify numerically
            ev = eig(L, left=False, right=False); evr = sorted(mp.re(x) for x in ev); imax = max(abs(mp.im(x)) for x in ev)
            dev = max(abs(a-b) for a, b in zip(evr, outd))
            sv = sorted(svd_r(L, compute_uv=False)); svnz = [x for x in sv if x > mpf(10)**-25]
            D = L*L.T - L.T*L; nn = mp.sqrt(sum(D[i, j]**2 for i in range(N) for j in range(N)))
            print(f"{tag} C({r},{n}) eig==outdeg dev={mp.nstr(dev,3)} max|Im|={mp.nstr(imax,3)} eig_max={mp.nstr(outd[-1],8)} sigma_max={mp.nstr(svnz[-1],10)} sigma_minnz={mp.nstr(svnz[0],10)} nonnormal={mp.nstr(nn,6)}")
            record(f"{tag} C({r},{n}) eig_max", outd[-1]); record(f"{tag} C({r},{n}) sigma_max", svnz[-1]); record(f"{tag} C({r},{n}) sigma_minnz", svnz[0])
print("values", len(rows), "pair tests", len(rows)*5, "identity hits", ident, "non-identity hits", hits, "max r", mp.nstr(mx, 8))
