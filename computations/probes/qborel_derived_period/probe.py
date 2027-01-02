"""PREREGISTRATION.md in this directory (owner card 2026-12-07, "Look for a derived period").
D1 degree of S^bal, D2 S^bal vs the q-holonomic carrier f_n, D3 no short q-holonomic recurrence.
Exact only: integers, fmpz_poly, Fraction. Usage: python3 probe.py
"""
import importlib.util
from qou_substrate.witness import atomic_write_json as _awj, _mpf_strict_json_default as _mpfj, q0_stamped, WitnessBuilder as _WB  # noqa: E402,F401
import json
import os
import sys
from fractions import Fraction

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path[:0] = [os.path.join(HERE, "..", "..", "..", "tools", "qou-substrate", "python")]
from flint import fmpz_poly  # noqa: E402

_s = importlib.util.spec_from_file_location(
    "entire", os.path.join(HERE, "..", "qborel_deuteron_wall_entire", "probe.py"))
E = importlib.util.module_from_spec(_s)
_s.loader.exec_module(E)

NMAX = 14


def sbal(n):
    """S^bal(n;q) = Z_n(q) q^{-C(n,2)}, a Laurent polynomial; returned as Z_n (shift C(n,2))."""
    return E.zn_hook(n)


def fcar(nmax):
    f = [fmpz_poly([1]), fmpz_poly([1])]
    for m in range(nmax - 1):
        f.append(f[m + 1] + fmpz_poly([1] * (m + 1)) * f[m])
    return f


def ev(p, x):
    return sum(Fraction(int(c)) * x ** i for i, c in enumerate(p.coeffs()))


def rank(rows):
    M = [r[:] for r in rows]
    rk, cols = 0, len(M[0])
    for c in range(cols):
        piv = next((i for i in range(rk, len(M)) if M[i][c] != 0), None)
        if piv is None:
            continue
        M[rk], M[piv] = M[piv], M[rk]
        for i in range(len(M)):
            if i != rk and M[i][c] != 0:
                fac = M[i][c] / M[rk][c]
                M[i] = [a - fac * b for a, b in zip(M[i], M[rk])]
        rk += 1
    return rk


def main():
    S = {n: sbal(n) for n in range(1, NMAX + 1)}
    S[0] = fmpz_poly([1])
    sh = {n: n * (n - 1) // 2 for n in range(0, NMAX + 1)}
    d1 = []
    for n in range(1, NMAX + 1):
        cs = [int(c) for c in S[n].coeffs()]
        d1.append({"n": n, "deg": len(cs) - 1 - sh[n], "low_degree": next(i for i, c in enumerate(cs) if c) - sh[n], "pred": n * (n + 1) // 2 - E.hmin_closed(n),
                   "top": cs[-1], "nonneg": min(cs) >= 0})
    ok1 = all(r["deg"] == r["pred"] and r["top"] >= 1 and r["nonneg"] for r in d1)
    print("D1 deg S^bal = n(n+1)/2 - H_min, coefficients >= 0, top >= 1 (n<=14):", ok1)

    f = fcar(NMAX)
    mono = []
    for n in range(3, NMAX + 1):
        q, r = divmod(S[n], f[n])
        is_mono = r == 0 and sum(1 for c in q.coeffs() if c != 0) == 1
        mono.append({"n": n, "Sbal_over_f_is_monomial": is_mono,
                     "Sbal_at_q=2": str(ev(S[n], 2) / 2 ** sh[n]), "f_at_q=2": int(ev(f[n], 2))})
    ok2 = not any(m["Sbal_over_f_is_monomial"] for m in mono)
    print("D2 S^bal/f_n is never a monomial (3<=n<=14):", ok2)
    print("   S^bal(n;q) first:", [f"q^-{sh[n]}*({S[n]})" for n in range(1, 5)])
    print("   f_n(q) first:   ", [str(f[n]) for n in range(1, 5)])

    d3 = {}
    for qv in (Fraction(2), Fraction(3)):
        rows = []
        for n in range(0, NMAX - 1):
            x = qv ** n
            s0, s1, s2 = (ev(S[m], qv) / qv ** sh[m] for m in (n, n + 1, n + 2))
            rows.append([s2] + [-(x ** j) * s1 for j in range(3)] + [-(x ** j) * s0 for j in range(3)])
        rk = rank(rows)
        d3[str(qv)] = {"equations": len(rows), "unknowns": 7, "rank": rk}
    ok3 = all(v["rank"] == 7 for v in d3.values())
    print("D3 no recurrence gamma S(n+2) = alpha(q^n) S(n+1) + beta(q^n) S(n), deg<=2:", ok3, d3)

    _awj(os.path.join(HERE, "qborel-derived-period.witness.json"),
         _WB.stamp_staleness_metadata(q0_stamped({"probe": "computations/probes/qborel_derived_period/probe.py",
                     "D1": d1, "D2": mono, "D3": d3,
                     "checks": {"D1": ok1, "D2": ok2, "D3": ok3}}, "independent",
                    "exact integer, fmpz_poly and Fraction arithmetic in the symbol q; no pin is read"), script_path=__file__, engine=None, q0_anchor=False), indent=1)
    return 0 if ok1 else 1


if __name__ == "__main__":
    raise SystemExit(main())
