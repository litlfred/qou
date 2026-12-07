#!/usr/bin/env python3
"""Exact probe: is Bigelow's Burau-kernel braid trivial in the generic Hecke algebra H_n(q)?

See PREREGISTRATION.md (committed before this file). Exact arithmetic only:
Laurent polynomials with integer coefficients, and sympy's exact field QQ(q).
No floating point is used anywhere.
"""
import itertools, json, sys
from fractions import Fraction
from sympy.polys.fields import field
from sympy import QQ

# ---------- braid words: list of (i, e), generator sigma_i (1-based), exponent +-1 ----------
def w(*gens):
    out = []
    for g in gens:
        i, k = g if isinstance(g, tuple) else (g, 1)
        s = 1 if k > 0 else -1
        out += [(i, s)] * abs(k)
    return out

def inv(word):
    return [(i, -e) for (i, e) in reversed(word)]

def comm(a, b):  # Bigelow's convention [a,b] = a^-1 b^-1 a b
    return inv(a) + inv(b) + a + b

def conj(psi, x):  # psi^-1 x psi
    return inv(psi) + x + psi

def free_reduce(word):
    st = []
    for x in word:
        if st and st[-1][0] == x[0] and st[-1][1] == -x[1]:
            st.pop()
        else:
            st.append(x)
    return st

# Bigelow 1999, Section 3 (n = 5)
psi1 = w((3, -1), 2, (1, 2), 2, (4, 3), 3, 2)
psi2 = w((4, -1), 3, 2, (1, -2), 2, (1, 2), (2, 2), 1, (4, 5))
beta5 = comm(conj(psi1, w(4)), conj(psi2, w(4, 3, 2, (1, 2), 2, 3, 4)))
# Bigelow 1999, Figure 4 example (n = 6)
p1 = w(4, (5, -1), (2, -1), 1)
p2 = w((4, -1), (5, 2), 2, (1, -2))
beta6 = comm(conj(p1, w(3)), conj(p2, w(3)))

# ---------- Laurent polynomials over Z: dict exponent -> int ----------
def lp_add(a, b, s=1):
    r = dict(a)
    for k, v in b.items():
        r[k] = r.get(k, 0) + s * v
        if r[k] == 0:
            del r[k]
    return r

def lp_mul(a, b):
    r = {}
    for k1, v1 in a.items():
        for k2, v2 in b.items():
            r[k1 + k2] = r.get(k1 + k2, 0) + v1 * v2
    return {k: v for k, v in r.items() if v}

def lp_str(a, var="q"):
    return " + ".join(f"{v}*{var}^{k}" for k, v in sorted(a.items())) or "0"

ONE = {0: 1}

# ---------- Step 1: unreduced Burau over Z[t^{+-1}] ----------
def burau(word, n):
    M = [[ONE if r == c else {} for c in range(n)] for r in range(n)]
    for (i, e) in word:  # right-multiply by the generator matrix
        G = [[ONE if r == c else {} for c in range(n)] for r in range(n)]
        a, b = i - 1, i
        if e > 0:   # [[1-t, t],[1, 0]]
            G[a][a], G[a][b], G[b][a], G[b][b] = {0: 1, 1: -1}, {1: 1}, ONE, {}
        else:       # inverse: [[0, 1],[t^-1, 1 - t^-1]]
            G[a][a], G[a][b], G[b][a], G[b][b] = {}, ONE, {-1: 1}, {0: 1, -1: -1}
        N = [[{} for _ in range(n)] for _ in range(n)]
        for r in range(n):
            for c in range(n):
                acc = {}
                for k in range(n):
                    if M[r][k] and G[k][c]:
                        acc = lp_add(acc, lp_mul(M[r][k], G[k][c]))
                N[r][c] = acc
        M = N
    return M

def is_identity_lp(M):
    n = len(M)
    return all(M[r][c] == (ONE if r == c else {}) for r in range(n) for c in range(n))

# ---------- Step 2: element of H_n(q) in the T_w basis, coefficients in Z[q^{+-1}] ----------
def hecke_element(word, n):
    """Return rho(word) as dict perm(one-line tuple) -> Laurent poly in q."""
    X = {tuple(range(n)): ONE}
    for (i, e) in reversed(word):  # left-multiply letter by letter
        Y = {}
        for perm, c in X.items():
            pos = {v: k for k, v in enumerate(perm)}
            sp = tuple(i if v == i - 1 else (i - 1 if v == i else v) for v in perm)
            up = pos[i - 1] < pos[i]  # l(s_i w) > l(w)
            # T_i T_w = T_{s_i w} if up else (q-1) T_w + q T_{s_i w}
            # T_i^{-1} = q^{-1} T_i + (q^{-1} - 1)
            if e > 0:
                terms = [(sp, ONE)] if up else [(perm, {1: 1, 0: -1}), (sp, {1: 1})]
            else:
                if up:
                    terms = [(sp, {-1: 1}), (perm, {-1: 1, 0: -1})]
                else:  # q^-1[(q-1)T_w + q T_sw] + (q^-1 - 1) T_w = T_sw
                    terms = [(sp, ONE)]
            for p, k in terms:
                Y[p] = lp_add(Y.get(p, {}), lp_mul(k, c))
                if not Y[p]:
                    del Y[p]
        X = Y
    return X

# ---------- Step 3: Young's seminormal form over QQ(q) ----------
Kq, q = field("q", QQ)

def partitions(n, m=None):
    m = n if m is None else m
    if n == 0:
        yield ()
        return
    for k in range(min(n, m), 0, -1):
        for p in partitions(n - k, k):
            yield (k,) + p

def standard_tableaux(lam):
    n = sum(lam)
    res = []
    def rec(shape, pos):
        k = sum(shape)
        if k == n:
            res.append(dict(pos)); return
        for r in range(len(lam)):
            if shape[r] < lam[r] and (r == 0 or shape[r - 1] > shape[r]):
                pos[k + 1] = (r, shape[r])
                shape[r] += 1
                rec(shape, pos)
                shape[r] -= 1
                del pos[k + 1]
    rec([0] * len(lam), {})
    return res

def seminormal(lam):
    """Matrices of T_1..T_{n-1} on S^lam (T_i^2 = (q-1)T_i + q), columns = images."""
    tabs = standard_tableaux(lam)
    key = lambda t: tuple(sorted(t.items()))
    idx = {key(t): j for j, t in enumerate(tabs)}
    n, d = sum(lam), len(tabs)
    def a(dd):  # diagonal coefficient for axial distance dd = c(i+1) - c(i)
        return (q - 1) * q**dd / (q**dd - 1)
    mats = []
    for i in range(1, n):
        M = [[Kq(0)] * d for _ in range(d)]
        for j, t in enumerate(tabs):
            (r1, c1), (r2, c2) = t[i], t[i + 1]
            dd = (c2 - r2) - (c1 - r1)
            M[j][j] = a(dd)
            if r1 != r2 and c1 != c2:  # s_i t is standard
                s = dict(t); s[i], s[i + 1] = t[i + 1], t[i]
                k = idx[key(s)]
                # coefficient 1 on the partner when i+1 lies in a lower row in t
                M[k][j] = Kq(1) if r2 > r1 else a(dd) * a(-dd) + q
        mats.append(M)
    return mats

def matmul(A, B):
    n, m, p = len(A), len(B), len(B[0])
    return [[sum((A[r][k] * B[k][c] for k in range(m) if A[r][k] and B[k][c]), Kq(0)) for c in range(p)] for r in range(n)]

def ident(d):
    return [[Kq(1) if r == c else Kq(0) for c in range(d)] for r in range(d)]

def matinv_T(M):
    # T^{-1} = q^{-1} T + (q^{-1} - 1) I
    d = len(M)
    return [[M[r][c] / q + ((1 / q - 1) if r == c else 0) for c in range(d)] for r in range(d)]

def check_relations(mats):
    d = len(mats[0]); I = ident(d)
    for M in mats:  # quadratic relation
        L = matmul(M, M)
        R = [[(q - 1) * M[r][c] + (q if r == c else 0) for c in range(d)] for r in range(d)]
        if L != R: return False
    for i in range(len(mats) - 1):
        A, B = mats[i], mats[i + 1]
        if matmul(matmul(A, B), A) != matmul(matmul(B, A), B): return False
    for i in range(len(mats)):
        for j in range(i + 2, len(mats)):
            if matmul(mats[i], mats[j]) != matmul(mats[j], mats[i]): return False
    return True

def rep_of_word(word, mats):
    d = len(mats[0])
    invs = [matinv_T(M) for M in mats]
    X = ident(d)
    for (i, e) in word:
        X = matmul(X, mats[i - 1] if e > 0 else invs[i - 1])
    return X

def run(name, word, n):
    out = {"element": name, "n": n, "word_length": len(word),
           "free_reduced_length": len(free_reduce(word)),
           "exponent_sum": sum(e for _, e in word)}
    B = burau(word, n)
    out["burau_is_identity"] = is_identity_lp(B)
    X = hecke_element(word, n)
    e = tuple(range(n))
    out["hecke_is_identity"] = (X == {e: ONE})
    out["hecke_support_size"] = len(X)
    out["hecke_coeff_of_T_e"] = lp_str(X.get(e, {}))
    irreps = {}
    for lam in partitions(n):
        mats = seminormal(lam)
        rel_ok = check_relations(mats)
        R = rep_of_word(word, mats)
        d = len(R)
        diff = [[R[r][c] - (1 if r == c else 0) for c in range(d)] for r in range(d)]
        nz = [(r, c) for r in range(d) for c in range(d) if diff[r][c] != 0]
        ent = None
        if nz:
            r, c = nz[0]
            ent = {"row": r, "col": c, "value": str(diff[r][c].as_expr())}
        tr = sum((R[k][k] for k in range(d)), Kq(0))
        irreps[str(lam)] = {"dim": d, "relations_hold": rel_ok,
                            "is_identity": not nz, "nonzero_entries_of_rho_minus_I": len(nz),
                            "first_nonzero_entry": ent,
                            "trace_minus_dim": str((tr - d).as_expr())}
        print(name, lam, "dim", d, "relations", rel_ok, "identity", not nz, flush=True)
    out["irreps"] = irreps
    return out

if __name__ == "__main__":
    which = sys.argv[1:] or ["beta5"]
    res = []
    for nm in which:
        word, n = {"beta5": (beta5, 5), "beta6": (beta6, 6)}[nm]
        res.append(run(nm, word, n))
    print(json.dumps(res, indent=1))
