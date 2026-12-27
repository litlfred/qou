#!/usr/bin/env python3
"""The γγ ladder read in the flavour weight sectors of one and two nucleons.

Preregistration (committed before this file existed; no amendments):
docs/audits/2026-12-19-qou-4f8t-flavour-sector-tower-preregistration.md
Results: docs/audits/2026-12-19-qou-4f8t-flavour-sector-tower-results.md
Bean qou-4f8t.

Measured quantity, for a word W on n strands and a level m <= n:

    S_mu(W, m) = Tr_{M^mu}( K^{(x)m} E_{n->m}(W) ),

with M^mu the weight space of V^{(x)m} with mu = (number of u, number of d),
K = q^-1 on u and q on d, and E_{n->m} the Markov conditional expectation at
convention D. Two independent computations:

* R-matrix: exact Laurent polynomials in q. E_{n->m} is the partial quantum
  trace over the closed strands divided by [2]^(n-m), so S_mu(W, m) needs only
  the diagonal of W on V^{(x)n}.
* Hecke algebra (H2 check, one-nucleon words): W and E_{n->m}(W) in the basis
  T_w over Q at a rational q, characters chi_lambda from Young's seminormal
  form, and the Kostka formula  w_mu * sum_lambda K_{lambda mu} chi_lambda.

No measured value enters and nothing is ranked or selected.
"""
from __future__ import annotations

import hashlib
import json
import sys
from fractions import Fraction
from functools import lru_cache
from itertools import product
from pathlib import Path

import mpmath as mp
from flint import fmpz_poly

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path.insert(0, str(ROOT / "computations"))
import _path_bridge  # noqa: F401, E402
from q_parameter import Q_50_DIGIT_STR  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)

FROZEN = ROOT / "computations/probes/gg_six_strand/six-strand-neutral-selection.witness.json"
FROZEN_SHA = "4d7df2f5d5df"
Q_POINTS = [Fraction(11, 10), Fraction(23, 20)]
DPS = 80

X = fmpz_poly([0, 1])
ONE = fmpz_poly([1])
D_LETTER, U_LETTER = 0, 1  # K = q on d, q^-1 on u


# ------------------------------------------------------------- Laurent in q
class L:
    """p(q) * q^lo with p an integer polynomial."""

    __slots__ = ("lo", "p")

    def __init__(self, p=ONE, lo=0):
        self.p, self.lo = p, lo

    def __add__(self, o):
        if not self.p:
            return o
        if not o.p:
            return self
        lo = min(self.lo, o.lo)
        return L(self.p * X ** (self.lo - lo) + o.p * X ** (o.lo - lo), lo)

    def __mul__(self, o):
        return L(self.p * o.p, self.lo + o.lo)

    def __neg__(self):
        return L(-self.p, self.lo)

    def __sub__(self, o):
        return self + (-o)

    def __bool__(self):
        return bool(self.p)

    def coeffs(self):
        c = [int(a) for a in self.p.coeffs()]
        lo = self.lo
        while c and c[0] == 0:
            c.pop(0)
            lo += 1
        return (lo if c else 0), c

    def at(self, q):
        acc = 0 * q
        for a in reversed([int(a) for a in self.p.coeffs()]):
            acc = acc * q + a
        return acc * q**self.lo

    def order_at_one(self):
        """Order of vanishing at q = 1 (None for the zero element)."""
        if not self.p:
            return None
        p, k = self.p, 0
        while p(1) == 0:
            p, k = p // fmpz_poly([-1, 1]), k + 1
        return k

    def __str__(self):
        lo, c = self.coeffs()
        return f"{lo}:" + ",".join(map(str, c))


ZERO = L(fmpz_poly([]))
Q1, QI = L(ONE, 1), L(ONE, -1)
H = Q1 - QI
TWO = Q1 + QI


def lpow(x, k):
    out = L()
    for _ in range(k):
        out = out * x
    return out


# ------------------------------------------------------- R-matrix on V^(x)n
def letter_on(vec, i, sign):
    """sigma_i^{sign} on a vector {basis tuple: L}. On letters (a, b):
    aa -> q aa;  (0,1) -> (1,0);  (1,0) -> (0,1) + h (1,0)."""
    out = {}

    def add(x, c):
        s = out.get(x, ZERO) + c
        if s:
            out[x] = s
        else:
            out.pop(x, None)

    for x, c in vec.items():
        a, b = x[i], x[i + 1]
        if a == b:
            add(x, c * (Q1 if sign > 0 else QI))
            continue
        y = x[:i] + (b, a) + x[i + 2:]
        add(y, c)
        # sigma^-1 = sigma - h
        if sign > 0 and a > b:
            add(x, c * H)
        elif sign < 0 and a < b:
            add(x, -(c * H))
    return out


def word_columns(word, n):
    """{x: W x} for all basis tuples x."""
    cols = {}
    for x in product((0, 1), repeat=n):
        v = {x: L()}
        for i, s in reversed(word):
            v = letter_on(v, i, s)
        cols[x] = v
    return cols


def k_weight(x):
    return L(ONE, sum(1 if a == D_LETTER else -1 for a in x))


def sectors(diag, n, levels):
    """{(m, (nu, nd)): numerator of S_mu(W, m)}; the denominator is [2]^(n-m)."""
    out = {}
    for x, c in diag.items():
        c = c * k_weight(x)
        for m in levels:
            nu = sum(1 for a in x[:m] if a == U_LETTER)
            key = (m, (nu, m - nu))
            out[key] = out.get(key, ZERO) + c
    for m in levels:
        for nu in range(m + 1):
            out.setdefault((m, (nu, m - nu)), ZERO)
    return out


# ----------------------------------------------- Hecke algebra over Q at q
class Hecke:
    """T_w basis with (T - q)(T + q^-1) = 0, z = q^3/(q^2 + 1)."""

    def __init__(self, q: Fraction):
        self.q, self.h, self.z = q, q - 1 / q, q**3 / (q**2 + 1)

    def right(self, elt, i, sign=1):
        """elt * T_i^{sign}. A permutation is a tuple w; T_w T_i has w∘s_i."""
        out = {}
        for w, c in elt.items():
            up = w[i] < w[i + 1]
            ws = w[:i] + (w[i + 1], w[i]) + w[i + 2:]
            out[ws] = out.get(ws, 0) + c
            if sign > 0 and not up:
                out[w] = out.get(w, 0) + c * self.h
            elif sign < 0 and up:
                out[w] = out.get(w, 0) - c * self.h
        return {w: c for w, c in out.items() if c}

    def left(self, elt, i):
        """T_i * elt."""
        out = {}
        for w, c in elt.items():
            pi, pj = w.index(i), w.index(i + 1)
            sw = tuple(i + 1 if a == i else i if a == i + 1 else a for a in w)
            out[sw] = out.get(sw, 0) + c
            if pi > pj:
                out[w] = out.get(w, 0) + c * self.h
        return {w: c for w, c in out.items() if c}

    def expect(self, elt, n):
        """E_{n->n-1}: identity on H_{n-1}, and a T_{n-2} b -> z a b."""
        out = {}
        for w, c in elt.items():
            k = w.index(n - 1)
            if k == n - 1:
                add = {w[:-1]: c}
            else:
                # w = u s_{n-2} s_{n-3} ... s_k with u in S_{n-1}, lengths add
                u = w[:k] + w[k + 1:]
                add = {u: c * self.z}
                for i in range(n - 3, k - 1, -1):
                    add = self.right(add, i)
            for v, a in add.items():
                out[v] = out.get(v, 0) + a
        return {w: c for w, c in out.items() if c}

    def word(self, word, n):
        elt = {tuple(range(n)): Fraction(1)}
        for i, s in word:
            elt = self.right(elt, i, s)
        return elt


def tableaux(shape):
    n = sum(shape)
    res = []

    def go(rows, k):
        if k == n:
            res.append(tuple(tuple(r) for r in rows))
            return
        for r in range(len(shape)):
            if len(rows[r]) < shape[r] and (r == 0 or len(rows[r - 1]) > len(rows[r])):
                rows[r].append(k)
                go(rows, k + 1)
                rows[r].pop()

    go([[] for _ in shape], 0)
    return res


@lru_cache(maxsize=None)
def characters(q: Fraction, m: int):
    """{lambda: {w: chi_lambda(T_w)}} for two-row lambda |- m (Young's form)."""
    out = {}
    for b in range(m // 2 + 1):
        lam = (m - b, b) if b else (m,)
        tabs = tableaux(lam)
        idx = {t: k for k, t in enumerate(tabs)}

        def content(t, k):
            for r, row in enumerate(t):
                if k in row:
                    return row.index(k) - r
            raise KeyError(k)

        gens = []
        for i in range(m - 1):
            g = {}
            for t, k in idx.items():
                d = content(t, i + 1) - content(t, i)
                # diagonal entry q^d / [d] solves the quadratic relation
                br = (q**d - q**(-d)) / (q - 1 / q)
                a = q**d / br
                g[(k, k)] = a
                sw = tuple(tuple(sorted(i + 1 if x == i else i if x == i + 1 else x
                                        for x in row)) for row in t)
                if sw != t and sw in idx:
                    # a_t + a_sw = q - 1/q; off-diagonals multiply to -(det)
                    prod = a * (q - 1 / q - a) + 1
                    g[(k, idx[sw])] = Fraction(1) if d > 0 else prod
            gens.append(g)
        dim = len(tabs)

        def times(M, g):
            R = [[Fraction(0)] * dim for _ in range(dim)]
            for (r, c), v in g.items():
                for a in range(dim):
                    if M[a][r]:
                        R[a][c] += M[a][r] * v
            return R

        ident = tuple(range(m))
        mats = {ident: [[Fraction(int(i == j)) for j in range(dim)] for i in range(dim)]}
        frontier = [ident]
        while frontier:
            nxt = []
            for w in frontier:
                for i in range(m - 1):
                    if w[i] < w[i + 1]:
                        ws = w[:i] + (w[i + 1], w[i]) + w[i + 2:]
                        if ws not in mats:
                            mats[ws] = times(mats[w], gens[i])
                            nxt.append(ws)
            frontier = nxt
        out[lam] = {w: sum(M[i][i] for i in range(dim)) for w, M in mats.items()}
    return out


def kostka(lam, mu):
    """Two-row lambda, two-part mu: 1 when lambda dominates mu."""
    return 1 if lam[0] >= max(mu) else 0


# ------------------------------------------------------------------- driver
@mp.workdps(DPS + 20)
def main() -> int:
    q0 = mp.mpf(Q_50_DIGIT_STR)
    raw = FROZEN.read_bytes()
    if hashlib.sha256(raw).hexdigest()[:12] != FROZEN_SHA:
        raise SystemExit("frozen input witness changed; the preregistration names its hash")
    rows = json.loads(raw)["rows"]
    survivors = [r for r in rows
                 if r["reading3_q0"] and r["reading3_11/10"] and r["reading3_23/20"]]

    points = [("11/10", Q_POINTS[0]), ("23/20", Q_POINTS[1]), ("q0", q0)]
    h1_bad, h1_total = [], {"one": 0, "two": 0}

    def h1(kind, name, table):
        for (m, mu), num in table.items():
            h1_total[kind] += 1
            for label, q in points:
                if num.at(q) < 0:  # [2]^(n-m) > 0
                    h1_bad.append([name, m, list(mu), label, num.at(Fraction(1)) < 0])

    # --- one nucleon: 6 -> 3
    one, h2_total, h2_bad, h3_rows, h3_bad, mirror_bad = {}, 0, [], [], [], []
    for r in survivors:
        word = [tuple(x) for x in r["reduced"]]
        name = "V" + "".join(map(str, r["V_indices"]))
        cols = word_columns(word, 6)
        table = sectors({x: v.get(x, ZERO) for x, v in cols.items()}, 6, range(3, 7))
        one[name] = table
        h1("one", name, table)
        for (m, (nu, nd)), num in table.items():
            # Mirror identity S_(b,a) = q^(2(a-b)) S_(a,b)
            if table[(m, (nd, nu))] - num * L(ONE, 2 * (nu - nd)):
                mirror_bad.append([name, m, nu, nd])
        chi_m3 = {}
        for q in Q_POINTS:
            hk = Hecke(q)
            elt = hk.word(word, 6)
            for m in range(6, 2, -1):
                if m < 6:
                    elt = hk.expect(elt, m + 1)
                chars = characters(q, m)
                chi = {lam: sum((c * t[w] for w, c in elt.items()), Fraction(0))
                       for lam, t in chars.items()}
                if m == 3:
                    chi_m3[q] = chi
                for nu in range(m + 1):
                    mu = (nu, m - nu)
                    rhs = q ** (mu[1] - mu[0]) * sum(
                        kostka(lam, mu) * chi[lam] for lam in chi)
                    lhs = table[(m, mu)].at(q) / (q + 1 / q) ** (6 - m)
                    if q == Q_POINTS[0]:
                        h2_total += 1
                    if lhs != rhs:
                        h2_bad.append([name, m, list(mu), str(q)])
        split3 = table[(3, (2, 1))] - table[(3, (1, 2))]
        for q in Q_POINTS:
            c = chi_m3[q]
            if split3.at(q) / (q + 1 / q) ** 3 != -(q - 1 / q) * (c[(3,)] + c[(2, 1)]):
                h3_bad.append([name, str(q)])
        h3_rows.append({
            "word": name, "m3_p_minus_n": str(split3),
            "m6_pp_minus_pn": str(table[(6, (4, 2))] - table[(6, (3, 3))]),
            "m6_pn_minus_nn": str(table[(6, (3, 3))] - table[(6, (2, 4))]),
            "m6_pp_minus_nn": str(table[(6, (4, 2))] - table[(6, (2, 4))]),
        })

    # --- two nucleons: 12 -> 3
    cube = {i: word_columns([(i, 1), (i + 1, -1)] * 3, 6) for i in range(4)}
    # interface (sigma_5 sigma_6^-1)^3 on strands 5, 6, 7
    joint = word_columns([(0, 1), (1, -1)] * 3, 3)
    two, h4_rows = {}, []
    for a, b in product(range(4), repeat=2):
        A, B = cube[a], cube[b]
        diag, diagj = {}, {}
        for xl in A:
            al = A[xl].get(xl, ZERO)
            if not al:
                continue
            for xr in B:
                diag[xl + xr] = al * B[xr].get(xr, ZERO)
                # (A (x) B) J on the diagonal: A preserves weight, so the
                # letter on strand 5 cannot change.
                acc = ZERO
                for y, c in joint[(xl[5], xr[0], xr[1])].items():
                    if y[0] == xl[5]:
                        acc = acc + B[y[1:] + xr[2:]].get(xr, ZERO) * c
                diagj[xl + xr] = al * acc
        for tag, dg in (("", diag), ("+J", diagj)):
            name = f"V{a}^3 V{b}^3(6){tag}"
            two[name] = sectors(dg, 12, range(3, 13))
            h1("two", name, two[name])
        d, j = two[f"V{a}^3 V{b}^3(6)"], two[f"V{a}^3 V{b}^3(6)+J"]
        for mu in ((4, 2), (3, 3), (2, 4)):
            nd = d[(6, mu)]
            diff = j[(6, mu)] - nd
            h4_rows.append({
                "A": a, "B": b, "mu": list(mu),
                "order": (None if not diff else
                          diff.order_at_one() - nd.order_at_one()),
            })

    orders = sorted({str(r["order"]) for r in h4_rows})
    summary = {
        "one_nucleon_words": len(one), "two_nucleon_words": len(two),
        "H1_sector_values": h1_total, "H1_negative": len(h1_bad),
        "H2_compared": h2_total, "H2_mismatch": len(h2_bad),
        "H3_m3_formula_mismatch": len(h3_bad),
        "H3_m3_split_nonzero": sum(not r["m3_p_minus_n"].endswith(":") for r in h3_rows),
        "H3_m6_all_three_nonzero": sum(
            all(not r[k].endswith(":") for k in
                ("m6_pp_minus_pn", "m6_pn_minus_nn", "m6_pp_minus_nn")) for r in h3_rows),
        "mirror_identity_failures": len(mirror_bad),
        "H4_orders_seen": orders, "H4_cases": len(h4_rows),
    }
    print(json.dumps(summary, indent=1, default=_mpf_strict_json_default))

    wb = WitnessBuilder("flavour-sector-tower", engine="python",
                        output_dir=HERE, _script_path=__file__)
    # Only the two consistency checks are assertions; H1, H3, H4 are findings.
    wb.add_assertion("H2: R-matrix and Kostka formula differ nowhere",
                     computed=len(h2_bad), expected=0, tolerance=0)
    wb.add_assertion("H3: m = 3 split equals -h (chi_(3) + chi_(2,1))",
                     computed=len(h3_bad), expected=0, tolerance=0)

    def dump(tables):
        return {w: {f"{m}:{mu[0]},{mu[1]}": str(v) for (m, mu), v in sorted(t.items())}
                for w, t in tables.items()}

    wb.save(extra={
        "q0Anchor": "proton",
        "q0AnchorReason": "H1 signs evaluated at the proton-pinned q0; all entries are "
                          "exact Laurent polynomials in q",
        "q0Value": Q_50_DIGIT_STR,
        "preregistration": "docs/audits/2026-12-19-qou-4f8t-flavour-sector-tower-"
                           "preregistration.md",
        "input_sha256_prefix": FROZEN_SHA,
        "beans": ["qou-4f8t"],
        "encoding": "'m:nu,nd' -> 'lo:c0,c1,...' is the numerator sum c_k q^(lo+k); "
                    "divide by [2]^(n-m), n = 6 (one nucleon) or 12 (two)",
        "summary": summary,
        "H1_negative_rows": h1_bad,
        "H3_rows": h3_rows,
        "H4_rows": h4_rows,
        "S_one_nucleon": dump(one),
        "S_two_nucleon": dump(two),
    })
    return 0


if __name__ == "__main__":
    sys.exit(main())
