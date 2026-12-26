"""T2b of PREREGISTRATION.md: which trace-weight ratios kappa could be the N44 split T/O?

Window (structural, no measured value): q*T*O = 1 and T, O < 1 give q^-2 < kappa < q^2.
Class K: ratios y_lam / y_mu of z_D Wenzl weights on two-row shapes with 1 <= |lam|, |mu| <= 4
(y_(n-k,k) = [n-2k+1]_q / [2]_q^n, PR 15917), and ratios among the n = 2 Markov traces
tau(1), tau(sigma), tau(sigma^-1), tau(e), tau(e/[2]).

Everything is exact (sympy, q symbolic).  Each ratio is classified on the whole range q > 1 by the
real roots (exact algebraic numbers) of the two window inequalities: always inside, always
outside, or crossing at listed roots.  The proton pin q0 enters only as the rational bracket
Q0_LO < q0 < Q0_HI (five digits of the pinned value); the probe checks that no crossing root lies
in the bracket, so the verdict at q0 is decided exactly by evaluating at a rational point inside
it.  No binding energy, AME value or error is used."""
import json, os, itertools
import sympy as sp

q = sp.symbols("q", positive=True)
# reference-literal-intentional: the hit is the comment; q0 enters only as a 5-digit rational bracket, by design (see docstring).
Q0_LO, Q0_HI = sp.Rational(11099, 10000), sp.Rational(11100, 10000)  # q0 = 1.109978...
Q0_PT = sp.Rational(110995, 100000)


def qi(n):
    return sum(q ** (n - 1 - 2 * i) for i in range(n))


two = qi(2)
items = {}
for n in range(1, 5):
    for k in range(0, n // 2 + 1):
        items[f"y({n - k},{k})" if k else f"y({n})"] = qi(n - 2 * k + 1) / two ** n
zD = q ** 3 / (q ** 2 + 1)
items.update({
    "tau(1)": sp.Integer(1),
    "tau(sigma)": zD,
    "tau(sigma^-1)": sp.simplify(zD - (q - 1 / q)),
    "tau(e)": 1 / two,
    "tau(e/[2])": 1 / two ** 2,
})


def crossings(expr):
    num, den = sp.fraction(sp.together(expr))
    return [x for x in sp.Poly(sp.expand(num * den), q).real_roots() if x > 1]


def inside(r, at):
    v = r.subs(q, at)
    return bool(at ** -2 < v < at ** 2)


seen = {}
for (a, A), (b, B) in itertools.permutations(items.items(), 2):
    r = sp.factor(sp.simplify(A / B))
    seen.setdefault(sp.srepr(r), (r, []))[1].append(f"{a}/{b}")
rows = []
for r, names in seen.values():
    cr = sorted(crossings(r - q ** -2) + crossings(q ** 2 - r))
    assert not any(Q0_LO <= x <= Q0_HI for x in cr), (r, cr)
    at_q0 = inside(r, Q0_PT)
    rows.append({
        "kappa": str(r), "pairs": names,
        "class_on_q_gt_1": "crosses" if cr else ("always_inside" if inside(r, 2) else "always_outside"),
        "crossing_roots": [str(x) for x in cr],
        "crossing_roots_approx": [str(sp.N(x, 12)) for x in cr],
        "in_window_at_q0": at_q0,
        "identically_one": bool(sp.simplify(r - 1) == 0),
    })
inn = [d for d in rows if d["in_window_at_q0"]]
nontriv = [d for d in inn if not d["identically_one"]]
lead10 = [d for d in rows if "y(1,1)/y(1)" in d["pairs"] or "tau(e/[2])/tau(1)" in d["pairs"]]
counts = {c: sum(d["class_on_q_gt_1"] == c for d in rows) for c in ("always_inside", "always_outside", "crosses")}
out = {
    "q0_bracket": [str(Q0_LO), str(Q0_HI)],
    "n_distinct_ratios": len(rows), "classes_on_q_gt_1": counts,
    "n_inside_at_q0": len(inn), "inside_at_q0_nontrivial": nontriv,
    "lead10_contact_reading": lead10, "all": rows,
}
here = os.path.dirname(os.path.abspath(__file__))
with open(os.path.join(here, "split-window.json"), "w") as f:
    json.dump(out, f, indent=1)
print(json.dumps(counts), "inside at q0:", len(inn))
for d in nontriv:
    print(" ", d["kappa"], d["class_on_q_gt_1"], d["pairs"][:2])
print("lead10:", [(d["kappa"], d["in_window_at_q0"], d["class_on_q_gt_1"]) for d in lead10])
