"""Binding at bond power m = 1 (crossing count) vs m = 2 (twist exponent). PREREGISTRATION.md.

EXPLORATORY shape-probe, scope (a). Two stated model choices:
  Model I  : the dashboard's atom word `atom_braid_word_3A` with m_pp = m_pn = m_nn = m.
  Model II : the twist-exponent ILP's own model: bare V^3 particles (V = s0 s1^-1) on
             3-strand windows, bond word B = s2 s3^-1 s1 s2^-1 per adjacent pair, to power m.
Traces are exact rationals at q = Fraction(Q_50_DIGIT_STR) (convention D weights, exact
characters). B_can0 = alpha (tr_free - tr_bonded) is exact; B_log = alpha ln(tr_free/tr_bonded)
takes one logarithm of an exact rational (60 digits, workdps). AME2020 is a comparison
column only. No fitting.
"""
from __future__ import annotations

import json
import sys
from fractions import Fraction
from math import comb
from pathlib import Path

_ROOT = Path(__file__).resolve().parents[3]
for _p in ("tools/pyhecke/python", "tools/qou-substrate/python", "computations/substrate",
           "computations/hecke", "computations", "computations/probes"):
    sys.path.insert(0, str(_ROOT / _p))

import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402

import codata_constants as codata  # noqa: E402
from chi_general_word import chi_all_lambda_any  # noqa: E402
from mass_at_3A_proper import atom_braid_word_3A  # noqa: E402
from q_parameter import Q_50_DIGIT_STR  # noqa: E402
from y_lambda_su_n import f_lambda, y_lambda_su_n_symbolic  # noqa: E402

Q = Fraction(Q_50_DIGIT_STR)
H = Q - 1 / Q
ZM = Q ** 3 / (Q ** 2 + 1)
ONE, ZERO = Fraction(1), Fraction(0)
NUCLEI = {"2H": (1, 1), "4He": (2, 2)}
REL_TOL = Fraction(1, 10 ** 40)


def frac(x) -> Fraction:
    return Fraction(int(x.p), int(x.q))


def y_exact(n: int) -> dict:
    ys = y_lambda_su_n_symbolic(n, sp.Rational(Q.numerator, Q.denominator), 2, max_rows=2)
    return {tuple(k): frac(sp.Rational(v)) for k, v in ys.items()}


def trace(word, n: int, y: dict) -> Fraction:
    chi = chi_all_lambda_any(word, n, q=Q, max_rows=2)
    return sum((y[lam] * Fraction(chi[lam]) for lam in y), ZERO)


def alpha_e0() -> Fraction:
    me = Fraction(mp.nstr(codata.M_E_MEV, 30, strip_zeros=True))
    hbar = 1 - 1 / Q
    return me / (Q * (Q - 1)) / (1 - hbar ** 2)


def ln_ratio(r: Fraction) -> mp.mpf:
    with mp.workdps(60):
        return mp.log(mp.mpf(r.numerator) / mp.mpf(r.denominator))


def x_power(d: Fraction, m: int) -> tuple[Fraction, Fraction]:
    """(a, b) with (sigma + d)^m = a sigma + b, using sigma^2 = h sigma + 1."""
    a, b = ZERO, ONE
    for _ in range(m):
        # (a s + b)(s + d) = a s^2 + (a d + b) s + b d = (a h + a d + b) s + (a + b d)
        a, b = a * H + a * d + b, a + b * d
    return a, b


def model_I(Z: int, N: int, m: int, y: dict):
    n = 3 * (Z + N)
    kw = dict(m_pp=m, m_pn=m, m_nn=m)
    tb = trace(atom_braid_word_3A(Z, N, include_inter=True, **kw), n, y)
    tf = trace(atom_braid_word_3A(Z, N, include_inter=False, **kw), n, y)
    return tf, tb


def closed_form_I(Z: int, N: int, m: int) -> Fraction:
    from _li_2_q_util import flavor_split_leading
    delta = flavor_split_leading(Q)
    d = {"pp": ZERO, "nn": -H, "pn": -H * (Fraction(1, 2) - delta / 4)}
    order = ["p"] * Z + ["n"] * N
    r = ONE
    for a_, b_ in zip(order, order[1:]):
        key = "pp" if a_ == b_ == "p" else "nn" if a_ == b_ == "n" else "pn"
        a, b = x_power(d[key], m)
        r *= a * ZM + b
    return r


def V(g: int):
    return [(ONE, ZERO, g), (ONE, -H, g + 1)]


def model_II(A: int, m: int, y: dict):
    free = []
    for i in range(A):
        free += V(3 * i) * 3
    bonded = list(free)
    for b in range(A - 1):
        bonded += (V(3 * b + 2) + V(3 * b + 1)) * m
    n = 3 * A
    return trace(free, n, y), trace(bonded, n, y)


def ame() -> dict:
    d = json.loads((_ROOT / "computations" / "data" / "ame2020.json").read_text())
    e = d["entries"] if isinstance(d, dict) and "entries" in d else d
    rows = e.values() if isinstance(e, dict) else e
    out = {}
    for r in rows:
        if r.get("binding_energy_total_keV") is None:
            continue
        b = Fraction(str(r["binding_energy_total_keV"])) / 1000
        s = Fraction(str(r.get("binding_energy_per_A_unc_keV") or 0)) * r["A"] / 1000
        out[(r["Z"], r["A"])] = (b, s)
    return out


def f(x, p=6) -> str:
    return mp.nstr(mp.mpf(x.numerator) / x.denominator if isinstance(x, Fraction) else x, p)


def main() -> int:
    ys = {n: y_exact(n) for n in (6, 12)}
    for n, y in ys.items():
        if sum((v * f_lambda(lam) for lam, v in y.items()), ZERO) != 1:
            raise SystemExit(f"CONTROL C1 FAILED at n={n}")
    print("C1 passed: sum y f = 1 exactly at n = 6, 12")
    alpha = alpha_e0()
    print(f"alpha = E0 (tower) = {f(alpha, 20)} MeV")

    from tr_m_atom_via_transfer import tr_m_atom_zn
    res = {}
    for name, (Z, N) in NUCLEI.items():
        y = ys[3 * (Z + N)]
        for m in (1, 2):
            tf, tb = model_I(Z, N, m, y)
            res[("I", name, m)] = (tf, tb)
            if m == 1:
                ta_ref, tf_ref, _, _ = tr_m_atom_zn(Z, N, dps=50, max_rows=2)
                for ex, ref in ((tb, ta_ref), (tf, tf_ref)):
                    dev = abs(mp.mpf(ex.numerator) / ex.denominator - ref) / abs(ref)
                    if dev > mp.mpf(10) ** -40:
                        raise SystemExit(f"CONTROL C2 FAILED {name}: {dev}")
                print(f"C2 passed {name}: exact traces match tr_m_atom_zn to 1e-40")
            cf = closed_form_I(Z, N, m)
            ok = tb / tf == cf
            print(f"C3 {name} m={m}: tr_b/tr_f == prod(a_m z + b_m) exactly: {ok}"
                  + ("" if ok else f" (exact {f(tb / tf, 30)} vs closed {f(cf, 30)})"))
    for A, name in ((2, "2H"), (4, "4He")):
        y = ys[3 * A]
        for m in (1, 2):
            res[("II", name, m)] = model_II(A, m, y)

    tab = ame()
    out = {}
    print("\n| model | nucleus | m | tr_free | tr_bonded | ratio | B_log MeV | B_can0 MeV | B_AME MeV (comparison) |")
    print("|---|---|---|---|---|---|---|---|---|")
    for (mod, name, m), (tf, tb) in res.items():
        Z, N = NUCLEI[name]
        bame, sig = tab[(Z, Z + N)]
        blog = alpha * ln_ratio(tf / tb)
        bcan = alpha * (tf - tb)
        out[(mod, name, m)] = (blog, bcan)
        print(f"| {mod} | {name} | {m} | {f(tf, 10)} | {f(tb, 10)} | {f(tb / tf, 10)} | "
              f"{mp.nstr(blog, 8)} | {f(bcan, 8)} | {f(bame, 8)} ± {f(sig, 2)} |")
    print("\nMass shift dM = M(m=2) - M(m=1) = -(B(2) - B(1)):")
    for mod in ("I", "II"):
        for name in NUCLEI:
            b1, c1 = out[(mod, name, 1)]
            b2, c2 = out[(mod, name, 2)]
            print(f"  {mod} {name}: dM_log = {mp.nstr(-(b2 - b1), 8)} MeV, dM_can0 = {f(-(c2 - c1), 8)} MeV")

    def B(mod, name, m, which=0):
        return out[(mod, name, m)][which]

    rc = lambda mod, name: abs(B(mod, name, 2, 1)) / abs(B(mod, name, 1, 1))  # noqa: E731
    p1 = (B("I", "2H", 2) < 0 and abs(B("I", "2H", 2)) < mp.mpf(3) / 10 and B("I", "2H", 2, 1) < 0
          and rc("I", "2H") < Fraction(1, 20))
    p2 = (B("I", "4He", 2) < 0 and abs(B("I", "4He", 2)) < mp.mpf(3) / 10
          and rc("I", "4He") < Fraction(1, 10))
    b1, b2 = B("II", "2H", 1), B("II", "2H", 2)
    p3 = 3 < b1 < 9 and abs(b2) < 1 and abs(b1) >= 5 * abs(b2)
    b1, b2 = B("II", "4He", 1), B("II", "4He", 2)
    p4 = 10 < b1 < 25 and abs(b2) < 3 and abs(b1) >= 5 * abs(b2)
    for k, v in (("P1", p1), ("P2", p2), ("P3", p3), ("P4", p4)):
        print(f"{k}: {'SUPPORTED' if v else 'REFUTED'}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
