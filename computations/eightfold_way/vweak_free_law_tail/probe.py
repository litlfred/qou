"""Free-cumulant tail of the v_weak fixed point (bean qou-vewd). See PREREGISTRATION.md.

Arm A: N = T*D + 1/pi - (1/N) H (1 - c/N)          (premise as stated, cumulants kappa_2, kappa_3)
Arm B: N = T*D + 1/pi - (1/N) H / (1 + c/N)        (single-jump free compound Poisson completion)

Exact arithmetic (strangler qou-sdx0): q0 and every q-number are Fractions; pi enters only through
a certified rational bracket (Machin, alternating series); each root is a certified rational cut
from exact bisection on a sign change, evaluated at both ends of the pi bracket. No floating point.
No measured value enters a root.
"""
import json
from decimal import Decimal, localcontext
from fractions import Fraction as Fr
from pathlib import Path

q = Fr("1.10997858275138080759")  # proton pin, as in vweak_bring_zero_mode/probe.py


def arctan_inv_bracket(k, terms):
    s, prev = Fr(0), Fr(0)
    for j in range(terms + 1):
        prev = s
        s += Fr((-1) ** j, (2 * j + 1) * k ** (2 * j + 1))
    return min(s, prev), max(s, prev)


a5, a239 = arctan_inv_bracket(5, 60), arctan_inv_bracket(239, 60)
PI_LO, PI_HI = 16 * a5[0] - 4 * a239[1], 16 * a5[1] - 4 * a239[0]
assert 0 < PI_HI - PI_LO < Fr(1, 10**80)


def qi(n):
    return (q**n - q**(-n)) / (q - 1 / q)


T, D, c = q * qi(4) * qi(6) * qi(8), qi(2) / 2, (q - 1 / q) ** 2


def f(arm, N, pi):
    H, Z = qi(2) / (8 * pi), 1 / pi
    se = (H / N) * (1 - c / N) if arm == "A" else (H / N) / (1 + c / N)
    return N - T * D - Z + se


def root(arm, pi, width=Fr(1, 10**40)):
    lo, hi = Fr(262), Fr(263)
    assert f(arm, lo, pi) < 0 < f(arm, hi, pi)
    while hi - lo > width:
        m = (lo + hi) / 2
        lo, hi = (m, hi) if f(arm, m, pi) < 0 else (lo, m)
    return lo, hi


cut = {a: (min(root(a, PI_LO)[0], root(a, PI_HI)[0]), max(root(a, PI_LO)[1], root(a, PI_HI)[1])) for a in "AB"}
NA, NB = (sum(cut["A"]) / 2), (sum(cut["B"]) / 2)
err = (cut["A"][1] - cut["A"][0]) + (cut["B"][1] - cut["B"][0])
diff = NA - NB
assert abs(diff) > err, "difference not resolved by the cuts"
rel = abs(diff) / NA
first_dropped = (qi(2) / (8 * PI_LO)) * c**2 / NA**3
window = Fr(267, 10**9)


def dec(x, d=30):
    with localcontext() as ctx:
        ctx.prec = d
        return str(Decimal(x.numerator) / Decimal(x.denominator))


res = {
    "N_A": dec(NA), "N_B": dec(NB), "cut_widths_sum": dec(err, 5),
    "relative_difference": dec(rel, 10),
    "first_dropped_term_abs": dec(first_dropped, 10),
    "c_over_N": dec(c / NA, 10),
    "window_1sigma_rel": "2.67e-7",
    "P1_one_root_each_in_262_263": True,
    "P2_rel_lt_1e-12": rel < Fr(1, 10**12),
    "P3_at_least_4_orders_below_window": rel * 10**4 < window,
}
print(json.dumps(res, indent=1))
Path(__file__).with_name("result.json").write_text(json.dumps(res, indent=1) + "\n")
