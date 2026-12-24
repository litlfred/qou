#!/usr/bin/env python3
"""N12 / O2 (C_sector): does a canonical structure single out sigma_5^8 for A_+ ?

Exploratory probe (2026-12-18, branch claude/n12-sector-2026-12-18). Exact arithmetic only
(sympy over Z[q, q^-1], Q(i)); no floats, no measured values, no fitting.

Setting (corpus): the electroweak carriers are the B_6 slot words sigma_1^4 (W), sigma_3^6 (Z),
sigma_5^8 (H/B) at the far-commuting triple (1,3,5) of the Hecke algebra H_6 at generic q,
T^2 = h T + 1, h = q - q^-1. The spin involution on the two-row block is the KL bar
(q -> q^-1, T -> T^-1 = T - h). Slot-to-spin map (ElectroweakCarrierBarParts.lean,
ew_carrier_product_clebsch_gordan): sigma^{2k} <-> V_{2k-1} (quantum dimension [2k]_q), so
W -> V_3, Z -> V_5, H -> V_7 and the Hopf carrier sigma^2 -> V_1.

Question: is there a canonical criterion, using no physical input, that puts sigma_5^8 (and not
sigma_1^4 or sigma_3^6) in the bar-even singlet A_+ ?

Criteria tested (each prints which slot(s) it singles out):
  A. bar decomposition of each slot word in H_2 (both parts nonzero for every k?)
  B. slot position: is position (1,3,5) visible to any trace on H_6? (inner S_3 on slots)
  C. Ocneanu-trace weight of "one slot bar-even, the others bar-odd" (which S is extremal?)
  D. U_q(sl2) data of V_{2k-1}: universal Z/2 grading, Frobenius-Schur indicator, vacuum channels
     (with/without Hopf carrier, leave-one-out, bar-even virtual replacement); alternative maps
  E. Bring's surface: involution classes of S_5, fixed points (exact), Riemann-Hurwitz quotient
     genera, compared with carrier genera g = k - 1 in {1, 2, 3}
Run: python3 computations/probes/n12_sector_canonical_criteria_probe.py
"""
from itertools import permutations
import sympy as sp

q, z = sp.symbols("q z", positive=True)
qi = 1 / q
h = q - qi
two_q = q + qi
SLOTS = {"W": (1, 2), "Z": (3, 3), "H": (5, 4)}  # name -> (generator index i, k) for sigma_i^{2k}
results = []


def record(name, selects, note):
    results.append((name, selects, note))
    print(f"  => criterion {name}: selects {selects}  ({note})")


# ---------------------------------------------------------------- A. bar parts in H_2
print("A. Bar decomposition of sigma^{2k} in H_2 (basis 1, T; T^2 = hT + 1)")


def h2_mul(x, y):
    a, b = x
    c, d = y
    # (a + bT)(c + dT) = ac + (ad + bc)T + bd(hT + 1)
    return (sp.expand(a * c + b * d), sp.expand(a * d + b * c + b * d * h))


def h2_pow(x, n):
    r = (sp.Integer(1), sp.Integer(0))
    for _ in range(n):
        r = h2_mul(r, x)
    return r


T = (sp.Integer(0), sp.Integer(1))
Tinv = (-h, sp.Integer(1))  # T^-1 = T - h
assert [sp.simplify(c) for c in h2_mul(T, Tinv)] == [1, 0]


def bar(x):
    a, b = x
    a2, b2 = a.subs(q, 1 / q), b.subs(q, 1 / q)
    # a(q^-1) + b(q^-1) T^-1
    return (sp.expand(a2 - b2 * h), sp.expand(b2))


eps2 = (-h, sp.Integer(2))  # [2]_q * eps = 2T - h  (cleared, ring-first)
assert [sp.simplify(c) for c in bar(eps2)] == [sp.simplify(c) for c in eps2], "bar fixes 2T-h? no: check"
# NOTE: bar(2T - h) = 2T^-1 + h = 2T - h, so eps is bar-FIXED as an element; the bar-odd part of
# sigma^{2k} is the coefficient (q^{2k} - q^{-2k}) which is odd under q -> q^-1.
ck, dk = {}, {}
for name, (i, k) in SLOTS.items():
    s = h2_pow(T, 2 * k)
    even = (sp.expand((s[0] + bar(s)[0]) / 2), sp.expand((s[1] + bar(s)[1]) / 2))
    odd = (sp.expand((s[0] - bar(s)[0]) / 2), sp.expand((s[1] - bar(s)[1]) / 2))
    c = sp.simplify((q ** (2 * k) + q ** (-2 * k)) / 2)
    d = sp.simplify((q ** (2 * k) - q ** (-2 * k)) / 2)
    # check s = c*1 + d*eps,  eps = (2T - h)/[2]
    assert sp.simplify(s[0] - (c - d * h / two_q)) == 0 and sp.simplify(s[1] - 2 * d / two_q) == 0
    assert sp.simplify(even[0] - c) == 0 and sp.simplify(even[1]) == 0
    assert sp.simplify(odd[0] + d * h / two_q) == 0 and sp.simplify(odd[1] - 2 * d / two_q) == 0
    ck[name], dk[name] = c, d
    print(f"  {name}: sigma_{i}^{2*k} = c_k + d_k*eps, c_k = {sp.factor(c)}, d_k = {sp.factor(d)};"
          f" both nonzero at generic q: {c != 0 and d != 0}")
record("A (which slot word lies in A_+)", "none (every slot word has nonzero A_+ AND A_- part)",
       "uniform in k")
# relative bar-even weight c_k/d_k = coth(2k log q): strictly decreasing in k for q > 1
for (n1, n2) in [("W", "Z"), ("Z", "H")]:
    diff = sp.simplify(ck[n1] * dk[n2] - ck[n2] * dk[n1])
    k1, k2 = SLOTS[n1][1], SLOTS[n2][1]
    target = sp.simplify((q ** (2 * (k2 - k1)) - q ** (-2 * (k2 - k1))) / 2)
    assert sp.simplify(diff - target) == 0
    print(f"  c_{n1} d_{n2} - c_{n2} d_{n1} = (q^{2*(k2-k1)} - q^-{2*(k2-k1)})/2 > 0 for q > 1")
record("A' (largest bar-even/bar-odd ratio c_k/d_k)", "W = sigma_1^4 (NOT H)",
       "c_k/d_k strictly decreasing in k; H is the MOST bar-odd slot")

# ---------------------------------------------------------------- B. H_6 slot permutations
print("\nB. Slot position in H_6: inner S_3 permuting the slots (1,3,5)")
N = 6


def length(w):
    return sum(1 for a in range(N) for b in range(a + 1, N) if w[a] > w[b])


def s_left(i, w):  # s_i o w  (i is 1-based, swaps values i, i+1)
    return tuple(i + 1 if x == i else i if x == i + 1 else x for x in w)


E = tuple(range(1, N + 1))


def gen_mul_left(i, x):
    out = {}
    for w, c in x.items():
        sw = s_left(i, w)
        if length(sw) > length(w):
            out[sw] = out.get(sw, 0) + c
        else:
            out[w] = out.get(w, 0) + h * c
            out[sw] = out.get(sw, 0) + c
    return {w: sp.expand(c) for w, c in out.items() if sp.expand(c) != 0}


def word(ws, x=None):  # T_{ws[0]} T_{ws[1]} ... applied to x (default 1)
    x = {E: sp.Integer(1)} if x is None else x
    for i in reversed(ws):
        x = gen_mul_left(i, x)
    return x


def eq(x, y):
    keys = set(x) | set(y)
    return all(sp.simplify(x.get(w, 0) - y.get(w, 0)) == 0 for w in keys)


beta = [2, 1, 3, 2]   # cabled crossing of blocks {1,2},{3,4}
gamma = [4, 3, 5, 4]  # cabled crossing of blocks {3,4},{5,6}
assert eq(word(beta + [1]), word([3] + beta)) and eq(word(beta + [3]), word([1] + beta))
assert eq(word(beta + [5]), word([5] + beta))
assert eq(word(gamma + [3]), word([5] + gamma)) and eq(word(gamma + [5]), word([3] + gamma))
assert eq(word(gamma + [1]), word([1] + gamma))
print("  T_b T_1 = T_3 T_b, T_b T_3 = T_1 T_b, T_b T_5 = T_5 T_b  (b = T2 T1 T3 T2)  verified in H_6")
print("  T_g T_3 = T_5 T_g, T_g T_5 = T_3 T_g, T_g T_1 = T_1 T_g  (g = T4 T3 T5 T4)  verified in H_6")
# demonstrate with the symmetrising trace tau(T_w) = delta_{w,e} on all 6 slot permutations
exps = [4, 6, 8]
vals = set()
for perm in permutations(exps):
    x = {E: sp.Integer(1)}
    for gen, e in zip([1, 3, 5], perm):
        for _ in range(e):
            x = gen_mul_left(gen, x)
    vals.add(sp.simplify(x.get(E, 0)))
assert len(vals) == 1
print(f"  tau(sigma_1^a sigma_3^b sigma_5^c) equal over all 6 permutations of (4,6,8): {len(vals) == 1}")
record("B (slot position 1/3/5 under any trace)", "none",
       "S_3 on slots is inner (conjugation by cabled crossings), so every trace is slot-symmetric")

# ---------------------------------------------------------------- C. Ocneanu trace of sector choices
print("\nC. Ocneanu trace (parameter z) of 'slot S bar-even, others bar-odd'")
# tr(1) = 1, tr(T) = z on each 2-strand block; multiplicative on far-commuting blocks.
tr_eps = (2 * z - h) / two_q
F = {}
for S in SLOTS:
    val = ck[S]
    for other in SLOTS:
        if other != S:
            val = val * dk[other] * tr_eps
    F[S] = sp.simplify(val)
for a, b in [("W", "Z"), ("Z", "H")]:
    ratio = sp.simplify(F[a] / F[b])
    print(f"  F({a})/F({b}) = c_{a} d_{b} / (c_{b} d_{a}) = {sp.factor(ratio)}")
print("  tr(eps) = (2z - h)/[2] is the same on every slot, so 'bar-odd part traceless' is uniform")
record("C (extremal Ocneanu weight of the singlet choice)",
       "max -> W; min -> H (direction of the extremum is a free choice)",
       "F(S) proportional to c_S/d_S, monotone in k")

# ---------------------------------------------------------------- D. U_q(sl2) data of the slot reps
print("\nD. U_q(sl2): slot reps under the corpus map sigma^{2k} -> V_{2k-1}")


def cg(a, b):  # V_a (x) V_b, highest weights
    return list(range(abs(a - b), a + b + 1, 2))


def tensor(lst):
    out = {0: 1}
    for a in lst:
        new = {}
        for m, mult in out.items():
            for c in cg(m, a):
                new[c] = new.get(c, 0) + mult
        out = new
    return out


def qint(n):
    return sp.expand(sum(q ** (n - 1 - 2 * j) for j in range(n)))


def qchar_check(lst):  # quantum dimension check of the decomposition
    lhs = sp.expand(sp.prod([qint(a + 1) for a in lst]))
    rhs = sp.expand(sum(m * qint(c + 1) for c, m in tensor(lst).items()))
    return sp.simplify(lhs - rhs) == 0


def fs(n):  # Frobenius-Schur: is V_0 in Sym^2 V_n (+1) or in Lambda^2 V_n (-1)?
    # weights of V_n: n, n-2, ..., -n ; Sym^2 weights multiset
    w = list(range(-n, n + 1, 2))
    sym = [w[a] + w[b] for a in range(len(w)) for b in range(a, len(w))]
    alt = [w[a] + w[b] for a in range(len(w)) for b in range(a + 1, len(w))]
    m0 = lambda ws: ws.count(0) - ws.count(2)  # multiplicity of V_0
    return +1 if m0(sym) == 1 else -1 if m0(alt) == 1 else 0


maps = {"corpus V_{2k-1}": lambda k: 2 * k - 1, "alt V_k": lambda k: k, "alt V_{2k}": lambda k: 2 * k}
for mname, mp in maps.items():
    labels = {S: mp(k) for S, (i, k) in SLOTS.items()}
    par = {S: n % 2 for S, n in labels.items()}
    fsv = {S: fs(n) for S, n in labels.items()}
    odd_one = [S for S in SLOTS if list(par.values()).count(par[S]) == 1]
    print(f"  [{mname}] reps {labels}; Z/2 grading (n mod 2) {par}; FS indicator {fsv};"
          f" singled out: {odd_one or 'none'}")
    if mname.startswith("corpus"):
        record("D1 (universal Z/2 grading / FS indicator, corpus map)", "none", "all three odd, all FS = -1")
    else:
        record(f"D1 ({mname}, robustness)", odd_one or "none", "parity grading")

reps = {S: 2 * k - 1 for S, (i, k) in SLOTS.items()}
full = [1, 3, 5, 7]
assert qchar_check(full) and qchar_check([3, 5, 7])
print(f"  dim Hom(1, V1 V3 V5 V7) = {tensor(full).get(0, 0)};  dim Hom(1, V3 V5 V7) = {tensor([3,5,7]).get(0, 0)}")
pairings = {}
for S in SLOTS:
    others = [reps[o] for o in SLOTS if o != S]
    # fusion-tree pairing (V1 x V_S)(V_a x V_b): channels shared
    left, right = tensor([1, reps[S]]), tensor(others)
    pairings[S] = sum(left[c] * right.get(c, 0) for c in left)
    # multiplicity of V_S in V1 x (others)
    pairings[S] = (pairings[S], tensor([1] + others).get(reps[S], 0))
print(f"  per slot (pairing V1.V_S | rest, mult of V_S in V1 x rest): {pairings}")
record("D2 (vacuum channels of V1 V3 V5 V7, all pairings / leave-one-out)", "none",
       "every slot gives 2; without V1 there is no vacuum at all (odd total)")
virt = {}
for S, (i, k) in SLOTS.items():
    others = [reps[o] for o in SLOTS if o != S]
    # bar-even part q^{2k}+q^{-2k} = [2k+1] - [2k-1]  ->  virtual V_{2k} - V_{2k-2}
    assert sp.simplify(q ** (2 * k) + q ** (-2 * k) - (qint(2 * k + 1) - qint(2 * k - 1))) == 0
    v = tensor(others).get(2 * k, 0) - tensor(others).get(2 * k - 2, 0)
    vH = tensor([1] + others).get(2 * k, 0) - tensor([1] + others).get(2 * k - 2, 0)
    virt[S] = (v, vH)
print(f"  vacuum mult. with slot S replaced by its bar-even virtual rep V_2k - V_2k-2"
      f" (without V1, with V1): {virt}")
record("D3 (vacuum channel after bar-even replacement of one slot)", "none", "uniform: all zero")

# ---------------------------------------------------------------- E. Bring's surface involutions
print("\nE. Bring's surface (sum x = sum x^2 = sum x^3 = 0 in P^4): involutions of S_5")
X = sp.symbols("x1:6")
bring = [sum(X), sum(v ** 2 for v in X), sum(v ** 3 for v in X)]


def fixed_points(perm):
    """Count fixed points of the coordinate permutation on Bring's curve: union over the eigenvalue
    +-1 projective eigenspaces of the permutation matrix (involution)."""
    total = 0
    detail = []
    for sign in (1, -1):
        # eigenspace: x_{perm(j)} = sign * x_j
        eqs = [X[perm[j]] - sign * X[j] for j in range(5)]
        sol = sp.solve(eqs, X, dict=True)[0]
        free = [v for v in X if v not in sol]
        polys = [sp.expand(p.subs(sol)) for p in bring]
        polys = [p for p in polys if p != 0]
        if not free:
            continue
        # dehomogenise over the affine charts; count distinct projective points exactly
        pts = set()
        for chart in free:
            sub = {chart: 1}
            ps = [sp.expand(p.subs(sub)) for p in polys]
            vars_ = [v for v in free if v != chart]
            # restrict chart: earlier chart variables = 0 to avoid double counting
            idx = free.index(chart)
            zero = {v: 0 for v in free[:idx]}
            ps = [sp.expand(p.subs(zero)) for p in ps]
            vars_ = [v for v in vars_ if v not in zero]
            if any(p.is_number and p != 0 for p in ps):
                continue
            ps = [p for p in ps if p != 0]
            if not vars_:
                if not ps:
                    pts.add((chart,))
                continue
            G = sp.groebner(ps, *vars_, order="lex", domain="QQ<I>") if ps else None
            sols = sp.solve(list(G), vars_, dict=True) if G is not None else []
            for s_ in sols:
                pts.add((chart, tuple(sp.nsimplify(s_.get(v, v)) for v in vars_)))
        detail.append((sign, len(pts)))
        total += len(pts)
    return total, detail


for name, perm in [("transposition (12)", [1, 0, 2, 3, 4]), ("double transposition (12)(34)", [1, 0, 3, 2, 4])]:
    r, detail = fixed_points(perm)
    # Riemann-Hurwitz: 2g - 2 = 2(2g' - 2) + r with g = 4
    gq = sp.Rational(6 - r, 4) + 1
    print(f"  {name}: fixed points r = {r} (by eigenvalue {detail}); quotient genus g' = {gq}")
    results.append((f"E {name}", f"quotient genus {gq}", f"r = {r}"))
print("  Riemann-Hurwitz for ANY involution of a closed genus-4 surface: 6 = 2(2g'-2) + r, r >= 0"
      " => g' <= 2; genus 3 is never an involution quotient (indeed never a quotient of degree >= 2).")
record("E (carrier genus = genus of Sigma_4 / involution)", "excludes exactly H (g = 3); W <-> (12) g'=1,"
       " Z <-> (12)(34) g'=2", "positive SEPARATION, but the bridge 'A_- <=> two-sheeted quotient' is a NEW premise")

print("\nSummary")
for n_, s_, note in results:
    print(f"  {n_:62s} | {s_} | {note}")
