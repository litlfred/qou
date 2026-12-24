"""Undressed K-jump reading, U1-U3 (PREREGISTRATION-undressed-jump.md, commit 5cad8068b). Exact sympy; values at q0 are closed forms in the exact rational q0 and Vol(4_1), evaluated once at the end."""
import itertools, json, pathlib
import sympy as sp

q = sp.symbols("q", positive=True)
h = q - 1/q; two = q + 1/q
R = sp.zeros(4, 4); ix = lambda a, b: 2*a + b
R[ix(0,0), ix(0,0)] = q; R[ix(1,1), ix(1,1)] = q
R[ix(0,1), ix(1,0)] = 1; R[ix(1,0), ix(0,1)] = 1; R[ix(1,0), ix(1,0)] = h
s0 = sp.kronecker_product(R, sp.eye(2)); s1 = sp.kronecker_product(sp.eye(2), R)
V = s0*s1.inv(); V3 = sp.simplify(V**3)
st = list(itertools.product([0, 1], repeat=3))
Kw = [sp.Mul(*[(q if a else 1/q) for a in s]) for s in st]
def sec(k): return [i for i, s in enumerate(st) if sum(s) == k]
t = sp.simplify(sum(V3[i, i] for i in sec(1)))
mu = sp.simplify(sum(Kw[i]*V3[i, i] for i in sec(1))/3)
md = sp.simplify(sum(Kw[i]*V3[i, i] for i in sec(2))/3)
bar = lambda e: sp.simplify(e.subs(q, 1/q))
trM = sp.simplify(sum(Kw[i]*V3[i, i] for i in range(8))/two**3)
out = {}
# U1 parity
mean, jump = sp.simplify((mu + md)/2), sp.simplify(md - mu)
out["U1_t_bar_invariant"] = sp.simplify(bar(t) - t) == 0
out["U1_mean_equals_[2]t/6"] = sp.simplify(mean - two*t/6) == 0
out["U1_mean_bar_even"] = sp.simplify(bar(mean) - mean) == 0
out["U1_jump_equals_ht/3"] = sp.simplify(jump - h*t/3) == 0
out["U1_jump_bar_odd"] = sp.simplify(bar(jump) + jump) == 0
out["U1_trM_bar_even"] = sp.simplify(bar(trM) - trM) == 0
# U2 block location: the (3) block in a nucleon sector is the common q-eigenvector of s0, s1 on W_s
blocks = {}
for k, name in [(1, "uud"), (2, "udd")]:
    idx = sec(k)
    S0 = s0.extract(idx, idx); S1 = s1.extract(idx, idx); Vs = V3.extract(idx, idx)
    ns = (S0 - q*sp.eye(3)).col_join(S1 - q*sp.eye(3)).nullspace()
    assert len(ns) == 1
    v = ns[0]
    # V3 acts on v by a scalar
    lam = sp.simplify((Vs*v)[[j for j in range(3) if v[j] != 0][0]] / v[[j for j in range(3) if v[j] != 0][0]])
    assert sp.simplify(Vs*v - lam*v) == sp.zeros(3, 1)
    K = Kw[idx[0]]
    blocks[name] = {"(3)_block_V3_eigenvalue": str(lam), "(2,1)_block_plain_trace": str(sp.factor(sp.simplify(t - lam)))}
out["U2_blocks"] = blocks
out["U2_jump_in_(3)"] = str(sp.factor(h*1/3))
out["U2_jump_in_(2,1)"] = str(sp.factor(h*(t - 1)/3))
out["U2_ratio_(3):(2,1)"] = "1 : (t - 1)"
# U3 consistency with production
diff = sp.simplify(trM - two*t/6)
out["U3_trM_minus_pair_mean"] = str(sp.factor(diff))
out["U3_series_in_(q-1)"] = str(sp.series(diff, q, 1, 4).removeO())
q0 = sp.Rational("1.1099785827513808075916690956107688798744991218736")   # proton pin, exact rational
me = sp.Rational("0.51099895069")                                         # MeV, comparison only
vol = 2*sp.im(sp.polylog(2, sp.exp(sp.I*sp.pi/3))); hb = 1 - 1/q0       # Vol(4_1) = 2 Cl2(pi/3)
at = lambda e: e.subs(q, q0)
show = lambda e, n: str(sp.N(e, n))
fac3 = at(1*(q + 1/q)*(q**2 + 1 + q**-2))
had = 2*(vol/hb**2)*fac3/q0**3
dmp = had*(sp.Abs(at(two*t/6)) - sp.Abs(at(trM)))*me
out["U3_trM_at_q0"] = show(at(trM), 20)
out["U3_pair_mean_at_q0"] = show(at(two*t/6), 20)
out["U3_m_p_change_MeV"] = show(dmp, 12)
pathlib.Path(__file__).with_name("result_undressed_jump.json").write_text(json.dumps(out, indent=2, ensure_ascii=False, default=str) + "\n")
print(json.dumps(out, indent=2, ensure_ascii=False, default=str))
