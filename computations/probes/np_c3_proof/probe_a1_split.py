"""A1-weighting split, R1-R3 (PREREGISTRATION-a1-split.md). Exact sympy on the Jimbo weight space."""
import itertools, json, pathlib
import sympy as sp
q = sp.symbols("q", positive=True); h = q - 1/q
R = sp.zeros(4, 4); ix = lambda a, b: 2*a + b
R[ix(0,0), ix(0,0)] = q; R[ix(1,1), ix(1,1)] = q
R[ix(0,1), ix(1,0)] = 1; R[ix(1,0), ix(0,1)] = 1; R[ix(1,0), ix(1,0)] = h
s0 = sp.kronecker_product(R, sp.eye(2)); s1 = sp.kronecker_product(sp.eye(2), R)
V3 = sp.simplify((s0*s1.inv())**3)
st = list(itertools.product([0, 1], repeat=3))
Kw = [sp.Mul(*[(q if a else 1/q) for a in s]) for s in st]
sec = lambda k: [i for i, s in enumerate(st) if sum(s) == k]
TrK = lambda idx, M: sp.simplify(sum(Kw[i]*M[i, i] for i in idx))
qdim = lambda idx: sp.simplify(sum(Kw[i] for i in idx))
out = {}
r1 = sp.simplify(TrK(sec(2), V3)/qdim(sec(2)) - TrK(sec(1), V3)/qdim(sec(1)))
out["R1_split"] = str(r1)
# R2: nucleon isotypic block = orthogonal complement of the (3)-block vector inside each sector, as a projector
def nucleon_proj(k):
    idx = sec(k)
    S0 = s0.extract(idx, idx); S1 = s1.extract(idx, idx)
    v = (S0 - q*sp.eye(3)).col_join(S1 - q*sp.eye(3)).nullspace()[0]
    # (3)-block projector along the braid-invariant complement: P3 = v w^T / (w^T v), w left eigenvector
    w = ((S0 - q*sp.eye(3)).T).col_join((S1 - q*sp.eye(3)).T)
    wl = (S0.T - q*sp.eye(3)).col_join(S1.T - q*sp.eye(3)).nullspace()[0]
    P3 = sp.simplify(v*wl.T/(wl.T*v)[0])
    return idx, sp.eye(3) - P3
vals = {}
for k in (1, 2):
    idx, PN = nucleon_proj(k)
    Vs = V3.extract(idx, idx); K = Kw[idx[0]]
    num = sp.simplify(K*(PN*Vs).trace()); den = sp.simplify(K*PN.trace())
    vals[k] = sp.simplify(num/den)
out["R2_split"] = str(sp.simplify(vals[2] - vals[1]))
out["R2_block_value"] = str(sp.factor(vals[1]))
t = sp.simplify(sum(V3[i, i] for i in sec(1)))
eps = lambda k: sp.simplify(TrK(sec(k), V3)/3 - TrK(sec(k), V3)/qdim(sec(k)))
out["R3_defect_identity_per_sector"] = all(sp.simplify(eps(k) - (Kw[sec(k)[0]] - 1)*t/3) == 0 for k in (1, 2))
out["R3_split_equals_ht/3"] = sp.simplify(eps(2) - eps(1) - h*t/3) == 0
pathlib.Path(__file__).with_name("result_a1_split.json").write_text(json.dumps(out, indent=2, default=str) + "\n")
print(json.dumps(out, indent=2, default=str))
