"""Exact check of non-trace mass candidates for m_K^2/m_pi^2 on the clasp words.

Preregistration: computations/eightfold_way/PREREGISTRATION_nontrace_meson_masses.md.
Exact sympy arithmetic, no floats in any comparison. Adopts nothing.
"""
import sympy as sp

t = sp.symbols("t")
S1 = sp.Matrix([[-t, 1], [0, 1]])
S2 = sp.Matrix([[1, 0], [t, -t]])
WORDS = {"pi": (3, 3), "K": (3, 5)}


def burau(n1, n2):
    return S1**n1 * (S2.inv())**n2 * S1 * S2.inv()


def alexander(n1, n2):
    m = burau(n1, n2)
    return sp.factor(sp.simplify((sp.eye(2) - m).det() * (1 - t) / (1 - t**3)))


def main():
    out = {}
    for name, (a, b) in WORDS.items():
        tau = 2 * a * b + a + b + 3
        delta = alexander(a, b)
        out[name] = {
            "sl2_trace": tau,
            "det_closure": abs(sp.simplify(delta.subs(t, -1))),
            "alexander": delta,
            "alexander_at_1": sp.simplify(delta.subs(t, 1)),
            "burau_det": sp.factor(burau(a, b).det()),
        }
        print(name, out[name])
    k, p = out["K"], out["pi"]
    print("trace ratio", sp.Rational(k["sl2_trace"], p["sl2_trace"]), "target 12")
    print("det ratio", sp.Rational(k["det_closure"], p["det_closure"]), "target 12")
    print("Alexander ratio at t=1", sp.simplify(k["alexander_at_1"] / p["alexander_at_1"]), "target 12")
    print("Burau det ratio", sp.simplify(k["burau_det"] / p["burau_det"]), "(monomial; 1 at t=1)")


if __name__ == "__main__":
    main()
