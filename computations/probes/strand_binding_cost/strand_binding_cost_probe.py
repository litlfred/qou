#!/usr/bin/env python3
"""The binding cost read on a Hecke strand of degree k: three-strand words, k = 2 and k = 3.

See PREREGISTRATION.md. Exact rational functions of q at colour one (sympy); python-flint arb balls at the
proton pin for the tower (no float64). Production files are imported, never changed.
Run: python3 computations/probes/strand_binding_cost/strand_binding_cost_probe.py
"""
import json
import sys
from fractions import Fraction
from itertools import product
from pathlib import Path

HERE = Path(__file__).resolve().parent
COMP = HERE.parents[1]
for p in (COMP, COMP / "substrate", COMP / "qbeta", COMP.parent / "tools" / "qou-substrate" / "python"):
    sys.path.insert(0, str(p))

import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402
import mtower_fusion_engine as E  # noqa: E402
from _li_2_q_util import load_q_50dps  # noqa: E402
from flint import arb  # noqa: E402

K = 20
# A letter is (g, a, b) = a * (crossing) + b * (inverse crossing), crossing UNFRAMED.
S = lambda g: (g, Fraction(1), Fraction(0))
I = lambda g: (g, Fraction(0), Fraction(1))
A = lambda g: (g, Fraction(1, 2), Fraction(1, 2))
CORE = [S(0), I(1)] * 3
WORDS = {"p": CORE + [S(0), A(0), A(1), S(0), S(0)],
         "n": CORE + [A(0), A(0), I(1), S(0), S(0)],
         "G": CORE,
         "E": [S(0), S(1), S(0)]}


def check_words():
    """The letters above are those of production (d/h in {0, -1, -1/2})."""
    sys.path.insert(0, str(COMP / "probes" / "mtower"))
    import f2c_gg_bond_links_probe as F
    for nm, w in (("p", F.WP), ("n", F.WN), ("G", F.WG)):
        assert len(w) == len(WORDS[nm])
        for (c, d, g), (g2, a, b) in zip(w, WORDS[nm]):
            assert g == g2 and abs(c - 1) < mp.mpf(10) ** -60
            assert abs(-d / F.h - mp.mpf(b.numerator) / b.denominator) < mp.mpf(10) ** -40
    return "pass"


# ---------------------------------------------------------------- colour one, exact in q
q = sp.symbols("q", positive=True)
h = q - 1 / q


def qn(m):
    return sp.cancel((q ** m - q ** -m) / h)


def qdim(mu, k, bracket=qn):
    """Hook-content formula."""
    num, den = 1, 1
    for i, r in enumerate(mu):
        for j in range(r):
            leg = sum(1 for s in mu[i + 1:] if s > j)
            num = num * bracket(k + j - i)
            den = den * bracket(r - j - 1 + leg + 1)
    return num / den


def colour_one(word, k):
    """Channel traces on (3), (2,1), (1,1,1), from g in the seminormal form; crossing = q^-k g."""
    u = q ** -k
    # (2,1): s1 = diag(q, -1/q), s2 from axial distance 2
    a2 = -q ** -2 / qn(2)
    d2 = q ** 2 / qn(2)
    off = qn(3) / qn(2) ** 2       # product of the two off-diagonal entries
    M = [sp.Matrix([[q, 0], [0, -1 / q]]), sp.Matrix([[a2, off], [1, d2]])]
    Minv = [m - h * sp.eye(2) for m in M]
    for m, mi in zip(M, Minv):
        assert (m * mi - sp.eye(2)).applyfunc(sp.cancel) == sp.zeros(2)
    assert (M[0] * M[1] * M[0] - M[1] * M[0] * M[1]).applyfunc(sp.cancel) == sp.zeros(2)
    P, s, e = sp.eye(2), 1, 1
    for g, a, b in word:
        a, b = sp.Rational(a.numerator, a.denominator), sp.Rational(b.numerator, b.denominator)
        P = (P * (a * u * M[g] + b / u * Minv[g])).applyfunc(sp.cancel)
        s = s * (a * u * q + b / u / q)
        e = e * (-a * u / q - b / u * q)
    return {(3,): (1, sp.cancel(s)), (2, 1): (2, sp.cancel(P.trace())), (1, 1, 1): (1, sp.cancel(e))}


def x_one(word, k):
    ch = colour_one(word, k)
    num = sum(qdim(m, k) * t for m, (d, t) in ch.items())
    den = sum(qdim(m, k) * t ** 2 / d for m, (d, t) in ch.items())
    D1 = qdim((1,), k)
    x = sp.factor(sp.cancel(num ** 2 / (D1 ** 3 * den)))
    m = (1, 1, 1)
    w = qdim(m, k)
    return {"x1": x, "singlet_share_numerator": sp.factor(sp.cancel(w * ch[m][1] / num)),
            "singlet_share_denominator": sp.factor(sp.cancel(w * ch[m][1] ** 2 / den)),
            "weight_of_(1,1,1)": sp.factor(sp.cancel(w / D1 ** 3))}


# ---------------------------------------------------------------- all colours, arb at the pin
def D_arb(mu, k):
    v = qdim(mu, k, bracket=lambda m: E.qint(m) if m > 0 else arb(0))
    return arb(v)


def two_row(word, j, sigma_scale):
    """{J: (d, trace)} on V_j^(x)3 with crossing = sigma_scale * g, g gl-normalised (top eigenvalue q^(j^2))."""
    Q = E.Q()
    if j == 0:
        t = arb(1)
        for g, a, b in word:
            t *= arb(a.numerator) / a.denominator * sigma_scale + arb(b.numerator) / b.denominator / sigma_scale
        return {0: (1, t)}
    sc = sigma_scale * Q ** (-j)      # engine eigenvalue q^(c(c+2)/4) is q^j times the gl one
    out = {}
    for J, plist in E._paths(j, 3).items():
        d = len(plist)
        P = None
        for g, a, b in word:
            L = (E._ops(j, 3, g, 1)[J] * (arb(a.numerator) / a.denominator * sc)
                 + E._ops(j, 3, g, -1)[J] * (arb(b.numerator) / b.denominator / sc))
            P = L if P is None else P * L
        out[J] = (d, sum((P[i, i] for i in range(d)), arb(0)))
    return out


def channels(word, j, k, unframe):
    """Channels of S^j(Y)^(x)3 for Y of degree k by column removal: {mu: (d, t)}."""
    Q = E.Q()
    out = {}
    for m in range(0, (j if k >= 3 else 0) + 1):
        eps = (-1 / Q) ** m
        for J, (d, t) in two_row(word, j - m, unframe * eps).items():
            b = (3 * (j - m) - J) // 2
            out[(b + J + m, b + m, m)] = (d, t)
    return out


def norm_mu(mu):
    return tuple(r for r in mu if r)


def x_j(word, j, k, unframe=None):
    Q = E.Q()
    if unframe is None:
        unframe = Q ** (-(j * k + j * (j - 1)))
    ch = channels(word, j, k, unframe)
    num = den = tot = arb(0)
    for mu, (d, t) in ch.items():
        D = D_arb(norm_mu(mu), k)
        num += D * t
        den += D * t * t / d
        tot += D * d
    Dj3 = D_arb((j,), k) ** 3
    assert abs(tot / Dj3 - 1) < arb("1e-60"), ("C3", j, k)
    return num * num / (Dj3 * den)


def slot_f(x, N=70):
    """f(x) = h ln E(x), E(x) = Sum_n x^n p^(n^2) / (p^2; p^2)_n, p = 1/q: the production slot function
    (slot_f_commring_mpf), as a ball. For |x| <= 1 the term ratio x p^(2n+1)/(1 - p^(2n+2)) decreases in n and is
    below 1/2 at n = N, so the remainder is at most the last term kept; it is added to the radius."""
    p = 1 / E.Q()
    assert abs(x) < arb("1.001") and arb("1.001") * p ** (2 * N + 1) / (1 - p ** (2 * N + 2)) < arb("0.5")
    em1, term = arb(0), arb(1)
    for n in range(1, N + 1):
        term = term * x * p ** (2 * n - 1) / (1 - p ** (2 * n))
        em1 += term
    em1 += arb(0, abs(term).upper())
    return (1 / p - p) * em1.log1p()


def tower(word, k, xs=None):
    f1 = slot_f(arb(1))
    tot, part, xv = arb(0), [], []
    Dk = D_arb((1,), k)
    wsum = arb(1)
    for j in range(1, K + 1):
        x = x_j(word, j, k) if xs is None else xs(j)
        assert arb("-1e-60") < x < 1 + arb("1e-60"), "C4"
        w = D_arb((j,), k) / Dk ** j
        wsum += w
        tot += w * (slot_f(x) - f1)
        part.append(tot)
        xv.append(x)
    # Sum_j w_j = prod_i [k]/([k] - q^(k-1-2i))
    full = arb(1)
    for i in range(k):
        full *= Dk / (Dk - E.Q() ** (k - 1 - 2 * i))
    return {"cost": tot, "partial": part, "x": xv, "tail": f1 * (full - wsum), "total_weight": full}


def dec(a, n):
    """n digits of a ball whose radius is below the last digit shown."""
    assert a.rad() < arb(10) ** -(n + 2)
    return a.str(n, radius=False)


# ---------------------------------------------------------------- C2: independent seminormal model
def seminormal_cut(mu, qv, j=2):
    """H_(3j) on the shape mu at a rational q, cut by the three cable symmetrisers: returns (d, [B1, B2]) with
    the cabled crossings written on the cut space. Exact rationals."""
    n = 3 * j
    br = lambda m: (qv ** m - qv ** -m) / (qv - 1 / qv)
    tabs = []

    def rec(t, shape):
        if len(t) == n:
            tabs.append(tuple(t))
            return
        for r in range(len(mu)):
            if shape[r] < mu[r] and (r == 0 or shape[r] < shape[r - 1]):
                s2 = list(shape)
                s2[r] += 1
                rec(t + [(r, shape[r])], s2)
    rec([], [0] * len(mu))
    idx = {t: i for i, t in enumerate(tabs)}
    N = len(tabs)
    gens = []
    for i in range(n - 1):
        M = sp.zeros(N)
        for t, c in idx.items():
            (r1, c1), (r2, c2) = t[i], t[i + 1]
            dd = (c2 - r2) - (c1 - r1)
            M[c, c] = qv ** dd / br(dd)
            t2 = t[:i] + (t[i + 1], t[i]) + t[i + 2:]
            if t2 in idx:
                M[idx[t2], c] = br(dd + 1) / br(dd) if dd > 0 else br(dd - 1) / br(dd) if False else br(dd + 1) / br(dd)
        gens.append(M)
    one = sp.eye(N)
    for M in gens:
        assert (M - qv * one) * (M + one / qv) == sp.zeros(N)
    for a in range(n - 2):
        assert gens[a] * gens[a + 1] * gens[a] == gens[a + 1] * gens[a] * gens[a + 1]
    # symmetriser kernel: common q-eigenspace of the cable generators
    rows = sp.Matrix.vstack(*[gens[i] - qv * one for i in range(n - 1) if (i + 1) % j])
    ns = rows.nullspace()
    if not ns:
        return 0, None
    B = sp.Matrix.hstack(*ns)
    L = (B.T * B).inv() * B.T

    def cable(s):
        X = one
        for a in range(j):          # strand bundle s over s+1
            for b in range(j):
                X = X * gens[s * j + (j - 1 - a) + b]
        return X
    out = []
    for s in (0, 1):
        C = cable(s)
        R = L * C * B
        assert C * B == B * R
        out.append(R)
    return B.cols, out


def check_C2():
    qv = sp.Rational(3, 2)
    E.set_q("1.5")
    bad = arb(0)
    n_checked = 0
    words = {"G": CORE, "E": WORDS["E"], "s0s1": [S(0), S(1)], "mix": [S(0), S(0), I(1), S(0), I(1)]}
    for mu in ((6,), (5, 1), (4, 2), (3, 3), (4, 1, 1), (3, 2, 1), (2, 2, 2)):
        d, B = seminormal_cut(mu, qv)
        for nm, w in words.items():
            ch = channels(w, 2, 3, arb(1))
            key = tuple(list(mu) + [0] * (3 - len(mu)))
            if d == 0:
                assert key not in ch
                continue
            inv = [b.inv() for b in B]
            P = sp.eye(d)
            for g, a, b in w:
                P = P * (B[g] if a else inv[g])
            t = P.trace()
            dd, tt = ch[key]
            assert dd == d
            dev = abs(tt - arb(int(t.p)) / int(t.q)).upper()
            bad = dev if dev > bad else bad
            n_checked += 1
    return n_checked, bad


def main():
    out = {"words_match_production": check_words()}
    n2, bad = check_C2()
    assert bad < arb("1e-50")
    out["C2_column_removal"] = {"traces_checked": n2, "max_abs_dev": bad.str(5, radius=False), "q": "3/2", "colour": 2}
    print("C2", out["C2_column_removal"], flush=True)

    out["colour_one_exact"] = {}
    x1 = {}
    for nm, w in WORDS.items():
        for k in (2, 3):
            ex = x_one(w, k)
            x1[nm, k] = ex["x1"]
            r = {a: str(b) for a, b in ex.items()}
            out["colour_one_exact"][f"{nm},k={k}"] = r
            print(nm, k, r, flush=True)

    pin = mp.nstr(load_q_50dps()[0], 90)
    E.set_q(pin)
    wit = json.loads((COMP / "mtower-colour-fidelity.witness.json").read_text())["data"]["pieces"]
    out["pin"] = pin[:52]
    out["tower"] = {}
    for nm, w in WORDS.items():
        for k in (2, 3, 4, 5):
            r = tower(w, k)
            out["tower"][f"{nm},k={k}"] = {
                "cost_K20": dec(r["cost"], 30), "tail_bound": dec(r["tail"], 5),
                "total_weight": dec(r["total_weight"], 20), "x": [dec(v, 25) for v in r["x"][:8]],
                "partial": [dec(v, 20) for v in r["partial"][:8]]}
            if k == 2 and nm in wit:
                dev = max((abs(a - arb(b)).upper() for a, b in zip(r["partial"], wit[nm]["M_by_K"])))
                out["tower"][f"{nm},k=2"]["C1_max_dev_from_witness"] = dev.str(5, radius=False)
                print("C1", nm, dev.str(5, radius=False))
            if k in (2, 3):
                v = sp.lambdify(q, x1[nm, k], modules=[])(E.Q())
                assert abs(v - r["x"][0]) < arb("1e-60"), (nm, k)
            print(nm, k, out["tower"][f"{nm},k={k}"]["cost_K20"], "tail", dec(r["tail"], 5),
                  [dec(v, 8) for v in r["x"][:5]], flush=True)

    # quark strand W (x) F, colour held in the singlet: every crossing of W is -1/q^(1) times its unframing q^-3
    Q = E.Q()
    out["quark_strand_colour_singlet"] = {}
    for nm, w in WORDS.items():
        sgl = -Q ** -4
        whole = tower(w, 2, xs=lambda j: x_j(w, j, 2, unframe=Q ** (-(2 * j + j * (j - 1))) * sgl))
        out["quark_strand_colour_singlet"][nm] = {
            "average_F_only": out["tower"][f"{nm},k=2"]["cost_K20"],
            "average_whole_crossing": dec(whole["cost"], 30)}
        print("W(x)F singlet", nm, out["quark_strand_colour_singlet"][nm], flush=True)
    (HERE / "strand_binding_cost.out.json").write_text(json.dumps(out, indent=1) + "\n")


if __name__ == "__main__":
    main()
