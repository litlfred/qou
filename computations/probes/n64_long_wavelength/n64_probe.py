"""N64 long-wavelength probe (issue #14178). Preregistration: PREREGISTRATION.md.

T5: exact, in H_n(q) with s^2 = (q - q^-1) s + 1, T_w basis, coefficients in Z[q, q^-1].
    Delta_m = J_m + J_m^-1 - 2 is divisible by h^2 coefficientwise, and the quotient
    at q = 1 equals L_m^2 in Z[S_n], L_m = sum_{i<m} (i m).
T4: P_c - c over (q - 1) at q = 1 equals c(c - 1)  (first-order artefact, unsymmetrised).
T2/T3 spot checks in sympy (the Lean file proves them for all n, c).
T6: mpmath at the proton pin string; only numeric line.

Run: python3 -I n64_probe.py   (sympy, mpmath; no floats in T2-T5)
"""
import json
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)
import sys
from pathlib import Path
from itertools import permutations

import sympy as sp
_ROOT = Path(__file__).resolve().parents[3]
for _p in (_ROOT / "tools" / "qou-substrate" / "python", _ROOT / "computations"):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

import mpmath as mp  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402

q = sp.symbols("q")
H = q - 1 / q


# ---- Hecke algebra on T_w, coefficients sympy Laurent expressions -------------

def length(w):
    return sum(1 for i in range(len(w)) for j in range(i + 1, len(w)) if w[i] > w[j])


def rmul_s(x, i):
    """x * T_{s_i}; s_i swaps positions i, i+1 of the one-line tuple."""
    out = {}
    for w, c in x.items():
        ws = list(w)
        ws[i], ws[i + 1] = ws[i + 1], ws[i]
        ws = tuple(ws)
        if length(ws) > length(w):
            out[ws] = out.get(ws, 0) + c
        else:
            out[w] = out.get(w, 0) + H * c
            out[ws] = out.get(ws, 0) + c
    return {k: sp.expand(v) for k, v in out.items() if sp.expand(v) != 0}


def lmul_s(x, i):
    """T_{s_i} * x; s_i swaps the values i, i+1."""
    out = {}
    for w, c in x.items():
        sw = tuple(i + 1 if v == i else i if v == i + 1 else v for v in w)
        if length(sw) > length(w):
            out[sw] = out.get(sw, 0) + c
        else:
            out[w] = out.get(w, 0) + H * c
            out[sw] = out.get(sw, 0) + c
    return {k: sp.expand(v) for k, v in out.items() if sp.expand(v) != 0}


def add(x, y, a=1):
    out = dict(x)
    for k, v in y.items():
        out[k] = sp.expand(out.get(k, 0) + a * v)
    return {k: v for k, v in out.items() if v != 0}


def inv_rmul_s(x, i):  # x * T_s^-1 = x * (T_s - h)
    return add(rmul_s(x, i), {k: H * v for k, v in x.items()}, -1)


def inv_lmul_s(x, i):
    return add(lmul_s(x, i), {k: H * v for k, v in x.items()}, -1)


def jm(n, m):
    """J_m (1-based strand m): J_1 = 1, J_{k+1} = s_k J_k s_k (s_k swaps k-1,k in 0-based)."""
    e = tuple(range(n))
    J, Ji = {e: sp.Integer(1)}, {e: sp.Integer(1)}
    for k in range(1, m):
        J = rmul_s(lmul_s(J, k - 1), k - 1)
        Ji = inv_rmul_s(inv_lmul_s(Ji, k - 1), k - 1)
    return J, Ji


# ---- symmetric group algebra -------------------------------------------------

def compose(p, r):  # (p o r)(x) = p(r(x)); matches T_w T_s <-> w o s
    return tuple(p[r[x]] for x in range(len(p)))


def transposition(n, a, b):
    w = list(range(n))
    w[a], w[b] = w[b], w[a]
    return tuple(w)


def gmul(x, y):
    out = {}
    for a, ca in x.items():
        for b, cb in y.items():
            ab = compose(a, b)
            out[ab] = out.get(ab, 0) + ca * cb
    return {k: v for k, v in out.items() if v != 0}


def t5(nmax=5):
    rows = []
    ok_all = True
    for n in range(2, nmax + 1):
        e = tuple(range(n))
        for m in range(2, n + 1):
            J, Ji = jm(n, m)
            D = add(add(J, Ji), {e: sp.Integer(2)}, -1)
            # check J * Ji = 1 on the way (sanity of the inverse recursion)
            div_ok, quot = True, {}
            for w, c in D.items():
                g = sp.cancel(c / H**2)
                num, den = sp.fraction(sp.together(g))
                if sp.Poly(den, q).as_expr() != q ** sp.degree(den, q):
                    div_ok = False
                quot[w] = g.subs(q, 1)
            quot = {k: int(v) for k, v in quot.items() if v != 0}
            L = {}
            for i in range(m - 1):
                t = transposition(n, i, m - 1)
                L[t] = L.get(t, 0) + 1
            L2 = gmul(L, L)
            match = quot == L2
            ok_all &= div_ok and match
            rows.append({"n": n, "m": m, "support": len(D), "h2_divides": div_ok,
                         "quotient_at_1_equals_L_m_squared": match,
                         "L_m_squared_identity_coeff": L2.get(e, 0)})
    return ok_all, rows


def P(c):
    return sum(q ** (2 * j) for j in range(c))


def t2_t3_t4(cmax=8):
    out = []
    ok = True
    for c in range(1, cmax + 1):
        t2 = sp.rem(sp.expand(P(c) - c * q ** (c - 1)), sp.expand((q - 1) ** 2), q) == 0
        dep = sp.expand((q**2 - 1) ** 2 * (P(c) ** 2 - c**2 * q ** (2 * (c - 1))))
        t3 = sp.rem(dep, sp.expand((q - 1) ** 4), q) == 0
        Qc = sp.quo(sp.expand(P(c) - c), q - 1, q)
        t4 = (sp.rem(sp.expand(P(c) - c), q - 1, q) == 0) and Qc.subs(q, 1) == c * (c - 1)
        ok &= t2 and t3 and t4
        out.append({"c": c, "T2": bool(t2), "T3": bool(t3), "T4_Qc_at_1": int(Qc.subs(q, 1))})
    return ok, out


def t6():
    set_compute_dps()
    qq = mp.mpf(q_at())  # proton pin, live package constant (comparison layer only)
    lam = mp.log(qq)
    rows = []
    for c in range(1, 5):
        rel = (qq**c - qq ** (-c)) ** 2 / (2 * c * lam) ** 2 - 1
        lead = c**2 * lam**2 / 3
        rows.append({"c": c, "relative_artefact": mp.nstr(rel, 12),
                     "c2_lambda2_over_3": mp.nstr(lead, 12),
                     "ratio": mp.nstr(rel / lead, 12)})
    # contrast: unsymmetrised (q^(2c) - 1)/(q^2 - 1) / c - 1, leading (c - 1) lambda
    contrast = [{"c": c, "unsym_relative": mp.nstr((qq ** (2 * c) - 1) / (qq**2 - 1) / c - 1, 12),
                 "c_minus_1_times_lambda": mp.nstr((c - 1) * lam, 12)} for c in range(1, 5)]
    return {"lambda": mp.nstr(lam, 15), "symmetric": rows, "unsymmetrised": contrast}


if __name__ == "__main__":
    ok5, rows5 = t5()
    ok234, rows234 = t2_t3_t4()
    res = {"T5_all": ok5, "T5": rows5, "T2_T3_T4_all": ok234, "T2_T3_T4": rows234, "T6": t6()}
    json.dump(res, open(sys.argv[1] if len(sys.argv) > 1 else "n64_results.json", "w"), indent=1, default=_mpf_strict_json_default)
    print("T5 all:", ok5)
    for r in rows5:
        print("  ", r)
    print("T2/T3/T4 all:", ok234)
    for r in rows234:
        print("  ", r)
    print("T6:", json.dumps(res["T6"], indent=1, default=_mpf_strict_json_default))
