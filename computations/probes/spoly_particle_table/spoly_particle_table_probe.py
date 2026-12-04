#!/usr/bin/env python3
"""S-polynomial (Gröbner–Shirshov composition) table for the particle braid words in H₃(q).

Criteria fixed in PREREGISTRATION.md (committed before this file). Exact over ℚ(q)[φ] (sympy);
no float, no q₀, no measured value.

Conventions: σᵢ² = h σᵢ + 1, h = q − q⁻¹, σᵢ⁻¹ = σᵢ − h; GS basis of H₃ in deg-lex a=σ₀ < b=σ₁:
aa → ha+1, bb → hb+1, bab → aba; normal words 1, a, b, ab, ba, aba.
Markov trace convention D, z = q³/(q²+1).

Run: python3 -u computations/probes/spoly_particle_table/spoly_particle_table_probe.py \
        2>&1 | tee /tmp/spoly.log
Writes table.md and result.json beside this file.

# Ref: [bokutchen2015pbw] Bokut & Chen, Gröbner–Shirshov bases and PBW theorems, §2
#      (compositions of intersection and inclusion; Composition–Diamond lemma).
"""
from __future__ import annotations

import json
from pathlib import Path

import sympy as sp

q = sp.symbols("q", positive=True)
p0, p1, p01 = sp.symbols("phi0 phi1 phi01")
h = q - 1 / q
z = q**3 / (q**2 + 1)

ID = (0, 1, 2)
S = {0: (1, 0, 2), 1: (0, 2, 1)}


def comp(a, b):
    return tuple(a[b[x]] for x in range(3))


def length(w):
    return sum(1 for i in range(3) for j in range(i + 1, 3) if w[i] > w[j])


NF = [(), (0,), (1,), (0, 1), (1, 0), (0, 1, 0)]       # deg-lex increasing (a<b)
NAME = ["1", "a", "b", "ab", "ba", "aba"]


def perm_of(word):
    p = ID
    for i in word:
        p = comp(p, S[i])
    return p


PERMS = [perm_of(w) for w in NF]
IDX = {p: k for k, p in enumerate(PERMS)}


def c(x):
    return sp.factor(sp.cancel(sp.together(x)))


def zero():
    return [sp.Integer(0)] * 6


def right_gen(v, i):
    out = zero()
    for k, cf in enumerate(v):
        if cf == 0:
            continue
        w = PERMS[k]
        ws = comp(w, S[i])
        if length(ws) > length(w):
            out[IDX[ws]] += cf
        else:
            out[k] += cf * h
            out[IDX[ws]] += cf
    return [c(x) for x in out]


def left_gen(v, i):
    out = zero()
    for k, cf in enumerate(v):
        if cf == 0:
            continue
        w = PERMS[k]
        sw = comp(S[i], w)
        if length(sw) > length(w):
            out[IDX[sw]] += cf
        else:
            out[k] += cf * h
            out[IDX[sw]] += cf
    return [c(x) for x in out]


def unit():
    v = zero()
    v[0] = sp.Integer(1)
    return v


def word(letters):
    """letters: +1 σ₀, +2 σ₁, -1 σ₀⁻¹, -2 σ₁⁻¹."""
    v = unit()
    for L in letters:
        i = abs(L) - 1
        vs = right_gen(v, i)
        v = vs if L > 0 else [c(x - h * y) for x, y in zip(vs, v)]
    return v


def lin(*pairs):
    out = zero()
    for cf, v in pairs:
        out = [o + cf * x for o, x in zip(out, v)]
    return [c(x) for x in out]


def mul_word_right(v, w):     # v · (word w over {0,1})
    for i in w:
        v = right_gen(v, i)
    return v


def mul_word_left(w, v):      # (word w) · v
    for i in reversed(w):
        v = left_gen(v, i)
    return v


def lead(v):
    for k in range(5, -1, -1):
        if v[k] != 0:
            return NF[k], v[k]
    return None, 0


def tr(v):
    TR = [sp.Integer(1), z, z, z**2, z**2, h * z**2 + z]
    return c(sum(a * t for a, t in zip(v, TR)))


# ── particles ─────────────────────────────────────────────────────────────
Vv = word([1, -2])
P = {
    "V": Vv,
    "γ(φ)": lin((1, unit()), (p0, word([1])), (p1, word([2])), (p01, Vv)),
    "e⁻": word([1, 2, 1]),
    "e⁺": word([-1, -2, -1]),
    "μ": word([1, 1, 1, 1, -2]),
    "τ": word([1, 1, 1, 1, 1, 1, -2]),
    "β_Bor": word([1, -2] * 3),
    "4₁": word([1, -2] * 2),
    "L₊": word([1, 2]),
    "M": word([1, 2, 1, 2, 2, 1]),
    "T₃": word([1, 1, 1]),
}

# particle basis {1, σ₀, σ₁, V, V⁻¹, e⁻}
PB_NAMES = ["1", "σ₀", "σ₁", "V", "V⁻¹", "e⁻"]
PB = [unit(), word([1]), word([2]), Vv, word([2, -1]), word([1, 2, 1])]
Mtx = sp.Matrix([[PB[j][i] for j in range(6)] for i in range(6)])
assert Mtx.det() != 0
Minv = Mtx.inv()


def in_particle_basis(v):
    coeffs = Minv * sp.Matrix(v)
    return {PB_NAMES[k]: c(coeffs[k]) for k in range(6) if c(coeffs[k]) != 0}


def content(v):
    nz = [x for x in v if x != 0]
    if not nz:
        return sp.Integer(0)
    g = nz[0]
    for x in nz[1:]:
        g = sp.gcd(sp.together(g), sp.together(x))
    return sp.factor(g)


def multiple_of_particle(v):
    hits = []
    for name, pv in list(P.items()) + [("1", unit())]:
        if name == "γ(φ)":
            continue
        ratio = None
        ok = True
        for x, y in zip(v, pv):
            if y == 0:
                if x != 0:
                    ok = False
                    break
                continue
            r = c(x / y)
            if ratio is None:
                ratio = r
            elif c(r - ratio) != 0:
                ok = False
                break
        if ok and ratio not in (None, 0):
            hits.append((name, ratio))
    return hits


def compositions(fn, gn):
    f, g = P[fn], P[gn]
    (lf, cf), (lg, cg) = lead(f), lead(g)
    out = []
    # overlaps: suffix of lf == prefix of lg
    for k in range(1, min(len(lf), len(lg))):
        if lf[-k:] == lg[:k]:
            x, y = lf[:-k], lg[k:]
            s = lin((1 / cf, mul_word_right(f, y)), (-1 / cg, mul_word_left(x, g)))
            out.append(("overlap", "".join("ab"[i] for i in lf[:-k]) + "·" +
                        "".join("ab"[i] for i in lf[-k:]) + "·" +
                        "".join("ab"[i] for i in y), s))
    # inclusion: lg subword of lf
    if fn != gn or True:
        for st in range(0, len(lf) - len(lg) + 1):
            if lf[st:st + len(lg)] == lg and len(lg) > 0:
                x, y = lf[:st], lf[st + len(lg):]
                if fn == gn and not x and not y:
                    continue  # f/lc − f/lc ≡ 0
                s = lin((1 / cf, f), (-1 / cg, mul_word_right(mul_word_left(x, g), y)))
                out.append(("inclusion", "".join("ab"[i] for i in x) + "[" +
                            "".join("ab"[i] for i in lg) + "]" +
                            "".join("ab"[i] for i in y), s))
    return out


def fmt(e):
    return sp.sstr(e).replace("**", "^").replace("phi01", "φ₀₁").replace("phi0", "φ₀").replace("phi1", "φ₁")


def main():
    here = Path(__file__).resolve().parent
    # sanity
    a = word([1])
    assert all(c(x - y) == 0 for x, y in zip(right_gen(a, 0), lin((h, a), (1, unit()))))
    assert all(c(x - y) == 0 for x, y in zip(word([2, 1, 2]), word([1, 2, 1])))
    assert all(c(x - y) == 0 for x, y in zip(word([1, -1]), unit()))
    gq = lin((1, unit()), (q * h, Vv)); gq2 = lin((1, unit()), (-h / q, Vv))
    prod = gq
    prod = zero()
    for k, cf in enumerate(gq2):
        if cf != 0:
            prod = lin((1, prod), (cf, mul_word_right(gq, NF[k])))
    assert all(c(x - y) == 0 for x, y in zip(prod, P["β_Bor"])), "Borromean factorisation"
    print("sanity: Hecke relations, braid relation, inverse, V³ = γ(0,0,qh)γ(0,0,−q⁻¹h): ok")

    print("\nLeading words:")
    for n, v in P.items():
        lw, lc = lead(v)
        print(f"  {n:6s} LW={''.join('ab'[i] for i in lw):4s} lc={fmt(lc)}   tr_D={fmt(tr(v))}")

    names = list(P)
    rows = []
    for fn in names:
        for gn in names:
            for kind, where, s in compositions(fn, gn):
                zero_ = all(x == 0 for x in s)
                rec = {"f": fn, "g": gn, "kind": kind, "at": where, "zero": zero_}
                if not zero_:
                    rec["nf"] = {NAME[k]: fmt(x) for k, x in enumerate(s) if x != 0}
                    rec["particle_basis"] = {k: fmt(v) for k, v in in_particle_basis(s).items()}
                    rec["content"] = fmt(content(s))
                    rec["tr_D"] = fmt(tr(s))
                    rec["multiple_of"] = [(n, fmt(r)) for n, r in multiple_of_particle(s)]
                rows.append(rec)
    print(f"\n{len(rows)} compositions; {sum(r['zero'] for r in rows)} reduce to 0")
    for r in rows:
        if r["zero"]:
            print(f"  0   S({r['f']},{r['g']}) {r['kind']} {r['at']}")
    for r in rows:
        if not r["zero"]:
            print(f"  S({r['f']},{r['g']}) {r['kind']} {r['at']}: PB={r['particle_basis']}"
                  f" | content={r['content']} | tr_D={r['tr_D']} | mult={r['multiple_of']}")
    (here / "result.json").write_text(json.dumps(
        {"leading": {n: {"lw": "".join("ab"[i] for i in lead(v)[0]), "lc": fmt(lead(v)[1]),
                         "tr_D": fmt(tr(v)), "nf": {NAME[k]: fmt(x) for k, x in enumerate(v) if x != 0}}
                     for n, v in P.items()},
         "compositions": rows}, ensure_ascii=False, indent=1))


if __name__ == "__main__":
    main()
