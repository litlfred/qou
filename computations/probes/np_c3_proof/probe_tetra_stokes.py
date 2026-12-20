"""2p2n tetrahedron Stokes readings S1-S5 (PREREGISTRATION-tetra-stokes.md, commit aaab4d411). Exact sympy."""
import itertools, json, pathlib
import sympy as sp

q = sp.symbols("q", positive=True)
h = q - 1/q
R = sp.zeros(4, 4)
ix = lambda a, b: 2*a + b
R[ix(0,0), ix(0,0)] = q; R[ix(1,1), ix(1,1)] = q
R[ix(0,1), ix(1,0)] = 1; R[ix(1,0), ix(0,1)] = 1; R[ix(1,0), ix(1,0)] = h
I2 = sp.eye(2)
s0 = sp.kronecker_product(R, I2); s1 = sp.kronecker_product(I2, R)
V3 = sp.simplify((s0*s1.inv())**3)
states = list(itertools.product([0, 1], repeat=3))       # 0 = u (K = 1/q), 1 = d (K = q)
Kw = [sp.Mul(*[(q if a else 1/q) for a in s]) for s in states]
K3 = sp.diag(*Kw)
P = {nd: sp.diag(*[1 if sum(s) == nd else 0 for s in states]) for nd in range(4)}
def per_state(nd):
    return sp.simplify((K3*P[nd]*V3).trace() / P[nd].trace())
a, b = per_state(1), per_state(2)          # uud, udd
eps = sp.simplify(b - a)
sector_of_face = lambda labels: 1 + sum(1 for x in labels if x == "n")   # number of d strands = 1 + #n among 3? (ppn -> 1 d, pnn -> 2 d)
def face_sector(face):
    return sum(1 for x in face if x == "n")    # ppn -> 1 (uud), pnn -> 2 (udd)
mhat = {1: a, 2: b}
orderings = sorted(set(itertools.permutations("ppnn")))
out = {"eps": str(sp.factor(eps)), "S1": {}, "S2": {}, "S3": {}, "S4": {}, "S5": {}}
for o in orderings:
    faces = [tuple(o[j] for j in range(4) if j != i) for i in range(4)]
    secs = [face_sector(f) for f in faces]
    s1v = sp.simplify(sum((-1)**i * mhat[s] for i, s in enumerate(secs)))
    s2v = sp.simplify(sum(mhat[s] for s in secs))
    key = "".join(o)
    out["S1"][key] = str(sp.simplify(s1v/eps)) + "·ε"
    out["S2"][key] = str(sp.simplify(s2v - 2*(a + b)) == 0)
    # S3: every order of the four projected face holonomies
    zero_all = True
    for perm in itertools.permutations(range(4)):
        M = sp.eye(8)
        for i in perm:
            M = M * P[secs[i]] * V3
        if sp.simplify(M) != sp.zeros(8, 8):
            zero_all = False; break
    out["S3"][key] = "zero operator for all 24 orders" if zero_all else "NONZERO"
    s5v = sp.simplify((sum(mhat[s] for i, s in enumerate(secs) if o[i] == "p")
                       - sum(mhat[s] for i, s in enumerate(secs) if o[i] == "n")) / 2)
    out["S5"][key] = str(sp.simplify(s5v - eps) == 0)
# S4: unprojected product (conjugators commute with K3, so the K3-trace sees only V^12); labels never enter
w = sp.simplify((K3 * V3**4).trace())
out["S4"] = {"value": str(sp.factor(w)), "depends_on_labels": False,
             "V3_commutes_with_K3": sp.simplify(V3*K3 - K3*V3) == sp.zeros(8, 8)}
pathlib.Path(__file__).with_name("result_tetra_stokes.json").write_text(json.dumps(out, indent=2, ensure_ascii=False) + "\n")
print(json.dumps(out, indent=2, ensure_ascii=False))
