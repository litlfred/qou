#!/usr/bin/env python3
"""Lorenz (modular) knots: Markov-trace Jones polynomial against hyperbolic volume.

Preregistered in PREREGISTRATION.md (committed before this file existed).

For each primitive cyclic word in {L, R} using both letters (length 2..NMAX), build the
Lorenz braid (Birman-Williams: positive permutation braid of the shift permutation of the
word's rotations in lexicographic order), and compute

  * the Jones polynomial by the Markov (Ocneanu) trace on the Temperley-Lieb quotient
    of H_n(q), in the TL diagram basis, exact integer Laurent coefficients;
  * the Jones polynomial from spherogram (independent cross-check, P1);
  * SnapPy's hyperbolic structure and volume (a float, reported as SnapPy gives it);
  * the PSL_2(Z) trace of the word and the geodesic length 2 arccosh(tr/2).

Exact arithmetic everywhere except the SnapPy volume, which is an external float input and
is only ever reported, never used in an identity. Summary statistics use mpmath.

Run:  python3 -I computations/probes/lorenz_modular_knots/lorenz_modular_knots_probe.py
Writes lorenz-modular-knots.result.json beside this file.
"""
from __future__ import annotations

import sys
import time
from pathlib import Path

import mpmath as mp
from qou_substrate.precision import set_compute_dps
from qou_substrate.witness import atomic_write_json

set_compute_dps(30)
NMAX = int(sys.argv[1]) if len(sys.argv) > 1 else 9
NMIN = int(sys.argv[2]) if len(sys.argv) > 2 else 2
HERE = Path(__file__).resolve().parent


# ---------------------------------------------------------------- words
def necklaces(n: int):
    """One representative (lexicographically least rotation) per primitive necklace
    of length n over {L, R} that uses both letters."""
    out = []
    for m in range(1, 2 ** n - 1):
        w = "".join("R" if (m >> (n - 1 - i)) & 1 else "L" for i in range(n))
        rots = [w[k:] + w[:k] for k in range(n)]
        if w != min(rots):
            continue
        if len(set(rots)) != n:  # not primitive
            continue
        out.append(w)
    return out


def lorenz_permutation(w: str):
    """pi[rank of rotation k] = rank of rotation k+1. Rotations compared as infinite
    periodic sequences; for a primitive word these are distinct, and comparing two
    rotations of length-n words over 2n letters decides the infinite comparison."""
    n = len(w)
    keys = [(w[k:] + w[:k]) * 2 for k in range(n)]
    order = sorted(range(n), key=lambda k: keys[k])
    rank = {k: r for r, k in enumerate(order)}
    return [rank[(order[r] + 1) % n] for r in range(n)]


def positive_permutation_braid(pi):
    """Bubble-sort word; each inversion of pi gives one positive crossing (1-indexed)."""
    arr = list(pi)
    word = []
    changed = True
    while changed:
        changed = False
        for i in range(len(arr) - 1):
            if arr[i] > arr[i + 1]:
                arr[i], arr[i + 1] = arr[i + 1], arr[i]
                word.append(i + 1)
                changed = True
    return word


def psl2z_trace(w: str) -> int:
    M = [[1, 0], [0, 1]]
    L = [[1, 1], [0, 1]]
    R = [[1, 0], [1, 1]]
    for c in w:
        X = L if c == "L" else R
        M = [[M[0][0] * X[0][0] + M[0][1] * X[1][0], M[0][0] * X[0][1] + M[0][1] * X[1][1]],
             [M[1][0] * X[0][0] + M[1][1] * X[1][0], M[1][0] * X[0][1] + M[1][1] * X[1][1]]]
    return M[0][0] + M[1][1]


# ---------------------------------------------------------------- Laurent polys
def padd(a, b, s=1):
    r = dict(a)
    for e, c in b.items():
        r[e] = r.get(e, 0) + s * c
        if r[e] == 0:
            del r[e]
    return r


def pmul(a, b):
    r = {}
    for e1, c1 in a.items():
        for e2, c2 in b.items():
            r[e1 + e2] = r.get(e1 + e2, 0) + c1 * c2
    return {e: c for e, c in r.items() if c}


def pshift(a, k):
    return {e + k: c for e, c in a.items()}


D_LOOP = {2: -1, -2: -1}  # d = -A^2 - A^-2


def ppow(a, k):
    r = {0: 1}
    for _ in range(k):
        r = pmul(r, a)
    return r


# ---------------------------------------------------------------- TL diagrams
def identity_diagram(n):
    return tuple(list(range(n, 2 * n)) + list(range(n)))


def compose(D, E, n):
    """D on top of E (D's bottom glued to E's top). Returns (diagram, loops)."""
    # node encoding: (0, k) in D, (1, k) in E
    def partner(node):
        side, k = node
        return (side, (D if side == 0 else E)[k])

    def glue(node):
        side, k = node
        if side == 0 and k >= n:
            return (1, k - n)
        if side == 1 and k < n:
            return (0, k + n)
        return None

    res = [None] * (2 * n)
    visited = set()

    def ext_index(node):
        side, k = node
        if side == 0 and k < n:
            return k
        if side == 1 and k >= n:
            return k
        return None

    for start_idx in range(2 * n):
        if res[start_idx] is not None:
            continue
        node = (0, start_idx) if start_idx < n else (1, start_idx)
        visited.add(node)
        while True:
            p = partner(node)
            visited.add(p)
            ei = ext_index(p)
            if ei is not None:
                res[start_idx] = ei
                res[ei] = start_idx
                break
            node = glue(p)
            visited.add(node)
    loops = 0
    internal = [(0, k) for k in range(n, 2 * n)] + [(1, k) for k in range(n)]
    for node in internal:
        if node in visited:
            continue
        loops += 1
        cur = node
        while cur not in visited:
            visited.add(cur)
            p = partner(cur)
            visited.add(p)
            cur = glue(p)
    return tuple(res), loops


def e_diagram(i, n):
    """TL generator e_i (1-indexed) joining strands i, i+1 top and bottom."""
    m = list(identity_diagram(n))
    a, b = i - 1, i
    m[a], m[b] = b, a
    m[n + a], m[n + b] = n + b, n + a
    return tuple(m)


def tl_markov_bracket(word, n):
    """Kauffman bracket of the braid closure via the Markov trace on TL_n.
    sigma_i -> A * 1 + A^-1 * e_i. Normalised so the unknot gives 1."""
    elt = {identity_diagram(n): {0: 1}}
    e_cache = {}
    for i in word:
        ed = e_cache.setdefault(i, e_diagram(i, n))
        new = {}
        for D, c in elt.items():
            new[D] = padd(new.get(D, {}), pshift(c, 1))
            P, loops = compose(D, ed, n)
            term = pmul(pshift(c, -1), ppow(D_LOOP, loops))
            new[P] = padd(new.get(P, {}), term)
        elt = {D: c for D, c in new.items() if c}
    total = {}
    for D, c in elt.items():
        # Markov closure: top k to bottom n+k; count loops
        seen = set()
        loops = 0
        for s in range(2 * n):
            if s in seen:
                continue
            loops += 1
            cur = s
            while cur not in seen:
                seen.add(cur)
                p = D[cur]
                seen.add(p)
                cur = p + n if p < n else p - n
        total = padd(total, pmul(c, ppow(D_LOOP, loops - 1)))
    return total


def jones_from_bracket(br, writhe):
    """V(t) = (-A^3)^(-w) <K>, A = t^(-1/4). Returns {t-exponent: integer coefficient}."""
    f = pshift(br, -3 * writhe)
    if writhe % 2:
        f = {e: -c for e, c in f.items()}
    out = {}
    for e, c in f.items():
        assert e % 4 == 0, "knot Jones must be a Laurent polynomial in t"
        out[-e // 4] = c
    return out


# ---------------------------------------------------------------- independent checks
# DEVIATION from the preregistration, recorded before results were read: spherogram's
# jones_polynomial() needs Sage, which is not installable here. Route (b) is replaced by
#   (b1) a direct Kauffman state sum over the closed-braid diagram (separate code from
#        the TL composition; feasible for <= STATESUM_MAX crossings), and
#   (b2) Jones's closed form for torus knots, applied where SnapPy identifies T(p,q).
STATESUM_MAX = 18


def state_sum_bracket(word, n):
    c = len(word)
    # segment (pos, level), level 0..c-1 ; level c identified with level 0 (closure)
    def sid(p, lv):
        return p * c + (lv % c)

    total = {}
    N = n * c
    for state in range(2 ** c):
        parent = list(range(N))

        def find(x):
            while parent[x] != x:
                parent[x] = parent[parent[x]]
                x = parent[x]
            return x

        def union(a, b):
            ra, rb = find(a), find(b)
            if ra != rb:
                parent[ra] = rb

        a_count = 0
        for k, g in enumerate(word):
            i = g - 1
            for p in range(n):
                if p != i and p != i + 1:
                    union(sid(p, k), sid(p, k + 1))
            if (state >> k) & 1 == 0:  # A-smoothing: vertical (identity)
                a_count += 1
                union(sid(i, k), sid(i, k + 1))
                union(sid(i + 1, k), sid(i + 1, k + 1))
            else:  # B-smoothing: cap on top, cup below (e_i)
                union(sid(i, k), sid(i + 1, k))
                union(sid(i, k + 1), sid(i + 1, k + 1))
        loops = len({find(x) for x in range(N)})
        total = padd(total, pmul({a_count - (c - a_count): 1}, ppow(D_LOOP, loops - 1)))
    return total


def torus_jones(p, q):
    """Jones (1987): V = t^((p-1)(q-1)/2) (1 - t^(p+1) - t^(q+1) + t^(p+q)) / (1 - t^2)."""
    num = {0: 1}
    for e in (p + 1, q + 1):
        num = padd(num, {e: 1}, -1)
    num = padd(num, {p + q: 1})
    # exact division by 1 - t^2
    quo, rem = {}, dict(num)
    while rem:
        e = min(rem)
        cfa = rem[e]
        quo[e] = cfa
        rem = padd(rem, {e: cfa, e + 2: -cfa}, -1)
        if rem and min(rem) > p + q:
            raise ValueError("not divisible")
    return pshift(quo, (p - 1) * (q - 1) // 2)


def snappy_data(word):
    import snappy  # noqa: PLC0415

    L = snappy.Link(braid_closure=list(word))
    L.simplify("global")
    if len(L.crossings) == 0:
        return "unknot (diagram simplifies to 0 crossings)", "0", []
    M = L.exterior()
    best = None
    for _ in range(8):  # retry triangulations until a geometric solution, if any
        st = M.solution_type()
        if st == "all tetrahedra positively oriented":
            best = st
            break
        M.randomize()
    st = best or M.solution_type()
    vol = M.volume()
    try:
        ident = [str(x) for x in M.identify()]
    except Exception:  # noqa: BLE001
        ident = []
    return st, str(vol), ident


def q_to_t(jd):
    out = {}
    for e, c in jd.items():
        if e % 2:
            return None
        out[e // 2] = c
    return out


def mirror(p):
    return {-e: c for e, c in p.items()}


# ---------------------------------------------------------------- main
def main():
    t0 = time.time()
    rows = []
    for n in range(NMIN, NMAX + 1):
        for w in necklaces(n):
            pi = lorenz_permutation(w)
            word = positive_permutation_braid(pi)
            # knot check: pi is a single n-cycle
            k, cyc = 0, 0
            while True:
                k = pi[k]
                cyc += 1
                if k == 0:
                    break
            is_knot = cyc == n
            br = tl_markov_bracket(word, n)
            V = jones_from_bracket(br, len(word))
            st, vol, ident = snappy_data(word)
            ss = None
            if len(word) <= STATESUM_MAX:
                ss = jones_from_bracket(state_sum_bracket(word, n), len(word)) == V
            torus_match = None
            for pp in range(2, n + 1):
                for qq in range(pp + 1, 4 * n):
                    from math import gcd  # noqa: PLC0415
                    if gcd(pp, qq) == 1 and torus_jones(pp, qq) in (V, mirror(V)):
                        torus_match = f"T({pp},{qq})"
                        break
                if torus_match:
                    break
            tr = psl2z_trace(w)
            det = abs(sum(c * (-1) ** (e % 2) for e, c in V.items()))
            rows.append({
                "word": w, "n": n, "braid": word, "crossings": len(word),
                "is_knot": is_knot, "jones_tl": {str(e): c for e, c in sorted(V.items())},
                "P1_statesum_agree": ss, "jones_equals_torus": torus_match,
                "jones_trivial": V == {0: 1},
                "solution_type": st, "volume_snappy": vol, "snappy_identify": ident,
                "hyperbolic": st == "all tetrahedra positively oriented",
                "psl2z_trace": tr,
                "geodesic_length": mp.nstr(2 * mp.acosh(mp.mpf(tr) / 2), 20),
                "determinant": det,
            })
            agree, agree_m = ss, (torus_match or ident)
            print(f"[{time.time()-t0:6.1f}s] n={n} {w:10s} c={len(word):3d} "
                  f"knot={is_knot} P1ss={agree} {st[:12]} vol={vol} id={agree_m}", flush=True)
    out = {"nmin": NMIN, "nmax": NMAX, "statesum_max": STATESUM_MAX, "rows": rows, "elapsed_s": round(time.time() - t0, 1)}
    name = f"lorenz-modular-knots-n{NMIN}-{NMAX}.result.json" if NMIN > 2 else "lorenz-modular-knots.result.json"
    atomic_write_json(HERE / name, out, indent=1)
    print("wrote result", flush=True)


if __name__ == "__main__":
    main()
