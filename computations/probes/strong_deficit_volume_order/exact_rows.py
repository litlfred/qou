"""Exact arithmetic helpers for the strong_deficit_volume_order probes.

Every input in binding_error_budget/rows_cache.json is a decimal string, so it
is read as an exact rational.  The only irrational quantities in these probes
are rational powers zD^(n_t/n_e), A^(-1/3) and the square root in a Spearman
correlation; they are kept as exact sympy surds.  Nothing is computed to a
working precision: a value is evaluated (to 60 digits) only to order it in a
median or a rank, and to print it.
"""
import json
import mpmath as mp
import sympy as sp

ROWS = 'computations/probes/binding_error_budget/rows_cache.json'
WITNESS = 'qou-mass/src/qou_mass/mass-endomorphism.witness.json'


def X(s):
    """Exact rational from a decimal string (or int)."""
    return sp.Rational(str(s))


def load():
    return json.load(open(ROWS))


def q0():
    """q_0 as the exact rational cut recorded in the production witness."""
    return X(json.load(open(WITNESS))['q0Value'])


_pw = {}


def pw(b, e):
    """Exact surd b^e (b, e rational), cached; never simplified or factored."""
    k = (b, e)
    if k not in _pw:
        _pw[k] = sp.Integer(1) if e == 0 else (b if e == 1 else sp.Pow(b, e, evaluate=False))
    return _pw[k]


def val(x):
    """60-digit evaluation, used only to order exact values."""
    return sp.N(x, 60) if not isinstance(x, (int, sp.Rational)) else x


def med(v):
    v = sorted(v, key=val); n = len(v)
    return v[n // 2] if n % 2 else (v[n // 2 - 1] + v[n // 2]) / 2


def rank(v):
    o = sorted(range(len(v)), key=lambda i: val(v[i])); r = [0] * len(v)
    for k, i in enumerate(o): r[i] = k
    return r


def spearman(a, b):
    ra, rb = rank(a), rank(b); n = len(a)
    ma = sp.Rational(sum(ra), n); mb = sp.Rational(sum(rb), n)
    c = sum((x - ma) * (y - mb) for x, y in zip(ra, rb))
    return c / sp.sqrt(sum((x - ma) ** 2 for x in ra) * sum((y - mb) ** 2 for y in rb))


def nstr(x, k):
    """Print an exact value to k significant digits (formatting only)."""
    return mp.nstr(mp.mpf(str(sp.N(x, 60))), k)
