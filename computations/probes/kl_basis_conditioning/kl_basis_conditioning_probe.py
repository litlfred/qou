#!/usr/bin/env python3
# polynomial_q_not_applicable: precision-engineering probe. It measures how many
#   decimal digits braid-word evaluation loses in two bases of H_n(q); ground
#   truth is exact Fraction arithmetic, the working precisions are mpmath.
"""
kl_basis_conditioning_probe.py — does the Kazhdan–Lusztig C′ basis lose fewer
digits than the T basis when braid words are evaluated in H_n(q) at real q > 1?

Bean qou-3y4s, issue #10379. Preregistered in PREREGISTRATION.md beside this
file (commit cfb400ab051, pushed before the first run). No result, formula or
paper block depends on the outcome; no measured value enters anything.

Conventions (as preregistered):
  * H_n(q), quadratic relation T_s^2 = (q-1) T_s + q, q = v^2.
  * sigma_i = T_i,  sigma_i^{-1} = q^{-1} T_i - (1 - q^{-1}).
  * C'_w = v^{-l(w)} sum_{y <= w} P_{y,w}(q) T_y  (Kazhdan–Lusztig 1979), so
    C'_s = v^{-1}(T_s + 1), sigma_i = v C'_i - 1, sigma_i^{-1} = v^{-1} C'_i - 1.
  * v = the 40-digit truncation of sqrt(q0), q0 the muon pin read from
    computations/q-pinning-50-digit.witness.json, held as an exact Fraction.
Output: probe.out.txt beside this file.
"""
from __future__ import annotations

import itertools
import json
import sys
from fractions import Fraction
from pathlib import Path

import mpmath as mp

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]


# ---------------------------------------------------------------- S_n combinatorics
def perms(n):
    return list(itertools.permutations(range(n)))


def length(w):
    return sum(1 for i in range(len(w)) for j in range(i + 1, len(w)) if w[i] > w[j])


def left_s(i, w):
    """s_i o w: swap the VALUES i and i+1 in one-line notation."""
    return tuple(i + 1 if x == i else i if x == i + 1 else x for x in w)


def right_s(w, i):
    """w o s_i: swap the POSITIONS i and i+1."""
    w = list(w)
    w[i], w[i + 1] = w[i + 1], w[i]
    return tuple(w)


def bruhat_le(x, w):
    """Tableau criterion for S_n."""
    n = len(w)
    for k in range(1, n):
        a, b = sorted(x[:k]), sorted(w[:k])
        if any(a[j] > b[j] for j in range(k)):
            return False
    return True


# ---------------------------------------------------------------- KL polynomials
# Polynomials in q with integer coefficients: dict degree -> int.
def padd(a, b, c=1):
    r = dict(a)
    for d, x in b.items():
        r[d] = r.get(d, 0) + c * x
        if r[d] == 0:
            del r[d]
    return r


def pshift(a, k):
    return {d + k: x for d, x in a.items()}


def kl_polynomials(n):
    W = sorted(perms(n), key=length)
    L = {w: length(w) for w in W}
    P = {}
    mu = {}
    for w in W:
        if L[w] == 0:
            P[(w, w)] = {0: 1}
            continue
        # s with s w < w (left descent)
        s = next(i for i in range(n - 1) if L[left_s(i, w)] < L[w])
        u = left_s(s, w)
        for x in W:
            if not bruhat_le(x, w):
                continue
            sx = left_s(s, x)
            c = 1 if L[sx] < L[x] else 0
            r = {}
            if bruhat_le(sx, u):
                r = padd(r, pshift(P.get((sx, u), {}), 1 - c))
            if bruhat_le(x, u):
                r = padd(r, pshift(P.get((x, u), {}), c))
            for z in W:
                m = mu.get((z, u), 0)
                if m and L[left_s(s, z)] < L[z] and bruhat_le(x, z):
                    k = (L[w] - L[z])
                    assert k % 2 == 0
                    r = padd(r, pshift(P.get((x, z), {}), k // 2), -m)
            P[(x, w)] = r
        for z in W:
            if z != w and bruhat_le(z, w) and (L[w] - L[z]) % 2 == 1:
                d = (L[w] - L[z] - 1) // 2
                m = P[(z, w)].get(d, 0)
                if m:
                    mu[(z, w)] = m
    return W, L, P, mu


# ---------------------------------------------------------------- exact linear algebra
def mat_inv(M):
    n = len(M)
    A = [row[:] + [Fraction(int(i == j)) for j in range(n)] for i, row in enumerate(M)]
    for c in range(n):
        p = next(r for r in range(c, n) if A[r][c] != 0)
        A[c], A[p] = A[p], A[c]
        piv = A[c][c]
        A[c] = [x / piv for x in A[c]]
        for r in range(n):
            if r != c and A[r][c] != 0:
                f = A[r][c]
                A[r] = [a - f * b for a, b in zip(A[r], A[c])]
    return [row[n:] for row in A]


def mat_mul(A, B):
    return [[sum(A[i][k] * B[k][j] for k in range(len(B))) for j in range(len(B[0]))]
            for i in range(len(A))]


# ---------------------------------------------------------------- the algebra
def build(n, v):
    q = v * v
    W, L, P, mu = kl_polynomials(n)
    idx = {w: k for k, w in enumerate(W)}
    N = len(W)
    # T-basis left multiplication by T_s (column j = T_s T_{W[j]}).
    LT = []
    for s in range(n - 1):
        M = [[Fraction(0)] * N for _ in range(N)]
        for w in W:
            sw = left_s(s, w)
            if L[sw] > L[w]:
                M[idx[sw]][idx[w]] += 1
            else:
                M[idx[w]][idx[w]] += q - 1
                M[idx[sw]][idx[w]] += q
        LT.append(M)
    # C'_w in T coordinates (columns), C'_w = v^{-l(w)} sum P_{y,w}(q) T_y.
    C = [[Fraction(0)] * N for _ in range(N)]
    for w in W:
        for y in W:
            p = P.get((y, w))
            if p:
                C[idx[y]][idx[w]] = sum(Fraction(c) * q ** d for d, c in p.items()) / v ** L[w]
    Cinv = mat_inv(C)
    # C'-basis left multiplication by C'_s = v^{-1}(T_s + 1).
    LC = []
    for s in range(n - 1):
        Ts1 = [[LT[s][i][j] + (1 if i == j else 0) for j in range(N)] for i in range(N)]
        Cs = [[x / v for x in row] for row in Ts1]
        LC.append(mat_mul(Cinv, mat_mul(Cs, C)))
    return dict(W=W, L=L, mu=mu, idx=idx, N=N, q=q, v=v, LT=LT, LC=LC, C=C)


def apply(M, x):
    return [sum(M[i][j] * x[j] for j in range(len(x)) if x[j] != 0) for i in range(len(M))]


def evaluate(word, basis, A, conv):
    """Left-to-right product of the word, as a coefficient vector in `basis`.
    `conv` maps an exact Fraction to the working number type."""
    N, q, v = A["N"], A["q"], A["v"]
    x = [conv(Fraction(0))] * N
    x[A["idx"][tuple(range(len(A["W"][0])))]] = conv(Fraction(1))
    if basis == "T":
        Ms = [[[conv(e) for e in row] for row in M] for M in A["LT"]]
        a_pos, b_pos = conv(Fraction(1)), conv(Fraction(0))      # sigma = 1*T_s + 0
        a_neg, b_neg = conv(1 / q), conv(-(1 - 1 / q))           # sigma^-1
    else:
        Ms = [[[conv(e) for e in row] for row in M] for M in A["LC"]]
        a_pos, b_pos = conv(v), conv(Fraction(-1))               # sigma = v C'_s - 1
        a_neg, b_neg = conv(1 / v), conv(Fraction(-1))           # sigma^-1 = v^-1 C'_s - 1
    for (i, sign) in reversed(word):
        y = apply(Ms[i], x)
        a, b = (a_pos, b_pos) if sign > 0 else (a_neg, b_neg)
        x = [a * yy + b * xx for yy, xx in zip(y, x)]
    return x


def word(spec):
    """'0 -1 0' style: index with sign; '-1' means sigma_1^{-1}; '+0' sigma_0."""
    out = []
    for tok in spec.split():
        sgn = -1 if tok.startswith("-") else 1
        out.append((int(tok.lstrip("+-")), sgn))
    return out


WORDS = [
    (3, "Borromean (s0 s1^-1)^3", word("0 -1 0 -1 0 -1")),
    (3, "s0 s1 s0", word("0 1 0")),
    (3, "(s0 s1)^6", word("0 1 " * 6)),
    (4, "(s0 s1 s2)^4", word("0 1 2 " * 4)),
    (4, "(s0 s1^-1 s2)^4", word("0 -1 2 " * 4)),
    (4, "(s0^-1 s1 s2^-1)^4", word("-0 1 -2 " * 4)),
]
POSITIVE = {"s0 s1 s0", "(s0 s1)^6", "(s0 s1 s2)^4"}


def main() -> int:
    wit = json.loads((ROOT / "computations" / "q-pinning-50-digit.witness.json").read_text())
    q0_str = (wit.get("derived_50_digit") or {}).get("q")
    if q0_str is None:
        raise SystemExit("could not read the muon pin from q-pinning-50-digit.witness.json")
    mp.mp.dps = 60
    v_str = mp.nstr(mp.sqrt(mp.mpf(q0_str)), 40, strip_zeros=False)
    v = Fraction(v_str)
    lines = [f"q0 (muon pin) = {q0_str[:42]}", f"v = sqrt(q0), 40 digits = {v_str}", ""]
    ok = {}

    algebras = {n: build(n, v) for n in (3, 4)}
    # P1, P2: structure-constant signs.
    for n, A in algebras.items():
        negT = sum(1 for M in A["LT"] for row in M for e in row if e < 0)
        negC = sum(1 for M in A["LC"] for row in M for e in row if e < 0)
        mus = sorted(set(A["mu"].values()))
        lines.append(f"H_{n}: T-basis negative structure constants = {negT}; "
                     f"C'-basis negative = {negC}; mu values = {mus}")
        ok.setdefault("P1", True)
        ok["P1"] &= negT == 0
        ok.setdefault("P2", True)
        ok["P2"] &= negC == 0
    lines.append("")

    # Exact runs, consistency check between bases.
    exact = {}
    for n, name, w in WORDS:
        A = algebras[n]
        xt = evaluate(w, "T", A, lambda f: f)
        xc = evaluate(w, "C", A, lambda f: f)
        assert apply(A["C"], xc) == xt, f"bases disagree on {name}"
        exact[name] = (xt, xc)
    lines.append("exact T-basis and C'-basis results agree on every word (C'->T change of basis)")
    lines.append("")

    def rel_err(num, ex):
        scale = max(abs(mp.mpf(e.numerator) / e.denominator) for e in ex)
        return max(abs(a - mp.mpf(e.numerator) / e.denominator) for a, e in zip(num, ex)) / scale

    def neg_terms(ex):
        return sum(1 for e in ex if e < 0)

    lines.append(f"{'word':<24}{'P':>4}{'lost T':>9}{'lost C':>9}   neg coeffs T/C in result")
    p3, p4, p5 = True, True, True
    for P in (15, 30):
        for n, name, w in WORDS:
            A = algebras[n]
            mp.mp.dps = P
            conv = lambda f: mp.mpf(f.numerator) / f.denominator
            xt = evaluate(w, "T", A, conv)
            xc = evaluate(w, "C", A, conv)
            mp.mp.dps = 80
            et, ec = rel_err(xt, exact[name][0]), rel_err(xc, exact[name][1])
            lt = P + (mp.log10(et) if et > 0 else -P)
            lc = P + (mp.log10(ec) if ec > 0 else -P)
            lt, lc = max(lt, mp.mpf(0)), max(lc, mp.mpf(0))
            lines.append(f"{name:<24}{P:>4}{mp.nstr(lt, 3):>9}{mp.nstr(lc, 3):>9}   "
                         f"{neg_terms(exact[name][0])}/{neg_terms(exact[name][1])}")
            if name in POSITIVE:
                p3 &= bool(lt <= 1 and lc >= lt)
            else:
                p4 &= bool(lc >= lt - 1)
            p5 &= bool(lt <= 3 and lc <= 3)
    ok["P3"], ok["P4"], ok["P5"] = p3, p4, p5
    lines.append("")
    for k in ("P1", "P2", "P3", "P4", "P5"):
        lines.append(f"{k}: {'HOLDS' if ok[k] else 'FAILS'}")
    out = "\n".join(lines) + "\n"
    (HERE / "probe.out.txt").write_text(out)
    print(out)
    return 0


if __name__ == "__main__":
    sys.exit(main())
