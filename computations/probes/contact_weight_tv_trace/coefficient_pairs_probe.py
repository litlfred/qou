"""T4 of PREREGISTRATION.md: cell-factor pairs from trace weights with a q-power coefficient.

Class K' = { q^k * r : r in K, k in -2..2 } with K the 75 ratios of split_window_probe.py.
Admissible: q*T*O == 1 identically, 0 < T, O < 1 on all q > 1 (exact real roots).  Exact sympy;
no measured value is used."""
import json, os, itertools
import sympy as sp, sys

# preregistered run: NMAX = 4 strands, |k| <= 2.  Robustness runs (not preregistered): 4 4, 5 2, 6 2, 6 4.
NMAX, KM = (int(sys.argv[1]), int(sys.argv[2])) if len(sys.argv) == 3 else (4, 2)

q = sp.symbols("q", positive=True)


def qi(n):
    return sum(q ** (n - 1 - 2 * i) for i in range(n))


two = qi(2)
items = {}
for n in range(1, NMAX + 1):
    for k in range(0, n // 2 + 1):
        items[f"y({n - k},{k})" if k else f"y({n})"] = qi(n - 2 * k + 1) / two ** n
zD = q ** 3 / (q ** 2 + 1)
items.update({
    "tau(1)": sp.Integer(1), "tau(sigma)": zD, "tau(sigma^-1)": sp.simplify(zD - (q - 1 / q)),
    "tau(e)": 1 / two, "tau(e/[2])": 1 / two ** 2,
})
K = {}
for (a, A), (b, B) in itertools.permutations(items.items(), 2):
    K.setdefault(sp.cancel(sp.together(A / B)), []).append(f"{a}/{b}")
Kp = {}
for r, names in K.items():
    for k in range(-KM, KM + 1):
        Kp.setdefault(sp.cancel(q ** k * r), []).append(f"q^{k}*{names[0]}")


def positive_on_q_gt_1(expr):
    num, den = sp.fraction(sp.cancel(sp.together(expr)))
    p = sp.Poly(sp.expand(num * den), q)
    if any(x > 1 for x in p.real_roots()):
        return False
    return bool(p.eval(2) > 0)


def in_unit(r):
    return positive_on_q_gt_1(r) and positive_on_q_gt_1(1 - r)


unit = [r for r in Kp if in_unit(r)]
unit_set = set(unit)
pairs = []
for T in unit:
    O = sp.cancel(1 / (q * T))
    if O in unit_set:
        kap = sp.factor(sp.cancel(T / O))
        pairs.append({"T": str(sp.factor(T)), "O": str(sp.factor(O)), "T_as": Kp[T][:2], "O_as": Kp[O][:2],
                      "kappa": str(kap),
                      "kappa_at_2": str(kap.subs(q, 2)),
                      "s11_check": str(sp.simplify(zD * T * O - q / two))})
unordered = {frozenset((p["T"], p["O"])) for p in pairs}
out = {"nmax_strands": NMAX, "kmax": KM, "n_K": len(K), "n_Kprime": len(Kp), "n_in_unit_all_q_gt_1": len(unit),
       "n_ordered_pairs": len(pairs), "n_unordered_pairs": len(unordered), "pairs": pairs}
here = os.path.dirname(os.path.abspath(__file__))
with open(os.path.join(here, "coefficient-pairs.json" if (NMAX, KM) == (4, 2) else f"coefficient-pairs-n{NMAX}-k{KM}.json"), "w") as f:
    json.dump(out, f, indent=1)
print(json.dumps({k: v for k, v in out.items() if k != "pairs"}))
for p in pairs:
    print(p["T"], "|", p["O"], "| kappa", p["kappa"], p["T_as"][0], p["O_as"][0])
