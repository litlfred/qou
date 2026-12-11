#!/usr/bin/env python3
"""Order-independent relations between the particle braid words in H₃(q).

Companion to spoly_particle_table_probe.py. The S-polynomials there depend on the deg-lex order
and on leading-coefficient normalisation; the three tables here do not:

  A. minimal linear relations: every set of at most 4 particle words that is linearly dependent
     over ℚ(q) with no dependent proper subset, and its relation;
  B. products: f·g equal to a ℚ(q)-multiple of a listed particle (or of 1), and commuting pairs;
  C. characters on the three Wedderburn blocks (3), (2,1), (1³), factored, with the factors
     shared between particles.

Exact over ℚ(q) (sympy). No q₀, no measured value. Run:
    python3 -u computations/probes/spoly_particle_table/particle_relations_probe.py 2>&1 \
        | tee /tmp/prel.log
"""
from __future__ import annotations

import itertools
import json
import sys
from pathlib import Path

import sympy as sp

sys.path.insert(0, str(Path(__file__).resolve().parent))
import spoly_particle_table_probe as T  # noqa: E402

q, h, c = T.q, T.h, T.c
WORDS = {k: v for k, v in T.P.items() if k != "γ(φ)"}
LETTERS = {
    "V": [1, -2], "e⁻": [1, 2, 1], "e⁺": [-1, -2, -1], "μ": [1, 1, 1, 1, -2],
    "τ": [1, 1, 1, 1, 1, 1, -2], "β_Bor": [1, -2] * 3, "4₁": [1, -2] * 2, "L₊": [1, 2],
    "M": [1, 2, 1, 2, 2, 1], "T₃": [1, 1, 1],
}
WORDS["1"] = T.unit()


def mul(a, b):
    out = T.zero()
    for k, cf in enumerate(b):
        if cf != 0:
            out = T.lin((1, out), (cf, T.mul_word_right(a, T.NF[k])))
    return out


def fmt(e):
    return sp.sstr(sp.factor(e)).replace("**", "^")


# ── A. minimal linear relations ──────────────────────────────────────────
def minimal_relations(maxk=4):
    names = list(WORDS)
    found = []
    for k in range(2, maxk + 1):
        for sub in itertools.combinations(names, k):
            if any(set(s) <= set(sub) for s, _ in found):
                continue
            Mx = sp.Matrix([[WORDS[n][i] for n in sub] for i in range(6)])
            ns = Mx.nullspace(simplify=True)
            if len(ns) == 1:
                v = ns[0]
                den = sp.lcm([sp.fraction(sp.together(x))[1] for x in v])
                v = [c(x * den) for x in v]
                g = v[0]
                for x in v[1:]:
                    g = sp.gcd(g, x)
                v = [c(x / g) for x in v]
                found.append((sub, v))
    return found


# ── B. products ──────────────────────────────────────────────────────────
def as_multiple(v):
    for n, pv in WORDS.items():
        r = None
        ok = True
        for x, y in zip(v, pv):
            if y == 0:
                if x != 0:
                    ok = False
                    break
            else:
                rr = c(x / y)
                if r is None:
                    r = rr
                elif c(rr - r) != 0:
                    ok = False
                    break
        if ok and r not in (None, 0):
            return n, r
    return None


# ── C. characters ────────────────────────────────────────────────────────
def chars(letters):
    triv = sp.Integer(1)
    sgn = sp.Integer(1)
    # 2-dim seminormal rep of H₃ with σᵢ eigenvalues q, −q⁻¹ (Hecke σ² = hσ + 1)
    s0 = sp.Matrix([[q, 0], [0, -1 / q]])
    # σ₁: the 2×2 solution of σ₁² = hσ₁ + 1 and the braid relation, normalised (2,1)-entry 1
    x, y, w = sp.symbols("x y w")
    s1 = sp.Matrix([[x, y], [1, w]])
    sol = sp.solve([sp.expand(e) for e in list(s1 * s1 - h * s1 - sp.eye(2))
                    + list(s0 * s1 * s0 - s1 * s0 * s1)], [x, y, w], dict=True)
    sol = [s for s in sol if c(s[x] + s[w] - h) == 0]
    s1 = s1.subs(sol[0])
    m = sp.eye(2)
    for L in letters:
        i = abs(L) - 1
        g = s0 if i == 0 else s1
        if L < 0:
            g = g - h * sp.eye(2)
        m = m * g
        triv *= q if L > 0 else 1 / q
        sgn *= -1 / q if L > 0 else -q
    return c(triv), c(sp.simplify(m.trace())), c(sgn)


def main():
    here = Path(__file__).resolve().parent
    out = {}
    print("A. minimal linear relations (≤ 4 words) over ℚ(q):")
    rels = minimal_relations()
    out["relations"] = []
    for sub, v in rels:
        s = " + ".join(f"({fmt(a)})·{n}" for a, n in zip(v, sub))
        print("  ", s, "= 0")
        out["relations"].append({"words": list(sub), "coeffs": [fmt(a) for a in v]})

    print("\nB. products f·g that are a multiple of one listed element; commuting pairs:")
    out["products"] = []
    out["commuting"] = []
    names = [n for n in WORDS if n != "1"]
    for f, g in itertools.product(names, names):
        p = mul(WORDS[f], WORDS[g])
        m = as_multiple(p)
        if m:
            print(f"   {f}·{g} = ({fmt(m[1])})·{m[0]}")
            out["products"].append([f, g, m[0], fmt(m[1])])
    for f, g in itertools.combinations(names, 2):
        if all(c(x - y) == 0 for x, y in zip(mul(WORDS[f], WORDS[g]), mul(WORDS[g], WORDS[f]))):
            out["commuting"].append([f, g])
    print("   commuting pairs:", out["commuting"])

    print("\nC. characters χ_(3), χ_(2,1), χ_(1³), factored:")
    out["characters"] = {}
    for n, L in LETTERS.items():
        ch = chars(L)
        # consistency with the regular-representation element: tr_D = y·χ
        print(f"   {n:6s} χ3={fmt(ch[0]):14s} χ21={fmt(ch[1]):46s} χ111={fmt(ch[2])}")
        out["characters"][n] = [fmt(x) for x in ch]
    # check against tr_D, convention D weights y_(3)=?; verify via Ocneanu: tr_D = Σ y_λ χ_λ
    yl = sp.symbols("y3 y21 y111")
    eqs = []
    for n, L in list(LETTERS.items())[:5]:
        ch = chars(L)
        eqs.append(sum(a * b for a, b in zip(yl, ch)) - T.tr(WORDS[n]))
    ys = sp.solve(eqs[:3], yl, dict=True)[0]
    ok = all(c(e.subs(ys)) == 0 for e in eqs)
    print("   tr_D = Σ y_λ χ_λ with y =", {k: fmt(v) for k, v in ys.items()}, "consistent:", ok)
    out["y_lambda_D"] = {str(k): fmt(v) for k, v in ys.items()}
    out["y_consistent"] = ok
    (here / "relations.json").write_text(json.dumps(out, ensure_ascii=False, indent=1))


if __name__ == "__main__":
    main()
