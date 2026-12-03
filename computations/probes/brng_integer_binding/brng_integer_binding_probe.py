#!/usr/bin/env python3
"""brng_integer_binding_probe.py — why the classical binding count is an integer (qou-brng ii).

Preregistered before running: /mnt/project-files/brng-integer-binding/preregistration.md
(copied to docs/audits/2026-12-03-brng-integer-binding-weights.md). Lean sibling:
QOU/MassTheory/BindingIntegerWeights.lean.

Exact arithmetic only (sympy rationals / polynomials). No q0, no anchor, no data.

  H1  For n = 2..7, the class function a * t^{c(pi)} expands in irreducible characters with
      weights y_lambda = s_lambda(1^t) (times a), and these are the ONLY weights giving a class
      function proportional to t^{c(pi)} (characters are a basis of class functions).
      Check: sum_lambda s_lambda(1^t) chi_lambda(mu) == t^{l(mu)} as polynomials in t, and the
      character table is invertible.
  H2  The unit weights of lw (y_lambda = 1, the Gelfand character) give
      G(mu) = sum_lambda chi_lambda(mu) = #{sigma : sigma^2 = pi}, which is 0 at a single
      transposition for every n >= 2. A class function a*t^{c} with a, t != 0 never vanishes,
      so the unit weights are not exponential in the component count for any t.
      Also G(identity) = I(n) (involution numbers), so lw(1) = I(4)/4 = 10/4.
  H3  Weight deformation K = diag(1, q^2): the per-orbit factor phi(l) = 1 + x^l, x = q^2.
      The merge factor r(a,b) = phi(a+b)/(phi(a) phi(b)) is the same for (1,1) and (1,2) iff
      x (x-1)^2 = 0. At x = 1 it is 1/2, the ln 2 per merge of the classical law.

Characters by Murnaghan–Nakayama (rim-hook removal on beta-sets).
-- Ref: [macdonald1995] Ch. I §7 (Frobenius formula p_mu = sum chi^lambda_mu s_lambda)
-- Ref: [leitner2026] QOU/Transcendental/MassTheory/ClassicalLogBindingCycleCount.lean
"""
from __future__ import annotations

import itertools
import sys
from functools import lru_cache
from math import factorial

import sympy as sp

t, x = sp.symbols("t x")


def partitions(n, maxpart=None):
    if maxpart is None:
        maxpart = n
    if n == 0:
        yield ()
        return
    for k in range(min(n, maxpart), 0, -1):
        for rest in partitions(n - k, k):
            yield (k,) + rest


@lru_cache(maxsize=None)
def mn_char(lam: tuple, mu: tuple) -> int:
    """chi^lam(mu) by Murnaghan–Nakayama, removing rim hooks of length mu[0]."""
    if not mu:
        return 1 if sum(lam) == 0 else 0
    k, rest = mu[0], mu[1:]
    L = len(lam)
    beta = [lam[i] + (L - 1 - i) for i in range(L)]  # distinct, decreasing
    total = 0
    bset = set(beta)
    for b in beta:
        nb = b - k
        if nb < 0 or nb in bset:
            continue
        # sign = (-1)^{number of beta entries strictly between nb and b}
        between = sum(1 for c in beta if nb < c < b)
        newbeta = sorted([c for c in beta if c != b] + [nb], reverse=True)
        Ln = len(newbeta)
        newlam = tuple(newbeta[i] - (Ln - 1 - i) for i in range(Ln))
        newlam = tuple(p for p in newlam if p > 0)
        total += (-1) ** between * mn_char(newlam, rest)
    return total


def content_dim(lam, tt):
    """s_lambda(1^t) = prod (t + c)/h over boxes."""
    lamc = [sum(1 for r in lam if r > j) for j in range(lam[0])] if lam else []
    num, den = sp.Integer(1), sp.Integer(1)
    for i, r in enumerate(lam):
        for j in range(r):
            num *= (tt + j - i)
            den *= (r - j) + (lamc[j] - i) - 1
    return sp.expand(num / den)


def class_size(mu, n):
    from collections import Counter
    z = 1
    for k, m in Counter(mu).items():
        z *= k ** m * factorial(m)
    return factorial(n) // z


def perm_of_type(mu):
    perm, s = [], 0
    for k in mu:
        perm += [s + (i + 1) % k for i in range(k)]
        s += k
    return tuple(perm)


def compose(a, b):
    return tuple(a[b[i]] for i in range(len(a)))


def cycle_type(p):
    seen, out = set(), []
    for i in range(len(p)):
        if i in seen:
            continue
        L, j = 0, i
        while j not in seen:
            seen.add(j)
            j = p[j]
            L += 1
        out.append(L)
    return tuple(sorted(out, reverse=True))


checks = []


def check(name, ok, detail=""):
    checks.append((name, bool(ok)))
    print(("PASS " if ok else "FAIL ") + name + (" — " + detail if detail else ""))


# sanity: sum f^2 = n! and the sign character
s0 = True
for n in range(1, 8):
    P = list(partitions(n))
    if sum(mn_char(l, (1,) * n) ** 2 for l in P) != factorial(n):
        s0 = False
    if n >= 2 and mn_char((1,) * n, (2,) + (1,) * (n - 2)) != -1:
        s0 = False
check("S0 Murnaghan–Nakayama: sum f^2 = n! and sign(transposition) = -1, n=1..7", s0)

# H1
h1_ok = True
for n in range(2, 8):
    P = list(partitions(n))
    for mu in P:
        lhs = sp.expand(sum(content_dim(l, t) * mn_char(l, mu) for l in P))
        if sp.expand(lhs - t ** len(mu)) != 0:
            h1_ok = False
    M = sp.Matrix([[mn_char(l, mu) for mu in P] for l in P])
    if M.det() == 0:
        h1_ok = False
check("H1 sum_l s_l(1^t) chi_l(mu) = t^{l(mu)} for n=2..7, character table invertible (weights unique)", h1_ok)

# H1b at t = 2: weights vanish exactly on >= 3 rows (convention D truncation)
ok = True
for n in range(2, 8):
    for l in partitions(n):
        v = content_dim(l, 2)
        if (v == 0) != (len(l) >= 3):
            ok = False
check("H1b t=2 weights s_l(1^2) vanish exactly on partitions with >= 3 rows (n=2..7)", ok)

# H2
h2_ok, inv_ok = True, True
for n in range(2, 8):
    P = list(partitions(n))
    G = {mu: sum(mn_char(l, mu) for l in P) for mu in P}
    # square-root count, n <= 6 by brute force
    if n <= 6:
        perms = list(itertools.permutations(range(n)))
        sq = {}
        for s in perms:
            ct = cycle_type(compose(s, s))
            sq[ct] = sq.get(ct, 0) + 1
        for mu in P:
            if sq.get(mu, 0) != G[mu] * class_size(mu, n):
                h2_ok = False
    tr = (2,) + (1,) * (n - 2)
    if G[tr] != 0:
        h2_ok = False
    inv = [1, 1]
    for k in range(2, n + 1):
        inv.append(inv[-1] + (k - 1) * inv[-2])
    if G[(1,) * n] != inv[n]:
        inv_ok = False
check("H2 unit weights: sum_l chi_l(pi) = #sqrt(pi) (n<=6), = 0 at a transposition (n=2..7)", h2_ok)
check("H2b unit weights at identity = involution number I(n); I(4)/4 = 5/2 = lw(1)", inv_ok and sp.Rational(10, 4) == sp.Rational(5, 2))

# H3
r = lambda a, b: (1 + x ** (a + b)) / ((1 + x ** a) * (1 + x ** b))
diff = sp.factor(sp.together(r(1, 1) - r(1, 2)))
num = sp.factor(sp.numer(sp.together(r(1, 1) - r(1, 2))))
check("H3 r(1,1)-r(1,2) numerator = x(x-1)^2 up to sign", sp.simplify(num - x * (x - 1) ** 2) == 0 or sp.simplify(num + x * (x - 1) ** 2) == 0, str(diff))
check("H3b at x=1 every merge factor r(a,b) = 1/2 (a,b <= 5)",
      all(r(a, b).subs(x, 1) == sp.Rational(1, 2) for a in range(1, 6) for b in range(1, 6)))

npass = sum(c[1] for c in checks)
print(f"{npass}/{len(checks)} checks pass")
sys.exit(0 if npass == len(checks) else 1)
