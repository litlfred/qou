"""Addendum D2: 4He (tetrahedron, 12 strands, 54 bonds) trace numerator T(q), positive band.

T = sum_m [m+1]_q chi_m(X) is a Laurent polynomial; tr = T / d^12. T is evaluated exactly mod two primes at
nodes q = 2, 3, ... through the TL standard modules (tl_star_modular_check), interpolated as q^K T(q), checked
at random extra residues (Schwartz-Zippel), and lifted to integers by CRT. Results are cached per prime in
he4-modular-cache.json so the run can be split into several shorter calls. No float enters.
Usage: he4_all_bonds_modular.py eval <prime_index> <count>   |   he4_all_bonds_modular.py solve <K>
"""
from __future__ import annotations

import json
import random
import sys
from pathlib import Path

import tl_star_modular_check as M

HERE = Path(__file__).resolve().parent
CACHE = HERE / "he4-modular-cache.json"
PRIMES = [2147483647, 2147483629, 2147483587]
N = 12
BONDS = sorted((a, b) for i in range(4) for j in range(i + 1, 4)
               for a in range(3 * i, 3 * i + 3) for b in range(3 * j, 3 * j + 3))


def word(sign):
    w = []
    for c, t in BONDS:
        w += M.word_band(c, t, sign)
    return w


def T_mod(q, p, data, sign=1):
    tr, d = M.trace_mod(N, word(sign), data, q, p)
    return tr * pow(d, N, p) % p


def load():
    return json.loads(CACHE.read_text()) if CACHE.exists() else {}


def cmd_eval(pi, count):
    p = PRIMES[pi]
    cache = load()
    vals = cache.setdefault(str(p), {})
    data = M.module_data(N)
    q = 2
    done = 0
    while done < count:
        if str(q) not in vals:
            vals[str(q)] = T_mod(q, p, data)
            done += 1
            if done % 25 == 0:
                CACHE.write_text(json.dumps(cache))
                print(p, done, flush=True)
        q += 1
    CACHE.write_text(json.dumps(cache))


def interp(xs, ys, p):
    """Coefficients (low to high) of the polynomial through (xs, ys) mod p (Newton form)."""
    n = len(xs)
    c = list(ys)
    for j in range(1, n):
        for i in range(n - 1, j - 1, -1):
            c[i] = (c[i] - c[i - 1]) * pow(xs[i] - xs[i - j], -1, p) % p
    poly = [0]
    for i in range(n - 1, -1, -1):
        new = [0] * (len(poly) + 1)
        for k, a in enumerate(poly):
            new[k + 1] = (new[k + 1] + a) % p
            new[k] = (new[k] - a * xs[i]) % p
        new[0] = (new[0] + c[i]) % p
        poly = new
    return poly[:n]


def cmd_solve(K):
    cache = load()
    data = M.module_data(N)
    rng = random.Random(20261213)
    polys = {}
    for p in PRIMES[:2]:
        vals = {int(k): v for k, v in cache[str(p)].items()}
        xs = sorted(vals)[: 2 * K + 1]
        if len(xs) < 2 * K + 1:
            print("not enough nodes for", p, len(xs)); return 1
        ys = [vals[x] * pow(x, K, p) % p for x in xs]
        poly = interp(xs, ys, p)
        ok = True
        for _ in range(4):
            q = rng.randrange(2, p - 1)
            got = sum(a * pow(q, k, p) for k, a in enumerate(poly)) * pow(pow(q, K, p), -1, p) % p
            ok &= got == T_mod(q, p, data)
        print("prime", p, "check", ok, flush=True)
        if not ok:
            return 1
        polys[p] = poly
    p1, p2 = PRIMES[:2]
    P = p1 * p2
    coeffs = {}
    for k in range(2 * K + 1):
        a1, a2 = polys[p1][k], polys[p2][k]
        x = (a1 + p1 * ((a2 - a1) * pow(p1, -1, p2) % p2)) % P
        if x > P // 2:
            x -= P
        if x:
            coeffs[k - K] = x
    # mirror check: negative band T_-(q) == T_+(1/q) at random residues
    p = p1
    mirror = True
    for _ in range(2):
        q = rng.randrange(2, p - 1)
        qi = pow(q, -1, p)
        lhs = T_mod(q, p, data, sign=-1)
        rhs = sum(a * pow(qi, k, p) if k >= 0 else a * pow(q, -k, p) for k, a in coeffs.items()) % p
        mirror &= lhs == rhs
    out = {"case": "4He tetrahedron, all 54 bonds, lexicographic, positive band",
           "T_laurent": {str(k): str(v) for k, v in sorted(coeffs.items())},
           "interpolation_K": K, "checks_passed": True, "mirror_negative_band_q_to_1_over_q": mirror}
    out.update({"q0Anchor": "independent", "q0AnchorReason": "Laurent polynomial in generic q, evaluated mod primes; no q0"})
    (HERE / "he4-all-bonds-T.witness.json").write_text(json.dumps(out, indent=1) + "\n")
    print("terms", len(coeffs), "span", min(coeffs), max(coeffs), "mirror", mirror)
    return 0


if __name__ == "__main__":
    if sys.argv[1] == "eval":
        cmd_eval(int(sys.argv[2]), int(sys.argv[3]))
    else:
        raise SystemExit(cmd_solve(int(sys.argv[2])))
