"""A2 PBW change of basis = 3D R (Kuniba–Okado–Yamada), and its q = 0 crystal limit = the KO q = 0 R.

Sources (owner uploads, qou-private d98adc5f):
  A. Kuniba, M. Okado, Y. Yamada, "A common structure in PBW bases of the nilpotent subalgebra of
     U_q(g) and quantized algebra of functions", SIGMA 9 (2013) 049, arXiv:1302.6298, Thm 5 (gamma = Phi).
  A. Kuniba, M. Okado, arXiv:1208.1586, eq. (2.20) (3D R), (2.32)/(2.41) (q = 0 R), (2.42)-(2.45) (birational R).

Method (exact, no float).  Straightening in Z[q, q^-1] with the three relations of T1 below;
those relations are checked in a faithful model: U_q^+(sl_3) is realised inside the quantum shuffle algebra on
the letters {1,2} (Rosso, Green): e_i -> the one-letter word i, product = q-shuffle with the symmetric
Cartan form (a_ii = 2, a_12 = -1).  Root vectors (Lusztig braid action, both reduced words of w0):
  word 121:  E1, E12 = E1 E2 - q E2 E1, E2      word 212:  E2, E21 = E2 E1 - q E1 E2, E1
Divided powers E^(n) = E^n / [n]!, [n] = (q^n - q^-n)/(q - q^-1).
  A(a,b,c) = E1^(a) E12^(b) E2^(c),   B(a,b,c) = E2^(a) E21^(b) E1^(c).
gamma is defined by B(a,b,c) = sum gamma^{abc}_{ijk} A(i,j,k).  Checks:
  T1 the three straightening relations E12 E1 = q E1 E12, E2 E12 = q E12 E2, E2 E1 = q^-1 (E1 E2 - E12)
     and both q-Serre relations hold in the shuffle realisation (so the straightening is exact);
  T3 (KOY Thm 5, gamma = Phi, normalisation pinned here) for every entry
        (-q)^{b-j} gamma^{abc}_{ijk}(q^-1) = R^{cba}_{ijk}(q),   R from KO eq. (2.20);
     i.e. the A2 PBW change of basis is the 3D R after q -> q^-1, a rescaling of each root vector
     by -q, and reading the 212 datum backwards;
  T4 at q = 0 the identified matrix is the permutation (i,j,k) -> (j+k-m, m, i+j-m), m = min(i,k):
     Lusztig's piecewise-linear change of Lusztig data (121 -> 212) on B(infinity), which is the
     (min,+) tropicalisation of the birational R (a,b,c) -> (bc/(a+c), a+c, ab/(a+c)).
Weights checked: all (n1, n2) with n1, n2 <= NMAX.  Mathematics only.
"""
from __future__ import annotations
import itertools, json, sys
from functools import lru_cache
from pathlib import Path
import sympy as sp

q = sp.symbols('q')
CART = {(1, 1): 2, (2, 2): 2, (1, 2): -1, (2, 1): -1}


def wt_pair(u, v):
    return sum(CART[(a, b)] for a in u for b in v)


@lru_cache(None)
def shuf(u, v):
    """q-shuffle of words u, v (tuples) -> dict word -> sympy expr.
    (u x)*(v y) = ((u)*(v y)) x + q^{-(wt(u x), wt(y))} ((u x)*(v)) y."""
    if not u: return {v: sp.Integer(1)}
    if not v: return {u: sp.Integer(1)}
    out = {}
    for w, c in shuf(u[:-1], v).items():
        k = w + (u[-1],); out[k] = out.get(k, 0) + c
    f = q ** (-wt_pair(u, (v[-1],)))
    for w, c in shuf(u, v[:-1]).items():
        k = w + (v[-1],); out[k] = out.get(k, 0) + f * c
    return out


def mul(X, Y):
    out = {}
    for u, a in X.items():
        for v, b in Y.items():
            for w, c in shuf(u, v).items():
                out[w] = out.get(w, 0) + a * b * c
    return {k: sp.expand(v) for k, v in out.items() if sp.expand(v) != 0}


def add(X, Y, s=1):
    out = dict(X)
    for k, v in Y.items(): out[k] = sp.expand(out.get(k, 0) + s * v)
    return {k: v for k, v in out.items() if v != 0}


def scal(c, X): return {k: sp.expand(c * v) for k, v in X.items()}


ONE = {(): sp.Integer(1)}
E1 = {(1,): sp.Integer(1)}; E2 = {(2,): sp.Integer(1)}


def qint(n): return sp.cancel((q ** n - q ** -n) / (q - 1 / q))


def qfact(n):
    r = sp.Integer(1)
    for j in range(1, n + 1): r *= qint(j)
    return sp.cancel(r)


E12 = add(mul(E1, E2), mul(E2, E1), -q)
E21 = add(mul(E2, E1), mul(E1, E2), -q)


# ---------------- fast exact straightening in Z[q, q^-1] (dict exponent -> int) ----------------
def lp(d): return {k: v for k, v in d.items() if v}
def lmul(a, b):
    o = {}
    for i, x in a.items():
        for j, y in b.items(): o[i + j] = o.get(i + j, 0) + x * y
    return lp(o)
def ladd(a, b, s=1):
    o = dict(a)
    for k, v in b.items(): o[k] = o.get(k, 0) + s * v
    return lp(o)
def mono(e, c=1): return {e: c}
# letters: 0 = E1, 1 = E12, 2 = E2 (convex order of word 121).  Relations, verified in the shuffle
# realisation by check_relations():  E12 E1 = q E1 E12,  E2 E12 = q E12 E2,  E2 E1 = q^-1 E1 E2 - q^-1 E12.
RULES = {(1, 0): [((0, 1), mono(1))], (2, 1): [((1, 2), mono(1))],
         (2, 0): [((0, 2), mono(-1)), ((1,), mono(-1, -1))]}
def straighten(word):
    """normal-order a word in {0,1,2}: returns dict (i,j,k) -> Laurent (E1^i E12^j E2^k, plain powers)."""
    out = {}; stack = [(tuple(word), {0: 1})]
    while stack:
        w, c = stack.pop()
        for p in range(len(w) - 1):
            if w[p] > w[p + 1]:
                for rep, f in RULES[(w[p], w[p + 1])]:
                    stack.append((w[:p] + rep + w[p + 2:], lmul(c, f)))
                break
        else:
            key = (w.count(0), w.count(1), w.count(2)); out[key] = ladd(out.get(key, {}), c)
    return {k: v for k, v in out.items() if v}
def B_in_A(a, b, c):
    """E2^a E21^b E1^c (plain powers) in the 121 plain-power PBW monomials.  E21 = E2 E1 - q E1 E2."""
    # expand E21^b as a sum of words in E1,E2
    terms = {(): {0: 1}}
    for _ in range(b):
        nt = {}
        for w, cf in terms.items():
            for ext, f in (((2, 0), mono(0)), ((0, 2), mono(1, -1))):
                k = w + ext; nt[k] = ladd(nt.get(k, {}), lmul(cf, f))
        terms = nt
    out = {}
    for w, cf in terms.items():
        for key, v in straighten((2,) * a + w + (0,) * c).items():
            out[key] = ladd(out.get(key, {}), lmul(cf, v))
    return {k: v for k, v in out.items() if v}
def lqint(n):  # [n] = q^{1-n} + q^{3-n} + ... + q^{n-1}
    return {e: 1 for e in range(1 - n, n, 2)}
def lqfact(n):
    r = {0: 1}
    for j in range(1, n + 1): r = lmul(r, lqint(j))
    return r
def ko_R_l(a, b, c, i, j, k):
    """KO eq. (2.20) as a Laurent dict (via the verified closed-form script)."""
    from ko_3d_r_closed_form import R
    m = R(a, b, c, i, j, k).norm()
    return {m.s + t: int(x) for t, x in enumerate(m.P.coeffs()) if int(x)} if m.P != 0 else {}
def trop(a, b, c):
    m = min(a, c); return (b + c - m, m, a + b - m)
def check_relations():
    ok = (M_add(mul(E12, E1), scal(q, mul(E1, E12)), -1) == {} and
          M_add(mul(E2, E12), scal(q, mul(E12, E2)), -1) == {} and
          M_add(mul(E2, E1), add(scal(1 / q, mul(E1, E2)), scal(-1 / q, E12)), -1) == {})
    s1 = add(add(mul(mul(E1, E1), E2), scal(-qint(2), mul(mul(E1, E2), E1))), mul(E2, mul(E1, E1)))
    s2 = add(add(mul(mul(E2, E2), E1), scal(-qint(2), mul(mul(E2, E1), E2))), mul(E1, mul(E2, E2)))
    return ok, (s1 == {} and s2 == {})
M_add = add
def main():
    NMAX = int(sys.argv[1]) if len(sys.argv) > 1 else 4
    rel_ok, serre_ok = check_relations()
    T3 = T4 = True; n_el = 0; n_nonzero = 0; mism = []; idmap = None
    for n1, n2 in itertools.product(range(NMAX + 1), repeat=2):
        for b in range(min(n1, n2) + 1):
            s = (n2 - b, b, n1 - b)                       # 212 data (a,b,c): a+b = n2, b+c = n1
            img = B_in_A(*s)
            # divided powers: B^(s) = img / ([a]![b]![c]!),  A^(t) = plain / ([i]![j]![k]!)
            # so gamma^{s}_{t} * [a]![b]![c]! = img[t] * [i]![j]![k]!  (compare as Laurent polys)
            Ds = lmul(lmul(lqfact(s[0]), lqfact(s[1])), lqfact(s[2]))
            for j in range(min(n1, n2) + 1):
                t = (n1 - j, j, n2 - j); n_el += 1
                lhs = lmul(img.get(t, {}), lmul(lmul(lqfact(t[0]), lqfact(t[1])), lqfact(t[2])))
                # Identification (KOY Thm 5, normalisation fixed here and verified entrywise):
                # gamma(q^-1) with every root vector rescaled by (-q) equals KO's R^{cba}_{ijk}:
                #   (-q)^{b-j} gamma^{abc}_{ijk}(q^-1) = R^{cba}_{ijk}(q)        (s = (a,b,c), t = (i,j,k))
                g1 = {-e + (s[1] - t[1]): v * (-1) ** (s[1] - t[1]) for e, v in lhs.items()}   # Ds is bar-symmetric
                rhs = lmul(ko_R_l(s[2], s[1], s[0], *t), Ds)
                if lhs: n_nonzero += 1
                if g1 != rhs: T3 = False; mism.append((s, t, g1, rhs))
                # q = 0 value of the identified entry = (lowest term of g1) / (lowest term of Ds)
                if g1:
                    lo = min(g1); g0 = g1[lo] if lo == min(Ds) else (0 if lo > min(Ds) else 'pole')
                else: g0 = 0
                if g0 != (1 if trop(*t) == s else 0): T4 = False
    res = {"NMAX": NMAX, "n_entries": n_el, "n_nonzero": n_nonzero,
           "T1_relations_and_serre_in_shuffle": rel_ok and serre_ok,
           "T3_gamma_equals_KO_R": T3, "T4_q0_is_tropical_permutation": T4,
           "mismatches_first": [str(x) for x in mism[:4]]}
    res["q0Anchor"] = "independent"
    res["q0AnchorReason"] = "symbolic q and the q = 0 crystal limit only; never evaluates at the aether modulus q0"
    print(json.dumps(res, indent=1))
    Path(__file__).with_suffix('.witness.json').write_text(json.dumps(res, indent=1) + "\n")
    return 0 if (res["T1_relations_and_serre_in_shuffle"] and T3 and T4) else 1


if __name__ == "__main__":
    sys.path.insert(0, str(Path(__file__).resolve().parent))
    sys.exit(main())
