"""Framing-anomaly test (PREREGISTRATION.md): Im S_2 on M_{V^n} via DG 2-loop formula; Re S_2 flattening shifts."""
import sys, json, random, warnings; warnings.filterwarnings("ignore")
import snappy; from snappy import Link
from mpmath import mp, mpc, matrix, mpf, identify, sqrt
import sympy as sp
mp.dps = 40; Z6 = complex(0.5, 3 ** 0.5 / 2)

def setup(M, perm):
    N = M.num_tetrahedra(); c = M.num_cusps()
    rows = [list(map(int, r)) for r in M.gluing_equations().data]; ne = len(rows) - 2 * c
    z = [complex(s) for s in M.tetrahedra_shapes('rect')]
    def rot(r):
        out = []
        for j in range(N):
            t = list(r[3*j:3*j+3]); k = perm[j]; out += t[k:] + t[:k]
        return out
    zz = [mpc([z[j], 1/(1-z[j]), 1-1/z[j]][perm[j]]) for j in range(N)]
    # independent edge rows over Q (rank N-c) + meridians
    allr = [rot(rows[i]) for i in range(ne)]
    def AB(r): return [r[3*j]-r[3*j+1] for j in range(N)] + [r[3*j+2]-r[3*j+1] for j in range(N)]
    pick = []; Mx = sp.zeros(0, 2*N)
    for i, r in enumerate(allr):
        T = Mx.col_join(sp.Matrix([AB(r)]))
        if T.rank() > Mx.rows: Mx = T; pick.append(i)
        if len(pick) == N - c: break
    use = [allr[i] for i in pick] + [rot(rows[ne + 2*i]) for i in range(c)]
    tgt = [2]*(N-c) + [0]*c
    A = [[0]*N for _ in range(N)]; B = [[0]*N for _ in range(N)]; nu = [0]*N
    for i, r in enumerate(use):
        sb = 0
        for j in range(N):
            a, b, cc = r[3*j:3*j+3]; A[i][j] = a-b; B[i][j] = cc-b; sb += b
        nu[i] = tgt[i] - sb
    return N, A, B, nu, zz

def S2_parts(N, A, B, nu, zz):
    """Return S_2 without the flattening term (which is real rational): the Im part is flattening-free."""
    Am = matrix(A); Bm = matrix(B); Binv = Bm**-1
    H = -Binv*Am
    for j in range(N): H[j, j] += 1/(1-zz[j])
    G = H**-1; w = [1/q for q in zz]
    Li0 = [q/(1-q) for q in w]; Lm1 = [q/(1-q)**2 for q in w]; Lm2 = [q*(1+q)/(1-q)**3 for q in w]
    Bn = Binv*matrix(nu)
    c3 = [-Lm1[j]/6 for j in range(N)]; L = [-Li0[j]/2 - Bn[j]/2 for j in range(N)]
    S = 0
    for i in range(N): S += Lm2[i]/24*3*G[i, i]**2 + Lm1[i]/4*G[i, i] + Li0[i]/12
    T = 0
    for i in range(N):
        for j in range(N):
            T += c3[i]*c3[j]*(9*G[i, i]*G[i, j]*G[j, j] + 6*G[i, j]**3) + 6*c3[i]*L[j]*G[i, i]*G[i, j] + L[i]*L[j]*G[i, j]
    return S + T/2

def imS2(M, tries=60):
    N = M.num_tetrahedra(); vals = []
    rng = random.Random(1)
    perms = [[0]*N] + [[rng.randrange(3) for _ in range(N)] for _ in range(tries)]
    for p in perms:
        N_, A, B, nu, zz = setup(M, p)
        if sp.Matrix(B).det() == 0: continue
        vals.append(S2_parts(N_, A, B, nu, zz).imag)
        if len(vals) >= 3: break
    return vals

out = {}
v = imS2(snappy.Manifold("m004"))
out["m004_ImS2"] = [mp.nstr(x, 30) for x in v]
out["m004_gate"] = all(abs(abs(x) - mpf(11)/(72*sqrt(3))) < mpf(10)**-25 for x in v)
print("gate", out["m004_gate"], out["m004_ImS2"], flush=True)
for n in (1, 2, 3, 4):
    M = Link(braid_closure=[1, -2]*n + [3, 2, 1, 1, 2, 3]).exterior(); M.canonize()
    for _ in range(600):
        if M.num_tetrahedra() == 4*n and M.solution_type() == 'all tetrahedra positively oriented' \
           and all(abs(z - Z6) < 1e-9 for z in M.tetrahedra_shapes('rect')): break
        M.randomize()
    v = imS2(M)
    x = v[0]
    out[f"n{n}"] = dict(tets=M.num_tetrahedra(), ImS2=[mp.nstr(y, 30) for y in v],
                        ImS2_times_sqrt3=identify(x*sqrt(3), tol=mpf(10)**-25, maxcoeff=10**8))
    print(n, out[f"n{n}"], flush=True)
x3 = mpf(out["n3"]["ImS2"][0])
out["A2_pass"] = bool(abs(abs(x3) - 6) < mpf(10)**-25)
json.dump(out, open("result.json", "w"), indent=1)
print("A2_pass", out["A2_pass"])
