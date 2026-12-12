import sys, itertools
import mpmath as mp
mp.mp.dps = 20
def fcc_ball(N):
    pts = [p for p in itertools.product(range(-9, 10), repeat=3) if sum(p) % 2 == 0]
    pts.sort(key=lambda p: (p[0]**2+p[1]**2+p[2]**2, p))
    return pts[:N]
def cond_pair(N):
    pts = fcc_ball(N)
    idx = {p: i for i, p in enumerate(pts)}
    nb = [(1,1,0),(1,-1,0),(-1,1,0),(-1,-1,0),(1,0,1),(1,0,-1),(-1,0,1),(-1,0,-1),(0,1,1),(0,1,-1),(0,-1,1),(0,-1,-1)]
    L = mp.zeros(N, N)
    for p, i in idx.items():
        for d in nb:
            j = idx.get((p[0]+d[0], p[1]+d[1], p[2]+d[2]))
            if j is not None and j > i:
                L[i, j] = L[j, i] = -1; L[i, i] += 1; L[j, j] += 1
    b = next(j for j in range(1, N) if L[0, j] == -1)
    keep = [k for k in range(N) if k != b]
    Lr = mp.matrix([[L[i, j] for j in keep] for i in keep])
    e = mp.zeros(len(keep), 1); e[keep.index(0)] = 1
    v = mp.lu_solve(Lr, e)
    return 1 / v[keep.index(0)]
res = {}
for A in (2, 13, 17, 56, 57, 150, 151, 300):
    res[A] = cond_pair(A); print(A, mp.nstr(res[A], 8), flush=True)
six = [res[a] for a in (17, 56, 57, 150, 151, 300)]
print("R1 max/min c:", mp.nstr(max(six)/min(six), 6))
r2 = [res[a]*a/mp.log(a) for a in (17, 56, 57, 150, 151, 300)]
print("R2 max/min:", mp.nstr(max(r2)/min(r2), 6))
print("P1 monotone:", all(res[a] <= res[b] for a, b in zip((13,17,56,57,150,151),(17,56,57,150,151,300))))
