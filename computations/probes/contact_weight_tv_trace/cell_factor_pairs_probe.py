"""T3 of PREREGISTRATION.md: pairs (T, O) of trace-weight ratios with q*T*O = 1 and 0 < T, O < 1 on q > 1.

Same class K as split_window_probe.py.  Exact (sympy); the inequalities are decided on the whole
range q > 1 by exact real roots.  No measured value is used."""
import json, os, itertools
import sympy as sp

q = sp.symbols("q", positive=True)


def qi(n):
    return sum(q ** (n - 1 - 2 * i) for i in range(n))


two = qi(2)
items = {}
for n in range(1, 5):
    for k in range(0, n // 2 + 1):
        items[f"y({n - k},{k})" if k else f"y({n})"] = qi(n - 2 * k + 1) / two ** n
zD = q ** 3 / (q ** 2 + 1)
items.update({
    "tau(1)": sp.Integer(1), "tau(sigma)": zD, "tau(sigma^-1)": sp.simplify(zD - (q - 1 / q)),
    "tau(e)": 1 / two, "tau(e/[2])": 1 / two ** 2,
})
K = {}
for (a, A), (b, B) in itertools.permutations(items.items(), 2):
    r = sp.cancel(sp.together(A / B))
    K.setdefault(r, []).append(f"{a}/{b}")


def positive_on_q_gt_1(expr):
    num, den = sp.fraction(sp.cancel(sp.together(expr)))
    p = sp.Poly(sp.expand(num * den), q)
    if any(x > 1 for x in p.real_roots()):
        return False
    return bool(p.eval(2) > 0)


def in_unit(r):
    return positive_on_q_gt_1(r) and positive_on_q_gt_1(1 - r)


unit = [r for r in K if in_unit(r)]
pairs = []
for T in unit:
    O = sp.cancel(1 / (q * T))
    if O in K and in_unit(O):
        pairs.append({"T": str(sp.factor(T)), "O": str(sp.factor(O)),
                      "T_as": K[T][:3], "O_as": K[O][:3],
                      "kappa_T_over_O": str(sp.factor(sp.cancel(T / O)))})
# pairs where O is not required to be in K but is a product of two K elements (one extra step)
out = {"n_ratios": len(K), "n_in_unit_interval_all_q_gt_1": len(unit),
       "n_admissible_pairs": len(pairs), "pairs": pairs}
here = os.path.dirname(os.path.abspath(__file__))
with open(os.path.join(here, "cell-factor-pairs.json"), "w") as f:
    json.dump(out, f, indent=1)
print(json.dumps({k: v for k, v in out.items() if k != "pairs"}))
for p in pairs:
    print(p["T"], "|", p["O"], "| kappa", p["kappa_T_over_O"], p["T_as"][:1], p["O_as"][:1])

# Why the set is empty: every ratio r in K satisfies r(1/q) = q^(4k) r(q) for an integer k
# (Wenzl weights [m]/[2]^n are bar-invariant; tau(sigma^{+-1}) = q^{+-2}/[2]).  Then q*T*O = 1 is
# impossible: applying q -> 1/q gives q^(4(kT+kO)) = q^2.
grades = {}
for r in K:
    g = sp.simplify(r.subs(q, 1 / q) / r)
    e = sp.Poly(sp.numer(sp.together(g)), q).degree() - sp.Poly(sp.denom(sp.together(g)), q).degree()
    assert sp.simplify(g - q ** e) == 0 and e % 4 == 0, (r, g)
    grades[str(r)] = e
print("all", len(grades), "ratios have bar-grade in 4Z:", sorted(set(grades.values())))
out["bar_grades_all_in_4Z"] = sorted(set(grades.values()))
with open(os.path.join(here, "cell-factor-pairs.json"), "w") as f:
    json.dump(out, f, indent=1)
