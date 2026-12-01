"""F9e: general fat-braid outer evaluator on the block-tree basis (extends F14's block engine, PR #10560).

A fat letter (g, s) crosses cable g over cable g+1 (s = +1) or its inverse (s = -1). On the outer fusion paths
p = (c_0, e_1, ..., e_(A-1)) with colours cs, it maps to colours with cs[g], cs[g+1] swapped:
  g = 0:  diagonal on e_1, eigenvalue R(c0, c1; e1)^s;
  g >= 1: ((x a)_e b)_J -> (x (a b)_y)_J [U(x,a,b,J)], R(a,b;y)^s, then (x (b a)_y)_J -> ((x b)_e' a)_J [U(x,b,a,J)^T].
R(a, b; y) = (-1)^((a+b-y)/2) q^((y(y+2) - a(a+2) - b(b+2))/4) (doubled labels): the true braiding; the square is F14's
double braiding theta_y/(theta_a theta_b). Engine letters carry kappa^(+-1) each (F14), so a cabled fat crossing of
m-strand cables is kappa^(m^2) times the fat letter.

Engines: F7's computations/mtower_fusion_engine.py (PR #10545) and F14's f10j_c_block_engine.py (PR #10560), loaded from
$QOU_F7_ENGINE_DIR when not on main. Arithmetic: arb balls (no float64).
"""
import os
import sys
from functools import lru_cache
from pathlib import Path

HERE = Path(__file__).resolve().parent
for p in (HERE, HERE.parents[1], os.environ.get("QOU_F7_ENGINE_DIR", "")):
    if p:
        sys.path.insert(0, str(p))
import mtower_fusion_engine as E  # noqa: E402
import f10j_c_block_engine as BE  # noqa: E402
from flint import arb  # noqa: E402


@lru_cache(maxsize=None)
def R(a, b, y, s):
    v = E.Q() ** (arb(y * (y + 2) - a * (a + 2) - b * (b + 2)) / 4)
    if ((a + b - y) // 2) % 2:
        v = -v
    return v if s == 1 else 1 / v


def apply_letter(vec, cs, g, s):
    """vec: {path: arb} over colours cs; returns (new vec, new cs)."""
    cs2 = list(cs)
    cs2[g], cs2[g + 1] = cs[g + 1], cs[g]
    cs2 = tuple(cs2)
    out = {}
    for p, v in vec.items():
        if g == 0:
            p2 = (cs2[0],) + p[1:]
            out[p2] = out.get(p2, arb(0)) + v * R(cs[0], cs[1], p[1], s)
            continue
        x, e, J = p[g - 1], p[g], p[g + 1]
        a, b = cs[g], cs[g + 1]
        es, ys, U = BE.recoupling(x, a, b, J)
        es2, ys2, U2 = BE.recoupling(x, b, a, J)
        assert ys == ys2
        ie = es.index(e)
        for ie2, e2 in enumerate(es2):
            val = arb(0)
            for jy, y in enumerate(ys):
                val += U[ie, jy] * R(a, b, y, s) * U2[ie2, jy]
            p2 = p[:g] + (e2,) + p[g + 1:]
            out[p2] = out.get(p2, arb(0)) + v * val
    return out, cs2


def outer_trace(cs, fat_word):
    """Sum_J [J+1] tr(fat word) on the outer paths of colours cs (the word must be pure)."""
    tot = arb(0)
    for p in BE.outer_paths(tuple(cs)):
        vec, c2 = {p: arb(1)}, tuple(cs)
        for g, s in fat_word:
            vec, c2 = apply_letter(vec, c2, g, s)
        assert c2 == tuple(cs), "fat word is not pure"
        tot += E.qint(p[-1] + 1) * vec.get(p, arb(0))
    return tot


def cable_letters(fat_word, m):
    """Engine Hecke letters [(1, d, g)] of the m-strand cabling (d = 0 for sigma, -h for sigma^-1)."""
    h = E.Q() - 1 / E.Q()
    out = []
    for g, s in fat_word:
        a = m * g
        X = []
        for t in range(m):
            X += [a + m - 1 + t - u for u in range(m)]
        X = X if s == 1 else list(reversed(X))
        out += [(1, arb(0) if s == 1 else -h, gg) for gg in X]
    return out
