#!/usr/bin/env python3
"""Preregistered probe: one lepton mass rule with a trace weight (PREREG.md, 2026-12-15).

Exact arithmetic (sympy); floats only in the final printout. Every candidate is

    m_x / m_e = W(c; q) / hbar_q^2,   hbar_q = 1 - 1/q   (= W q / (-(d+2)), d = -(q + 1/q)),

with c the connector x e^-1 (column A) or the word x itself (column B). By
prop:lepton-connector-monodromy the connectors are conjugate to s0^(n-3) s1^-1, so every
conjugation-invariant weight is evaluated on that normal form:
    mu e^-1 ~ s0 s1^-1,   tau e^-1 ~ s0^3 s1^-1;   words mu = s0^4 s1^-1, tau = s0^6 s1^-1.

Weights (PREREG):
  W1  |tr_M(c)| [3]_q! / q^3, tr_M the convention-D Ocneanu/Markov trace on H_3
      (sigma^2 = h sigma + 1, h = q - 1/q, z = q^3/(q^2+1)), as in F_Bor.
  W2  |V(closure c)| at t = q, Jones polynomial via the Kauffman bracket (A = t^(-1/4)).
  W3  |tr Burau_t(c)| at t = q (reduced Burau of B_3).
  W4  volume of the connector bundle (control): Vol(4_1) for mu, upper bound 4 v_tet for tau.
q: (a) production q0 (proton pin, constants.q_at); (b) q0 re-solved from the proton law
r_pe = 2 X(q) F_Bor(q) - 12 with X = the candidate's own muon value.
"""
from __future__ import annotations

import itertools

import sympy as sp
from qou_substrate.codata import value_str as _codata_value  # CODATA 2022 table (bean qou-q5pf)

# ---------------------------------------------------------------- input table (empirical)
INPUTS = {
    "q0_production": "1.109978582751380",  # constants.q_at(40), proton pin, convention D
    "m_mu_over_m_e": "206.7682827",  # CODATA 2022
    "m_tau_over_m_e": "3477.23",  # PDG 2024 (m_tau = 1776.93 MeV / m_e)
    "r_pe": _codata_value("proton-electron mass ratio"),  # CODATA 2022
    "vol_4_1": "2.029883212819307250042405108549040571883378",  # 2 v_tet (period)
    "v_tet": "1.014941606409653625021202554274520285941689",
}

q = sp.symbols("q", positive=True)
h = q - 1 / q
z = q**3 / (q**2 + 1)
hbar2 = (1 - 1 / q) ** 2


def qint(n):
    return sum(q ** (n - 1 - 2 * i) for i in range(n))


q3fact = sp.simplify(qint(1) * qint(2) * qint(3))

# ---------------------------------------------------------------- Hecke algebra H_3
S3 = list(itertools.permutations(range(3)))


def compose(a, b):  # (a*b)(i) = a(b(i))
    return tuple(a[b[i]] for i in range(3))


def length(p):
    return sum(1 for i in range(3) for j in range(i + 1, 3) if p[i] > p[j])


S = {1: (1, 0, 2), 2: (0, 2, 1)}
E = (0, 1, 2)


def mul_gen_left(i, elt):
    """T_s * (sum c_w T_w)."""
    out = {}
    s = S[i]
    for w, c in elt.items():
        sw = compose(s, w)
        if length(sw) > length(w):
            out[sw] = out.get(sw, 0) + c
        else:
            out[w] = out.get(w, 0) + h * c
            out[sw] = out.get(sw, 0) + c
    return out


def mul_gen_inv_left(i, elt):
    """T_s^-1 = T_s - h."""
    a = mul_gen_left(i, elt)
    for w, c in elt.items():
        a[w] = a.get(w, 0) - h * c
    return a


def word_elt(word):
    """word: list of +-1, +-2 (generator, sign); product left to right."""
    elt = {E: sp.Integer(1)}
    for g in reversed(word):
        elt = mul_gen_left(g, elt) if g > 0 else mul_gen_inv_left(-g, elt)
    return elt


# trace on the basis T_w: Ocneanu, tr(x T_2^{+-1}) = (z or z-h) tr(x) for x in H_2
TR = {
    E: sp.Integer(1),
    S[1]: z,
    S[2]: z,
    compose(S[1], S[2]): z**2,
    compose(S[2], S[1]): z**2,
    compose(S[1], compose(S[2], S[1])): z * (h * z + 1),
}


def trM(word):
    return sp.simplify(sum(c * TR[w] for w, c in word_elt(word).items()))


# ---------------------------------------------------------------- Burau, Jones
t = q
B1 = sp.Matrix([[-t, 1], [0, 1]])
B2 = sp.Matrix([[1, 0], [t, -t]])


def burau(word):
    M = sp.eye(2)
    for g in word:
        m = B1 if abs(g) == 1 else B2
        M = M * (m if g > 0 else m.inv())
    return sp.simplify(M.trace())


u = sp.symbols("u", positive=True)  # q = u^4, A = u^-1


def jones_T2k(k):
    """Jones of the closure of s0^k in B_2 (= closure of s0^k s1^{+-1} in B_3), t = u^4."""
    A = 1 / u
    d = -(A**2) - A**-2
    a, b = sp.Integer(1), sp.Integer(0)  # sigma^k = a 1 + b e, sigma = A 1 + A^-1 e, e^2 = d e
    for _ in range(abs(k)):
        a, b = sp.expand(A * a), sp.expand(A**-1 * a + A * b + A**-1 * b * d)
    br = a * d**2 + b * d  # closure in 2 strands; unknot (2 strands) closes to d^2 / ... normalised below
    br = sp.simplify(br / d)  # bracket normalised so the unknot is 1
    return sp.simplify((-(A**3)) ** (-k) * br)  # writhe normalisation


# sanity: unknot from k = 1 must be 1
assert sp.simplify(jones_T2k(1) - 1) == 0, jones_T2k(1)

CASES = {
    "A_mu": ([1, -2], 1),  # s0 s1^-1, closure of s0^1
    "A_tau": ([1, 1, 1, -2], 3),
    "B_mu": ([1, 1, 1, 1, -2], 4),
    "B_tau": ([1, 1, 1, 1, 1, 1, -2], 6),
}

BOR = [1, -2, 1, -2, 1, -2]  # (s0 s1^-1)^3


def F_Bor():
    return sp.simplify(sp.Abs(trM(BOR)) * q3fact / q**3)


def main():
    q0 = sp.Rational(INPUTS["q0_production"])
    Fb = sp.simplify(trM(BOR) * q3fact / q**3)
    print("check F_Bor(1) =", sp.simplify(Fb.subs(q, 1)), "(expect +-6)")
    vol = sp.Rational(INPUTS["vol_4_1"])
    vt = sp.Rational(INPUTS["v_tet"])
    rpe = sp.Rational(INPUTS["r_pe"])
    Fb0 = sp.Abs(Fb.subs(q, q0))
    print("check production pin 2*Vol/hbar^2*F_Bor - 12 =",
          sp.N(2 * vol / hbar2.subs(q, q0) * Fb0 - 12, 15), "vs r_pe", sp.N(rpe, 15))
    meas = {"mu": sp.Rational(INPUTS["m_mu_over_m_e"]), "tau": sp.Rational(INPUTS["m_tau_over_m_e"])}

    W = {}
    for name, (word, k) in CASES.items():
        W[("W1", name)] = sp.simplify(trM(word) * q3fact / q**3)
        W[("W2", name)] = jones_T2k(k).subs(u, q ** sp.Rational(1, 4))
        W[("W3", name)] = burau(word)
    W[("W4", "A_mu")] = vol
    W[("W4", "A_tau")] = 4 * vt  # upper bound
    rows = []
    for wname in ["W1", "W2", "W3", "W4"]:
        for col in ["A", "B"]:
            if (wname, f"{col}_mu") not in W:
                continue
            Wm, Wt = W[(wname, f"{col}_mu")], W[(wname, f"{col}_tau")]
            for pin in ["a", "b"]:
                if pin == "a":
                    qq = q0
                else:
                    # re-solve r_pe = 2 X(q) F_Bor(q) - 12 with X = |Wm|/hbar^2 at q > 1 (exact roots)
                    sgn = sp.sign(sp.N((Wm * Fb).subs(q, q0) if Wm.has(q) else Fb.subs(q, q0)))
                    expr = sp.together(2 * sgn * Wm * Fb / hbar2 - 12 - rpe)
                    num = sp.numer(expr)
                    if num.has(u):
                        num = num.subs(u, q ** sp.Rational(1, 4))
                    try:
                        poly = sp.Poly(sp.expand(num * q**80), q)
                        roots = [r for r in sp.real_roots(poly) if 1 < sp.N(r, 30) <= 3]
                    except sp.PolynomialError:
                        roots = []
                    if not roots:
                        rows.append((wname, col, pin, None, None, None, "no root in (1,3]"))
                        continue
                    qq = roots[0]
                hb = hbar2.subs(q, qq)
                mmu = sp.Abs(Wm.subs(q, qq) if hasattr(Wm, "subs") else Wm) / hb
                mtau = sp.Abs(Wt.subs(q, qq) if hasattr(Wt, "subs") else Wt) / hb
                emu = sp.N(mmu / meas["mu"] - 1, 6)
                etau = sp.N(mtau / meas["tau"] - 1, 6)
                eratio = sp.N((mtau / mmu) / (meas["tau"] / meas["mu"]) - 1, 6)
                ok = all(abs(x) < sp.Rational(1, 100) for x in (emu, etau, eratio))
                rows.append((wname, col, pin, sp.N(qq, 12), sp.N(mmu, 8), sp.N(mtau, 8),
                             f"err mu {emu}, tau {etau}, ratio {eratio}, {'PASS' if ok else 'fail'}"))
    for r in rows:
        print(*r, sep=" | ")


if __name__ == "__main__":
    main()
