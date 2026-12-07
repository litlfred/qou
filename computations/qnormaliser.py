"""q-normaliser for the centre average of the mass tower (owner cards 2026-12-05 01:52Z and 01:54Z).

The centre average E_Z divides channel block J of V_k^(x)n by d_J = dim M_J (an integer; not a
divided-power denominator). Candidate q-analogues d_J(q) with d_J(1) = d_J (NOT wired; the derived normaliser is the integer d_J):

* "kf"   (backup): the Kostka-Foulkes polynomial K_{lambda,(k^n)}(t), lambda = (kn-m, m), J = kn - 2m,
                    the graded multiplicity of V_J in V_k^(x)n (Lusztig's q-analogue), computed exactly by
                    the Lascoux-Schutzenberger charge on two-row semistandard tableaux of content (k^n), and
                    evaluated bar-symmetrically: t = q^2, shifted so the Laurent polynomial is palindromic.
                    At k = 1 it is the q-hook product [n]! [J+1] / ([m]! [n-m+1]!) in balanced q-integers
                    (Lean CentreAveragingRing.qint_sub_eq, ballot_hook). Not always a q-factorial ratio at
                    k >= 2, so the chart is taken over R[1/D] with one denominator (Lean chart_cleared).
* "hook" (backup):  the k = 1 q-hook product at kn strands (cable reading); strictly q-divided-power, but
                    d(1) is the TL_{kn} block dimension, not the multiplicity in V_k^(x)n.
* "int"  (default, derived): the integer d_J. A unital, conjugation-invariant average must divide by d_J
                    (Lean CentreAveragingRing.tracial_state_eq); see the ledger, "Which normaliser is derived".

Select with QOU_MTOWER_QNORM. All arithmetic on integer polynomials is exact; evaluation is at the
production q (arb / mpmath), the one archimedean step.
"""
from __future__ import annotations

import functools
import os

MODE = os.environ.get("QOU_MTOWER_QNORM", "int")


def _charge_std(word):
    pos = {a: i for i, a in enumerate(word)}
    idx = c = 0
    for r in range(2, len(word) + 1):
        if pos[r] > pos[r - 1]:
            idx += 1
        c += idx
    return c


def charge(word) -> int:
    """Lascoux-Schutzenberger charge of a word with partition content."""
    w = list(word)
    total = 0
    while w:
        m = max(w)
        chosen = []
        i = max(j for j, a in enumerate(w) if a == 1)
        chosen.append(i)
        for r in range(2, m + 1):
            cands = [j for j, a in enumerate(w) if a == r]
            left = [j for j in cands if j < i]
            i = max(left) if left else max(cands)
            chosen.append(i)
        cs = set(chosen)
        total += _charge_std([w[j] for j in sorted(cs)])
        w = [a for j, a in enumerate(w) if j not in cs]
    return total


def _ssyt_two_row(a: int, b: int, mu):
    out = []

    def rec(i, top, bot):
        if i > len(mu):
            if len(top) == a and len(bot) == b:
                out.append((top, bot))
            return
        c = mu[i - 1]
        for x in range(c + 1):
            nt, nb = top + [i] * (c - x), bot + [i] * x
            if len(nt) > a or len(nb) > b or len(nb) > len(nt):
                continue
            if all(nb[j] > nt[j] for j in range(len(nb))):
                rec(i + 1, nt, nb)

    rec(1, [], [])
    return out


@functools.lru_cache(maxsize=None)
def kostka_foulkes(k: int, n: int, J: int) -> tuple:
    """Coefficients (c_0, c_1, ...) of K_{(kn-m, m), (k^n)}(t), J = kn - 2m."""
    N = k * n
    if (N - J) % 2 or J < 0 or J > N:
        return ()
    m = (N - J) // 2
    coeffs: dict = {}
    for top, bot in _ssyt_two_row(N - m, m, [k] * n):
        e = charge(bot + top)
        coeffs[e] = coeffs.get(e, 0) + 1
    if not coeffs:
        return ()
    return tuple(coeffs.get(i, 0) for i in range(max(coeffs) + 1))


def _balanced(coeffs, q):
    nz = [i for i, c in enumerate(coeffs) if c]
    lo, hi = nz[0], nz[-1]
    return sum(c * q ** (2 * i - lo - hi) for i, c in enumerate(coeffs) if c)


def _qint(a, q):
    return (q ** a - q ** (-a)) / (q - 1 / q)


def _qfact(a, q):
    out = q ** 0
    for i in range(1, a + 1):
        out = out * _qint(i, q)
    return out


def d_q(k: int, n: int, J: int, d_int: int, q, mode: str | None = None):
    """q-normaliser of block J of V_k^(x)n at q (same number type as q)."""
    mode = mode or MODE
    if mode == "int":
        return q ** 0 * d_int
    if mode == "hook":
        N = k * n
        m = (N - J) // 2
        return _qfact(N, q) * _qint(J + 1, q) / (_qfact(m, q) * _qfact(N - m + 1, q))
    if mode == "kf":
        c = kostka_foulkes(k, n, J)
        assert sum(c) == d_int, f"Kostka-Foulkes at t=1 ({sum(c)}) != block dimension ({d_int}) at k={k} n={n} J={J}"
        return _balanced(c, q)
    raise ValueError(f"QOU_MTOWER_QNORM={mode!r}: expected kf, hook or int")
