#!/usr/bin/env python3
"""Pauli witnesses in characters (preregistered:
docs/audits/2026-12-19-pauli-witness-characters-prereg.md).

Builds the hecke-engine nucleus element E(Z,N) exactly in H_A(q) (sympy,
reduced words), evaluates the one-dimensional characters, and checks the
closed forms P1-P3. Exact arithmetic throughout; no numerical evaluation.
"""
import json, sys
from pathlib import Path
import sympy as sp

q = sp.symbols("q", positive=True)
h = q - 1/q


def reduce_word(w):
    """Return {reduced word: coeff} for T_w in H_n via the engine's rules."""
    out = {}
    stack = [(tuple(w), sp.Integer(1))]
    while stack:
        w, c = stack.pop()
        hit = None
        for p in range(len(w) - 1):
            a, b = w[p], w[p + 1]
            if a == b:
                hit = (p, 0); break
            if a - b >= 2:
                hit = (p, 1); break
            if p + 2 < len(w) and w[p + 2] == a and abs(a - b) == 1 and b < a:
                hit = (p, 2); break
        if hit is None:
            out[w] = out.get(w, 0) + c
            continue
        p, r = hit
        if r == 0:
            stack.append((w[:p] + (w[p],) + w[p + 2:], c * h))
            stack.append((w[:p] + w[p + 2:], c))
        elif r == 1:
            stack.append((w[:p] + (w[p + 1], w[p]) + w[p + 2:], c))
        else:
            a, b = w[p], w[p + 1]
            stack.append((w[:p] + (b, a, b) + w[p + 3:], c))
    return out


def element(Z, N):
    types = "p" * Z + "n" * N
    A = Z + N
    E = {(): sp.Integer(1)}
    for k in range(1, A):
        for i in range(k):
            t = types[i] + types[k]
            d = 0 if t == "pp" else (-h if t == "nn" else -h / 2)
            new = {}
            for w, c in E.items():
                if d != 0:
                    new[w] = new.get(w, 0) + c * d
                for w2, c2 in reduce_word(w + (i,)).items():
                    new[w2] = new.get(w2, 0) + c * c2
            E = {w: sp.expand(c) for w, c in new.items() if sp.expand(c) != 0}
    return E


def chars(E):
    sym = sum(c * q ** len(w) for w, c in E.items())
    alt = sum(c * (-1 / q) ** len(w) for w, c in E.items())
    return sp.simplify(sym), sp.simplify(alt)


def closed(Z, N):
    A = Z + N
    cz, cn, ca = sp.binomial(Z, 2), sp.binomial(N, 2), sp.binomial(A, 2)
    m = ((q + 1 / q) / 2) ** (Z * N)
    return q ** cz * q ** (-cn) * m, (-1) ** ca * q ** (-cz) * q ** cn * m


results = []
ok = True
for A in range(2, 7):
    for Z in range(0, A + 1):
        N = A - Z
        s, a = chars(element(Z, N))
        cs, ca = closed(Z, N)
        good = sp.simplify(s - cs) == 0 and sp.simplify(a - ca) == 0
        ok &= good
        results.append({"Z": Z, "N": N, "P1_P2": bool(good)})
        print(f"A={A} Z={Z} N={N}: {'PASS' if good else 'FAIL'}")

# the recorded (projected) witness values beside the exact character ratio
recorded = {"4He": (2, 2, "0.8116336086"), "8Be": (4, 4, "0.368"), "12C": (6, 6, "0.129")}
table = []
for name, (Z, N, rec) in recorded.items():
    ratio = sp.simplify(closed(Z, N)[1] / closed(Z, N)[0])
    table.append({"nucleus": name, "character_ratio": str(ratio), "recorded_projected": rec})
    print(name, "character ratio", ratio, "recorded (projected)", rec)

out = {"preregistration": "docs/audits/2026-12-19-pauli-witness-characters-prereg.md",
       "all_pass": bool(ok), "checks": results, "table": table,
       "q0Anchor": "independent",
       "q0AnchorReason": "exact sympy algebra in H_A(q) with q a free symbol; q is never evaluated, so q_0 is not read"}
Path(__file__).with_name("pauli-witness-characters.witness.json").write_text(json.dumps(out, indent=2) + "\n")
print("ALL PASS" if ok else "SOME FAIL")
