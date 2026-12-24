#!/usr/bin/env python3
"""nucleon_blocks.py — split a bond or nucleus word into its two-row and nucleon blocks, with exact invariants.

Bean qou-brng (follow-up to PR #11467). Owner 2026-12-04: "these blocks work like the transfer matrices within the R
matrix and different chains of bases. Make the blocks come out and we can just choose what we need for fast compute
... all of the invariants ... use duality to link those ... make char polys with the rational polynomials and cache
the matrices as needed for compute."

WHAT IS COMPUTED
  A word w in H_N (N = 3A strands, A nucleons on strands 3a, 3a+1, 3a+2) acts on each two-row Specht module S^lambda
  (convention D: only two-row lambda carry weight). Its matrix is taken in Young's RATIONAL seminormal form: the
  Gelfand–Tsetlin (GT) basis of the chain H_1 < H_2 < ... < H_N with entries in Q(q), no square roots. It is a diagonal
  conjugate of the corpus orthogonal form (cf.sigmas), so every diagonal entry, every block trace, every level
  character of reading 3 and every characteristic polynomial is the same as in the corpus; checked in the self-test.

  Level 1, two-row blocks:  w -> (rho_lambda(w))_lambda.
  Level 2, nucleon blocks:  the GT chain passes H_3, H_6, ..., H_3A, so S^lambda splits over the milestone shapes
    G = (lambda^(3), lambda^(6), ..., lambda^(3A) = lambda), and inside G it is the tensor product of A local skew
    modules S^(lambda^(3a+3) / lambda^(3a)) of the a-th nucleon's H_3 (dimension <= 3). Each local module is
    multiplicity-free: p3 (the 1-dim q-symmetric irrep, spin 3/2) and/or p21 (2-dim, spin 1/2). The third H_3 type
    p111 never occurs: a two-row lambda has no vertical 3-strip. A word inside H_3^{(x)A} (every nucleus word, e.g.
    the gamma-gamma prefix x = prod_a (s_{3a} s_{3a+1}^-1)^3) is block diagonal over G with Kronecker-product blocks.
    The local intertwiners (exact in Q(q)) turn each G block into its nucleon types mu = (mu_1, ..., mu_A).

  Duality (Hecke <-> U_q(sl2), Schur–Weyl on (C^2)^{(x)N}): lambda <-> spin j = (lambda_1 - lambda_2)/2, nucleon type
    p3 <-> spin 3/2, p21 <-> spin 1/2. The multiplicity of the nucleon block mu in S^lambda equals the number of
    spin-coupling paths 0 -> j_1 -> ... -> j_A = j with j_a in j_{a-1} (x) s_a (Clebsch–Gordan, U_q side); the block's
    matrix is Kronecker of 3-strand irreps (Hecke side, size 2^{#p21} <= 2^A). So on a nucleus word

        charpoly_lambda(x)(t) = prod_mu charpoly(X_mu)(t) ^ m(lambda; mu),       X_mu = (x)_a rho_{mu_a}(x_a),

    and all power traces p_k(X_mu) = prod_a p_k(rho_{mu_a}(x_a)). Exact in Q(q).

  Bond words (letters crossing a nucleon junction) are not block diagonal in mu. Their diagonal mu-blocks are what a
  trace of x K sees (QOU/Nuclear/ConfinementBlockDecomposition.lean): tr_lambda(x K) = sum_mu tr(X_mu K_mu,mu).

INVARIANTS returned for every block: the characteristic polynomial (so the trace, determinant and every power trace
  p_k by Newton). Exact over Q(q) (sympy DomainMatrix, Berkowitz) or at the proton pin q0 (mpmath, Hessenberg).

Nothing fitted, AME not read, no selection. q0 is read from the committed y-lambda-at-q0 witness.
-- Ref: [leitner2026] bean qou-brng; QOU/Nuclear/ConfinementBlockDecomposition.lean; PR #11467
"""
from __future__ import annotations

import functools
import itertools
import json
from fractions import Fraction
from pathlib import Path

import mpmath as mp
from qou_substrate.precision import set_compute_dps  # noqa: E402
import sympy as sp
from sympy.polys.matrices import DomainMatrix

HERE = Path(__file__).resolve().parent
REPO = HERE.parents[2]
CACHE = HERE / "nucleon-block-cache.json"


# =============================================================================================== fields
class ExactField:
    """Q(q), exact rational functions."""
    name = "exact"

    def __init__(self):
        self.sym = sp.Symbol("q")
        self.K = sp.QQ.frac_field(self.sym)
        self.q = self.K.gens[0]
        self.one, self.zero = self.K.one, self.K.zero

    def num(self, n):
        return self.K.one * n

    def is_zero(self, x):
        return not x

    def charpoly(self, M):
        """Coefficients [1, c_{n-1}, ..., c_0] of det(t - M)."""
        n = len(M)
        if n == 0:
            return [self.one]
        return DomainMatrix([list(r) for r in M], (n, n), self.K).charpoly()

    def show(self, x):
        return str(x.as_expr())


class Q0Field:
    """The proton pin q0 (mpmath), read from the committed witness string."""
    name = "q0"

    def __init__(self, dps=40):
        set_compute_dps(max(mp.mp.dps, dps))
        w = json.loads((REPO / "computations" / "y-lambda-at-q0.witness.json").read_text(encoding="utf-8"))
        assert w["q0Anchor"] == "proton"
        self.q = mp.mpf(w["q0Value"])
        self.one, self.zero = mp.mpf(1), mp.mpf(0)
        self.tol = mp.mpf(10) ** (-(mp.mp.dps - 12))

    def num(self, n):
        return mp.mpf(n)

    def is_zero(self, x):
        return abs(x) < self.tol

    def charpoly(self, M):
        return hessenberg_charpoly(M, self.zero, self.one)

    def show(self, x):
        return mp.nstr(x, 20)


def hessenberg_charpoly(M, zero, one):
    """det(t - M) by Gaussian reduction to upper Hessenberg form, then the Hessenberg recurrence. O(n^3)."""
    n = len(M)
    A = [list(r) for r in M]
    for k in range(n - 2):
        piv = max(range(k + 1, n), key=lambda i: abs(A[i][k]))
        if abs(A[piv][k]) == 0:
            continue
        if piv != k + 1:
            A[k + 1], A[piv] = A[piv], A[k + 1]
            for r in A:
                r[k + 1], r[piv] = r[piv], r[k + 1]
        for i in range(k + 2, n):
            f = A[i][k] / A[k + 1][k]
            if f == 0:
                continue
            Ai, Ak = A[i], A[k + 1]
            for j in range(k, n):
                Ai[j] -= f * Ak[j]
            for r in A:
                r[k + 1] += f * r[i]
    # p_0 = 1, p_m(t) = (t - h_mm) p_{m-1} - sum_{i<m} h_{i m} prod_{i<l<=m} h_{l,l-1} p_{i-1}
    polys = [[one]]                                  # coefficient lists, highest degree first
    for m in range(n):
        prev = polys[-1]
        p = list(prev) + [zero]                      # t * p_{m-1}
        for i, c in enumerate(prev):
            p[i + 1] -= A[m][m] * c
        prod = one
        for i in range(m - 1, -1, -1):
            prod *= A[i + 1][i]
            coef = A[i][m] * prod
            if coef != 0:
                pi = polys[i]
                off = len(p) - len(pi)
                for k, c in enumerate(pi):
                    p[off + k] -= coef * c
        polys.append(p)
    return polys[-1]


def invariants(F, M):
    """charpoly, trace, det and power traces p_1..p_n of a square matrix (list of rows)."""
    cp = F.charpoly(M)
    return invariants_from_charpoly(F, cp)


def invariants_from_charpoly(F, cp):
    n = len(cp) - 1
    e = [F.one] + [(-1) ** k * cp[k] for k in range(1, n + 1)]     # elementary symmetric functions
    p = [F.num(n)]
    for k in range(1, n + 1):                                       # Newton
        s = (-1) ** (k - 1) * k * e[k]
        for i in range(1, k):
            s += (-1) ** (i - 1) * e[i] * p[k - i]
        p.append(s)
    return {"dim": n, "charpoly": cp, "trace": p[1] if n else F.zero, "det": e[n] if n else F.one,
            "power_traces": p[1:]}


def power_sums_to_charpoly(F, p, n):
    """Inverse Newton: p_1..p_n -> [1, c_{n-1}, ..., c_0]."""
    e = [F.one]
    for k in range(1, n + 1):
        s = F.zero
        for i in range(1, k + 1):
            s += (-1) ** (i - 1) * e[k - i] * p[i - 1]
        e.append(s / k)
    return [(-1) ** k * e[k] for k in range(n + 1)]


# =============================================================================================== combinatorics
def two_row(n):
    return [(n - k, k) for k in range(n // 2 + 1)]


@functools.lru_cache(maxsize=None)
def gt_basis(lam):
    """GT basis of S^lambda (lambda two-row): row words r in {0,1}^n (entry e in row r[e]); lexicographic order."""
    n, k = sum(lam), lam[1]
    out = []

    def rec(prefix, n0, n1):
        if len(prefix) == n:
            if n1 == k:
                out.append(tuple(prefix))
            return
        rec(prefix + [0], n0 + 1, n1)
        if n1 + 1 <= n0 and n1 < k:
            rec(prefix + [1], n0, n1 + 1)

    rec([], 0, 0)
    return out


def contents(r, start=(0, 0)):
    """Content col - row of each entry, the rows already holding start = (len row0, len row1) cells."""
    cnt = list(start)
    c = []
    for x in r:
        c.append(cnt[x] - x)
        cnt[x] += 1
    return c


def seminormal_entry(F, rho):
    """a(rho) = h / (1 - q^{-2 rho}), the diagonal of sigma when content(k+1) - content(k) = rho."""
    q = F.q
    return (q - 1 / q) / (1 - q ** (-2 * rho))


def local_generator(F, rows, g, start=(0, 0)):
    """Rational seminormal matrix (list of rows) of sigma_g on the span of the row words `rows` (all valid paths of a
    skew shape, entries numbered from 0 here, cells already filled per `start`). Column T is the image of v_T:
    sigma v_T = a v_T + c_T v_{T'} with T' = T with entries g, g+1 swapped, c_T = 1 if T has g in row 0 and g+1 in
    row 1, else c_T = 1 + a a'. (Diagonal conjugate of the orthogonal form: c_T c_T' = 1 + a a'.)"""
    idx = {r: i for i, r in enumerate(rows)}
    d = len(rows)
    M = [[F.zero] * d for _ in range(d)]
    for i, r in enumerate(rows):
        c = contents(r, start)
        rho = c[g + 1] - c[g]
        a = seminormal_entry(F, rho)
        M[i][i] = a
        if r[g] != r[g + 1]:
            r2 = list(r)
            r2[g], r2[g + 1] = r2[g + 1], r2[g]
            j = idx.get(tuple(r2))
            if j is not None:
                ap = seminormal_entry(F, -rho)
                M[j][i] = F.one if r[g] == 0 else F.one + a * ap
    return M


def valid_skew_words(start, end):
    """All 3-letter row words taking two-row shape `start` to `end` and staying a partition."""
    out = []
    for w in itertools.product((0, 1), repeat=3):
        n0, n1 = start
        ok = True
        for x in w:
            if x == 0:
                n0 += 1
            else:
                n1 += 1
                if n1 > n0:
                    ok = False
                    break
        if ok and (n0, n1) == tuple(end):
            out.append(w)
    return out


def milestones(r, A):
    """(lambda^(3), lambda^(6), ..., lambda^(3A)) of a GT row word."""
    out = []
    for a in range(1, A + 1):
        s = r[:3 * a]
        out.append((s.count(0), s.count(1)))
    return tuple(out)


# =============================================================================================== matrix helpers
def mat_mul(F, X, Y):
    n, m, p = len(X), len(Y), len(Y[0]) if Y else 0
    out = [[F.zero] * p for _ in range(n)]
    for i in range(n):
        Xi, Oi = X[i], out[i]
        for k in range(m):
            x = Xi[k]
            if x == 0:
                continue
            Yk = Y[k]
            for j in range(p):
                if Yk[j] != 0:
                    Oi[j] += x * Yk[j]
    return out


def eye(F, n):
    return [[F.one if i == j else F.zero for j in range(n)] for i in range(n)]


def kron(F, X, Y):
    n, m = len(X), len(Y)
    out = [[F.zero] * (n * m) for _ in range(n * m)]
    for i in range(n):
        for j in range(n):
            x = X[i][j]
            if x == 0:
                continue
            for k in range(m):
                for l in range(m):
                    if Y[k][l] != 0:
                        out[i * m + k][j * m + l] = x * Y[k][l]
    return out


def mat_inv(F, M):
    """Gauss–Jordan inverse (small matrices only: local intertwiners, d <= 3)."""
    n = len(M)
    A = [list(M[i]) + [F.one if i == j else F.zero for j in range(n)] for i in range(n)]
    for c in range(n):
        piv = next(i for i in range(c, n) if not F.is_zero(A[i][c]))
        A[c], A[piv] = A[piv], A[c]
        inv = 1 / A[c][c]
        A[c] = [x * inv for x in A[c]]
        for i in range(n):
            if i != c and not F.is_zero(A[i][c]):
                f = A[i][c]
                A[i] = [x - f * y for x, y in zip(A[i], A[c])]
    return [r[n:] for r in A]


def word_matrix(F, rows, word, start=(0, 0), gen_cache=None):
    """Matrix of a corpus word [(c, d, g)] (letter c*sigma_g + d; sigma^-1 = sigma - h) on span(rows), product left
    to right (the corpus convention M = S_1 S_2 ... S_L)."""
    d = len(rows)
    M = eye(F, d)
    for c, dd, g in word:
        key = g
        S = gen_cache.get(key) if gen_cache is not None else None
        if S is None:
            S = local_generator(F, rows, g, start)
            if gen_cache is not None:
                gen_cache[key] = S
        L = [[c * S[i][j] + (dd if i == j else F.zero) for j in range(d)] for i in range(d)]
        M = mat_mul(F, M, L)
    return M


def letters(F, word):
    """[(gen, inverse?)] -> corpus letters (c, d, g) over F: sigma^-1 = sigma - h."""
    h = F.q - 1 / F.q
    return [(F.one, -h if inv else F.zero, g) for (g, inv) in word]


# =============================================================================================== nucleon irreps
NUCLEON_TYPES = {"p3": (3,), "p21": (2, 1)}       # p111 = (1,1,1) never meets a two-row lambda
SPIN = {"p3": Fraction(3, 2), "p21": Fraction(1, 2)}


@functools.lru_cache(maxsize=None)
def nucleon_irrep_rows(t):
    lam = NUCLEON_TYPES[t]
    return gt_basis(lam + (0,) * (2 - len(lam)))


def nucleon_irrep(F, t, g):
    """Rational seminormal rho_t(sigma_g), g in {0, 1}, of the 3-strand irrep t."""
    return local_generator(F, nucleon_irrep_rows(t), g)


def central_twist(F, M0, M1):
    """Full twist Delta^2 = (s0 s1 s0)^2 of H_3 on a module given by M0, M1: central, a scalar per irrep."""
    D = mat_mul(F, mat_mul(F, M0, M1), M0)
    return mat_mul(F, D, D)


@functools.lru_cache(maxsize=None)
def _twist_scalar(Fname, t):
    F = FIELDS[Fname]
    T = central_twist(F, nucleon_irrep(F, t, 0), nucleon_irrep(F, t, 1))
    return T[0][0]


# =============================================================================================== local skew modules
class LocalModule:
    """The a-th nucleon's H_3 on the skew module S^(end/start): GT rows, generator matrices, and the exact
    intertwiner P with P^-1 L_g P = (+)_t rho_t(sigma_g) over the nucleon types t present (p3 first, then p21)."""

    def __init__(self, F, start, end):
        self.F, self.start, self.end = F, tuple(start), tuple(end)
        self.rows = valid_skew_words(start, end)
        self.L = [local_generator(F, self.rows, g, start) for g in (0, 1)]
        self.types, self.P = self._decompose()
        self.Pinv = mat_inv(F, self.P)
        self._check()

    def _decompose(self):
        F, d = self.F, len(self.rows)
        Z = central_twist(F, *self.L)
        z = {t: _twist_scalar(F.name, t) for t in NUCLEON_TYPES}
        # projector onto the t-isotypic part: prod_{u != t} (Z - z_u)/(z_t - z_u)
        proj = {}
        for t in NUCLEON_TYPES:
            Pt = eye(F, d)
            for u in NUCLEON_TYPES:
                if u != t:
                    Y = [[(Z[i][j] - (z[u] if i == j else F.zero)) / (z[t] - z[u]) for j in range(d)] for i in range(d)]
                    Pt = mat_mul(F, Pt, Y)
            proj[t] = Pt
        rank = {t: sum(1 for i in range(d) if not F.is_zero(proj[t][i][i])) for t in NUCLEON_TYPES}
        cols, types = [], []
        q = F.q
        # p3: any nonzero column of its projector
        if any(not F.is_zero(proj["p3"][i][j]) for i in range(d) for j in range(d)):
            j = next(j for j in range(d) if any(not F.is_zero(proj["p3"][i][j]) for i in range(d)))
            cols.append([proj["p3"][i][j] for i in range(d)])
            types.append("p3")
        # p21: v1 in ker(L0 - q) inside the p21 part, v2 from L1 v1 = r00 v1 + r10 v2 (rational (2,1) form)
        P21 = proj["p21"]
        if any(not F.is_zero(P21[i][j]) for i in range(d) for j in range(d)):
            E = [[(self.L[0][i][j] + (1 / q if i == j else F.zero)) / (q + 1 / q) for j in range(d)] for i in range(d)]
            Pq = mat_mul(F, E, P21)
            j = next(j for j in range(d) if any(not F.is_zero(Pq[i][j]) for i in range(d)))
            v1 = [Pq[i][j] for i in range(d)]
            R1 = nucleon_irrep(F, "p21", 1)
            L1v1 = [sum((self.L[1][i][k] * v1[k] for k in range(d)), F.zero) for i in range(d)]
            v2 = [(L1v1[i] - R1[0][0] * v1[i]) / R1[1][0] for i in range(d)]
            cols += [v1, v2]
            types.append("p21")
        assert len(cols) == d, (self.start, self.end, rank)
        P = [[cols[c][i] for c in range(d)] for i in range(d)]
        return types, P

    def block_target(self, M_by_type):
        """Block-diagonal matrix (+)_t M_by_type[t] in this module's type order."""
        F = self.F
        d = len(self.rows)
        out = [[F.zero] * d for _ in range(d)]
        o = 0
        for t in self.types:
            B = M_by_type[t]
            for i in range(len(B)):
                for j in range(len(B)):
                    out[o + i][o + j] = B[i][j]
            o += len(B)
        return out

    def _check(self):
        F = self.F
        for g in (0, 1):
            lhs = mat_mul(F, mat_mul(F, self.Pinv, self.L[g]), self.P)
            rhs = self.block_target({t: nucleon_irrep(F, t, g) for t in self.types})
            assert all(F.is_zero(lhs[i][j] - rhs[i][j]) for i in range(len(lhs)) for j in range(len(lhs))), \
                ("intertwiner check failed", self.start, self.end, g)

    def offsets(self):
        o, out = 0, {}
        for t in self.types:
            out[t] = o
            o += 2 if t == "p21" else 1
        return out


FIELDS: dict = {}


def field(name="exact", dps=40):
    if name not in FIELDS:
        FIELDS[name] = ExactField() if name == "exact" else Q0Field(dps)
    return FIELDS[name]


@functools.lru_cache(maxsize=None)
def local_module(Fname, start, end):
    return LocalModule(FIELDS[Fname], start, end)


def all_local_modules(F, Amax):
    """Every skew module start -> end met by a two-row lambda of 3A strands, A <= Amax (the cache's index)."""
    seen = {}
    for A in range(1, Amax + 1):
        for lam in two_row(3 * A):
            for G in milestone_sequences(lam, A):
                prev = (0, 0)
                for nxt in G:
                    seen[(prev, nxt)] = None
                    prev = nxt
    return [local_module(F.name, s, e) for (s, e) in sorted(seen)]


# =============================================================================================== duality: multiplicities
def spin_paths(types, j):
    """U_q side: number of coupling paths 0 -> j_1 -> ... -> j_A = j, j_a in j_{a-1} (x) s(types[a])."""
    cur = {Fraction(0): 1}
    for t in types:
        s, nxt = SPIN[t], {}
        for jj, c in cur.items():
            k = abs(jj - s)
            while k <= jj + s:
                nxt[k] = nxt.get(k, 0) + c
                k += 1
        cur = nxt
    return cur.get(Fraction(j), 0)


def hecke_multiplicity(lam, types):
    """Hecke side: number of milestone sequences G of lambda whose local modules all contain the given types."""
    A = len(types)
    cnt = 0
    for G in milestone_sequences(lam, A):
        prev = (0, 0)
        ok = True
        for a, nxt in enumerate(G):
            m = local_module("exact", prev, nxt) if "exact" in FIELDS else None
            ts = m.types if m else _types_by_spin(prev, nxt)
            if types[a] not in ts:
                ok = False
                break
            prev = nxt
        cnt += ok
    return cnt


def _types_by_spin(prev, nxt):
    j0, j1 = Fraction(prev[0] - prev[1], 2), Fraction(nxt[0] - nxt[1], 2)
    return [t for t in NUCLEON_TYPES if abs(j0 - SPIN[t]) <= j1 <= j0 + SPIN[t]]


@functools.lru_cache(maxsize=None)
def milestone_sequences(lam, A):
    seqs = [((0, 0),)]
    for a in range(A):
        new = []
        for s in seqs:
            n0, n1 = s[-1]
            for k in range(4):
                nxt = (n0 + 3 - k, n1 + k)
                if nxt[1] <= nxt[0] and valid_skew_words((n0, n1), nxt):
                    new.append(s + (nxt,))
        seqs = new
    return tuple(s[1:] for s in seqs if s[-1] == tuple(lam))


def nucleon_type_tuples(A):
    return list(itertools.product(NUCLEON_TYPES, repeat=A))


# =============================================================================================== nucleus words: exact blocks
def nucleon_word_blocks(F, per_nucleon_words):
    """For a nucleus word given per nucleon (list of A letter lists on generators 0, 1), the 3-strand blocks
    rho_t(x_a) for t in {p3, p21}."""
    out = []
    for w in per_nucleon_words:
        out.append({t: word_matrix(F, nucleon_irrep_rows(t), w) for t in NUCLEON_TYPES})
    return out


def nucleus_invariants(F, per_nucleon_words, N_or_lams=None, want_matrix=False):
    """Split a nucleus word x = (x)_a x_a by duality. Returns, per two-row lambda of N = 3A, the nucleon blocks
    mu with multiplicity m(lambda; mu) (U_q coupling count, cross-checked against the Hecke milestone count) and the
    block invariants of X_mu = (x)_a rho_{mu_a}(x_a) from power sums p_k(X_mu) = prod_a p_k(rho_{mu_a}(x_a)); and the
    lambda-level charpoly as the product prod_mu charpoly(X_mu)^m."""
    A = len(per_nucleon_words)
    N = 3 * A
    loc = nucleon_word_blocks(F, per_nucleon_words)
    loc_inv = [{t: invariants(F, B[t]) for t in B} for B in loc]
    out = {}
    lams = N_or_lams or two_row(N)
    for lam in lams:
        j = Fraction(lam[0] - lam[1], 2)
        blocks = []
        for mu in nucleon_type_tuples(A):
            m = spin_paths(mu, j)
            if m == 0:
                continue
            dim = 1
            for t in mu:
                dim *= 2 if t == "p21" else 1
            # power sums of the Kronecker product up to its dimension
            p = []
            for k in range(1, dim + 1):
                v = F.one
                for a, t in enumerate(mu):
                    pk = loc_inv[a][t]["power_traces"]
                    v *= pk[k - 1] if k <= len(pk) else _power_trace_beyond(F, loc_inv[a][t], k)
                p.append(v)
            cp = power_sums_to_charpoly(F, p, dim)
            inv = invariants_from_charpoly(F, cp)
            rec = {"mu": mu, "multiplicity": m, "block_dim": dim, **inv}
            if want_matrix:
                X = [[F.one]]
                for a, t in enumerate(mu):
                    X = kron(F, X, loc[a][t])
                rec["matrix"] = X
            blocks.append(rec)
        out[lam] = blocks
    return out


def _power_trace_beyond(F, inv, k):
    """p_k of a small matrix for k > dim, from its charpoly (Newton with e_i = 0 for i > n)."""
    n = inv["dim"]
    cp = inv["charpoly"]
    e = [F.one] + [(-1) ** i * cp[i] for i in range(1, n + 1)]
    p = [F.num(n)] + list(inv["power_traces"])
    for kk in range(n + 1, k + 1):
        s = F.zero
        for i in range(1, n + 1):
            s += (-1) ** (i - 1) * e[i] * p[kk - i]
        p.append(s)
    return p[k]


def lambda_charpoly_from_blocks(F, blocks):
    """prod_mu charpoly(X_mu)^m as a coefficient list (exact product of polynomials)."""
    poly = [F.one]
    for b in blocks:
        for _ in range(b["multiplicity"]):
            poly = _poly_mul(F, poly, b["charpoly"])
    return poly


def _poly_mul(F, a, b):
    out = [F.zero] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            out[i + j] += x * y
    return out


# =============================================================================================== GT-basis transforms
class TwoRowBlock:
    """S^lambda with its GT rows grouped by milestone sequence G, and the exact transform to the nucleon-adapted
    basis (block diagonal over G, Kronecker of the local intertwiners inside G)."""

    def __init__(self, F, lam, A):
        self.F, self.lam, self.A = F, tuple(lam), A
        self.rows = gt_basis(self.lam)
        self.index = {r: i for i, r in enumerate(self.rows)}
        self.groups = {}
        for r in self.rows:
            self.groups.setdefault(milestones(r, A), []).append(r)
        # adapted labels: (G, mu, t-tuple) -> GT coordinates via kron of local intertwiner columns
        self.labels = []
        for G, rs in self.groups.items():
            mods = self.local_modules(G)
            for mu in itertools.product(*[m.types for m in mods]):
                dims = [2 if t == "p21" else 1 for t in mu]
                for tt in itertools.product(*[range(d) for d in dims]):
                    self.labels.append((G, mu, tt))
        assert len(self.labels) == len(self.rows)

    def local_modules(self, G):
        prev, out = (0, 0), []
        for nxt in G:
            out.append(local_module(self.F.name, prev, nxt))
            prev = nxt
        return out

    def group_rows(self, G):
        """GT rows of group G in Kronecker order of the local rows (row word = concatenation)."""
        mods = self.local_modules(G)
        return [sum(parts, ()) for parts in itertools.product(*[m.rows for m in mods])]

    def nucleus_word_gt(self, per_nucleon_words):
        """The nucleus word x in GT coordinates: block diagonal over G, Kronecker of local skew matrices.
        Returns {G: (rows, matrix)} — this is the column-sparse nucleon prefix, built without any dense H_N
        generator."""
        F = self.F
        out = {}
        for G in self.groups:
            mods = self.local_modules(G)
            X = [[F.one]]
            for a, m in enumerate(mods):
                Xa = word_matrix(F, m.rows, _shift_letters(per_nucleon_words[a]), m.start,
                                 gen_cache=_local_gen_cache(F, m))
                X = kron(F, X, Xa)
            out[G] = (self.group_rows(G), X)
        return out


def _shift_letters(word):
    return list(word)


_LGC: dict = {}


def _local_gen_cache(F, m):
    key = (F.name, m.start, m.end)
    if key not in _LGC:
        _LGC[key] = {0: m.L[0], 1: m.L[1]}
    return _LGC[key]


def gt_generator_columns(F, lam, g, rows=None, index=None):
    """Sparse columns of sigma_g on S^lambda in the rational GT basis: cols[T] = {T: a, T': c_T}."""
    rows = rows or gt_basis(lam)
    index = index or {r: i for i, r in enumerate(rows)}
    cols = []
    for r in rows:
        c = contents(r)
        rho = c[g + 1] - c[g]
        a = seminormal_entry(F, rho)
        col = {index[r]: a}
        if r[g] != r[g + 1]:
            r2 = list(r)
            r2[g], r2[g + 1] = r2[g + 1], r2[g]
            j = index.get(tuple(r2))
            if j is not None:
                col[j] = F.one if r[g] == 0 else F.one + a * seminormal_entry(F, -rho)
        cols.append(col)
    return cols


_GTC: dict = {}


def sparse_word_gt(F, lam, word):
    """Columns of the matrix of a corpus word on S^lambda (rational GT basis), as sparse dicts. Same product
    convention as kct.sparse_word (K <- K S per letter)."""
    rows = gt_basis(lam)
    dim = len(rows)
    K = [{j: F.one} for j in range(dim)]
    for c, d, g in word:
        key = (F.name, lam, g)
        if key not in _GTC:
            _GTC[key] = gt_generator_columns(F, lam, g, rows)
        cg = _GTC[key]
        new = []
        for j in range(dim):
            col = {}
            for k, v in cg[j].items():
                for i, w in K[k].items():
                    col[i] = col.get(i, F.zero) + c * v * w
            if d != 0:
                for i, w in K[j].items():
                    col[i] = col.get(i, F.zero) + d * w
            new.append(col)
        K = new
    return K


# ------------------------------------------------------------------------- fixed-point word engine (q0 only)
_GTF: dict = {}


def _to_fixed(x, B):
    return int(mp.nint(mp.ldexp(x, B)))


def sparse_word_gt_fixed(F, lam, word, B=256):
    """sparse_word_gt over Q0Field in binary fixed point: every entry is a Python int scaled by 2^B, one
    rounding per coefficient and per product. Returns (columns of ints, err) where err is an a-priori bound on
    |entry - exact entry at q0| (absolute, not scaled). About 8-25x faster than the mpf engine at A = 5 and
    more accurate (B = 256 bits ~ 77 digits). Nothing about the input is approximated except q0's own cut."""
    rows = gt_basis(lam)
    one = 1 << B
    state = ([{j: one} for j in range(len(rows))], mp.mpf(0), mp.mpf(1))
    for letter in word:
        state = _apply_letter_fixed(F, lam, rows, state, letter, B)
    return state[0], state[1]


def _apply_letter_fixed(F, lam, rows, state, letter, B):
    """One letter of sparse_word_gt_fixed: state = (columns, err, mag) -> new state (inputs untouched)."""
    K, err, mag = state
    dim = len(rows)
    ulp = mp.ldexp(1, -B)
    for c, d, g in [letter]:
        key = (F.name, lam, g)
        if key not in _GTC:
            _GTC[key] = gt_generator_columns(F, lam, g, rows)
        fk = (F.name, lam, g, c, d, B)
        if fk not in _GTF:
            co = []
            for j, colj in enumerate(_GTC[key]):
                co.append([(k, _to_fixed(c * v + (d if k == j else 0), B), abs(c * v + (d if k == j else 0)))
                           for k, v in colj.items()])
            _GTF[fk] = (co, max(sum(a for _, _, a in l) for l in co))
        co, cmax = _GTF[fk]
        new = []
        for j in range(dim):
            lst = co[j]
            if len(lst) == 1:
                k, a, _ = lst[0]
                new.append({i: (a * w) >> B for i, w in K[k].items()})
            else:
                (k1, a1, _), (k2, a2, _) = lst
                col = {i: a1 * w for i, w in K[k1].items()}
                for i, w in K[k2].items():
                    col[i] = col.get(i, 0) + a2 * w
                new.append({i: v >> B for i, v in col.items()})
        K = new
        # each new entry: <= 2 coefficient roundings (ulp/2 each, times |old| <= mag) + one floor (ulp)
        err = cmax * err + 2 * mag * ulp + ulp
        mag = mag * cmax
    return K, err, mag


def prefix_word_diagonals_fixed_many(F, lam, P_cols, words, B=256):
    """prefix_word_diagonal_fixed for a batch of words (each a list of corpus letters) on one lambda, sharing
    work on common prefixes: words are run in sorted order and the partial products of the longest common
    prefix with the previous word are reused (a stack, so memory is one word deep). Returns a list of
    (dg, err) in the input order. Same numbers as calling prefix_word_diagonal_fixed word by word."""
    rows = gt_basis(lam)
    one = 1 << B
    base = ([{j: one} for j in range(len(rows))], mp.mpf(0), mp.mpf(1))
    order = sorted(range(len(words)), key=lambda i: [tuple(map(str, lt)) for lt in words[i]])
    out = [None] * len(words)
    stack, prev = [base], []
    for i in order:
        w = words[i]
        k = 0
        while k < min(len(prev), len(w)) and prev[k] == w[k]:
            k += 1
        del stack[k + 1:]
        for lt in w[k:]:
            stack.append(_apply_letter_fixed(F, lam, rows, stack[-1], lt, B))
        prev = w
        out[i] = _diag_from_fixed(P_cols, stack[-1][0], stack[-1][1], B)
    return out


def prefix_word_diagonal_fixed(F, lam, P_cols, word, B=256):
    """Diagonal of x K on S^lambda (GT basis): dg[T] = sum_j x[T, j] K[j, T], with K from the fixed-point engine.
    P_cols = prefix_columns_from_blocks(...)[1]. Returns (dg as mpf, err bound on each dg[T])."""
    Kc, errK = sparse_word_gt_fixed(F, lam, word, B)
    return _diag_from_fixed(P_cols, Kc, errK, B)


_PF: dict = {}


def _diag_from_fixed(P_cols, Kc, errK, B):
    key = (id(P_cols), B)
    if key not in _PF or _PF[key][0] is not P_cols:
        rowabs = [mp.mpf(0)] * len(P_cols)
        Pf = []
        for j, col in enumerate(P_cols):
            Pf.append({T: _to_fixed(v, B) for T, v in col.items()})
            for T, v in col.items():
                rowabs[T] += abs(v)
        _PF.clear()
        _PF[key] = (P_cols, Pf, rowabs)
    _, Pf, rowabs = _PF[key]
    dg, err = [], mp.mpf(0)
    for T in range(len(P_cols)):
        acc = 0
        for j, v in Kc[T].items():
            p = Pf[j].get(T)
            if p is not None:
                acc += p * v
        dg.append(mp.ldexp(acc, -2 * B))
        # |x row| * (K error) + (x rounding <= ulp/2 per term) * |K entries|; the final ldexp is exact
        kabs = mp.ldexp(sum(abs(v) for v in Kc[T].values()), -B)
        err = max(err, rowabs[T] * errK + kabs * mp.ldexp(1, -B - 1))
    return dg, err


def prefix_columns_from_blocks(F, lam, A, per_nucleon_words):
    """The nucleon prefix x on S^lambda as sparse columns in the GT basis, assembled from the cached local blocks."""
    blk = TwoRowBlock(F, lam, A)
    cols = [dict() for _ in blk.rows]
    for G, (rows, X) in blk.nucleus_word_gt(per_nucleon_words).items():
        ids = [blk.index[r] for r in rows]
        for jj, j in enumerate(ids):
            col = cols[j]
            for ii, i in enumerate(ids):
                v = X[ii][jj]
                if v != 0:
                    col[i] = v
    return blk, cols


def bond_diagonal_blocks(F, blk, K_cols):
    """Diagonal nucleon blocks K_{mu,mu} of a word (sparse GT columns) on S^lambda: K' = P^-1 K P with P block
    diagonal over G (Kronecker of local intertwiners). Returns {mu: matrix} with rows/cols ordered by (G, t)."""
    # adapted basis vector (G, mu, tt) = kron of local intertwiner columns, in GT coordinates
    vecs, duals = [], []
    for (G, mu, tt) in blk.labels:
        mods = blk.local_modules(G)
        rows = blk.group_rows(G)
        coeff = [F.one]
        dcoeff = [F.one]
        for m, t, ti in zip(mods, mu, tt):
            c = m.offsets()[t] + ti
            coeff = [x * m.P[i][c] for x in coeff for i in range(len(m.rows))]
            dcoeff = [x * m.Pinv[c][i] for x in dcoeff for i in range(len(m.rows))]
        vecs.append({blk.index[r]: v for r, v in zip(rows, coeff) if v != 0})
        duals.append({blk.index[r]: v for r, v in zip(rows, dcoeff) if v != 0})
    by_mu = {}
    for n, (G, mu, tt) in enumerate(blk.labels):
        by_mu.setdefault(mu, []).append(n)
    out = {}
    for mu, ids in by_mu.items():
        # K v_j in GT coordinates, then dual pairing with the duals of the same mu
        Kv = []
        for j in ids:
            acc = {}
            for k, v in vecs[j].items():
                for i, w in K_cols[k].items():
                    acc[i] = acc.get(i, F.zero) + v * w
            Kv.append(acc)
        out[mu] = [[sum((duals[i].get(k, F.zero) * x for k, x in Kv[jj].items()), F.zero)
                    for jj in range(len(ids))] for i in ids]
    return out
