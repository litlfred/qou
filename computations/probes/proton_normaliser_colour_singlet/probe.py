"""Colour-singlet readouts of the proton normaliser (PREREGISTRATION.md). Exact sympy, balanced H_3(q):
(s - q)(s + q^-1) = 0. No measured value."""
import itertools, json
import sympy as sp

q = sp.symbols('q', positive=True)
qi = 1 / q
S3 = list(itertools.permutations(range(3)))
def comp(a, b): return tuple(a[b[i]] for i in range(3))      # (a*b)(i) = a(b(i))
def length(w): return sum(1 for i in range(3) for j in range(i + 1, 3) if w[i] > w[j])
gens = {1: (1, 0, 2), 2: (0, 2, 1)}
E = (0, 1, 2)

def lmul_gen(i, x):
    """sigma_i * x, x = dict perm -> coeff."""
    s = gens[i]; out = {}
    for w, c in x.items():
        sw = comp(s, w)
        if length(sw) > length(w):
            out[sw] = out.get(sw, 0) + c
        else:
            out[w] = out.get(w, 0) + (q - qi) * c
            out[sw] = out.get(sw, 0) + c
    return out

def word(w):
    """reduced word (list of gens) with sigma_w = prod."""
    if w == E: return []
    for i, s in gens.items():
        sw = comp(s, w)
        if length(sw) < length(w):
            return [i] + word(sw)
def basis(w):
    x = {E: sp.Integer(1)}
    for i in reversed(word(w)): x = lmul_gen(i, x)
    return x
def mul(x, y):
    out = {}
    for w, c in x.items():
        t = dict((k, c * v) for k, v in y.items())
        for i in reversed(word(w)): t = lmul_gen(i, t)
        for k, v in t.items(): out[k] = out.get(k, 0) + v
    return {k: sp.simplify(v) for k, v in out.items() if sp.simplify(v) != 0}
def add(x, y, a=1, b=1):
    out = {k: a * x.get(k, 0) + b * y.get(k, 0) for k in set(x) | set(y)}
    return {k: sp.simplify(v) for k, v in out.items() if sp.simplify(v) != 0}

def markov_tr(x, z):
    """Ocneanu trace on H_3: tr(sigma_w) computed recursively on reduced words."""
    vals = {}
    for w in S3:
        wd = word(w)
        key = tuple(wd)
        vals[w] = {(): 1, (1,): z, (2,): z, (1, 2): z**2, (2, 1): z**2,
                   (1, 2, 1): z * ((q - qi) * z + 1), (2, 1, 2): z * ((q - qi) * z + 1)}[key]
    return sp.simplify(sum(c * vals[w] for w, c in x.items()))

xm = {w: (-q) ** (-length(w)) for w in S3}
xp = {w: q ** length(w) for w in S3}
fac3 = (q**2 + 1 + qi**2) * (q + qi)
target = sp.simplify(fac3 / q**3)
three = q**2 + 1 + qi**2; two = q + qi

def scalar_of(sq, x):
    lam = sp.simplify(sq[E] / x[E])
    ok = all(sp.simplify(sq.get(w, 0) - lam * x[w]) == 0 for w in S3)
    return lam, ok

res = {}
g1 = all(sp.simplify(mul(basis(gens[i]), xm).get(w, 0) + qi * xm[w]) == 0 and
         sp.simplify(mul(xm, basis(gens[i])).get(w, 0) + qi * xm[w]) == 0 for i in (1, 2) for w in S3)
z3 = q**3 / three; zD = q**3 / (q**2 + 1)
trx3 = markov_tr(xm, z3); trxD = markov_tr(xm, zD)
g2 = sp.simplify(three**2 * trx3 - qi**3 * two) == 0 and sp.simplify(trxD) == 0
res["G1_sign_eigenvalue"] = bool(g1); res["G2_markov_corpus"] = bool(g2)
lam, okm = scalar_of(mul(xm, xm), xm)
lamp, okp = scalar_of(mul(xp, xp), xp)
arms = {
  "A1_self_eigenvalue_monic_xminus": lam,
  "A2_self_eigenvalue_monic_xplus": lamp,
  "A3_N30_normalised_projector": sp.Integer(1),
  "A4_sl3_markov_trace_xminus": trx3,
  "A5_sl3_quantum_trace_xminus": sp.simplify(three**3 * trx3),
  "A6_sl3_markov_trace_idempotent": sp.simplify(trx3 / lam),
  "A7_coefficient_norm_xminus": sp.simplify(sum(c**2 for c in xm.values())),
}
res["quasi_idempotent_checks"] = {"x_minus": bool(okm), "x_plus": bool(okp)}
res["target_[3]!/q^3"] = str(sp.factor(target))
res["arms"] = {k: {"value": str(sp.factor(v)), "equals_target": bool(sp.simplify(v - target) == 0),
                   "at_q_1": str(sp.simplify(v.subs(q, 1)))} for k, v in arms.items()}
print(json.dumps(res, indent=1))
