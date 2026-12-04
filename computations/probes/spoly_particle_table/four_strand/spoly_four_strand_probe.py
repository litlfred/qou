#!/usr/bin/env python3
"""S-polynomial table of slotted particle words in H₄(q). Criteria: PREREGISTRATION.md (committed
first). Exact over ℤ[h] / ℚ(h), h = q − q⁻¹; no q₀, no measured value.

Run: python3 -u computations/probes/spoly_particle_table/four_strand/spoly_four_strand_probe.py \
        2>&1 | tee /tmp/spoly4.log
Writes result.json beside this file.

# Ref: [bokutchen2015pbw] Bokut & Chen, Gröbner–Shirshov bases and PBW theorems, §2.
"""
from __future__ import annotations

import itertools
import json
from fractions import Fraction
from pathlib import Path

import sympy as sp

N = 4
h = sp.symbols("h")
ID = tuple(range(N))


def s(i):
    p = list(ID)
    p[i], p[i + 1] = p[i + 1], p[i]
    return tuple(p)


GEN = [s(i) for i in range(N - 1)]


def comp(a, b):          # (a·b)(x) = a(b(x)); right action of generator = comp(w, s_i)
    return tuple(a[b[x]] for x in range(N))


def length(w):
    return sum(1 for i in range(N) for j in range(i + 1, N) if w[i] > w[j])


def perm(word):
    p = ID
    for i in word:
        p = comp(p, GEN[i])
    return p


PERMS = list(itertools.permutations(range(N)))
NFW = {}
for L in range(0, 7):
    for wd in itertools.product(range(N - 1), repeat=L):
        p = perm(wd)
        if p not in NFW and length(p) == L:
            NFW[p] = wd
assert len(NFW) == 24
KEY = {p: (len(w), w) for p, w in NFW.items()}


def ex(x):
    return sp.expand(x)


def right_gen(v, i):
    out = {}
    for w, c in v.items():
        ws = comp(w, GEN[i])
        if length(ws) > length(w):
            out[ws] = out.get(ws, 0) + c
        else:
            out[w] = out.get(w, 0) + c * h
            out[ws] = out.get(ws, 0) + c
    return {k: ex(x) for k, x in out.items() if ex(x) != 0}


def left_gen(v, i):
    out = {}
    for w, c in v.items():
        sw = comp(GEN[i], w)
        if length(sw) > length(w):
            out[sw] = out.get(sw, 0) + c
        else:
            out[w] = out.get(w, 0) + c * h
            out[sw] = out.get(sw, 0) + c
    return {k: ex(x) for k, x in out.items() if ex(x) != 0}


def lin(*pairs):
    out = {}
    for c, v in pairs:
        for k, x in v.items():
            out[k] = out.get(k, 0) + c * x
    return {k: ex(x) for k, x in out.items() if ex(x) != 0}


def word(letters):
    """letters: +k σ_{k-1}, −k σ_{k-1}⁻¹ = σ_{k-1} − h."""
    v = {ID: sp.Integer(1)}
    for L in letters:
        i = abs(L) - 1
        vs = right_gen(v, i)
        v = vs if L > 0 else lin((1, vs), (-h, v))
    return v


def mul_right(v, w):
    for i in w:
        v = right_gen(v, i)
    return v


def mul_left(w, v):
    for i in reversed(w):
        v = left_gen(v, i)
    return v


def lead(v):
    p = max(v, key=lambda w: KEY[w])
    return NFW[p], v[p]


def shift(letters, k):
    return [(abs(L) + k) * (1 if L > 0 else -1) for L in letters]


THREE = {"V": [1, -2], "e⁻": [1, 2, 1], "μ": [1] * 4 + [-2], "τ": [1] * 6 + [-2],
         "4₁": [1, -2] * 2, "β_Bor": [1, -2] * 3, "T₃": [1, 1, 1]}
TWO = {"π⁺": [1] * 2, "W": [1] * 4, "Z": [1] * 6, "H": [1] * 8}
P, SLOT = {}, {}
for n, L in THREE.items():
    for k in (0, 1):
        P[f"{n}@{k}"] = word(shift(L, k)); SLOT[f"{n}@{k}"] = {k, k + 1}
for n, L in TWO.items():
    for k in (0, 1, 2):
        P[f"{n}@{k}"] = word(shift(L, k)); SLOT[f"{n}@{k}"] = {k}


def wstr(w):
    return "".join("abc"[i] for i in w)


def compositions(fn, gn):
    f, g = P[fn], P[gn]
    (lf, cf), (lg, cg) = lead(f), lead(g)
    out = []
    for k in range(1, min(len(lf), len(lg))):
        if lf[-k:] == lg[:k]:
            x, y = lf[:-k], lg[k:]
            sv = lin((cg, mul_right(f, y)), (-cf, mul_left(x, g)))
            out.append(("overlap", f"{wstr(x)}·{wstr(lf[-k:])}·{wstr(y)}", sv))
    for st in range(0, len(lf) - len(lg) + 1):
        if lf[st:st + len(lg)] == lg and lg:
            x, y = lf[:st], lf[st + len(lg):]
            if fn == gn and not x and not y:
                continue
            sv = lin((cg, f), (-cf, mul_right(mul_left(x, g), y)))
            out.append(("inclusion", f"{wstr(x)}[{wstr(lg)}]{wstr(y)}", sv))
    return out


def multiple_of(v):
    hits = []
    for n, pv in P.items():
        if set(pv) != set(v):
            continue
        r = None
        ok = True
        for k in v:
            rr = sp.cancel(v[k] / pv[k])
            if r is None:
                r = rr
            elif sp.simplify(rr - r) != 0:
                ok = False
                break
        if ok:
            hits.append((n, sp.sstr(sp.factor(r))))
    return hits


def relations3():
    names = list(P)
    vecs = {n: [P[n].get(w, 0) for w in PERMS] for n in names}
    hv = 7
    num = {n: [Fraction(int(sp.Integer(x.subs(h, hv)))) if x != 0 else Fraction(0) for x in v]
           for n, v in vecs.items()}

    def rank_num(cols):
        M = [list(r) for r in zip(*cols)]
        rk, rows, ncol = 0, len(M), len(cols)
        for c in range(ncol):
            piv = next((r for r in range(rk, rows) if M[r][c] != 0), None)
            if piv is None:
                continue
            M[rk], M[piv] = M[piv], M[rk]
            for r in range(rows):
                if r != rk and M[r][c] != 0:
                    f = M[r][c] / M[rk][c]
                    M[r] = [a - f * b for a, b in zip(M[r], M[rk])]
            rk += 1
        return rk
    found = []
    for k in (2, 3):
        for sub in itertools.combinations(names, k):
            if any(set(s_) <= set(sub) for s_, _ in found):
                continue
            if rank_num([num[n] for n in sub]) < k:
                Mx = sp.Matrix([[vecs[n][i] for n in sub] for i in range(24)])
                ns = Mx.nullspace()
                if ns:
                    v = ns[0]
                    den = sp.lcm([sp.fraction(sp.together(x))[1] for x in v])
                    v = [sp.factor(sp.cancel(x * den)) for x in v]
                    found.append((sub, [sp.sstr(x) for x in v]))
    return found


def main():
    here = Path(__file__).resolve().parent
    a, b, c = 1, 2, 3
    assert word([a, a]) == lin((h, word([a])), (1, word([]))), "Hecke"
    assert word([b, a, b]) == word([a, b, a]) and word([c, b, c]) == word([b, c, b])
    assert word([a, c]) == word([c, a]), "far commutation"
    assert word([a, -a]) == word([]), "inverse"
    print("sanity ok: Hecke, braid, far commutation, inverse")
    rows = []
    names = list(P)
    for fn in names:
        for gn in names:
            if SLOT[fn] == SLOT[gn]:
                continue
            for kind, where, sv in compositions(fn, gn):
                rec = {"f": fn, "g": gn, "kind": kind, "at": where, "zero": not sv}
                if sv:
                    co = list(sv.values())
                    rec["content"] = sp.sstr(sp.factor(sp.gcd_list(co)))
                    rec["terms"] = len(sv)
                    rec["multiple_of"] = multiple_of(sv)
                rows.append(rec)
    nz = [r for r in rows if not r["zero"]]
    print(f"{len(rows)} cross-slot compositions; {len(rows) - len(nz)} zero")
    for r in rows:
        if r["zero"]:
            print("  0 ", r["f"], r["g"], r["kind"], r["at"])
    for r in nz:
        if r["multiple_of"]:
            print("  mult", r["f"], r["g"], r["kind"], r["at"], r["multiple_of"])
    from collections import Counter
    print("contents:", Counter(r["content"] for r in nz).most_common(12))
    rel = relations3()
    print(f"\nlinear relations among ≤3 elements: {len(rel)}")
    for sub, v in rel:
        print("  ", " + ".join(f"({x})·{n}" for x, n in zip(v, sub)), "= 0")
    (here / "result.json").write_text(json.dumps({"compositions": rows, "relations": [
        {"words": list(s_), "coeffs": v} for s_, v in rel]}, ensure_ascii=False, indent=1))


if __name__ == "__main__":
    main()
