"""Braid pull-back of premise N, tests B1-B4 (PREREGISTRATION-braid-pullback.md, commit 2f045b137). Exact sympy."""
import itertools, json, pathlib
import sympy as sp

q = sp.symbols("q", positive=True)
h = q - 1/q
R = sp.zeros(4, 4)
ix = lambda a, b: 2*a + b
R[ix(0,0), ix(0,0)] = q; R[ix(1,1), ix(1,1)] = q
R[ix(0,1), ix(1,0)] = 1; R[ix(1,0), ix(0,1)] = 1; R[ix(1,0), ix(1,0)] = h

def gens(n):
    out = []
    for i in range(n - 1):
        out.append(sp.kronecker_product(sp.kronecker_product(sp.eye(2**i), R), sp.eye(2**(n - i - 2))))
    return out

def Kdiag(n):
    st = list(itertools.product([0, 1], repeat=n))
    return st, sp.diag(*[sp.Mul(*[(q if a else 1/q) for a in s]) for s in st])

def sector_traces(M, n):
    st, K = Kdiag(n)
    KM = K * M
    return [sp.simplify(sum(KM[i, i] for i, s in enumerate(st) if sum(s) == k)) for k in range(n + 1)]

s0, s1 = gens(3)
i0, i1 = s0.inv(), s1.inv()
V3 = sp.simplify((s0*i1)**3)
eps = lambda M: sp.simplify((sector_traces(M, 3)[2] - sector_traces(M, 3)[1]) / 3)
e0 = eps(V3)
out = {"eps_V3": str(sp.factor(e0))}

# B1: position-resolved diagonal entries of K3*V3 on the uud/udd states, before/after conjugation by sigma0^2
st, K3 = Kdiag(3)
def positions(M):
    KM = K3 * M
    return {"".join("ud"[a] for a in s): str(sp.factor(KM[i, i])) for i, s in enumerate(st) if sum(s) in (1, 2)}
g = s0**2
Vc = sp.simplify(g * V3 * g.inv())
pb, pa = positions(V3), positions(Vc)
out["B1_positions_before"] = pb
out["B1_positions_after_sigma0sq_conj"] = pa
out["B1_changed"] = any(sp.simplify(sp.sympify(pb[k]) - sp.sympify(pa[k])) != 0 for k in pb)

# B2: sector difference under conjugation in B3
Delta = s0 * s1 * s0
b2 = {}
for name, gg in [("s0", s0), ("s1", s1), ("s0s1", s0*s1), ("Delta", Delta), ("s0^2", s0**2)]:
    b2[name] = bool(sp.simplify(eps(sp.simplify(gg * V3 * gg.inv())) - e0) == 0)
out["B2_eps_invariant"] = b2

# B3: Markov stabilisation to 4 strands
t0, t1, t2 = gens(4)
iota = sp.kronecker_product(V3, sp.eye(2))
T3 = sector_traces(V3, 3)
a_, b_ = sp.symbols("alpha beta")
b3 = {}
for sgn, s in [("+", t2), ("-", t2.inv())]:
    F = sector_traces(sp.simplify(iota * s), 4)
    eqs = [sp.simplify(F[k] - a_*(T3[k] if k <= 3 else 0) - b_*(T3[k-1] if k >= 1 else 0)) for k in range(5)]
    sol = sp.solve(eqs, [a_, b_], dict=True)
    b3[sgn] = {"F4": [str(sp.factor(x)) for x in F],
               "fit_F4_k = alpha*T3_k + beta*T3_(k-1)": ({k: str(sp.factor(v)) for k, v in sol[0].items()} if sol else "no constant alpha, beta")}
out["B3_T3"] = [str(sp.factor(x)) for x in T3]
out["B3"] = b3

# B4: minimal representatives
reps = {"V3 (s0 s1^-1)^3": V3,
        "flip (s1 s0^-1)^3": (s1*i0)**3,
        "reversed (s1^-1 s0)^3": (i1*s0)**3,
        "mirror (s0^-1 s1)^3": (i0*s1)**3}
out["B4"] = {k: str(sp.factor(eps(sp.simplify(M)) / e0)) + " * eps(V3)" for k, M in reps.items()}

pathlib.Path(__file__).with_name("result_braid_pullback.json").write_text(json.dumps(out, indent=2, ensure_ascii=False) + "\n")
print(json.dumps(out, indent=2, ensure_ascii=False))
