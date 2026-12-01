"""Emit the per-coordinate linear_combination coefficients for the H4 integral-form theorems.

Mirrors the Lean definitions of HeckeH4Model.lean exactly (ms, act, mulNF). Exact sympy, no float64.
Each coefficient e satisfies LHS - RHS = e * (q*qi - 1) as a polynomial identity.
"""
from __future__ import annotations
import sys
from pathlib import Path
import sympy as sp

sys.path.insert(0, str(Path(__file__).parent))
from f8m_gen_h4 import ORDER, WORD, LEN, action_rows  # noqa: E402

q, qi = sp.symbols("q qi")
h = q - qi
ROWS = [action_rows(i) for i in range(3)]


def ms(i, v, hh=h):
    return [v[j] + (hh * v[k] if d else 0) for k, (j, d) in enumerate(ROWS[i])]


def act(v, word, hh=h):
    for i in word:
        v = ms(i, v, hh)
    return v


def mulNF(u, v):
    out = [0] * 24
    for j in range(24):
        a = act(u, WORD[ORDER[j]])
        for k in range(24):
            out[k] += v[j] * a[k]
    return out


def coeff(lhs, rhs):
    r = sp.expand(lhs - rhs)
    quo, rem = sp.div(sp.Poly(r, q, qi), sp.Poly(q * qi - 1, q, qi))
    assert rem.is_zero, (r, rem)
    return sp.expand(quo.as_expr())


def lean(e):
    s = sp.sstr(sp.expand(e)).replace("**", " ^ ")
    return s


Y4 = [qi ** (6 - LEN[j]) for j in range(24)]
e0 = [1] + [0] * 23


def basis(k):
    v = [0] * 24
    v[k] = 1
    return v


S_IDX = {0: 1, 1: 2, 2: 3}  # index of T_{s_i}


def bullets(lhs, rhs, simp):
    lines = []
    for k in range(24):
        c = coeff(lhs[k], rhs[k])
        lines.append(f"  · simp [{simp}] <;> linear_combination ({lean(c)}) * hqi")
    return "\n".join(lines)


SIMP = "Y4, act, ms, ms0, ms1, ms2, mulNF, word, len, Fin.sum_univ_succ"

if __name__ == "__main__":
    which = sys.argv[1]
    if which == "eigen":
        i = int(sys.argv[2])
        print(bullets(ms(i, Y4), [q * x for x in Y4], SIMP))
    elif which == "left":
        i = int(sys.argv[2])
        print(bullets(mulNF(basis(S_IDX[i]), Y4), [q * x for x in Y4], SIMP + f", es{i}"))
    elif which == "sq":
        lhs = sum(Y4[j] * q ** LEN[j] for j in range(24))
        rhs = (q + qi) * (q ** 2 + 1 + qi ** 2) * (q ** 3 + q + qi + qi ** 3)
        print(lean(coeff(lhs, rhs)))
    elif which == "bar":
        B = []
        for j in range(24):
            v = e0
            for i in WORD[ORDER[j]]:
                v = [a - h * b for a, b in zip(ms(i, v), v)]
            B.append(v)
        th = [(q ** (6 - LEN[j])) for j in range(24)]  # theta(qi^(6-l)) = q^(6-l)
        lhs = [sum(th[j] * B[j][k] for j in range(24)) for k in range(24)]
        print(bullets(lhs, Y4, SIMP + ", barNF, barBasis, barAct, e0, map_pow, hθ"))


def bar_table():
    B = []
    for j in range(24):
        v = e0
        for i in WORD[ORDER[j]]:
            v = [sp.expand(a - h * b) for a, b in zip(ms(i, v), v)]
        B.append(v)
    return B


def lean_h(e):
    """Write a polynomial in q, qi using hq := (q - qi)."""
    H = sp.Symbol("H")
    e = sp.expand(e)
    # express in H = q - qi where possible: B entries are polynomials in h only
    poly = sp.Poly(sp.expand(e.subs(q, H + qi)), H, qi)
    assert all(m[1] == 0 for m in poly.monoms()), e
    s = sp.sstr(sp.expand(poly.as_expr())).replace("**", " ^ ").replace("H", "(q - qi)")
    return s


def ml_left(i, v, hh=h):
    from f8m_gen_h4 import left_rows
    rows = left_rows(i)
    return [v[j] + (hh * v[k] if d else 0) for k, (j, d) in enumerate(rows)]


if __name__ == "__main__" and sys.argv[1] == "bartable":
    B = bar_table()
    for j in range(24):
        ents = ", ".join(lean_h(B[j][k]) for k in range(24))
        print(f"theorem barBasis_{j} : barBasis q qi {j} = ![{ents}] := by")
        print(f"  funext k; fin_cases k <;> simp [barBasis, barAct, ms, ms0, ms1, ms2, e0, word] <;> ring")
        print()
if __name__ == "__main__" and sys.argv[1] == "barsum":
    B = bar_table()
    th = [q ** (6 - LEN[j]) for j in range(24)]
    lhs = [sum(th[j] * B[j][k] for j in range(24)) for k in range(24)]
    for k in range(24):
        print(f"  · linear_combination ({lean(coeff(lhs[k], Y4[k]))}) * hqi")
if __name__ == "__main__" and sys.argv[1] == "lefteigen":
    i = int(sys.argv[2])
    L = ml_left(i, Y4)
    for k in range(24):
        print(f"  · linear_combination ({lean(coeff(L[k], q * Y4[k]))}) * hqi")


if __name__ == "__main__" and sys.argv[1] == "x3l4":
    # field version: h = q - q^{-1}; write q^{-1} as qi, emitted as q⁻¹
    X3 = [0] * 24
    for k, e in {0: 1, 1: q, 2: q, 4: q ** 2, 6: q ** 2, 9: q ** 3}.items():
        X3[k] = e
    L4 = [2, 1, 0, 0, 1, 2]
    v = X3
    vs = [v]
    for i in L4:
        v = [sp.expand(x) for x in ms(i, v)]
        vs.append(v)

    def le(e):
        s = sp.sstr(sp.expand(e)).replace("**", " ^ ").replace("qi", "q⁻¹")
        return s
    for n in range(1, 7):
        ents = ", ".join(le(x) for x in vs[n])
        print(f"/-- `X₃` after {n} letters of `L₄`. -/\nnoncomputable def V{n} : Fin 24 → K := ![{ents}]\n")
    prev = "X3 q"
    for n, i in enumerate(L4, start=1):
        print(f"theorem step{n} : ms (hh q) {i} ({prev}) = V{n} q := by")
        print(f"  funext k; fin_cases k <;> simp [ms, ms0, ms1, ms2, X3, V{n - 1 if n > 1 else 0}, V{n}, hh] <;> ring\n".replace("V0, ", ""))
        prev = f"V{n} q"
