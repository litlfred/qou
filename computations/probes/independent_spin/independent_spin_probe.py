"""Backward and forward tests for a spin independent of isospin (see PREREGISTRATION.md).

Exact arithmetic modulo a prime at random q (two draws). A zero is a zero modulo the prime; a
non-zero is a proof. No measured value, no fit.
"""
import itertools
import json
import random
from pathlib import Path

import numpy as np  # float64-ok: exact int64 finite-field (mod P) linear algebra only; no floating-point arrays
from qou_substrate.witness import WitnessBuilder

P = 134217689  # prime below 2^27: sums of 144 products stay below 2^63
inv = lambda a: pow(int(a) % P, P - 2, P)


def rank(M):
    M = np.array(M, dtype=np.int64) % P
    r, (rows, cols) = 0, M.shape
    for c in range(cols):
        nz = np.nonzero(M[r:, c])[0]
        if len(nz) == 0:
            continue
        p = r + nz[0]
        if p != r:
            M[[r, p]] = M[[p, r]]
        M[r] = M[r] * inv(M[r, c]) % P
        rest = np.nonzero(M[:, c])[0]
        rest = rest[rest > r]
        M[rest] = (M[rest] - M[rest, c][:, None] * M[r] % P) % P
        r += 1
        if r == rows:
            break
    return r


def hecke(n, q):
    """Crossing on R^n (eigenvalues q, -1/q): e_i e_j -> e_j e_i + (i<j) h e_i e_j."""
    h = (q - inv(q)) % P
    S = np.zeros((n * n, n * n), dtype=np.int64)
    for i in range(n):
        for j in range(n):
            if i == j:
                S[i * n + i, i * n + i] = q
            else:
                S[j * n + i, i * n + j] = 1
                if i < j:
                    S[i * n + j, i * n + j] = h
    Si = (S - h * np.eye(n * n, dtype=np.int64)) % P
    assert ((S @ Si % P) == np.eye(n * n, dtype=np.int64)).all()
    return S, Si


def pair_op(factors, dims):
    """Tensor product of crossings on (X1 X2 ..)(X1 X2 ..), as a matrix on (prod dims)^2."""
    N = int(np.prod(dims))
    idx = list(itertools.product(*map(range, dims)))
    pos = {t: k for k, t in enumerate(idx)}
    M = np.zeros((N * N, N * N), dtype=np.int64)
    for a in idx:
        for b in idx:
            terms = [((), (), 1)]
            for f, d, x, y in zip(factors, dims, a, b):
                col = f[:, x * d + y]
                terms = [(l + (k // d,), r + (k % d,), c * int(col[k]) % P)
                         for l, r, c in terms for k in np.nonzero(col)[0]]
            for l, r, c in terms:
                M[pos[l] * N + pos[r], pos[a] * N + pos[b]] += c
    return M % P, idx


def on_strands(R, N, n, i):
    return np.kron(np.kron(np.eye(N**i, dtype=np.int64), R), np.eye(N**(n - i - 2), dtype=np.int64))


def quotient_by_weight(rel, idx, weight, n):
    """Dimension of (degree n words)/(rel inserted anywhere), per weight. rel: columns on pairs."""
    N = len(idx)
    words = {}
    for w in itertools.product(range(N), repeat=n):
        k = tuple(map(sum, zip(*(weight(idx[s]) for s in w))))
        words.setdefault(k, []).append(w)
    cols = [{(k // N, k % N): int(c[k]) for k in np.nonzero(c)[0]} for c in rel.T if c.any()]
    byw = {}
    for c in cols:
        k0 = next(iter(c))
        byw.setdefault(tuple(map(sum, zip(weight(idx[k0[0]]), weight(idx[k0[1]])))), []).append(c)
    out = {}
    for k, ws in words.items():
        pos = {w: i for i, w in enumerate(ws)}
        rows = []
        for i in range(n - 1):
            for rest in itertools.product(range(N), repeat=n - 2):
                used = tuple(map(sum, zip(*(weight(idx[s]) for s in rest)))) if rest else (0,) * len(k)
                for c in byw.get(tuple(a - b for a, b in zip(k, used)), []):
                    v = np.zeros(len(ws), dtype=np.int64)
                    for (x, y), a in c.items():
                        v[pos[rest[:i] + (x, y) + rest[i:]]] = a
                    rows.append(v)
        out[k] = len(ws) - (rank(np.array(rows)) if rows else 0)
    return out


def multiplets(dims):
    """(2T,2J) multiplicities from weight dimensions indexed by (2T3,2J3)."""
    g = lambda a, b: dims.get((a, b), 0)
    top = max([abs(a) for k in dims for a in k] + [0])
    m = {(a, b): g(a, b) - g(a + 2, b) - g(a, b + 2) + g(a + 2, b + 2)
         for a in range(top + 1) for b in range(top + 1)}
    return {f"{a}/2,{b}/2": v for (a, b), v in m.items() if v}


def main():
    out = {"prime": P, "runs": []}
    # A1, A2: symmetric part of (V x S)^3 at q = 1: S_lambda(V) x S_lambda(S), by Weyl's formula
    out["A1_A2"] = {k: {"isospin 3/2 x states": k * (k + 1) * (k + 2) // 6,
                        "isospin 1/2 x states": k * (k * k - 1) // 3} for k in (1, 2, 3, 4)}
    for seed in (1, 2):
        q = random.Random(seed).randrange(3, P - 3)
        run = {"q": q}
        S, Si = hecke(2, q)
        I4 = np.eye(4, dtype=np.int64)
        flip = hecke(2, 1)[0]
        # A3: triples fixed (or fixed up to sign) by both exchanges
        for name, s in (("identity", I4), ("flip", flip), ("same", S), ("inverse", Si)):
            M, idx = pair_op((S, s), (2, 2))
            for sign in (1, -1):
                E = np.vstack([on_strands(M, 4, 3, i) - sign * np.eye(64, dtype=np.int64) for i in (0, 1)])
                run[f"A3 {name} {'+' if sign == 1 else '-'}"] = 64 - rank(E)
        # A5, B3: symmetric and exterior algebras for the exchange sigma x sigma^-1
        M, idx = pair_op((S, Si), (2, 2))
        I16 = np.eye(16, dtype=np.int64)
        wt = lambda t: (1 - 2 * t[0], 1 - 2 * t[1])
        sym_rel = (M - I16) % P                       # kill everything but eigenvalue 1
        q2, qi2 = q * q % P, inv(q * q)
        ext_rel = ((M + q2 * I16) % P) @ ((M + qi2 * I16) % P) % P  # keep eigenvalues -q^2, -q^-2
        run["B3 symmetric"] = {n: multiplets(quotient_by_weight(sym_rel, idx, wt, n)) for n in (1, 2, 3, 4)}
        run["A5 exterior"] = {n: multiplets(quotient_by_weight(ext_rel, idx, wt, n)) for n in (1, 2, 3, 4, 5)}
        # strand exclusion with colour: W x V x V*, odd channels kept; colour-neutral triples
        T, Ti = hecke(3, q)
        for cname, c in (("colour like isospin", T), ("colour like spin", Ti)):
            M3, id3 = pair_op((c, S, Si), (3, 2, 2))
            e = (q, -inv(q)); ei = (inv(q), -q)
            lam = {}
            for a in (0, 1):
                for b in (0, 1):
                    for d in (0, 1):
                        v = (e if c is T else ei)[a] * e[b] * ei[d] % P
                        lam.setdefault((a + b + d) % 2, set()).add(v)
            assert not lam[0] & lam[1]
            R = np.eye(144, dtype=np.int64)
            for v in lam[1]:
                R = R @ ((M3 - v * np.eye(144, dtype=np.int64)) % P) % P
            w3 = lambda t: (int(t[0] == 0), int(t[0] == 1), int(t[0] == 2), 1 - 2 * t[1], 1 - 2 * t[2])
            d2 = quotient_by_weight(R, id3, w3, 2)
            d3 = quotient_by_weight(R, id3, w3, 3)
            neutral = {k[3:]: v for k, v in d3.items() if k[:3] == (1, 1, 1)}
            octet = {k[3:]: v for k, v in d3.items() if k[:3] == (2, 1, 0)}
            decup = {k[3:]: v for k, v in d3.items() if k[:3] == (3, 0, 0)}
            sing = {k: neutral[k] - 2 * octet.get(k, 0) + decup.get(k, 0) for k in neutral}
            run[f"exclusion, {cname}"] = {"degree 2": sum(d2.values()), "classical 2": 66,
                                          "degree 3": sum(d3.values()), "classical 3": 220,
                                          "colour singlets": multiplets(sing)}
        out["runs"].append(run)
    runs = [{k: v for k, v in r.items() if k != "q"} for r in out["runs"]]
    w = WitnessBuilder("independent-spin", output_dir=Path(__file__).parent)
    w.add_data("results", out)
    assert runs[0] == runs[1], "the two random values of q disagree"
    for i, r in enumerate(runs, 1):
        w.add_assertion(f"triples fixed by the inverse exchange, draw {i}", str(r["A3 inverse +"]), "20")
        w.add_assertion(f"rank-one factor fixes nothing, draw {i}", str(r["A3 identity +"]), "0")
        w.add_assertion(f"five nucleons in one level, draw {i}", str(sum(r["A5 exterior"][5].values())), "0")
    w.save(extra={
        "q0Anchor": "independent",
        "q0AnchorReason": "q is random modulo a prime; no physical value is read"})
    print(json.dumps(out, indent=1))


if __name__ == "__main__":
    main()
